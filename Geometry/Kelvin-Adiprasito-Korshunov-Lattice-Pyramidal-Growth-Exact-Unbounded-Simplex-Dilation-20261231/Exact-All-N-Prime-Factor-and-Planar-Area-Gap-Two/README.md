# Exact lattice growth at normalized area gap two

For nested lattice polygons whose normalized area difference is at most two, either no dilation is needed, or there is a unique outside vertex beyond two consecutive unimodular cap edges. Let N be the normalized area of the local triangle between those edges, and let s be the smallest prime divisor of N+2. The exact minimum integral dilation is (N+2)(s−1)/s, attained in at most three attachments. The preceding even-N simplex proof is generalized to all positive N and arbitrary planar lower polygons; the same exact threshold holds for the specified simplex-join family in every dimension.

This strengthens the geometric lattice version of [Adiprasito–Korshunov, Pyramidal growth, arXiv:2612.48811v1](https://arxiv.org/abs/2612.48811) and the [previous even threshold](https://github.com/blakestone-x/math/commit/bdb66b56186d49bd7bb5f42f3aedc76581029784). It does not contradict their rational theorem.

- `paper.tex`: complete proof.
- `check_exact.js`: exact arithmetic supplementary diagnostic, run with `node check_exact.js`.
- `VERIFICATION.md`: scope and reproducibility.

No unrestricted higher-dimensional individual volume-gap-two classification is asserted here. Priority is provisional; no external referee acceptance or formal proof compilation is claimed.

[Paper PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md)
