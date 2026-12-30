# Verification

## Proof review

The core window-free stabilization, finite-fort dichotomy, and rational affine-periodic law received two independent internal analytic reviews. The stronger infinite-closure reversal and effective finite-fort decision also received two independent internal analytic reviews. These are internal checks, not external peer review.

The reviews checked:

- finite-round closure, bounded internal boundary, and full-tail propagation;
- finite chosen reversal chronology, terminal chain count, the later-outgoing-force condition, and finite collar simulation;
- connected closure width bound including boundary-free intervals at both endpoints;
- covering compatibility, sheet merging, arbitrary shifted quotients and disjoint projected forts;
- finite-fort state graph including empty padding and the shortest closed-walk width bound;
- exact cyclic fort-mask predicate, regular-language projection and complement, weighted generating series, effective semilinear residue minima, and bounded cut edits forcing a common slope.

The effective finite-value enumeration is a constructive consequence of the connected-closure merge induction and finite collar certificate; the paper makes no polynomial-time claim in column width or edge span.

## Exact author diagnostics

Run:

```sh
python3 checker.py
```

The checker uses integer bitsets only. It compares the local cyclic fort-window predicate to the literal graph neighbor definition, performs a subset dynamic program for absence of missed forts, and compares that answer with direct iterative black closure for every seed mask.

Observed successful run:
```
PASS 195 quotients 375296 seed masks / same count fort masks 107208 actual nonempty forts 158297 forcing sets, pendant-twins exact Z(n)=n fixtures 3
```

The mask-space number includes the empty mask, which is not a fort and is excluded from nonempty-fort tests. These fixtures include all width-two span-one edge templates for four circumferences, 32 deterministic sampled width-two span-two templates for two circumferences, and three pendant-twin cycle examples with exact zero-forcing number equal to the circumference. Some finite diagnostic prototypes are disconnected, which is permitted for the local encoding test, not for the infinite-strip structural theorem.

The diagnostic computations check the local encoding only. They do not constitute a finite enumeration proof of the infinite reversal, stabilization, or general asymptotic claims. No independent numerical replay is claimed.

## Source and scope

- [Kim–Kim–Lee, arXiv:2611.13244v2](https://arxiv.org/html/2611.13244v2), directly checked latest version (25 Nov 2026), especially Proposition 2.7, Lemma 3.2, Theorem 3.6, Lemma 4.4 and Theorem 4.8.
- [Krishnan–Ma–Zhang, arXiv:2610.24059v2](https://arxiv.org/html/2610.24059v2), directly checked subsequent version (2 Dec 2026), with improved numerical bound for generalized Petersen graphs; this is prior.
- [Brimkov–Fast–Hicks, EJOR 273 (2019), 889–903](https://doi.org/10.1016/j.ejor.2018.09.030), classical fort-cover characterization.
- [Boyer et al., DAM 258 (2019), 35–48](https://doi.org/10.1016/j.dam.2018.11.033), classical zero-forcing polynomial.

A rolling 90-day and older equivalent-formulation search did not locate the combined all-strip theorem. This is not exhaustive priority certification.
