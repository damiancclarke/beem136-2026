# Live demo prompt (unit07, Part 4)

Start the agent in a fresh copy of the folder:

    # from the root of this repository:
    cp -r tutorial-mpu /tmp/mpu-demo && cd /tmp/mpu-demo
    git init && git add . && git commit -m "Authors' files"
    claude        # or codex, gemini, opencode, ...

Prompt (version 1, deliberately vague -- show what it does):

> Translate tab4.m into Python.

Prompt (version 2, what we should have written):

> Read README.md and tab4.m first, and tell me your plan before editing.
> Write `code/tab4.py` that reproduces the 10-year yield, specification 2
> column of Table 4 (intercept, mps, mpu; HC0 standard errors) and the
> "exclude 9 August 2011" extension. Do not modify anything in `data/`
> or `results/`. Use pathlib paths relative to the script. Finish by
> asserting that N, the MPU coefficient and its HC0 standard error match
> `results/reference_results.csv` to 6 decimal places, and run it.
> Use uv to manage the environment.

Things to point out while it runs:
- which files it reads, and which shell commands it asks permission for
- whether it opens aux_files/olsrob_nodisp.m to find out *which* robust s.e.
- whether it uses df.dropna() on everything (N falls to 155; see unit07b)
- `git diff` / `git status` at the end; then re-run the script ourselves
