#!/bin/sh
set -eu
git init -b main
git config user.name "Rohan7101"
git config user.email "rohangaikar3@gmail.com"
printf '# Git practical\n' > README.md
git add README.md
git commit -m "docs: add project README"
printf '\nThis repository demonstrates basic Git workflows.\n' >> README.md
git add README.md
git commit -m "docs: describe Git workflow"
printf '\nRun ./run_workflow.sh to create the sample history.\n' >> README.md
git add README.md
git commit -m "docs: add usage instruction"
git switch -c feature/login
cat > login.py <<'PYCODE'
def login(username: str, password: str) -> bool:
    """Validate that both login fields are present."""
    return bool(username.strip() and password)
PYCODE
git add login.py
git commit -m "feat: add login validation helper"
git switch main
git merge --no-ff feature/login -m "merge: integrate login feature"
git tag -a v1.0-beta -m "First beta release"
printf '\nHistory and tag:\n'
git log --oneline --graph --decorate --all
git tag -l
