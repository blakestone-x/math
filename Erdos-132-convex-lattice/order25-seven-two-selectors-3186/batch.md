# Erdős #132: the two-selector retained seven-path at 25 points

[Proof](theorem.md) · [Four-switch verifier](verify-four.py) · [Ordinary-closure verifier](verify-ordinary.py) · [Pinned inputs](sources.tsv) · [Manifest](3186.sha256)

At order 25 the connected retained seven-path has two rare distances if exactly two internal pivots are selected, with or without cuts or omitted leaves. This joins 3132 to cover at most two selectors. It does not cover three or more selectors or all 25-point sets.

Run `python3 -IB verify-four.py | diff -u replay-four.txt -` and `python3 -IB verify-ordinary.py | diff -u replay-ordinary.txt -` with assertions enabled.
