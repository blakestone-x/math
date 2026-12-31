# Sharp leading quadratic coefficient for asymmetric constrained operator Schmidt rank

Companion to the sixteen-rule trichotomy and its independent special-unitary segment control theorem. The primary source Müllenbach–Bienaimé–Whitlock arXiv:2612.48726v1, Supplement II.B Eq. (S23), gives for singleton asymmetric QVP at a physical cut m|n (m+n=L)

  χ_m ≤ L+1+min{m(m−1), 2+n(n−1)}.

Their uniform bound applies to all choices of target gates and order. Under the freely addressable arbitrary U(2) gate choices of the preceding companion we prove the entire quadratic term is attainable, up to the additive L+1 gap. Consequently the asymptotic leading coefficient is exactly 1/4.

## Statement

Let χ_m^max(L) be the maximum over all finite allowed QVP products of their operator Schmidt rank across cut m|L−m. Then for every 1≤m≤L−1,

  max{1,min{m(m−1), 2+(L−m)(L−m−1)}} ≤ χ_m^max(L)
       ≤ L+1+min{m(m−1), 2+(L−m)(L−m−1)}.

Writing χ^max(L)=max_m χ_m^max(L),

  lim_{L→∞} χ^max(L)/L² = 1/4.

The same global limit holds for the mirrored singleton rule, and the per-cut statement is reflected. No assertion is made that the upper bound is exactly attained at each finite cut, nor for a fixed homogeneous activation gate.

## Proof

Let n=L−m. We use the exact segment tuple control from the prior companion: the closure of the allowed tuple group contains the product over all active physical intervals I⊂{2,...,L} of SU(|I|+1), acting independently on each kink basis. Thus it suffices to construct a target tuple with an explicit nonzero flattening minor; finite attainability of the rank lower bound follows from continuity, even if the selected target tuple itself requires a limit.

Use all left-crossing row labels (a,x) with

  a=2,...,m,   x=0,...,m−a.

There are M=m(m−1)/2. Define their left input and output computational words of length m as in the preceding companion:

  L_in(a,x)=0^(a−2)1^(x+1)0^(m−a+1−x),
  L_out(a)=0^(a−2)1^(m−a+2).

The left input ends in zero, left output ends in one. Both begin their first one at a−1, so the ordered pair of words recovers a and x uniquely. These are the LR matrix-unit labels (output,input); use the reversed ordered pairs as RL labels. They remain distinct and the two row-label sets are disjoint, since the last output bit differs. Here LR denotes a kink moving from the left side to the right side.

Use all right-crossing column labels (b,y), with

  b∈{m+1,...,L−2}∪{L},     y=1,...,b−m.

There are N=1+n(n−1)/2, including the special right-end case b=L (this formula is also correct for n=1,2, when the interior list is empty). If b≤L−2 define the right input and output words of length n

  R_in(b)=0^(b−m+1)1^(L−b−1),
  R_out(b,y)=1^y0^(b−m+1−y)1^(L−b−1).

If b=L set instead R_in=0^n and R_out=1^y0^(n−y). The special input encodes no further wall; in the ordinary case the first one of the input determines b uniquely. The output's initial one run determines y. LR pairs (R_out,R_in) and their reversed RL pairs are each distinct and disjoint, because right input starts zero and output starts one.

For any LR row (a,x) and LR column (b,y), the concatenated input/output strings share their frozen 01 walls: one at (a−2,a−1), and another at (b+1,b+2) if b≤L−2. In the special case b=L they have only the left wall. The active crossing interval is precisely [a,b]; its input kink coordinate is x, strictly left of the cut, and output coordinate is m−a+1+y, strictly right. Any trailing active interval when b≤L−2 is unchanged, and lies fully on the right. Therefore when all non-crossing segment matrices are identity, this physical flattening entry is exactly

  G_[a,b](m−a+1+y, x).

For the corresponding RL row/column it is the reverse matrix entry G_[a,b](x,m−a+1+y). No sum over walls occurs, since the input determines the entire wall set.

Choose an arbitrary one-to-one matching of size r=min(M,N) between left LR row labels and right LR column labels, using every label on the smaller side. For each possible crossing interval [a,b], consider the matched pairs whose endpoint labels equal those a,b. They specify disjoint pairs of kink coordinates (x,m−a+1+y) inside that interval: row-label uniqueness gives no repeat of x for fixed a in the matching, column-label uniqueness gives no repeat of y for fixed b, and the left/right coordinate groups do not overlap. Set G_[a,b] to the special-unitary matrix which on every such pair sends the left basis vector to the right basis vector, and the right basis vector to the negative left basis vector, and is identity on all other coordinates. Each two-level rotation has determinant one, and all pair rotations are disjoint. Intervals with no matches, and all non-crossing intervals, receive identity.

The LR flattening submatrix restricted to matched rows and matched columns is exactly a permutation matrix, with nonzero entries only at the chosen matches; an unmatched left-right coordinate in an interval is unaffected or paired to its own different coordinate, never to the queried index. The RL submatrix on the reversed matched labels is its negative, with the same determinant magnitude. Both are r×r rank-r matrices.

The off-diagonal mixed blocks vanish **by wall conservation** for every possible allowed circuit, not just the target tuple. Combining an LR left row and an RL right column produces an input ending left in 0 and starting right in 1, hence a 01 wall on the cut; the corresponding output ends left in 1 and starts right in 0, hence has no wall there. Such a matrix element is zero. Combining an RL row and an LR column gives the reverse wall discrepancy, and is also zero. Thus the 2r×2r minor on both matched row sets and both matched column sets is block diagonal with two signed permutation blocks and determinant of modulus one. The row and column sets are disjoint as noted.

The target tuple is in the closure of the attainable tuples by the preceding companion. Every entry of the physical flattening is continuous in the finite tuple of segment matrices (the physical operator is the direct sum of segment tensor products over wall sectors). Hence this minor remains nonzero for some finite allowed circuit. The operator Schmidt rank, which is the matrix rank of this flattening in computational matrix-unit bases, is therefore at least 2r=min(m(m−1),2+n(n−1)). If r=0 the trivial rank-one bound suffices. The source upper bound is exactly 2r+L+1.

For m=floor(L/2), n=ceil(L/2), this lower bound equals L²/4−O(L), while at every cut the source upper is at most L²/4+O(L), since at least one of m,n is ≤L/2. Dividing by L² proves the exact limit 1/4. Reflection exchanges the two singleton rules and the cut sides.

## Scope

The source upper bound, wall decomposition and the elementary operator flattening are antecedents. The new lower witness uses the preceding independent segment-control theorem to realize arbitrary partial matchings of opposing kink matrix-unit labels at once, and uses the conserved cut wall to decouple the two directions. The result resolves the leading quadratic coefficient in the source's arbitrary-gate sequence setting. It does not establish a sharp finite-L rank formula, an efficient synthesis algorithm, a fixed-gate rank lower bound, or a claim about one uniform Floquet product.
