# Assignment 4: Git Workflow Practical

**Student:** Syed Farhan Ali (Roll No. 48)  
**Git Identity:** 'Farhan48'

## Overview
This folder contains `run_workflow.sh`, which sets up a sample Git repository on the `main` branch, makes three documentation commits, creates a `feature/login` branch with `login.py`, merges it back into `main` using `--no-ff`, and creates an annotated tag `v1.0-beta`.

## Commands
Run the script in a temporary or clean directory:

```sh
./run_workflow.sh
git log --oneline --graph --decorate --all
git show --no-patch --format=fuller v1.0-beta
git tag -l
```

## Files
- `run_workflow.sh` — automated Git workflow script configured for `Rohan7101`
- `Assignment_4_Git.pdf` — lab report with workflow steps and terminal output
