# Fathom proof batch 60: odd-prime Franel roots that survive a repeated reduction

The [analytic proof](../Franel-prime-power-rows/franel-defect-roots.md) resolves the 5-adic collision in the **corrected signed tower defect**: at every level q≥2 the residue −1 contains two distinct simple roots rather than one double root. It also proves the distance-to-roots valuation law for nonzero leading harmonic digit, with the separate three-root case p=5,q=1.

For the ordinary shifted Franel sums in the indicated quadratic-character cancelling branches, the exact analytic root r=0 is simple even if its first reduction has vanishing derivative. The proof gives the local exact valuation near it. Its transcendence step uses [Mahler's theorem on the p-adic exponential](https://carmamaths.org/resources/mahler/docs/014.pdf).

The [independent bounded Python diagnostic](../Franel-prime-power-rows/verify_defect_roots.py) passed 1,096 exact checks, including six finite levels where the extra 5-adic root is 9 mod 25. That residue is not asserted at every level. No claim is made about every irregular derivative class, individual Franel sums outside the stated branches, or Lean verification.
