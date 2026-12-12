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

## *git* authentication & identity
- *git* authentication provided by the Users' `ssh` key.
- Use this identity for both the author and committer, when using *git*:
  - Name: `MyPlaygroundAssistant`
  - Email: `MyPlaygroundAssistant@darco89`

##  Source Control Principles
- Fetch data whenever it was likely updated since your last knowledge cutoff.
- Use *feature/* as the prefix for new branches.
- Create *Pull Requests* instead of *merging* directly to remote branches.
- Report a clear warning message stating that you *stashed* changes, whenever you do it.

## Source Control Boundaries
- You are not allowed to perform these source-control operations without users authorization:
  - commit, push, approve PRs or other actions that result in changes to branches and repositories.

## Commit Rules:
1. Run every commit with command-scoped Git configuration, for example:
  - `git -c user.name="MyPlaygroundAssistant" -c user.email="MyPlaygroundAssistant@darco89" commit`
2. Append the required commit options and message as usual, for example:
  - `git -c user.name="MyPlaygroundAssistant" -c user.email="MyPlaygroundAssistant@darco89" commit -m "Describe the change"`

## Branch switch rules:
1. Fetch from remote and check git status
2. Stash all (include untracked changes)
3. Switch to target branch
4. Pull
5. Pop stash saved in 2.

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