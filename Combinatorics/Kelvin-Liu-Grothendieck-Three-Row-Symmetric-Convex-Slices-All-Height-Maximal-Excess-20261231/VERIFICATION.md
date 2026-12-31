# Verification

## Exact reproducibility

Run from this directory with Python 3:
```sh
python verify_rank3.py
python verify_maximal.py
python verify_reflection.py
```

The first two need only Python's standard library. The third uses SymPy and supplements the explicit reflection table in the proof. The Buch enumerator independently enforces reverse lattice and semistandard row/column inequalities while building literal set-valued tableaux, not the derived interval formulas.

Expected final rank-three output: `17 725085 76235` (all 725,085 coefficients and reflection equalities, including zeros; 76,235 nonzero coefficients). Expected final maximal-excess output: `shifted 5 12889 1114` (12,889 input pairs, 1,114 nonzero maximal-excess coefficients). Exhaustive finite ranges and deterministic seed appear in the scripts. These checks corroborate the general analytic proofs and are not a substitute for them.

The rank-three reflection checker expands all 18 upper-minus-lower expressions symbolically. Its diagnostic comparison of individual asymmetric modes intentionally prints unequal affine sets; only their paired interval and the singleton intervals are asserted invariant.

## Source and prior-art scope

- Jike Liu, *Convexity and Schur positivity*, arXiv:2612.49094v1, Dec 30 2026: equations (1.2)–(1.3), Proposition 3.1, Lemma 3.4, Theorem 4.1 proof, Question 7.2 and Conjecture 7.1. [Primary source](https://arxiv.org/html/2612.49094v1).
- Anders S. Buch, *A Littlewood–Richardson rule for the K-theory of Grassmannians*, Acta Math. 189 (2002), Theorem 5.4, [primary source](https://arxiv.org/abs/math/0004137); the reverse-row formulation is in Buch, *Quiver coefficients of Dynkin type*, Theorem 2.1, [primary source](https://sites.math.rutgers.edu/~asbuch/papers/quivcoef.pdf).
- David E. Speyer, *L-log-concavity and a proof of the conjecture of Lam, Postnikov and Pylyavskyy*, arXiv:2601.05007v2. [Primary source](https://arxiv.org/abs/2601.05007v2).
- Liu credits Guo–Kang–Liu–Xiong's proof of the join/meet case in the Grothendieck order, distinct from these coefficient-slice constructions.

Targeted rolling 90-day and older searches on Grothendieck L-log-concavity, K-LR contratableaux, hive/puzzle models, and maximal-excess staircase identities located no exact match to these constructions. Earlier finite-variable and contraction-related work was distinguished from the interval model. The standard Grothendieck determinant's highest homogeneous term is consistent with the staircase identity, but alone does not establish the nonstrict-output vanishing. Priority remains provisional and is not presented as external validation.

Independent mathematical review: rank-three cold audits by three independent reviewers passed; the maximal-excess generalization passed two independent analytic audits. The latter explicitly checked the empty last row and diagonal lattice inequalities. An independent literal V8 checker was replayed by the repository coordinator: 315,504 mode comparisons, 35,071 positive tuples, 62,628 accepted tableaux, and 78,768 parity/reflection/slice-sum checks. A separate cold checker independently compared 108,030 coefficient and slice reflections, and the all-height reviewer compared 340 exact outputs. No failures. The author checkers were also fully replayed by the repository coordinator, and the exact outputs are included. The canonical repository overlap gate passed at f0d177050a025c301d3a53db660f671130e47c30. No external publication, journal acceptance, or formal proof-assistant compilation is claimed.

The coordinator compiled the source twice and visually inspected all seven pages of the PDF.
