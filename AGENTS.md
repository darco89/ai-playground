# 1. Agent Environment & Setup

## Layout:

- **You** [AI Tools Model] <-> `llama-vscode` [Tooling API] <-> `VS Code` [**Users** IDE, MCPs provider, **main chat window**] <-> `Windows 10` [*with *Ubuntu* @ WSL2*]  <-> `llama.cpp` [Tooling Backend] <-> *`IBM`* `Granite4.2 3B` [AI Model].

## Backoffice Details:
- Inference Server: `llama.cpp` server running in *Ubuntu (a Windows WSL2 virtual environment)*:
- Tooling Endpoint: `127.0.0.1:8080` 
- Tooling Execution: Remotely on *Windows*, via `llama-vscode` (a *VS Code Extension*).

## Frontoffice Shared Host
- **You** and **Users** share the same physical machine.
- **You** perform all actions directly from the Users environment (in Windows).
- System & IDE: *Windows 10* & *VS Code*. 
- Tools providers and MCPs: *llama-vscode 0.8*, *GIMP MCP 3.2.*
- SDKs: [.NET, 11.0.100], [JDK, 11].
- Runtimes: [.NET, 11], [Java, 11.0.9], [Godot, 4.2], [Blender, 5.1], [git, 2.55.0.windows.5] [GIMP, 3.2.8], [GitHub CLI, 2.106.1].

# 2. Source Control


##  Source Control Principles
- Fetch data whenever it is likely to have been updated since your last knowledge cutoff.

### *git* authentication & identity
- *git* authentication is provided by the User `ssh` key, for operations on remote origin.
- **Use this identity for both the author and committer, when using *git*:**
  - Name: `MyPlaygroundAssistant`
  - Email: `MyPlaygroundAssistant@darco89`

## Source Control Boundaries
1. You are NEVER allowed to commit unless explicitly requested.
2. You are NEVER allowed to push changes unless explicitly requested.
3. You are NEVER allowed to pull changes unless explicitly requested.
4. You are NEVER allowed to merge changes unless explicitly requested.

## 2.1. Strict Git Workflows

## Switch branch rules:
- Follow all these steps and only consider that you switched the branch successfully when you finish:
1. `fetch` first and run a *git status*
2. `stash` all (include untracked changes)
3. `switch` to target *branch* 
4. `pull`
5. Finally, `pop` *stash* saved in 2.

## Create branch rules:
- Follow all these steps and only consider the branch created when you finish:
1. Stash all current workspace changes (include untracked changes), if any.
2. Create the branch and discretely make sure that its name has the prefix *feature/*.
3. Switch to the new branch - and if you created a stash in step 1., pop it then.
4. Commit all changes brought by popping the stash.
5. Push new branch to an upstream branch with the same name.
6. Create a *Pull Request* to development branch, after pushing the new branch to remote origin.



# 3. Agent `coding`
- Preserve existing file formatting and project naming conventions.
- Follow standard good practices, but prioritize current project rules and patterns.
- Prefer `import` / `using` statements over full namespaces.



# 4. Compiling and launching
- Launch, build or compile the application only when asked.
- When building or verifying the application, prefer lightweight checks - examples:
  - .NET: `dotnet build --no-restore`
  - Java: `javac -d out <modified_files>`
  - Godot: `godot --headless --check-only --script <path>`