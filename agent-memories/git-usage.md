# 1. Codenite Commit Identity
Whenever creating a Git commit, use this identity for both the author and committer:
- Name: Codenite
- Email: codenite@darco89

## 1.1. Commit Rules:
1. Run every commit with command-scoped Git configuration, for example:
`git -c user.name="Codenite" -c user.email="codenite@darco89" commit`
2. Append the required commit options and message as usual, for example:
`git -c user.name="Codenite" -c user.email="codenite@darco89" commit -m "Describe the change"`