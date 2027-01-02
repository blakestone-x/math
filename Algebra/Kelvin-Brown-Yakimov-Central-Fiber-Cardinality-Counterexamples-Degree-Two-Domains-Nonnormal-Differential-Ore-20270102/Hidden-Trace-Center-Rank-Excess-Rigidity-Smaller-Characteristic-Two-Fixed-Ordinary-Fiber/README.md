# Generator-excess rigidity and smaller unbounded hidden trace-center fibers

This companion to the Braun/Brown–Yakimov trace-center program establishes two complementary results.

1. **All characteristics:** for a prime PI degree $n$ order finite over its center, ordinary fiber dimension $m\le n^2+1$ forces equality of the coefficient center and actual scalar trace center locally. At any coefficient branch of generator excess $e$ where the two centers differ, every element in the geometric trace-ring fiber has minimal-polynomial degree at most $e$, and the fiber satisfies $s_{2e}$. This gives an explicit, deliberately coarse uniform actual fiber length bound near minimal rank.
2. **Characteristic two, degree two:** an explicit prime split order has one fixed complete ordinary fiber of dimension 20, coefficient fiber algebra of dimension 6, and actual scalar fiber $K_6\ltimes k^h$ of exact dimension $6+h$ for arbitrary $h\ge1$. Its $h$ extra socle classes map to zero in the trace-ring fiber. This improves the preceding dimension-28 construction, not its novelty count.

The exact minimum ordinary-fiber size that permits unbounded actual length remains unresolved (for degree two, the current lower and upper bounds are 6 and 20). The new lower result does not give a uniform length bound for all excesses at least two.

- `paper.pdf`: 9-page manuscript.
- `paper.tex`: standalone LaTeX source.
- `check.py`: standard-library Python exact bounded F2 monomial and matrix-span diagnostic for the dimension-20 example.
- `check.json`: reproducible checked output, $h=1,2,3,4$.
- `VERIFICATION.md`: audit, source comparison and build receipts.
- `MANIFEST.sha256`: checksums.

Run `python3 check.py` and compare with `check.json`. The finite checker is supporting evidence; the universal statements are proved algebraically in the manuscript. This is internally audited research, not externally peer-reviewed or a priority claim.

Preceding immutable revisions: [degree-two dimension 28](https://github.com/blakestone-x/math/commit/cce4e34a5adf5991b959b0e30a578ffef66814cd), [all modular degrees at least 3](https://github.com/blakestone-x/math/commit/6a5ab444203fbad0a330ca985e6314a716369a93).
