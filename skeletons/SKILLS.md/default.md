---
name: \${cursor}skill-name
description: What this skill does and specific trigger conditions. Use when the user asks to [action/keywords], and do not use when [exclusion conditions].
license: MIT
metadata:
  author: \${author}
  version: "1.0"
---

# Skill Title

Brief overview of the goal and when this workflow applies.

## Prerequisites & Inputs

- Required file, context, or tool access (e.g., staged git diff, target directory)
- Reference files to read first: `references/GUIDE.md`

## Workflow

1. **Inspect context:** Identify the target files or inputs before making changes.
1. **Execute core task:** Follow the specific rules or run `scripts/helper.sh`.
1. **Verify output:** Validate the result against the constraints below.

## Guidelines & Constraints

- **Do:** Keep outputs concise, deterministic, and aligned with project conventions.
- **Do not:** Modify unrelated files or skip validation checks.

## Examples

### Input

> Example user prompt that triggers this skill.

### Expected Output

```text
Example of the exact output format or action taken.
```

## Done When

- [ ] Primary objective is complete
- [ ] All constraints and formatting rules pass
