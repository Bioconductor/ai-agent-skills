---
layout: default
title: Skills Index
nav_order: 2
---
# Available Skills
{: .no_toc}

<details markdown="1">
<summary><b>📖 Table of Contents (click to expand)</b></summary>

* TOC
{:toc}

</details>

---

This is the canonical index of all available AI agent skills in the bioconductor/ai-agent-skills repository. Use this to discover and understand what skills are available and when to use them.

> **Note**: For instructions on how to use these skills, see the [Skills Usage Guide](USAGE.md). All skills are located at `skills/{skill-name}/SKILL.md`, and Claude users can install them all as two plugins (see [Claude Setup](instructions/claude.md#plugin-install-recommended)).

## Meta Skills

Infrastructure and workflow skills for working with this repository itself.

### adr-author

**Purpose**: Write a new Architecture Decision Record following the established Nygard format and conventions.

**Location**: `skills/adr-author/SKILL.md`

**When to use**:
- Documenting a non-trivial, behavior-affecting decision
- When you need to create an ADR

**Invocation**:
- "Write an ADR for..."
- "Record the decision to..."
- "Document the design rationale for..."

**Output**: A new ADR file in the target repository's `docs/adr/` directory

---

### create-skill

**Purpose**: Help create a new AI agent skill through collaborative Q&A

**Location**: `skills/create-skill/SKILL.md`

**When to use**:
- Creating a new skill from scratch or from a manual workflow

**Invocation**:
- "Help me create a new skill"
- "Create a skill for [domain]"

**Output**: A complete skill with validated file and updated SKILLS.md, ready for testing and committing

**Related skills**: validate-skill, document-skill, check-bioconductor-skills

---

### check-bioconductor-skills

**Purpose**: List and verify installed Bioconductor skills

**Location**: `skills/check-bioconductor-skills/SKILL.md`

**When to use**:
- Verifying skills are correctly installed or discovering available skills

**Invocation**:
- "What skills are available?"
- "List Bioconductor skills"

**Output**: List of available skills and setup status

---

### validate-skill

**Purpose**: Validate that a skill conforms to the ai-agent-skills repository standards

**Location**: `skills/validate-skill/SKILL.md`

**When to use**:
- Creating new skills, reviewing PRs, or ensuring standards compliance

**Invocation**:
- "Validate this skill"
- "Check if skills/[skill-name]/SKILL.md meets standards"

**Output**: Comprehensive validation report with pass/fail status, categorized issues, and specific fix suggestions

**Related skills**: create-skill, check-bioconductor-skills, document-skill

---

### document-skill

**Purpose**: Automate documentation updates to SKILLS.md after creating or modifying a skill

**Location**: `skills/document-skill/SKILL.md`

**When to use**:
- After creating a new skill or modifying an existing skill to update SKILLS.md

**Invocation**:
- "Document the new skill I just created"
- "Update SKILLS.md for the validate-r-docs skill"

**Output**: Updated SKILLS.md with the skill entry added to all relevant sections

**Related skills**: create-skill, validate-skill, check-bioconductor-skills

---

## R/Bioconductor Package Skills

Skills for analyzing, documenting, and developing R/Bioconductor packages following Bioconductor conventions.

### analyze-r-package

**Purpose**: Analyze R/Bioconductor package structure and characteristics

**Location**: `skills/analyze-r-package/SKILL.md`

**When to use**:
- Understanding a package's architecture, type, or identifying key functions

**Invocation**:
- "Analyze this R package"
- "What type of package is this?"

**Output**: Structured analysis of the package

---

### create-package-instructions

**Purpose**: Generate comprehensive .github/instructions files for R/Bioconductor packages

**Location**: `skills/create-package-instructions/SKILL.md`

**When to use**:
- Creating AI agent instructions for a new R package or standardizing documentation

**Invocation**:
- "Create .github/instructions for this package"
- "Generate AI agent instructions"

**Output**: Modular instruction files in `.github/instructions/`

**Related skills**: analyze-r-package, update-package-instructions

---

### update-package-instructions

**Purpose**: Update existing .github/instructions files based on recent package changes

**Location**: `skills/update-package-instructions/SKILL.md`

**When to use**:
- Refreshing package instructions after major architecture or pattern changes

**Invocation**:
- "Update the package instructions"
- "Refresh .github/instructions"

**Output**: Updated `.github/instructions/` files

**Related skills**: analyze-r-package, create-package-instructions

---

### improve-code-coverage

**Purpose**: Analyze R package code coverage using covr, audit existing tests for tautological assertions, classify testing gaps, and proactively write test cases to improve coverage and result correctness.

**Location**: `skills/improve-code-coverage/SKILL.md`

**When to use**:
- Evaluating testing rigor, auditing for vacuous or tautological tests, identifying gaps, and proactively writing test cases

**Invocation**:
- "Check my code coverage and help me write missing tests."
- "Audit my existing tests for tautological or vacuous test cases."
- "Improve code coverage, focusing on edge cases and correctness."

**Output**: A chat summary breaking down coverage by test category and audit findings, and code blocks containing framework-native test cases.

**Related skills**: analyze-r-package, security-audit-r-package

---

### security-audit-r-package

**Purpose**: Perform comprehensive security audit of R/Bioconductor packages

**Location**: `skills/security-audit-r-package/SKILL.md`

**When to use**:
- Auditing packages before CRAN/Bioconductor submission or reviewing for vulnerabilities

**Invocation**:
- "Run security audit on this R package"
- "Check this package for security vulnerabilities"

**Output**: Security audit report (markdown format) with findings categorized by severity.

**Related skills**: analyze-r-package, validate-skill, create-package-instructions

---

### build-check-bioccheck

**Purpose**: Run and interpret R CMD build, R CMD check, and both BiocCheck entry points against a Bioconductor package, separating real defects from environment gaps and known false positives

**Location**: `skills/build-check-bioccheck/SKILL.md`

**When to use**:
- Checking whether a package passes the Bioconductor validation gate
- Interpreting a BiocCheck ERROR, WARNING or NOTE
- Distinguishing a real package defect from a missing build tool, an account-level setting, or a known false positive

**Invocation**:
- "Run BiocCheck on this package"
- "Does this package pass the Bioconductor checks?"
- "Why is BiocCheck reporting this error?"

**Output**: Per-step results with a pass/blocked verdict, findings classified as defect / environment / account action / false positive

**Related skills**: bioc-pkg-dev, analyze-r-package, improve-code-coverage

---

### bioc-pkg-dev

**Purpose**: Guide an R package or a set of analysis scripts through Bioconductor submission: the pre-submission gate, the Contributions tracker, and post-acceptance maintenance

**Location**: `skills/bioc-pkg-dev/SKILL.md`

**When to use**:
- Asking whether a package is ready to submit to Bioconductor, or what a reviewer would flag
- Preparing a package on GitHub for the Bioconductor Contributions tracker
- Turning analysis scripts into a submittable package, or moving a package from CRAN to Bioconductor
- Working on `biocViews`, `BiocCheck`, version numbering, vignettes, or large-data placement
- Maintaining an accepted package on `git.bioconductor.org`

**Invocation**:
- "Is this package ready to submit to Bioconductor?"
- "Get this package ready for Bioconductor"
- "Turn these analysis scripts into a Bioconductor package"
- "How do I push to git.bioconductor.org after acceptance?"

**Output**: A two-tier gap report separating hard blockers from likely reviewer requests, ending in a submittable-or-not verdict; or a targeted answer citing the canonical guide chapter

**Related skills**: analyze-r-package, security-audit-r-package, improve-code-coverage, update-r-news, bioc-pkg-review

---

### bioc-pkg-finder

**Purpose**: Find the R / Bioconductor packages best suited to a task or workflow

**Location**: `skills/bioc-pkg-finder/SKILL.md`

**When to use**:
- When the user asks "what package should I use for X" or "is there a Bioconductor package that does Y"
- Assembling an analysis workflow and needing to pick tools

**Invocation**:
- "What package should I use for differential expression?"
- "Is there a Bioconductor package that does single-cell clustering?"
- "Which package is standard for variant annotation?"

**Output**: Recommended package(s) with biocViews term or CRAN Task View source, install path, and the key gotcha for the recommended tool

**Related skills**: analyze-r-package, create-package-instructions

---

### bioc-pkg-review

**Purpose**: Review your own R package against the rubric and checklist Bioconductor's agent-assisted reviewer uses, before you submit, so the human review has less to say

**Location**: `skills/bioc-pkg-review/SKILL.md`

**When to use**:
- Before opening a BiocContributions tracker issue, after the gate (`build-check-bioccheck`) passes
- When a reviewer's feedback arrives and you want to check the rest of the package the same way
- When you want the Package Review Checklist filled for a package

**Invocation**:
- "Review my package for Bioconductor submission"
- "What will the Bioconductor reviewer say about this package?"
- "Fill the Package Review Checklist for this package"

**Output**: Numbered findings with rubric id, severity, evidence and a suggested fix; what the human reviewer will weigh (overlap, provenance); the Package Review Checklist filled Y / N / N/A / ?; Blockers, likely reviewer requests, verdict

**Related skills**: bioc-pkg-dev, build-check-bioccheck, bioc-pkg-finder

---

### cran-release

**Purpose**: Prepare an R package release for CRAN - R CMD check --as-cran on old-release, release and devel R, macOS and Windows results from GitHub Actions or win-builder, a reverse dependency review, cran-comments.md, an isolated version bump commit, an annotated tag and a draft GitHub pre-release. Use it when releasing or submitting a package to CRAN, writing cran-comments.md, running win-builder, or tagging a CRAN release.

**Location**: `skills/cran-release/SKILL.md`

**When to use**:
- A CRAN package's changes are merged and the next version is ready to go out
- Writing or updating `cran-comments.md`
- Getting Windows results from win-builder when GitHub Actions has none
- Tagging the version bump and drafting a GitHub release from NEWS

**Invocation**:
- "Get this package ready for CRAN"
- "Run the package through win-builder"
- "Tag the version bump and draft a GitHub release from NEWS"

**What happens**:
- Checks the package with `test_cran_pkg.sh` from waldronlab/utils, with setup steps for R built from source or installed with rig
- Sorts NOTEs into local-environment ones and real ones
- Reads macOS and Windows results from the R-CMD-check workflow, and uploads to win-builder only with the user's go-ahead
- Reviews reverse dependencies and writes `cran-comments.md`
- Commits `cran-comments.md` first and the version bump last, then tags the bump `vX.Y.Z`
- Gives the user any force-push commands instead of running them, and drafts the release without publishing it

**Output**: Check results per platform, `cran-comments.md`, the release commits and tag, and a draft GitHub pre-release; the CRAN submission itself stays with the user

**Related skills**: update-r-news, build-check-bioccheck, draft-r-package-pr

---

### draft-r-package-pr

**Purpose**: Check that a pull request against an R/Bioconductor package is focused and ready for review, then draft its title and description, following Bioconductor policy

**Location**: `skills/draft-r-package-pr/SKILL.md`

**When to use**:
- A branch of an R or Bioconductor package is ready, or nearly ready, for review
- Writing or improving a PR title and description
- Checking that a PR is focused, tested, and passes `R CMD check` and BiocCheck before opening it

**Invocation**:
- "Draft a PR description for this branch"
- "Help me open a PR against this Bioconductor package"
- "Is this branch ready for a PR?"

**What happens**:
- Reads the repository's own CONTRIBUTING file and PR template, which take precedence
- Flags unrelated changes, mixed refactoring, and restyling that should be split into separate PRs
- Flags whitespace-only changes, which distract reviewers, for removal from the PR
- Runs the build, check, and BiocCheck steps a reviewer will expect
- Offers a NEWS entry for user-facing changes (welcome, not required)
- Advises against bumping `Version:` in the PR; the maintainer bumps it when pushing to Bioconductor
- Drafts a title and description, including the AI and third-party code disclosure Bioconductor requires
- Shows the draft for approval before the PR is opened

**Output**: A pre-PR report and a drafted PR title and description.

**Related skills**: build-check-bioccheck, update-r-news, bioc-pkg-dev

---

### migrate-datapkg-to-zenodo

**Purpose**: Convert a legacy Bioconductor experiment data package that ships .rda files in data/ to on-demand download from Zenodo with BiocFileCache caching, keeping data() backward compatible and R CMD check offline

**Location**: `skills/migrate-datapkg-to-zenodo/SKILL.md`

**When to use**:
- A data package's source tarball is bloated by serialized datasets in `data/`
- Moving package data to external, citable hosting without an ExperimentHub conversion (Zenodo by default; another host, such as OSF, figshare, or an S3 bucket, if the user specifies one)
- Replicating the curatedOvarianData / curatedCRCData / curatedBladderData Zenodo refactor on another package

**Invocation**:
- "Convert this data package to Zenodo and BiocFileCache"
- "Move the datasets in this package out of data/ and host them on Zenodo"
- "Refactor this legacy experiment data package so it stops shipping .rda files"

**Output**: A pull request with an exported getter, Zenodo manifest, offline test fixtures, data() stubs, regeneration and integrity-verification scripts, tests, and updated docs, plus a published and verified Zenodo record.

**Related skills**: analyze-r-package, build-check-bioccheck, update-r-news

---

### update-r-news

**Purpose**: Draft or update an R package NEWS file from git commit history, examining diffs when commit messages are vague

**Location**: `skills/update-r-news/SKILL.md`

**When to use**:
- Adding a NEWS entry before a Bioconductor release
- Drafting a changelog from recent commits
- Updating `NEWS.md`, `NEWS`, or `NEWS.Rd` after a development cycle
- Saving time when commit messages alone are insufficient to write clear NEWS entries

**What happens**:
- Detects the NEWS file and its format (`NEWS.md`, `NEWS`, or `NEWS.Rd`) in the package root or `inst/`
- Derives the upcoming even-numbered release version from the current devel version
- Finds the most recent Bioconductor devel-version bump commit ("bump x.y.z version to odd y...") and retrieves all commits since then
- Extracts PR titles from merge commits when available
- Inspects the diffs of commits whose messages don't say what changed for users
- Keeps the file's own headings, suggesting R's NEWS headings when no existing one fits
- Flags breaking changes that skip Bioconductor's deprecation guidelines
- Shows a full preview and asks for confirmation before writing to disk

**Output**: A drafted NEWS block shown for review; upon confirmation, the updated NEWS file on disk with the new version block prepended.

**Related skills**: analyze-r-package, update-package-instructions

---

## Bioconductor How-Tos

Skills indexing focused, practical how-tos for common Bioconductor data analysis tasks.

### bioc-howto

**Purpose**: A consolidated index of Bioconductor how-to skills covering genomics, sequencing, and omics data analysis tasks

**Location**: `skills/bioc-howto/SKILL.md`

**When to use**:
- Looking for step-by-step instructions for common Bioconductor tasks (e.g., loading BAM files, manipulating GRanges, extracting sequences)
- Needing examples of standard Bioconductor workflows

**Invocation**:
- "How do I do [task] in Bioconductor?"
- "Can you show me a Bioconductor how-to for [task]?"
- "Check the bioc-howto index for [task]"

**Output**: Links to and instructions from the relevant how-to markdown file, or, when no how-to fits, a pointer to `bioc-pkg-finder`.

---

## Protocols

Protocol execution lives in
[`waldronlab/agent-protocol-standard`](https://github.com/waldronlab/agent-protocol-standard), not
here. Its [`protocol-runner`](https://github.com/waldronlab/agent-protocol-standard/tree/main/skills/protocol-runner)
skill discovers protocols across the federation, ranks them by trust and status, and emits a Method
Provenance block before executing anything — semantics that belong to the protocol standard rather
than to Bioconductor, so the skill versions with it. See the amendment to
[ADR 0002](docs/adr/0002-federated-protocol-repositories.md).

---

## Skill Categories & Tags

### By Category

| Category | Skills | Purpose |
|----------|--------|---------|
| **meta** | adr-author, check-bioconductor-skills, create-skill, document-skill, validate-skill | Repository and workflow infrastructure |
| **r-packages** | analyze-r-package, bioc-pkg-dev, bioc-pkg-finder, bioc-pkg-review, build-check-bioccheck, create-package-instructions, cran-release, draft-r-package-pr, improve-code-coverage, migrate-datapkg-to-zenodo, security-audit-r-package, update-package-instructions, update-r-news | R/Bioconductor package development |
| **bioconductor-how-tos** | bioc-howto | Bioconductor data analysis practical guides |

### By Tag

| Tag | Skills | Use Case |
|-----|--------|----------|
| **infrastructure** | create-skill, check-bioconductor-skills, document-skill, validate-skill | Repository and workflow tasks |
| **testing** | improve-code-coverage | Software testing and coverage |
| **validation** | build-check-bioccheck, security-audit-r-package, validate-skill | Quality control and standards compliance |
| **quality-control** | build-check-bioccheck, security-audit-r-package, validate-skill | Ensuring skill quality |
| **documentation** | adr-author, create-package-instructions, document-skill, draft-r-package-pr, update-package-instructions, update-r-news | Generating and maintaining docs |
| **adr** | adr-author | Architecture Decision Records |
| **architecture** | adr-author | Architectural decisions |
| **decision** | adr-author | Documenting decisions |
| **automation** | document-skill, update-r-news | Automating repetitive documentation tasks |
| **analysis** | analyze-r-package, bioc-pkg-finder | Understanding code and architecture |
| **security** | security-audit-r-package | Security audits and vulnerability detection |
| **data-hosting** | migrate-datapkg-to-zenodo | Hosting package data externally (Zenodo, BiocFileCache) |
| **audit** | security-audit-r-package | Comprehensive code auditing |
| **bioconductor** | analyze-r-package, bioc-pkg-dev, bioc-pkg-finder, bioc-pkg-review, build-check-bioccheck, create-package-instructions, draft-r-package-pr, improve-code-coverage, security-audit-r-package, update-package-instructions, update-r-news | Bioconductor-specific workflows |
| **submission** | bioc-pkg-dev, bioc-pkg-review, build-check-bioccheck | Preparing and submitting a package to Bioconductor |
| **bioccheck** | bioc-pkg-dev, build-check-bioccheck | The BiocCheck pre-submission gate |
| **biocviews** | bioc-pkg-dev | biocViews terms and package classification |
| **peer-review** | bioc-pkg-dev, bioc-pkg-review | Bioconductor peer review expectations |
| **checklist** | bioc-pkg-review | The Package Review Checklist, filled from a self-review |
| **self-review** | bioc-pkg-review | Reviewing your own package with the reviewer's rubric |
| **code-coverage** | improve-code-coverage | Code coverage analysis |
| **covr** | improve-code-coverage | Tools wrapping the covr package |
| **data-access** | analyze-r-package (detects), create-package-instructions | Working with remote data |
| **git** | cran-release, draft-r-package-pr, update-r-news | Git-based workflows |
| **pull-request** | draft-r-package-pr | Preparing pull requests for review |
| **code-review** | draft-r-package-pr | Code review practices for authors |
| **changelog** | update-r-news | Changelog and release note generation |
| **news** | update-r-news | R package NEWS file management |
| **cran** | cran-release | Releasing packages to CRAN |
| **release** | cran-release | Version bumps, tags and release drafts |
| **r-cmd-check** | cran-release | `R CMD check --as-cran` across R versions |
| **win-builder** | cran-release | Windows checks on win-builder |
| **cran-comments** | cran-release | Writing `cran-comments.md` for a submission |
| **github-release** | cran-release | Drafting GitHub releases from NEWS |
| **data-analysis** | bioc-howto | Practical guides for analyzing omics data |

---

**Last Updated**: 2026-11-24
**Version**: 2.2.0
**Maintained by**: Bioconductor
