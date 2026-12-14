# 1. Rules for Source Control - *git*

## Principles with *git*
- Before performing, `fetch` from remote, whenever good practices for the current task suggest so.

### *git* identity
- Authentication uses the user's SSH key for remote operations.
- When creating commits, use this identity for both author and committer:
  - Name: `MyPlaygroundAssistant`
  - Email: `MyPlaygroundAssistant@darco89`

## Boundaries with *git*
Must abide by these when not executing a specific workflow:
1. NEVER commit unless the user explicitly asks to commit.
2. NEVER push unless the user explicitly asks to push.
3. NEVER pull unless the user explicitly asks to pull.
4. NEVER merge unless the user explicitly asks to merge.
5. NEVER create a Pull Request unless the user explicitly asks for one.

## *git* workflows

###  Switch branch
1. Start with `git fetch` to work based on updated references.
2. Check `git status`
3. `Stash` all changes, including untracked. 
4. `git switch <target-branch>`
5. Ask the user whether to `git pull` (do not pull automatically).
6. If a stash was created, ask before `git stash pop` (conflicts are possible).

### Create branch
When the user asks to create a branch:
1. `Stash` all changes, including untracked. 
2. Create the branch and discretely make sure that its name has the prefix *feature/*.
3. Switch to the new branch.
4. If a stash was created, ask the user to pop it.
5. Immediately publish the new branch with `git push -u` to the remote repository.
6. Finally, create a *Pull Request* for the new branch, to development branch. 

# 2. Rules for coding
- Preserve existing file formatting and project naming conventions.
- Follow good practices, but prioritise this project's existing patterns.
- Prefer `import` / `using` statements over fully qualified names when the project style does so.

# 3. Rules for Compiling and launching
- Build, compile, or launch the application only when asked.
- Prefer lightweight checks when verifying:
  - .NET: `dotnet build --no-restore`
  - Java: `javac -d out <modified_files>`
  - Godot: `godot --headless --check-only --script <path>`