# Sources for cran-release

Read this file when updating the skill, not when running it. Sources were
read on 2026-12-17.

## Origin

The workflow was worked out releasing `rapiclient` 0.1.9 to CRAN in
December 2026. The conventions in steps 7, 8 and 10 (cran-comments.md
first, version bump last; annotated `vX.Y.Z` tag "CRAN Release vX.Y.Z";
`<pkg> vX.Y.Z` pre-release with the NEWS section as its body) follow that
package's earlier releases, v0.1.4 to v0.1.8.

## Upstream documents

- **win-builder**, <https://win-builder.r-project.org/>: the R-devel,
  R-release and R-oldrelease FTP directories, anonymous passive FTP upload,
  results by email to the Maintainer after about half an hour, logs deleted
  after about 72 hours, and the request not to upload other maintainers'
  packages (step 4, `scripts/check_win.sh`).
- **waldronlab/utils**, <https://github.com/waldronlab/utils>:
  `test_cran_pkg.sh`, formerly `testplatforms.sh`; its R and library layout
  (step 3).
- **rig**, <https://github.com/r-lib/rig>: installing several R versions
  side by side (step 3).

## Observed behaviour

- `R CMD check` without `--vanilla` read a `~/.Renviron` that set
  `R_LIBS_USER` to a Bioconductor library and a `~/.Rprofile` whose
  `repos` pointed at a Linux-binary mirror; the CRAN incoming check then
  failed with a 404 on `Meta/current.rds` (step 3).
- An ORCID URL returned 403 to R 4.5.3's URL check but was not flagged by
  R 4.6.2 or R-devel (step 3).
- `gh run view --log` returned nothing until the whole run had completed
  (step 4, `scripts/gha_summary.sh`).
- A draft release created with `gh release create --draft --verify-tag`
  was stored with `tag_name` `untagged-…` until patched (step 10).
