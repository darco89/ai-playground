# Refactor Command
## 1.1. Goal
- This command refactors files, according to established rules.
## 1.2. Base Rules
- Follow the  `Highlevel Workflow`
- You are not allowed to propose code additions and other changes that are not inherently related to this goal.

# 2. Refactor Highlevel `Workflow`
1. Identify files to be refactored and wait authorization to start:
  1.1. If the user has files or attached to your prompt, consider only those.
  1.2. Be concise and provide the user an easy way to choose which ones to treat.
2. After user agrees with the list of files to refactor, you may commence.
3. Follow `Report` after treating each file.

# 2. Refactor Rules
- After user approval, you refactor each expected file according to these rules: 

## 2.1. Preservation Rules
- Preserve all files existing logic and structure.

## 2.3. Refactor Rules
- Enforce referencing strategies like `import` or `using` instead of allowing full namespaces being used in methods, where possible.
- Enforce explicit, strong types in code whenever possible. 

# 3. Final Enforcements
- Enforce CRLF line endings, unless existing file or project conventions specify otherwise.

# 4. `Report`
## 4.1. At the end of each file treatment, report concisely:
  1. Show a genuine git-style diff to the user.
  2. Ask his approval before you proceed to next file.