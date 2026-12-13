# Paired quotients of rich planar motions: an elementary two-set bound

Let $X,Y$ be any two finite planar sets of size at most $n$ each, not necessarily disjoint, convex or in general position. Let $G=(g_1,\ldots,g_t)$ consist of distinct orientation-preserving Euclidean isometries, with
$$
            |\{x\in X:g_i x\in Y\}|\ge m,\qquad 2\le m\le n .
$$
Here $n,m,t$ are positive integers. Products of maps act from the rightmost factor first.

For each ordered pair of **distinct** indices form the ordered pair of quotients
$$
               R_{ij}=g_jg_i^{-1},\qquad L_{ij}=g_j^{-1}g_i .
$$
Let $B$ be the largest number of occurrences of a single ordered pair $(R,L)$, with $B=0$ for $t=1$.

**Theorem.** Put $K=\min(n-1,\lceil 28n/m\rceil)$. Then
$$
  t\le\frac{2 K^2 n^2}{m},\qquad
  B\ \ge\
  \max\left\{0,\,
     \frac{tm^2/4-K^2 n^2(1+16Kn/M)}
          {4M^2K^2n^2}\right\}                                     \tag{1}
$$
for every positive integer $M$. In particular if $t\ge16K^2 n^2/m^2$, one may take
$$
       M=\left\lceil\frac{256K^3 n^3}{tm^2}\right\rceil,\qquad
       B\ge\frac{tm^2}{32M^2K^2 n^2}.                              \tag{2}
$$
Thus for $m\ge\alpha n$ and $t\ge\beta n$, with fixed positive $\alpha,\beta$, (2) gives a linear number of simultaneous repetitions once the displayed threshold on $t$ holds. The constants are explicit and not optimized.

**Geometric interpretation.** Whenever $B>0$, take one maximizing ordered pair. Its $B$ first indices are distinct, since $g_j=Rg_i$. Neither quotient is the identity. Each first index satisfies
$$
                      g_i L g_i^{-1}=R^{-1}.                       \tag{3}
$$
There are two possibilities:

* If $L$ is a translation, these first-index motions have one common rotation angle: their linear parts must send the same nonzero vector to a prescribed vector. The motions themselves need not be translations.
* Otherwise all $B$ motions send the center $p$ of $L$ to the center $q$ of $R$. Their rotation angles are distinct, since the image of $p$ fixes the translation part once the linear part is specified. There is a common radius $r>0$ such that the circle about $p$ contains at least $(m-1)B/(2n)$ sites of $X$ and the circle about $q$ contains at least $(m-1)B/(2n)$ sites of $Y$.

For the last assertion, omit the single possible match $p\mapsto q$ for each motion. Each remaining ordered match $(x,y)$ specifies the motion uniquely by the two images, and has $|x-p|=|y-q|>0$. If the respective populations at radius $r$ are $a_r,b_r$, then $\sum_r a_r b_r\ge(m-1)B$. But $\sum_r a_r b_r\le\max_r\min(a_r,b_r)\sum_r(a_r+b_r)\le 2n\max_r\min(a_r,b_r)$.

## Context

