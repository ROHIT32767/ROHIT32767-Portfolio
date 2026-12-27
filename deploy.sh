#!/bin/sh
# Push master, then publish the same files to the gh-pages branch.
set -e
cd "$(dirname "$0")"

if [ -n "$(git status --porcelain)" ]; then
  echo "Commit your changes first." >&2
  exit 1
fi

git push origin master
git fetch origin +gh-pages:refs/remotes/origin/gh-pages
commit=$(git commit-tree 'master^{tree}' -p origin/gh-pages -m "Deploy $(git rev-parse --short master)")
git push origin "$commit:refs/heads/gh-pages"
echo "Deployed. GitHub Pages usually updates within a few minutes."
