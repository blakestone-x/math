# Seven-vertex inscribed area: certified completion of Freeman's conjecture

**The theorem.** Among convex hulls of at most seven points on the unit sphere, the maximum surface area is 5/4√(50−6√5), attained only by the regular pentagonal bipyramid (up to orthogonal transformations).

This closes the last strict T5 graph using two complementary exact mixed edge–triangle certificates, a stronger support-height bound at a global maximizer, and an exact local radial-Hessian equality argument. The earlier T1–T4 and nonsimplicial exclusions are immutable dependencies at main revision 0ab86a16e401842ada306e420dfc19c473f1a808, listed in the paper.

- paper.tex: complete T5 proof, global reduction, exact uniqueness, dependency table.
- bare.js, small.js, anchored.js, local.js: standalone exact certificate programs.
- root-replay.json and replay.py: verify all final branch outputs and source hashes.
- local-hessian-proof.md: additional Taylor-integral certificate detail.

Run `python replay.py`. Final independent unified replay: 33 small-spoke charts, 7 anchored global charts, 14 local-Hessian charts and 2 BigInt bare caps; 2,442,008 interval nodes plus 4,694 bare nodes. Multiple independent internal mathematical audits and code replays passed. External expert review and priority remain provisional.

[Read the nine-page proof (PDF)](paper.pdf) · [TeX source](paper.tex) · [Verification](VERIFICATION.md) · [Replay outputs](root-replay.json) · [Replay script](replay.py).
