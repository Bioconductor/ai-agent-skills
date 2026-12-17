---
name: cran-release
description: Prepare an R package release for CRAN - R CMD check --as-cran on old-release, release and devel R, macOS and Windows results from GitHub Actions or win-builder, a reverse dependency review, cran-comments.md, an isolated version bump commit, an annotated tag and a draft GitHub pre-release. Use it when releasing or submitting a package to CRAN, writing cran-comments.md, running win-builder, or tagging a CRAN release.
metadata:
  version: "1.0.0"
  category: r-packages
  author: bioconductor
  tags: r-packages, cran, release, git, r-cmd-check, win-builder, cran-comments, github-release
---

# cran-release

Turns a CRAN package whose changes are merged into a checked, tagged
release candidate with `cran-comments.md` and a draft GitHub release. The
submission itself stays with the user, because CRAN emails the maintainer
to confirm it. Pushes, win-builder uploads and GitHub releases publish
something, so ask before each unless the user asked for that exact action.

## Usage

- "Get this package ready for CRAN"
- "Run the package through win-builder"
- "Tag the version bump and draft a GitHub release from NEWS"

## Prerequisites

- A git clone of the package with `NEWS.md`, hosted on GitHub, and the `gh`
  command-line client.
- R old-release, release and devel, each with a library used only for CRAN
  checks (step 3 sets this up).
- `curl` with FTP support, or the `devtools` R package, for win-builder.
- This skill's `scripts/` and `assets/` folders.

## Process

### 1. Establish the release

- If the package has a fork and an upstream remote, ask which one receives
  the pushes and the GitHub release.
- Find the version on CRAN:
  ```sh
  R --vanilla -s -e 'db <- available.packages(repos = "https://cloud.r-project.org"); cat(db["<pkg>", "Version"], "\n")'
  ```
  The release is normally its z-bump, and `NEWS.md` should already have a
  `# <pkg> X.Y.Z` heading; raise it if the heading is missing or differs.
- `Maintainer` in DESCRIPTION must be the user: CRAN and win-builder reply
  only to that address.

### 2. Prepare the release files, uncommitted

Set `Version: X.Y.Z` in DESCRIPTION, so the checks run on the real version;
it is committed last (step 7). Add `^cran-comments\.md$` to `.Rbuildignore`,
and start `cran-comments.md` from `assets/cran-comments-template.md`.

### 3. Check on three R versions

