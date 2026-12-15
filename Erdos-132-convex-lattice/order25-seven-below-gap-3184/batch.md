# Erdős #132: no below-gap retained seven-path failure at order 25

[Proof](theorem.md) · [All-switch verifier](verify-four.py) · [Missing-switch verifier](verify-three.py) · [Immutable sources](sources.tsv) · [Manifest](3184.sha256)

For a 25-point counterexample with one retained seven-vertex diameter path, the minimum must strictly exceed the diameter gap and every selected displacement equals that minimum. The below-gap case reduces to two original rank configurations, excluded by exact twelve-label interval verification. This does not close the common-minimum branch or unrestricted order 25.

Replay with Python 3 and assertions enabled: `python3 -IB verify-four.py | diff -u replay-four.txt -` and `python3 -IB verify-three.py | diff -u replay-three.txt -`.
