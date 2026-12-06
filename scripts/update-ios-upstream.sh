#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
[[ $(git branch --show-current) == main && -z $(git status --porcelain) ]]
upstream=https://github.com/webosbrew/dev-manager-desktop.git
tag=$(gh api repos/webosbrew/dev-manager-desktop/releases/latest --jq .tag_name)
git fetch "$upstream" "refs/tags/$tag"
revision=$(git rev-parse 'FETCH_HEAD^{commit}')
old=$(cat ios-upstream.txt)
if git merge-base --is-ancestor "$revision" "$old"; then echo "Already included: $tag"; exit 0; fi
git merge-base --is-ancestor "$old" "$revision"
version=$(git show "$revision:package.json" | node -p "JSON.parse(require('fs').readFileSync(0)).version")
current=$(node -p "require('./package.json').version")
node -e 'const [a,b]=process.argv.slice(1).map(s=>s.split(".").map(Number));if(a.length!==3||b.length!==3||[...a,...b].some(x=>!Number.isInteger(x))) process.exit(1);const i=a.findIndex((x,i)=>x!==b[i]);if(i>=0&&a[i]<b[i])process.exit(1)' "$version" "$current"
git merge --no-ff --no-commit "$revision"
echo "$revision" >ios-upstream.txt
git add ios-upstream.txt
git commit -m "Import webOS Dev Manager $tag for iOS"
git push origin main
gh workflow run build-ios.yml --ref main
