# Verification and reproduction

## Independent proof reviews

The main fixed-survival asymptotics and reversal, the effective comparison for all n≥9 (including the weighted-forest finite gate and n≥19 tail), and the refined absolute-o(1) normalized prefactors were independently analytically reconstructed and passed two nonauthor reviews each. In particular, reviewers checked the tree-survival exponent, saturation and Prüfer multiplicity counts, the Bonferroni overlaps, the large-order tail bounds, the rare-failure leading coefficients, and the distinction between fixed survival probability and fixed-order endpoint limits.

The original source is [Romero arXiv:2612.20479v1](https://arxiv.org/html/2612.20479v1), Sections 2–4. Earlier ordinary independent-edge reliability/compression results are explicitly credited through [Kahl (2019)](https://doi.org/10.1016/j.dam.2018.12.004); they do not imply the dependent-shock comparison. Targeted recent and older literature and canonical repository checks did not locate a matching result; priority remains provisional.

## Exact finite evidence and commands

```sh
python3 author-coefficient-checker.py
python3 author-effective-n19-checker.py
node independent-prufer-checker.js
node independent-coefficient-checker.js
node independent-effective-n19-checker.js
python3 author-effective-n9-checker.py
node independent-effective-n9-checker.js
node referee-effective-n9-checker.js
```

Author scripts were actually executed under Python. The independent scripts were actually executed in V8, using standard JavaScript; no separate Node execution is represented by those receipts.

- Author finite coefficient comparison n=4–7: no negative coefficients, with 1, 6, 19, 45 positive coefficients, respectively. Independent BigInt implementation enumerated 1,065,504 physical-edge subsets across the same two graph types and orders and recovered these exact counts.
- Independent Prüfer decoder n=4–8, both graph types: 560,776 sequences, 308,831 spanning trees allowed by the corresponding graph; checked minimum relative exponents and multiplicities. For n=5–7, the matching graph minimum exponent is C_n−1 with exactly eight trees, and adjacent minimum is C_n. For n=8 the saturated leading and linear weighted counts match the analytic formulas.
- Effective-threshold checker: both author Python Fraction and independent BigInt common-denominator evaluations confirm all thirteen strict inequalities for n=19–31. The margins rounded down to hundredths agree exactly: 6.77, 26.24, 43.54, 59.83, 75.87, 92.12, 108.88, 126.33, 144.61, 163.77, 183.86, 204.92, 226.95. The proof for n≥32 is analytic.

- Effective n9 extension: author Python, flagship independent V8 BigInt, and second referee independently implemented exact weighted-forest histograms for all ten n=9–18 cases at p=43/100. The author and flagship match the strict normalized difference margins rounded down to hundredths: 4.94, 14.90, 21.37, 28.34, 36.39, 45.50, 55.64, 66.76, 78.82, 91.78. At n=9 the graph tree totals are M=2,893,401 and A=2,834,352; at n=18 they are M=95,952,222,101,012,742,144 and A=95,577,408,733,430,661,120. These totals are weighted-forest histogram counts, not enumeration of that many individual trees. The second independent review reconstructed conditional-survival lower bound, correction orbit counts, weighted Cayley inclusion-exclusion, exact dynamic program and sharpened near-one ordering, passing the entire extension.

The author and independent implementations overlap on their respective inputs, so their diagnostic counts must not be added as if distinct input universes. Fixed-order polynomial dominance for n=4–7 is a reproducible exact finite calculation; the asymptotic claims and large-order bound rely on analytic proofs and limited exact cases. Neither a least nonexistence order nor a classification of n=8 is asserted.
