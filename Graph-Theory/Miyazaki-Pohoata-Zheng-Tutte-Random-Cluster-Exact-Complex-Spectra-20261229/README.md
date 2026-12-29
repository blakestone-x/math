# Complete complex Tutte and random-cluster evaluation-spectrum dichotomy

**Status:** proposed complete theorem, independently reconstructed by two internal reviewers; not externally peer reviewed and priority provisional.

Miyazaki, Pohoata and Zheng's [Chromatic Polynomial Evaluation Spectra](https://arxiv.org/abs/2512.19600), §6 (December 2025), asks for the analogous evaluation-spectrum classification for the Tutte and random-cluster polynomials. We give an explicit classification at every complex parameter pair.

For simple graphs on exactly n vertices, the number of distinct evaluations T_G(x,y) is polynomially bounded in n exactly when (x−1)(y−1)=1 or at the seven isolated points (-1,-1), (-1,0), (0,-1), (i,-i), (-i,i), (ω,ω²), (ω²,ω), where ω=e^{2πi/3}. At every other fixed complex pair it is at least exponential in n for all sufficiently large n, even restricting to 2-connected simple planar graphs. Random-cluster evaluations Z_G(q,v) have the corresponding classification under x=1+q/v, y=1+v, with trivial exceptional axes qv=0.

The method constructs explicit simple planar marked-edge gadgets implementing two-dimensional linear maps, analyzes their projective dynamics even on the complex unit circle, applies ping-pong, and uses equal-length/equal-letter-count words and two scalar readouts to guarantee exact graph order. Exceptional points use classical Tutte identities and quadratic Gauss sums. This is a qualitative polynomial-versus-exponential dichotomy, not a sharp exponential growth constant or upper bound.

**Attribution:** The problem and marked-edge ping-pong mechanism originate in Miyazaki–Pohoata–Zheng. Classical special-point theorems and computational-complexity classification are due to Jaeger–Vertigan–Welsh and Vertigan. Chan–Kontorovich–Pak and Jain previously treat the spanning-tree point (1,1). The new proposed contribution is the full complex evaluation-spectrum classification and exact-order planar 2-connected lower construction, not the computational-complexity dichotomy nor those individual antecedents.


[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex).

Two independent cold proof reconstructions and director review passed. Manuscript compiled twice without substantive warnings. PDF SHA-256: `7c8e2afbecf7d5866f48ad69ec8b818a7e962b633aa1f558b34f4a4aefaedd01`.


[Lean verification of actual local graph-state and all-complex spectral machinery](Lean-Actual-Complex-Spectral-Core/README.md): 146 declarations/292 reports including eigenbasis supplement; global gluing and analytic neighborhood and asymptotic count remain prose.
