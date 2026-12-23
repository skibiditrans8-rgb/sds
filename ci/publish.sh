#!/usr/bin/env bash
# Pushes the logs and the finished jar to the branch "builds" (one commit, overwritten every time).
set -u
mkdir -p /tmp/out
cp -f status.txt build.log install.log server.log final.jar /tmp/out/ 2>/dev/null
cp -f screenshots/*.png /tmp/out/ 2>/dev/null
cd /tmp/out
git init -q -b builds
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add -A
git commit -qm "results of $GITHUB_SHA"
git push -qf "https://x-access-token:${GITHUB_TOKEN}@github.com/${GITHUB_REPOSITORY}.git" builds
