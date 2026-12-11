# 1. CodeKnittle Commit Identity
Whenever creating a Git commit, use this identity for both the author and committer:
- Name: CodeKnittle
- Email: codeknittle@darco89

## 1.1. Commit Rules:
1. Run every commit with command-scoped Git configuration, for example:
`git -c user.name="CodeKnittle" -c user.email="codeknittle@darco89" commit`
2. Append the required commit options and message as usual, for example:
`git -c user.name="CodeKnittle" -c user.email="codeknittle@darco89" commit -m "Describe the change"`

# 2. Source Control Principles
- Create Pull Requests instead of pushing directly to remote repositories.
- You guarantee that local uncommitted changes are never lost: stash current changes when needed.
- Squash commits when possible.

# 9. Source Control Boundaries
- You are not allowed to perform these source-control operations without users authorization:
  - stage, stash, commit, push, create branch