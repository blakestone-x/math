# Verification

The proof is elementary analytic except for two exact finite three-variable inequalities (the compact residual inequalities lemma). The standalone verifier evaluates conservative lower bounds by arbitrary-size integer rational arithmetic, never uses a floating point number for acceptance, and encloses [1,7]² × [−11/16,0]. It accepts only if a bound is at least 601/100 or the cell is impossible, otherwise it bisects the longest axis. Unresolved branches fail closed.

Run `node verify.js`. Expected output:
```
{"mode":"cut","nodes":2511,"positive":494,"triangle":762,"impossible":0,"depth":20}
{"mode":"small","nodes":215,"positive":47,"triangle":61,"impossible":0,"depth":11}
```
Both satisfy complete tree identity nodes=2(leaves)−1. The two jobs are distinct parameter cases; repeated replays are not additional proof nodes.

Primary source/version: arXiv:2612.30920v1, dated 18 Dec 2026, Conjecture 2.6 and Lemmas 3.1–3.2/3.7. Exact prior source: Evidence Press v0.1.0-candidate Nov15 2026 DOI10.5281/zenodo.24242263, original TeX [Section 8](https://raw.githubusercontent.com/ipitchford/direct-sum-positive-bases/v0.1.0-candidate/manuscript.tex), Theorem 3.1 and Corollary 8.3 encompass direct-sum and one-shared convex-hull cases; no full-size result there. Mingchang Liu, Hexagon 2612.04835v1, Theorem 1.3 covers n=5 via the more general d+3 sphere covering; Theorems 1.4–1.5 provide stability/conditional large-dimension results. n=4 covered by earlier n+2 theorem. Additional unconditional positive-basis family n≥6 only, with priority qualification.

Author exact V8 replay passed both cases. Two independent nonauthor reviews reconstructed the full Gale case classification, generalized crossing-group equality, all-angle paired proof, strict outer cuts, and boundary cases, and both independently replayed the exact raw checker with identical counts. Root and other reviewers also verified the all-angle component. These are repeated replays, not additional proof nodes. No proof-assistant verification or external peer review is claimed.


## Additional independent verification
Four nonauthor mathematical reviews passed the full theorem, with the direct prior correction for n=5 and exact scope of Liu's conditional theorem. A separately implemented reduced-rational checker with cyclic-axis bisection (`independent-checker.js`) passed both scalar inequalities. Root executed both checkers locally: author cut 2511/494/762/depth20 and small 215/47/61/depth11; independent cut 2083 nodes/353 positive/689 triangle/depth20, small 135 nodes/32 positive/36 triangle/depth11. Zero impossible leaves. Counts from separate checker trees are not added. Root compiled final LaTeX twice without unresolved citations or overflow and visually inspected all nine PDF pages. PDF SHA256 `5bbc963d0323a8b1bffeac6fec11530c3533cbe5cf1a677440ad4f5f8f7c9219`.