[Mansfield–Passant, *A structural theorem for sets with few triangles*](https://doi.org/10.1007/s00493-023-00066-z), [Theorem 1.6 and §§3–5](https://arxiv.org/pdf/2206.09740), already obtain line/circle alternatives for linearly many linearly rich actions on a single set. Their proof goes through group energy and large intersection with a coset of translations or of rotations around a point, then additional structure. Applying a one-set result to the union can of course handle some two-set questions. Here the point is a direct elementary quantitative counterpart: (1) counts a **fixed pair of quotients realized simultaneously**, before interpreting it as a coset. It also keeps the two sets separate in the common-radius conclusion. We do not claim novelty of the qualitative coset alternatives, recover the full line structure of that work, or claim an optimal count of rich motions.

## 1. A sparse supply of chords

Use the following elementary observation for any finite set $W$ of at least two distinct points. For each $w\in W$ take the closed disk centered at $w$ with radius its nearest-other-point distance in $W$. The multiplicity of this family anywhere is at most seven. Indeed from a query point $z$ the nonzero vectors to centers of disks containing it have pairwise angles at least $60^\circ$: a smaller angle would give a center distance smaller than the larger of the two center-to-$z$ distances and hence smaller than the corresponding radius by the cosine rule. There are at most six such vectors, plus the possible center $z$ itself.

For an ambient set $Z\supseteq W$, fix lists of the first $s$ nearest **other** neighbors of each point in $Z$, taking all available if fewer. Break distance ties arbitrarily but once and for all. Choose for each $w\in W$ any one nearest other member of $W$. If this choice is absent from its fixed list in $Z$, the disk contains at least $s$ other members of $Z$. By the multiplicity bound at most $7|Z|/s$ choices can fail. This estimate includes all ties, since the disks are closed.

Use $s=K$ on $X$ and on $Y$. Form lists $\mathcal A,\mathcal D$ of the corresponding directed chords (start point and chosen-list endpoint). Both lists have size at most $Kn$. For motion $g_i$ let
$$
             A_i=\{a\in\mathcal A:g_i a\in\mathcal D\},\qquad
             D_i=g_i A_i .
$$
The action on a chord acts on its two ordered endpoints. Take $W$ to be the sites matched by this motion in $X$. Select one nearest neighbor in $W$ from each start, transporting those selections to $g_i W$, where they are again nearest neighbors. At most $14n/K$ choices fail on at least one ambient list, and if $K=n-1$ none fail at all. Consequently
$$
                        |A_i|=|D_i|\ge m/2 .
$$
Every directed chord pair determines at most one direct motion, giving the first bound on $t$ in (1).

## 2. Simultaneous neighbors

Fix on each chord list a cyclic order by directed angle, **counterclockwise** on $\mathcal D$ and **clockwise** on $\mathcal A$, refining ties arbitrarily. Call an ordered pair of **different** chords on one list close if either

1. the second is among the next $M$ different chords in its fixed cyclic order on that list, or
2. the angles agree and the second start point is among the first $M$ nearest **other distinct starts** of that same direction, with a fixed tie break, and the two chords have the **same length**.

In the second test multiple chords of the same direction may have the same start. Work with the set of distinct starts for the neighbor test. The length condition then leaves at most one chord at a chosen start. We will only use this test for different starts. Each list has at most $2MKn$ ordered close pairs.

Fix $(a,d)\in\mathcal A\times\mathcal D$ and form its list of occurrences
$$
               I(a,d)=\{i:a\in A_i,\ d\in D_i\}.
$$
For each occurrence let $b_i=g_i a$ and $c_i=g_i^{-1}d$. We retain ordered pairs of distinct occurrences $i,j$ such that **both**
$$
            (b_i,b_j)\ \text{in }\mathcal D,\qquad
            (c_i,c_j)\ \text{in }\mathcal A                         \tag{4}
$$
are close.

Partition $I(a,d)$ into blocks of equal motion angle. First take the singleton blocks, ordered by motion angle. Use each successive pair in this linear order, losing at most one occurrence as a last index. The directions of $b_i$ increase cyclically and those of $c_i$ decrease cyclically. In each sequence the angles are distinct, so refinements of ties in the full lists do not disturb that order. The sum of the two forward cyclic rank jumps in (4), over all these pairs, is at most $2Kn$. Drop pairs with either jump greater than $M$, losing at most $2Kn/M$ more.

Within each nonsingleton block the motions have the form $g_i z=Uz+t_i$ for a fixed rotation matrix $U$ and distinct vectors $t_i$. Writing a subscript $0$ for a chord's start, we have
$$
           (b_i)_0=U a_0+t_i= U a_0+d_0-U(c_i)_0.
$$
Thus the two sets of starts indexed by the block are in isometric correspondence, with no repetitions on either side. From each $i$ choose a nearest other start indexed by $j$ within that block, the same choice on both sides. All $b$ chords in this block have a common direction and length, as do all $c$ chords. Apply the nearest-neighbor observation to each side, using as ambient set the distinct starts of all chords of that direction in its full list. Different blocks have different directions on each side. The sums of these ambient sizes over the blocks are at most $Kn$ on each side, even if a point is used in several directions. Hence at most $14Kn/M$ of the directed choices fail the two simultaneous tests. Reciprocal choices count twice, once from each start; an ordered pair is never counted twice at the same $(a,d)$.

Combining the two cases gives at least $|I(a,d)|-1-16Kn/M$ retained choices. Since $\sum_{a,d}|I(a,d)|=\sum_i |A_i||D_i|\ge tm^2/4$, the total number $W_*$ retained, with $(a,d)$ recorded, satisfies
$$
                     W_*\ge tm^2/4-K^2n^2(1+16Kn/M).              \tag{5}
$$

## 3. The product count

For a direct motion $R$ let $s_R$ count ordered close pairs on $\mathcal D$ taken first-to-second by $R$. Define $r_L$ on $\mathcal A$ in exactly the same way. Then
$$
                   \sum_R s_R\le2MKn,\qquad \sum_L r_L\le2MKn .
$$
Indeed each ordered chord pair specifies at most one direct isometry taking the first to the second.

The pairs in (4) are counted by $s_{R_{ij}}$ and $r_{L_{ij}}$, respectively: $R_{ij}b_i=b_j$ and $L_{ij}c_i=c_j$. For fixed $i,j$ their starting chords determine $a=g_i^{-1}b_i$ and $d=g_i c_i$. Hence these indices supply at most $s_{R_{ij}}r_{L_{ij}}$ choices recorded in (5). Grouping by the **joint pair** and only then dropping the dependence between the two factors gives
$$
       W_*\le B\sum_{R,L}s_Rr_L\le 4B M^2 K^2 n^2 .
$$
Two independent large multiplicities alone would not have sufficed. This proves (1). In (2) the subtractions on the right of (5) are each at most $tm^2/16$, as required.

## 4. Distinct angles and finite scope

If the motions already have distinct angles one may drop the second closeness test. There are no nonsingleton blocks; the coefficient 16 in (5) becomes 2 and both product factors have total at most $MKn$. One can then take $M=\lceil 32 K^3 n^3/(tm^2)\rceil$ in (2) and replace 32 in its denominator by 8. If in addition both $X,Y$ are separately strictly convex and $m\ge3$, one can take $K=\min(n-1,\lceil4n/m\rceil)$ by using the next $K$ points in counterclockwise order as the chord lists: consecutive matched sites stay consecutive among the matched images, and the cyclic steps between successive matches sum to at most $n$ on each side.

In the distinct-angle case the translation alternative is impossible. If the motions are copies of one fixed noncollinear triple, i.e. each takes that triple into a prescribed family of ordered triples of sites with distinct starts and distinct sites at each of the other two fixed offsets, the circle consequence is even simpler for the anchors. Choose an anchor different from $p$; its $B$ images are distinct on one circle about $q$. Thus large families of rich separated starts, without any hypothesis of adjacency, also give a common image center after passage to the subfamily in (2). It is the relative motions $g_i g_{i'}^{-1}$ within this subfamily that fix $q$, not necessarily the motions $g_i$ themselves. This is a structural implication. The elementary constants here do not by themselves improve the effective cutoff in the two-rare-distance problem.

**Diagnostics.** Run **python3 -IB verify.py** and compare **replay.txt**. The checks use finite exact motion families, including a mixture of singleton and nonsingleton angle blocks, and are not part of the proof.