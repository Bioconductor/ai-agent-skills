#!/bin/bash
#
# Summarise the latest R-CMD-check GitHub Actions run: per job, its
# conclusion, the R version, the OS and the R CMD check status, as read
# from the job logs.
#
# Usage: gha_summary.sh <owner/repo> [branch] [workflow_file]
#   branch defaults to the repository's default branch,
#   workflow_file defaults to R-CMD-check.yaml.
# Set RUN_ID=<id> to summarise a specific run instead of the latest one.

set -euo pipefail

repo=${1:?Usage: $0 <owner/repo> [branch] [workflow_file]}
branch=${2:-$(gh repo view "$repo" --json defaultBranchRef --jq .defaultBranchRef.name)}
workflow=${3:-R-CMD-check.yaml}

fields='[.databaseId, .headSha[0:7], .status, (.conclusion // ""), .createdAt] | map(tostring) | join("|")'
if [ -n "${RUN_ID:-}" ]; then
    run=$(gh run view "$RUN_ID" -R "$repo" \
        --json databaseId,headSha,status,conclusion,createdAt,headBranch \
        --jq "$fields")
    branch=$(gh run view "$RUN_ID" -R "$repo" --json headBranch --jq .headBranch)
else
run=$(gh run list -R "$repo" --workflow "$workflow" --branch "$branch" -L 1 \
    --json databaseId,headSha,status,conclusion,createdAt \
    --jq '.[0] | [.databaseId, .headSha[0:7], .status, (.conclusion // ""), .createdAt] | map(tostring) | join("|")')
fi
if [ -z "$run" ]; then
    echo "No $workflow runs on $repo@$branch" >&2
    exit 1
fi
IFS="|" read -r run_id sha status conclusion created <<< "$run"
echo "Run $run_id on $branch@$sha: $status${conclusion:+/$conclusion} (started $created)"
if [ "$status" != "completed" ]; then
    echo "Job logs become available once the whole run completes; rerun then for R versions and check status."
fi
echo "https://github.com/$repo/actions/runs/$run_id"

gh run view "$run_id" -R "$repo" --json jobs \
    --jq '.jobs[] | "\(.databaseId)\t\(.name)\t\(.conclusion)"' |
while IFS=$'\t' read -r job name job_conclusion; do
    echo
    echo "== $name: ${job_conclusion:-in progress}"
    if [ "$status" = "completed" ] && { [ "$job_conclusion" = "success" ] || [ "$job_conclusion" = "failure" ]; }; then
        gh run view -R "$repo" --log --job="$job" 2>/dev/null |
            sed -E 's/^.*Z //' |
            grep -E '^\* using R |^\* running under|^Status:|\.\.\. .*(NOTE|WARNING|ERROR)$' |
            sort -u || true
    fi
done
