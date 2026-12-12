# Shape-refined census of simple convex thrackles

## Scope and antecedents

This refines the [joint edge and endpoint enumeration in batch 1129](https://github.com/blakestone-x/math/blob/6bf29094714341bd21084cf043c10d1eb020ef17/notes/Fathom-proof-batch-2026-12-12-1129utc.md). All vertices have a prescribed convex cyclic order. The formula counts drawings by abstract isomorphism type, not geometric realization as diameters or dihedral orbit count. The straight-thrackle classification into caterpillar forests and odd cycles with leaves is classical (Woodall 1971, Theorem 2; see the [explicit reference in Cambie et al.](https://arxiv.org/html/2603.07088v1)). The contribution here is a derivation and shape-refined count from the antipodal representation, not that classification or a priority claim.

## Forests

Start from the [antipodal matching](https://github.com/blakestone-x/math/blob/main/Erdos-132-convex-lattice/antipodal-cut-census-1128/theorem.md) on 2m slots. A missing cut before slot i identifies slots i-1 and i modulo 2m. In the quotient of slots to matching-edge labels modulo m, that joins consecutive labels i-1 and i. At most one cut per antipodal pair can be missing. Cyclically arrange these m labels; when there are c=e-m>0 gaps with neither of the two cuts missing, the connected components are exactly the c intervals of matching labels between gaps. This follows because original edges become adjacent only via chains of missing-cut identifications. For m=2 treat the two cyclic bonds as distinct; m=1 is the trivial matching case.

A component with s>=2 edges has s-1 consecutive missing-cut residues. Unwrap the interval, number its two sheets locally, and encode the missing cuts by the sheet used. A maximal constant-sheet run of length a identifies a+1 terminals into a vertex of degree a+1. Consecutive runs share precisely one edge label and use its two different terminals, so these vertices form the nonleaf spine, and all other endpoints are leaves. This includes the one-vertex spine for a star. At a change of local sheet numbering the old sheet labels may swap, so this argument unwraps each interval first rather than testing a global binary word across a seam.

Let F have e nonisolated vertices, m edges and c=e-m components. Let k_T be the component multiplicity of each abstract tree shape T, and let w_T be 1 for a single edge, 2 if the spine degree list equals its reverse, and 4 otherwise. Noncaterpillar shapes get count zero. For prescribed convex order on h labeled vertices the number is
```
binom(h,e) * e (c-1)! / (2 prod_T k_T!) * prod_T w_T^k_T.
```
Indeed, pick one of m initial gap positions, then a linear order of component types, and divide by the c choices of initial gap. Each type T has w_T choices for its local sheet word: two initial sheets, and either one or two orientations of the spine-list composition. A single edge has no missing cut to choose. This counts all slot cut sets of that shape. Transitivity of slot rotations gives fraction e/(2m) containing slot cut zero, which anchors the lowest-labeled active vertex. Independently choose the subset of e active hull labels. The edgeless drawing is a separate singleton.

For the two-path cases in [batch 1142](https://github.com/blakestone-x/math/blob/main/notes/Fathom-proof-batch-2026-12-12-1142utc.md), on a *fixed* cyclically ordered set of nine active sites, the counts before gaps, metric filters or quotienting by symmetry are 9, 18 and 18 for path orders (2,7), (3,6), (4,5). This is not the number of cap-retained fifteen-site types.

## Odd cycle with leaves

For e=m all m residue cuts are missing once. In the unwrapped sequence of choices, the sheet at i+m is the opposite of the sheet at i, so one circuit has an odd number l of constant-sheet runs. The forbidden single run has length m, collapsing m+1 consecutive terminals and giving a loop. For l>=3 the same consecutive-run argument gives an odd cycle with a_i-1 pendant edges at cycle vertex i for run lengths a_i. Let d be the number of distinct sequences from all rotations and reversals of the pendant count vector. The count on h hull labels is
```
binom(h,m) * m d / l.
```
Pick one of m start residues, an initial sheet and one of the d ordered count vectors; each cut set is seen l times. The same rotation fraction for anchoring is 1/2. Summing this case gives 2^(m-1)-m drawings on a fixed set of m active labels for m>=3. For an odd cycle with no leaves the shape count is exactly one on its fixed active labels. The separate cyclic census reproduced 4,017 anchored drawings through m=12.

## Reproduction and use

Run `node count.cjs` to compare the formulas shape by shape against direct cut-set generation for forests through ten edges and cyclic drawings through twelve. Run `node two-path-edges.cjs --diff` to compare independently generated explicit dihedral edge sets for the seven-pair nine-endpoint slice on fifteen hull sites. It applies the repository's necessary hull-step and forced-pair conditions and obtains 301 types of orders (2,7), 441 of orders (3,6) and 491 of orders (4,5). Those retained types are candidates, not geometric realizations.
