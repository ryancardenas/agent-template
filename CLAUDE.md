# Prompt Logging Instructions

Log every prompt you receive using the following convention:

- **Filename format**: `######-name.md`
  - `######` = six-digit leading zero index starting from 000000 and incrementing for each prompt
  - `name` = short summary of the prompt (16 characters or less, preferably less)
  - File type: markdown (.md)

- **Storage location**: `./agents/prompts/`

- **File structure**: Each log file must contain two sections:
  1. **# Prompt** - The exact prompt text received
  2. **# Summary** - Brief summary of the work performed and any changes made

Example filenames: `000000-initial-task.md`, `000001-fix-bug.md`, `000002-add-feature.md`
