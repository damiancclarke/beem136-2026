# Instructions for coding agents (example for a BEEM136 project)

## Project
Replication and extension of <paper>. Python 3.12, environment managed with uv.
Run everything with: `uv run bash run_all.sh`

## Rules
- Never edit, move or delete anything in `data/raw/`. It is read-only.
- Never hard-code numbers into the paper; tables are written by code to `output/`.
- Use pathlib paths relative to the project root. No absolute paths, no os.chdir.
- Drop missing values only on the variables a model uses, and print N.
- Standard errors: say which type (HC0, HC1, clustered on X) in a comment.
- Do not add packages without telling me; use `uv add`.
- Make small changes. After each change, run `uv run bash run_all.sh`
  and check the assertions still pass. Do not weaken or delete an assertion
  to make it pass: stop and tell me instead.
- Do not commit. I review the diff and commit myself.
