# Exact K11 counterexample to the half-ball chromatic conjecture

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md) · [Exact Python checker](verify_k11.py) · [Replay output](verification.txt) · [Actual Lean finite witness](Lean/K11Balls/README.md)

Explicit five colors cover K11 by fifty closed metric balls of radius1/2, with all same-color center distances at least49/48, so no same-color touching. Five oriented trees, each omitting its own centered vertex, cover all 45 non-center-center edges; centered balls cover remaining ten edges. Universal host forest count rules out four colors, and excludes any counterexample for 2≤n≤10 (combined with exact upper construction). Thus exact χ_half(K11)=5 and smallest counterexample. This directly contradicts the 2025 source v2 §3.3 conjecture. No claim all n exact, planar upper, or Euclidean geometry.

Four pages checked. SHA-256 source 5f9c83da2594e1584f5f16e15cc288ab47c7159f773af76a7d1a19e552601661; PDF4944092bfb753c351bb5cf79053ccd7a1b801204c1a97827a0ad4902e430be67; checker04bd72dd266a01b1618320abfdf30486b1f6b8c13ca9a6782dabdde19a989c80.
