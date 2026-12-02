# Unit 7: LLMs and agentic coding

- `demo/prompt.md`: the live demo. Set up a throwaway copy of `tutorial-mpu/`
  in `/tmp`, then compare a vague prompt with a good one for porting `tab4.m`
  to Python. Check the agent's work with `git status`, `git diff`, and by
  running the script yourself.
- `demo/AGENTS.md`: an example instruction file for a coding agent. Adapt it
  for your own empirical project.
- `demo/skills/replication-readme/SKILL.md`: an example skill that checks a
  replication README against the AEA Data Editor template.
- `demo/tokens.py`: how text is split into tokens.
  Run: `uv run --with tiktoken python demo/tokens.py`
- `demo/next_token.sh`: next-token probabilities, and the effect of
  temperature, from a model running locally with Ollama (>= 0.12).
  Run: `bash demo/next_token.sh "Raising the minimum wage will"`

Warning: Never run an agent in a folder you cannot afford to lose. 
Start from a clean git commit, and do not let it push.
