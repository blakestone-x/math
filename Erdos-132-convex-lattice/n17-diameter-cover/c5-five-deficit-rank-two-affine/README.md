# Rank-two five-deficit diameter pentagons: exact affine leaf and wing reduction

**Proposition.** Suppose a planar set has at most eight distances, a subcubic diameter graph with vertex-cover number at least four, and an odd diameter five-cycle whose deficits are all distinct. Choose its three consecutive-site leaves. If both novel angular labels occur with independent coefficient columns in the three leaf endpoint splits, then its trunk lies among 111 explicit **necessary curve charts** of the [five-deficit dimension reduction](../c5-five-deficit-dimension/README.md). This is a strict affine profile reduction, not an assertion that any chart has a true geometric support or that this rank-two case is excluded. No point-count or diameter-multiplicity assumption is used.

Normalize the diameter to one and then divide angleified distances `2 arcsin(length/2)` by U=π/3, so the unit angle label is one. The five old nonunit labels are the five distinct ordered deficits, of sum 3. There are exactly two novel labels in this case because both are in use. At each selected site the leaf lies on the small unit arc between its two trunk neighbors [by the convex crossing argument](../c5-five-deficit-dimension/README.md#1-three-triangular-split-relations). Its two chord angles towards those neighbors are the two positive split addends, each smaller than the target old angle and summing to it. Also the sum of any two adjacent old angles in ordinary rim order exceeds one, by strict angular span contraction along a unit arc.

## 1. Position of the chosen rim sides and the two long leaf labels

Identify each supported host with the ordinary rim side between its two old unit neighbors. Both novel angles are below the maximum old label, since each appears in a split. A selected leaf cannot lie on an arc whose rim side immediately precedes or follows the largest old side. As the leaf moves along that arc away from the common endpoint, its distance to the other endpoint of the largest side strictly increases from that old level, and remains below the diameter until the opposite arc endpoint. It would give a novel angle above the largest old level, contradiction. Thus the two unchosen sides are exactly the two immediate neighbors of the maximum in rim order, and the remaining three sides are the chosen ones.

For a leaf between rim endpoints L,R, let a,b be its respective split angles. The trunk vertex that precedes L on the rim, other than the host and the two endpoints, sees angleified distance increasing from the preceding old level l to the unit. The corresponding successor of R sees decreasing distance from the unit to the following old level r. Strict monotonicity follows by comparing the rays from the host in convex order. Their radii about the host are strictly smaller than one, so the [angle derivative formula](../c5-five-deficit-dimension/README.md#3-each-leaf-adds-only-finite-ambiguity-above-the-trunk) gives a strict contraction relative to each arc angular span. The two angles p,q from the leaf to these comparator vertices therefore satisfy
```
p>l,   p<l+a,   p>1−b;       q>r,   q<r+b,   q>1−a.
```
In particular p>a and q>b since a+b<1. Both p,q are nonunit: off-trunk diameter edges are only single-host leaf contacts. Their rank positions in the seven nonunit labels can thus be enumerated exactly. The host label itself is the unit.

## 2. Mutual leaf distances use the same strict comparisons

Fix two selected leaves W,Y. Relative to W's host in convex circular order, the ray to Y falls strictly outside the wedge of W's little arc, since the selected arcs are distinct. Consequently the angleified distance from Y to the moving point of W's arc is strictly monotone. Its two endpoint labels are already measured in the profile: they are Y's distances to W's two trunk neighbors L,R. Write them as s,t in the L,R order. The radius of Y about W's host is below one, because a leaf cannot have two diameter hosts in the odd-trunk structure. The same derivative contraction applies.

If Y precedes W's arc, its distance angle d to W is strictly between s,t and obeys
```
d<s+a,   d>t−b.
```
If Y follows the arc, d is strictly between t,s and obeys
```
d<t+b,   d>s−a.
```
Impose the symmetric inequalities from W relative to Y's arc as well. There is no diameter edge between leaves; d is one of the seven finite, nonunit angle labels. The admissible ranks in both intervals and their four strict linear inequalities are exact necessary tests.

## 3. Exact linear ledger and the projected curve charts

Choose the positions of the two novel ranks among the six ranks below the largest old label, and one of the twelve possible old rim rank orders modulo rotation and reversal. Fix the selected sides as in Section 1. At each of the three targets choose a pair of smaller ranks for its split. Keep exactly the split systems whose two novel columns have rank two. As in the earlier split arguments, the three target equations are independent by triangular order. Applying them sequentially expresses all seven rank angles as nonnegative integer forms in the four unsplit root angles. The sum of only the five old angles is three, so one root can be eliminated, leaving three variables. All subsequent checks (strict ranks, adjacent old angle sums, leaf-to-trunk label bounds, and mutual leaf label bounds) are exact strict rational linear inequalities in those three variables, tested by Fourier–Motzkin with primitive integer rows.

| Necessary gate | Split profiles |
|---|---:|
| Rank-two triangular split maps | 43,366 |
| Strict angular order and total | 13,066 |
| Also strict neighboring old sums | 4,633 |
| Also each of three leaf-to-trunk profiles feasible separately | 2,132 |
| Also a common feasible leaf-to-trunk profile | 1,952 |
| Also a common feasible assignment of all three mutual leaf labels | 1,113 |

In the last gate the same real angle assignment must satisfy all constraints simultaneously; it does not test the three leaf-to-leaf pairs on unrelated phases. To project to a core curve, take the vector of two-by-two minors of the three-by-two novel-column matrix, and apply it to the three split equations to eliminate both novel angles. The resulting old coefficients are nontrivial (triangular independence), and cannot be a nonzero constant vector in a feasible chart (the old angles sum to three). Normalize their common integer factor and leading sign, list the coefficients in rim order, and pair with the canonical old rank order. The distinct pairs surviving the last four gates are respectively **427, 221, 213, and 111**. Each pair supplies a nonautomatic monomial equation on the irreducible pentagon closure surface, by the [torus dimension proof](../c5-five-deficit-dimension/README.md#2-no-nontrivial-monomial-relation-is-automatic-on-the-closure-surface). All angleified profiles remain subject to that true nonlinear closure, exact metric leaf equalities, and any extension tests; this ledger by itself applies only necessary conditions.

**Replay:** run `python verify.py`. It regenerates every rank profile and the strict linear feasibility certificates. It uses exact integer arithmetic, not a coordinate or ambient point-set search.
