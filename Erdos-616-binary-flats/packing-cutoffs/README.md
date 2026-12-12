# Sharp local cutoffs for binary subspace packings

12 December 2026 · Proposed proof for review

[Five-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Examples and checks](check.py) · [Recorded output](checks.txt) · [Projective problem](../README.md)

Let $7\le m\le10$, $s=\lfloor(m-1)/2\rfloor$ and $n=m+s$. A packing is a family of $s$-dimensional binary subspaces in the dual of $\mathbb F_2^n$ with pairwise intersections of dimension at most $s-2$. The corresponding edges consist of the $r=2^m-1$ nonzero points in each annihilator. We ask how many points a subfamily with no common point must cover.

**The minimum union is exact in each row.** Up to invertible linear maps and relabeling, each row has just one inclusion-minimal witness attaining it. The largest cutoff for which every packing satisfies the local intersection requirement is one below that minimum.

| Edge dimension | Ambient dimension | Minimum union | Witness edges | Cutoff range with exact maximum $\tau$ | Maximum $\tau$ |
|---:|---:|---:|---:|---:|---:|
| 7 | 10 | 386 | 4 | 378–385 | 15 |
| 8 | 11 | 780 | 5 | 762–779 | 15 |
| 9 | 13 | 1,678 | 6 | 1,530–1,677 | 31 |
| 10 | 14 | 3,366 | 6 | 3,066–3,365 | 31 |

Here $\tau$ is the smallest size of a set meeting every edge. The last two columns apply to all projective $m$-spaces over $\mathbb F_2$, with arbitrary ambient dimension. The lower bounds use the [earlier packing lemma](../packing.md), which establishes existence of a packing with the stated transversal number. The small witnesses above prove sharpness of the local cutoff for the entire packing class. They do not themselves attain the displayed transversal numbers.

**Further result.** The [supplement](capped.md) restricts each dual two-space to at most four members. The exact universal cutoffs for this smaller class are **1693 and 3557** at $m=9,10$. A probabilistic deletion argument gives packings with at most 40,000 members attaining $\tau=31$ at both cutoffs. [Exact checks](cap_check.py) · [Output](cap_checks.txt)

## Argument

Pass to an inclusion-minimal subfamily with empty point intersection. Each member has a vector omitted by that member alone. These vectors are linearly independent. On taking the quotient by their span, each original subspace imposes just one coordinate equation in every fiber over its image. If a quotient vector belongs to $j$ images, the union covers exactly $1-2^{-j}$ of that fiber. An incidence average gives a convexity bound on large witnesses.

For the remaining witnesses count rank losses along a forest of dual intersections. In the most constrained case the dual spaces all contain a fixed subspace of codimension two inside each member. On dividing it out one obtains a direct sum of two-spaces, or a quotient of such a sum by a single relation. The support of that relation determines the complement count.

## Audit and limits

The [preceding projective proof](../proof.tex) already covers cutoff $3r-3$. Its three binary values at $m=5,7,9$ agree with the present review. The only result of that proof needed for the lower bounds on $\tau$ in this note is the existence lemma. Our minimum-union and uniqueness arguments are independent of that lemma.

The indexed abstracts of Yi Yu's [first](https://aixiv.online/abs/2612.00790) and [second](https://aixiv.online/abs/2612.01467) preprints cover fields of order at least four and the ternary and binary ranges, respectively, with the second excluding binary $m=5,7,9$. The comparison concerns their stated scopes at $3r-3$. Neither priority nor independent external acceptance is asserted.

Run `python3 -B check.py | diff -u checks.txt -` in this folder. The script constructs each witness, checks the dual intersections, and enumerates all subfamilies of the four small examples in the primal space. It also checks the finite arithmetic in the incidence estimate. The proof of optimality uses no exhaustive search.

**Next question.** For $m=7,8$, can some packing avoid the unique minimal obstruction while retaining the full transversal number at cutoff 386 or 780, respectively? The unrestricted hypergraph problem [Erdős 616](https://www.erdosproblems.com/616) is separate.
