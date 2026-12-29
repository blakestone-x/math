# Rank-capped maximal antichains of small Lubell weight

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Let M(n,h) be the minimum LYM (Lubell) weight of an antichain maximal in the **entire** Boolean lattice on n elements, where every member has size at most h.

Two results:
- **Exact exponential order at sparse growing rank caps:** along every sequence h→∞ with h=o(n), M(n,h)=2^(−h+o(h)). This also determines the exponential rate as a fixed cap subsequently grows, without claiming exact minima at each fixed cap.
- **Improved below-middle upper bound:** limsup M(n, floor(n/2))^(1/n) ≤ 2^(−31357/100000) < 0.80465. This improves Horn–Paprzycki–Walsh's reported 0.8959 upper base; their 0.7593 lower base still leaves a gap. It does not settle the exact half-rank exponent.

The proof uses truncated monotone boundaries, random binary subspace targets and a mixture of one and two independent affine constraints per ground element. It extends Chengyi Fang's December 26–27 single-vector construction and explicitly credits his prior resolution of the unrestricted Questions 1 and 2. A recent reported rank-three result is likewise credited; it is not asserted open here.

Independent exact replay:
- [Subspace checker](verify_subspace.py)
- [Mixed-system checker](verify_mixed.py)
- [Integer exponent certificate](verify_exponents.py)
- [Actual output](exact-output.txt)

Three independent mathematical checks of the subspace result and two independent checks of the mixed result passed. No external review, Lean theorem, exact half-rank rate, or historical priority claim.
