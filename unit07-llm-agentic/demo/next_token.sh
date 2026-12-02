#!/usr/bin/env bash
# Next-token probabilities from a local model (Ollama >= 0.12 for logprobs).
# Usage: bash next_token.sh "Raising the minimum wage will" [model]
PROMPT=${1:-"Raising the minimum wage will"}
MODEL=${2:-qwen3.5:4b}
curl -s http://localhost:11434/api/generate -d "{
  \"model\": \"$MODEL\", \"prompt\": \"$PROMPT\", \"raw\": true, \"stream\": false,
  \"think\": false, \"options\": {\"num_predict\": 1, \"temperature\": 0},
  \"logprobs\": true, \"top_logprobs\": 6}" |
python3 -c '
import json, math, sys
r = json.load(sys.stdin)
top = r["logprobs"][0]["top_logprobs"]
p = [math.exp(t["logprob"]) for t in top]
print("raw probabilities:", [(t["token"], round(q, 3)) for t, q in zip(top, p)])
for T in (0.5, 1.0, 1.5):          # temperature, renormalised over the top 6
    w = [q ** (1 / T) for q in p]; s = sum(w)
    print(f"T={T}:", [(t["token"], round(v / s, 2)) for t, v in zip(top, w)])
'