Use `test_cran_pkg.sh` from
[waldronlab/utils](https://github.com/waldronlab/utils). For each R version
it installs the package's dependencies, including Suggests, into that
version's library, builds the package and runs `R CMD check --as-cran`:

```sh
bash <utils>/test_cran_pkg.sh -p <pkg_dir>        # 4-5 4-6 devel by default
bash <utils>/test_cran_pkg.sh -p <pkg_dir> devel  # one version
```

Logs land in `~/R/r-<ver>/<pkg>.Rcheck/00check.log`. Check against R devel
alone first, and run all three once it passes; reruns are quick because
the dependencies are already installed.

Before the first run, check the layout the script expects, since a missing
piece only fails partway through:

1. **The script**: a clone of waldronlab/utils; offer to clone it if there
   is none. Older clones call it `testplatforms.sh` and lack `-p`.
2. **R at `~/src/svn/r-<ver>/inst/bin/R`** for each `<ver>` (`4-5`, `4-6`,
   `devel`, …), which is where R built from source lands. For R installed
   another way, e.g. with [rig](https://github.com/r-lib/rig) (`rig add
   oldrel`, `release`, `devel`; `rig list` shows the paths), symlink each
   `bin/R` there instead of building R.
3. **A library per version at `~/R/r-<ver>`**: the script creates and fills
   it. Keep it apart from Bioconductor libraries. If the user's shell has
   aliases pairing each R with a library, use the CRAN set.

Without the script, run
`R_LIBS_USER=$HOME/R/r-<ver> <R> --vanilla CMD check --as-cran <tarball>`.
Keep `--vanilla`: `R CMD` otherwise reads `~/.Renviron` and `~/.Rprofile`,
which can point every R at one library, or at a binary-only package mirror
that makes "CRAN incoming feasibility" fail with a 404.

Sort each NOTE by its log text:
- **Local environment**, left out of `cran-comments.md` or explained in one
  line: "no command 'tidy' found", "unable to verify current time", and
  URLs that refuse automated requests (an ORCID link returning 403 on
  older R; confirm with `curl -s -o /dev/null -w '%{http_code}' <url>`).
- **Real**, fixed before release: anything about the package's code,
  documentation, DESCRIPTION or tests.

### 4. macOS and Windows

Read them from the package's R-CMD-check workflow on GitHub Actions:

```sh
bash scripts/gha_summary.sh <owner/repo> [branch]
RUN_ID=<id> bash scripts/gha_summary.sh <owner/repo>
```

It prints each job's result, R version, OS and check status. Logs, and so
the versions and status, appear only once the whole run has completed. A
cancelled macOS job is usually a runner-queue timeout, not a package
failure.

The workflow runs only on commits pushed to GitHub, so at this point its
newest run is on a commit from before the release files, which stay
uncommitted until step 7. That run counts when the only differences from
it are the release files themselves: compare it with the working tree
using `git diff <run_sha> --stat` and `git diff <run_sha> -- DESCRIPTION`,
which should show nothing but `DESCRIPTION`'s `Version` line,
`.Rbuildignore` and `cran-comments.md` (new, so not listed). If anything
else differs, or there is no run, the branch has unpushed changes the
workflow hasn't seen: ask the user to push it, or push it once they agree,
and wait for the run to complete before reading it.

Use win-builder when there is no Windows result, or the user or CRAN asks
for it, and only with the user's go-ahead each time, since it uploads the
package to an outside server:

```sh
bash scripts/check_win.sh [--dry-run] <pkg>_X.Y.Z.tar.gz devel release oldrelease
```

It uploads the already-checked tarball by anonymous FTP, one queue per
argument, after printing the Maintainer who will get the email. If FTP is
blocked, `devtools::check_win_devel()` and friends upload instead, building
their own tarball. Results are emailed to the Maintainer after about 30
minutes, with logs kept for about 72 hours; ask the user to paste them.
win-builder asks people not to upload packages they don't maintain.

### 5. Reverse dependencies

```sh
R --vanilla -s -e 'db <- available.packages(repos = "https://cloud.r-project.org"); print(tools::package_dependencies("<pkg>", db = db, reverse = TRUE, which = "all"))'
```

Download each one's source and find which DESCRIPTION field lists the
package and which of its functions it calls. Run its checks against the
new version when a changed interface is involved; otherwise describe what
was reviewed. Say a reverse dependency was checked only if its check ran.

### 6. Write cran-comments.md

Fill in the template: each test environment with R version (and svn
revision for local R-devel), copying platform names exactly from the logs;
the result as CRAN will see it; one line per local-environment NOTE kept;
and the reverse dependency summary. If a platform name in a log looks
inconsistent, point it out rather than correcting it.

### 7. Commit: cran-comments.md first, version bump last

The version bump is its own commit and the last one, so the tag marks
exactly what goes to CRAN:

1. `add cran-comments.md`: `cran-comments.md` and `.Rbuildignore`.
2. `version bump X.Y.Z`: only the `Version` line in DESCRIPTION.

To reorder or regroup the commits afterwards, rebuild them on a new branch
with `git cherry-pick` rather than resetting the release branch, so nothing
is lost if a step fails. Ask the user first, and stop if `git status
--porcelain` shows uncommitted changes. Then:

```sh
old_head=$(git rev-parse HEAD)
git switch -c <branch>-reorder <base>      # <base>: the commit before the release commits
git cherry-pick <cran_comments_sha> <version_bump_sha>
git diff "$old_head" HEAD                  # must print nothing
git branch -f <branch> HEAD && git switch <branch> && git branch -d <branch>-reorder
```

If the old commits were already pushed, the branch now needs a force push
(step 9), and a tag on the old version bump commit has to move (step 8).

### 8. Tag

Match the existing tags (`git cat-file -p <last_tag>`). The convention is
an annotated tag on the version bump commit:

```sh
git tag -a vX.Y.Z -m "CRAN Release vX.Y.Z" <version_bump_sha>
```

If the bump commit changes, for example after CRAN asks for fixes, move
the tag with `git tag -f -a` before pushing it.

### 9. Push

Ask before pushing, naming the remote, the branch and the tag, and push
only once the user agrees. Right before pushing or handing over a command,
run `git ls-remote <remote> refs/heads/<branch> 'refs/tags/vX.Y.Z*'` and
`git fetch <remote>`; a lease built on an older reading is refused as
"stale info". What happens next depends on how the remote branch relates
to the local one:

- **Fast-forward** (`git merge-base --is-ancestor <remote>/<branch> HEAD`
  succeeds): push normally.
- **Diverged, without a rewrite** (the remote has commits the local branch
  lacks, e.g. someone else pushed): don't force push, which would drop
  them. Show the user `git log HEAD..<remote>/<branch>`, rebuild the two
  release commits on top of `<remote>/<branch>` as in step 7, rerun the
  checks those new commits could affect, move the unpushed tag (step 8),
  and ask again before pushing.
- **Rewritten history** (the remote has an older version of the release
  commits, as after a reorder): don't force push. Give the user the
  commands, with leases from `ls-remote`:
  ```sh
  git push --force-with-lease=<branch>:<remote_branch_sha> <remote> <branch>
  git push --force-with-lease=refs/tags/vX.Y.Z:<remote_tag_object_sha> <remote> refs/tags/vX.Y.Z
  ```
  A tag's lease is the tag object id (the `ls-remote` line without `^{}`).

### 10. Draft the GitHub release

The tag and commits must exist on the repository that gets the release.
The convention: title `<pkg> vX.Y.Z`, pre-release, body taken from the
version's NEWS section plus a Full Changelog compare link.

The heading is matched as a whole string, so `0.1.9` doesn't also pick up
`0.1.90` or `0.1.9.1`; text after the version, such as a date, is allowed.

```sh
awk -v h="# <pkg> X.Y.Z" '$0 == h || index($0, h " ") == 1 {f = 1; next} /^# / {f = 0} f' \
  NEWS.md > <tmp>/notes.md
printf '\n**Full Changelog**: https://github.com/%s/compare/%s...%s\n' \
  <repo> <prev_tag> vX.Y.Z >> <tmp>/notes.md
gh release create vX.Y.Z -R <repo> --draft --prerelease --verify-tag \
  --title "<pkg> vX.Y.Z" --notes-file <tmp>/notes.md
gh api repos/<repo>/releases --jq '.[] | select(.draft) | "\(.id) \(.tag_name)"'
```

Check `tag_name`: a draft can come back with a placeholder `untagged-…`
there; fix it with `gh api -X PATCH repos/<repo>/releases/<id> -f tag_name=vX.Y.Z`.
An `untagged-…` draft URL is normal. On a fork, write issue references as
`<owner>/<repo>#N` so they link upstream, and start the compare link from
the previous release's commit if its tag isn't on the fork. Publishing
notifies anyone @-mentioned in the notes, so leave it to the user.

## Output Format

Check results per platform, with any NOTEs left out of `cran-comments.md`
and why; the commits and tag with SHAs; what is pushed and the exact
commands for what the user still has to push; the draft release link and
its `tag_name`; and the remaining step, which is the user's: submit with
`devtools::submit_cran()` or the CRAN web form and confirm CRAN's email.

## Examples

### cran-comments.md for a release with local-only NOTEs

**User**: "Write the cran-comments.md for 0.1.9."

**Skill produces**:

```markdown
## Test environments

* local Ubuntu 26.04 (linux): R 4.5.3 patched, R 4.6.2 patched, R devel (r91109)
* GitHub Actions (macOS Tahoe 26.7.3): R 4.6.2
* GitHub Actions (Windows Server 2022 x64): R 4.6.2 ucrt

## R CMD check results

0 errors | 0 warnings | 0 notes

On R 4.5.3 only, two NOTEs come from network access during the check:
the maintainer's ORCID URL returns 403 to automated requests, and the
current time could not be verified. Neither appears on R 4.6.2 or R devel.

## Reverse dependencies

There is one reverse dependency on CRAN, `geoflow`, which suggests
`rapiclient` and calls only `get_api()` and `get_operations()`. The
interfaces of these functions are unchanged in this release.
```
