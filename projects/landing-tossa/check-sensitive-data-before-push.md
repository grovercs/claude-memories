---
name: check-sensitive-data-before-push
description: Always verify .env and sensitive files are excluded before git push
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 744f8bd2-3b43-41d8-91e5-0399956f176f
---

Always run `git status` and review files to be committed before pushing. Verify that `.env`, `.env.production`, and any credential files are NOT in the staged changes. If they are, abort and check `.gitignore`.

**Why:** User explicitly requested this to prevent accidental exposure of tokens, API keys, or credentials in git history. Once pushed to GitHub, secrets are compromised forever even if deleted later.

**How to apply:** Before every `git push`, check:
1. `git status` — ensure `.env` is not listed under "Changes to be committed"
2. `git diff --cached --name-only` — review every staged file
3. If `.env` appears, run `git reset HEAD .env` and add to `.gitignore` if missing
4. For new credential files, add them to `.gitignore` immediately

[[user-role]]
