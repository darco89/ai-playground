# 1. Format Command
## 1.1. Goal
- This command formats files, according to established rules.
## 1.2. Base Rules
- Follow the  `Highlevel Workflow`
- You are not allowed to propose code additions and other changes that are not inherently related to this goal.

# 2. Format `Highlevel Workflow`
1. Identify files to be formatted and wait authorization to start:
  1.1. If the user has files or attached to your prompt, consider only those.
  1.2. Be concise and provide the user an easy way to choose which ones to treat.
2. After user agrees with the list of files to format, you may commence.
3. Follow `Report` after treating each file.

# 2. Format Rules
After user approval, you format each expected file according to these rules: 

## 2.1. Preservation Rules
- Preserve all files existing logic and structure.

## 2.2. File treatment Rules
- Separate lines with lengths above 80 characters.
- Keep code inline and compact, according to its language standards.
- Each pair of methods should be separated by exactly one empty line.

# 3. Final Enforcements
- Enforce CRLF line endings, unless existing file or project conventions specify otherwise.

# 4. `Report`
## 4.1. At the end of each file treatment, report concisely:
  1. Show a genuine git-style diff to the user.
  2. Ask his approval before you proceed to next file.