#!/bin/bash

export OLD_ACCOUNT=873135413040
export NEW_ACCOUNT=767397937300
export OLD_ORG=zenpharma
export NEW_ORG=zenpharma-rfchacon52vi

# Replace AWS account ID in all Helm values files (ECR image URLs)
find envs/ -name "values-*.yaml" | xargs sed -i '' \
  "s/${OLD_ACCOUNT}/${NEW_ACCOUNT}/g"

# Replace GitHub org in all ArgoCD Application files (gitops repo URL)
find argocd/apps/ -name "*.yaml" | xargs sed -i '' \
  "s|https://github.com/${OLD_ORG}/gitops.git|https://github.com/${NEW_ORG}/gitops.git|g"

# Verify
echo "--- ECR URLs (should show your account ID) ---"
grep -r "repository:" envs/dev/ | head -3

echo "--- ArgoCD repoURLs (should show your GitHub username) ---"
grep -r "repoURL" argocd/apps/dev/ | head -3

# Commit and push
git add .
git commit -m "chore: update AWS account ID and GitHub org to my values"
git push origin main
