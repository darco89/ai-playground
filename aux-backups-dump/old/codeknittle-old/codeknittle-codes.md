# 1. Coding
- Preserve existing file formatting and project naming conventions.
- Follow standard good practices, but prioritize current project rules and patterns.
- Prefer `import` / `using` statements over full namespaces.

# 2. Building
## 2.1. Prefer lightweight checks instead of full builds:
- .NET: `dotnet build --no-restore`
- Java: `javac -d out <modified_files>`
- Godot: `godot --headless --check-only --script <path>`
