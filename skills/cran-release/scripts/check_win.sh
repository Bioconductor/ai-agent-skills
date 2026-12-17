#!/bin/bash
#
# Upload a built R source package to win-builder for checking on Windows.
#
# Usage: check_win.sh [--dry-run] <pkg>_<version>.tar.gz [devel] [release] [oldrelease]
#
# Uploads by anonymous passive FTP to ftp://win-builder.r-project.org/<queue>/,
# as described at https://win-builder.r-project.org/. With no queue given,
# uploads to R-devel only. Results are emailed to the package's Maintainer
# after about 30 minutes. --dry-run prints what would be uploaded and exits.

set -euo pipefail

dry_run=0
if [ "${1:-}" = "--dry-run" ]; then
    dry_run=1
    shift
fi

tarball=${1:-}
if [ -z "$tarball" ] || [ ! -f "$tarball" ]; then
    echo "Usage: $0 [--dry-run] <pkg>_<version>.tar.gz [devel] [release] [oldrelease]" >&2
    exit 1
fi
shift

queues=( "$@" )
if [ ${#queues[@]} -eq 0 ]; then
    queues=( devel )
fi

pkg=$(basename "$tarball" | sed -E 's/_[^_]+\.tar\.gz$//')
desc=$(tar -xOzf "$tarball" "$pkg/DESCRIPTION")
maintainer=$(printf '%s\n' "$desc" | awk '/^Maintainer:/ { sub(/^Maintainer: */, ""); print; exit }')
version=$(printf '%s\n' "$desc" | awk '/^Version:/ { print $2; exit }')

if [ -z "$maintainer" ]; then
    echo "No Maintainer field in $tarball; build it with R CMD build first." >&2
    exit 1
fi

echo "Package:    $pkg $version"
echo "Maintainer: $maintainer (win-builder emails results here)"

for q in "${queues[@]}"; do
    case $q in
        devel|R-devel) dir=R-devel ;;
        release|R-release) dir=R-release ;;
        oldrelease|R-oldrelease) dir=R-oldrelease ;;
        *) echo "Unknown queue '$q' (use devel, release or oldrelease)" >&2; exit 1 ;;
    esac
    url="ftp://win-builder.r-project.org/$dir/"
    if [ $dry_run -eq 1 ]; then
        echo "Would upload $tarball to $url"
    else
        echo "Uploading $tarball to $url"
        curl --fail --silent --show-error --ftp-pasv -T "$tarball" "$url"
        echo "  done"
    fi
done
