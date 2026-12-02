"""Show how text is split into tokens (OpenAI's o200k_base tokenizer).
Run: uv run --with tiktoken python tokens.py"""
import tiktoken

enc = tiktoken.get_encoding("o200k_base")
for s in [
    "Research Methods at the University of Exeter",
    "Reaserch Methdos at the Univeristy of Exeter",
    "The coefficient is 0.684858 with 197 observations",
    "reg wage educ exper, robust",
    "Métodos de investigación en la Universidad de Chile",
    "strawberry",
]:
    ids = enc.encode(s)
    print(f"{len(ids):3d} tokens: " + " | ".join(enc.decode([i]) for i in ids))
