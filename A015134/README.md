# A015134: the lower bound and all equality cases

[Main proof](proof.md) · [Named formulas and lift-dependence appendix](bartell-formulas.md) · [Independent replay](replay.txt)

- The main note proves Elliot Nutt's all-index A015134 conjecture and classifies equality.
- The separate appendix proves Stephen Bartell's 18 specialized formulas in the same entry and gives unconditional replacements for its two general formulas. The latter two as written are together equivalent to the absence of a Wall–Sun–Sun prime among odd primes other than 5; this project neither assumes nor resolves that claim. The appendix also reproves the separate formula \(a(2^e)=2^e\).
- Prior local-cycle and period literature is cited in the main proof. The primary OEIS snapshot consulted was [A015134 revision 110](https://oeis.org/A015134/internal), June 14, 2026, when checked December 10, 2026. A prior independent [Left to Solve status activity](https://lefttosolve.com/a/jiyongparkphysics) shows the entry was handed back for a missing lemma, not accepted; we found no earlier proof of the all-index claim in the inspected sources. This is not an exhaustive historical novelty assertion.
- Two additional discovery candidates still have explicit unresolved statements on their authoritative entries: Pfoertner and Sigg's [A356211](https://oeis.org/A356211), saying the 15 listed odd exceptions to product representability are exhaustive, and [A394435](https://oeis.org/A394435), an infinitude conjecture for primes with prime-factor sums on their neighbors forming a Pythagorean pair. No theorem about either entry is claimed here.

To reproduce, from this directory run:

    sha256sum -c SHA256SUMS
    python3 -B verify.py | diff -u replay.txt -

The standard-library Python checker follows 4,636,840 literal ordered-pair states for all moduli \(1\) through \(240\), compares complete cycle length histograms against the formula, and matches all 72 terms displayed in the source snapshot. It checks the spectral bound and equality through modulus 4,000, the eight odd-prime lift witnesses, 229 tests of the specialized formulas through exponent 12, and the correction term against the A053032 definition for 301 primes. The proofs themselves are classical, not Lean-checked; the computations are independent tests, not an all-index inference.
