# Dense two-missing-edge reliability reversal

In Romero's adjacent-edge-pair shock model, compare the two graphs obtained by deleting exactly two edges from a complete graph. Let M have disjoint missing edges and A adjacent missing edges. For each fixed shock survival probability p in (0,1), the normalized reliability expansions are

- R_M = p^C [5(n−4)+8/p+o(1)];
- R_A = p^C [p(n−3)(n−4)+6(n−3)+o(1)],

where C=(3n²−9n−2)/2. Thus the adjacent-missing-edge graph eventually wins by a factor asymptotic to np/5, although the matching complement is strictly better near survival probability one.

**No uniformly most 2-reliable graph exists for every order n≥9 in this density class.** An exact weighted-forest comparison at p=43/100 proves this for orders 9–18, coupled with the p=1/2 comparison for all larger orders. Exact finite polynomial comparisons prove the matching complement wins for every survival probability at orders four through seven. Order eight remains unresolved.

This is a same-source companion to the broader almost-regularity and dense-band nonexistence results. It uses the dependent-shock model explicitly introduced by [Romero](https://arxiv.org/html/2612.20479v1), not ordinary independent-edge reliability. Classical independent-edge compression and weighted Cayley–Prüfer literature are credited.

- [Full manuscript](manuscript.tex)
- [Verification and reproduction](VERIFICATION.md)

Independent internal mathematical audits and exact finite checks are distinguished from external peer review. No minimum-order threshold is claimed.
