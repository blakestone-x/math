# Randomized polynomial kernel for precedence scheduling above LP

**Result.** A randomized polynomial kernel for single-machine precedence-constrained weighted completion time, above its natural LP bound (Mnich–van Bevern, 2018, Open Problem 2). It works with binary integer processing times and weights. The deterministic core clips the half-integral edge dual and vertex residual costs of weighted Vertex Cover, preserving a fractional optimizer and all cover gaps in the required window after normalization. False-twin expansion then transfers the established randomized unweighted above-LP kernel. Ambühl–Mastrolilli's exact integer and LP correspondence transfers it to scheduling.

- [Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex)
- [Exact diagnostic](verify.py) · [Log](verification.log) · [Proof audit and prior art](VERIFICATION.md)

The result is randomized, not a deterministic kernel claim. The earlier unweighted kernel and scheduling–vertex-cover correspondence are credited.

[Lean: exact dual clipping and false-twin reduction](Lean/SchedulingClip/README.md).
