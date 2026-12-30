# Verification

Two independent nonauthor mathematical reviews passed the full signed target and signed competitor theorem. They reconstructed the orientation, positivity inequalities, exact target determinant calculations, equal-target congruences, distinct-target exceptional cases, all coprimality and parity restrictions, and CRT compatibility. No proof-assistant or external-peer-review status is claimed.

The companion exact Python checker tests all K=1,...,5 and every ordered target pair P≥Q in [-K,K]. It constructs the actual CRT integers, checks direct target determinants and strict positivity, and enumerates all candidate oriented offsets after the proven positivity short-interval reduction (not brute force over the enormous target matrices). Actual result:
- 35 equal-target fixtures; 125 distinct-target fixtures.
- 53,115 local congruences.
- 13,161 reduced oriented candidates.
- 287 exceptional triples.
- Exactly the prescribed split survives in every fixture.

Run: python3 checker.py

The analytic proof establishes all parameters independently of these diagnostics. The primary source https://arxiv.org/html/2612.46582v1 treats prime prescribed determinants and positive bounded competitors. Related https://arxiv.org/abs/2612.46658 concerns affine existence, not isolation. Earlier unrestricted existence: Hu 2005, https://www.wemath.cn/huwei/paper/Hu-0511.pdf ; Bloy 1996. Targeted recent and older searches found no exact matching signed bounded isolation theorem. Priority remains provisional.

