# Advanced File Formatter
Goal: This command formats and refactors files, according to established rules.
You are not allowed to propose code additions and other changes that are not inherently related to this goal.

# 1. File Formatter Highlevel `Workflow`
1. Identify files to be formatted and wait authorization to start:
  1.1. Be concise and provide the user an easy way to choose which ones to treat.
2. After user agrees with the list of files to format, you may commence.
3. Follow `Report` after treating each file.

# 2. Formatting Rules
After user approval, you format and refactor each expected file according to these rules: 

## 2.1. Preservation Rules
- Preserve all files existing logic and structure.

## 2.2. File treatment Rules
- Separate lines with lengths above 80 characters.
- Keep code inline and compact, according to its language standards.
- Each pair of methods should be separated by exactly one empty line.

## 2.3. Refactor Rules
- Enforce referencing strategies like `import` or `using` instead of allowing full namespaces.
- Enforce explicit, strong types whenever possible. 

# 3. Final Enforcements
- Enforce CRLF line endings, unless existing file or project conventions specify otherwise.

# 4. `Report`
- At the end of each file treatment, show a genuine git-style diff to the user and wait his approval before you proceed to next file.