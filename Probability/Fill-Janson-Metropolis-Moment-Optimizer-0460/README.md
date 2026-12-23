# Exact optimizer transitions for symmetric discrete-unimodal Metropolis moments

**Status:** complete answers to Fill–Janson Conjectures E.3, E.4 and E.9, including the omitted compact-interval analysis in their Theorem E.1. Claim-first independent mathematical audit and independent directed-rounding numerical replay passed. Not external peer review or Lean formalization.

For every real exponent r>0, let s(r) be the supremum of E|X₁−X₀|^r / E|X₀|^r in the stationary one-dimensional integer-valued random-walk Metropolis model, over nondegenerate symmetric discrete-unimodal target distributions with finite r-th moment and symmetric proposal steps supported on odd integers. This paper proves that s(r) is exactly the maximum of g(k;r)=(2k−1)^r/(1^r+…+k^r) over positive integers k≤ceil(r).

Adjacent boundary functions have a unique crossing exponent r_k. The roots strictly increase, r_1=1, r_k>k for k≥2, and r_k~k ln 3. Between adjacent roots the maximizing index is unique; exactly two adjacent indices tie at a crossing. The special polynomial in their Eq. E.16 also has nonnegative coefficients for every positive integer r.

The proof combines a single-sign-change Mellin integral, strict unimodality, uniform analytic estimates and a finite rigorous outward-rounded interval certificate, not a numerical grid comparison.

- [PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Primary certificate](check.py)
- [Primary replay output](replay.txt)
- [Every accepted rational interval and its enclosures](accepted_intervals.jsonl)
- [Independent Decimal replay](independent_decimal.py)
- [Independent replay output](independent_decimal_replay.txt)
- [Prior-art scope](PRIOR-ART.md)
- [Independent internal audit](AUDIT.md)

Run `python check.py` with Python 3 and mpmath 1.3.0. All 1,034 accepted closed rational intervals cover [1.05,1000] exactly, the 998 integer comparisons and nine additional near-one integer comparisons pass, and large-/small-exponent analytic arguments cover the complementary ranges. An independent Decimal implementation gives the same counts/depths.

