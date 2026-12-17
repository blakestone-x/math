# A common subgroup and a recursive description of tight Pollard trios

**Abstract.** A normalized equality model for the Kneser–Pollard inequality has a surprisingly rigid alternative. In the large-coordinate regime it is either three aligned progressions in a cyclic group, or all three coordinates split over **one common subgroup**, with exactly one partially occupied coset each. The partial slices form a smaller tight trio. We give necessary and sufficient conditions on the remaining whole cosets in the quotient, independent of the internal shapes of the partial slices. Together with complements and the singleton base case this gives a recursive test and construction for all finite normalized models.

This addresses the structural question following (2.43) in [Grynkiewicz and Wang, §2.1][GW]. The earlier [single-coordinate dichotomy][Dich] did not synchronize the subgroups. The result below concerns the exact model, **not** a classification of every allowed perturbation of the original summands. The recursion is on the inner trio; the outer data are specified by explicit finite tests on the marked quotient, not by a claim that they too are an ordinary unmarked tight trio.

## 1. Statement

In a finite abelian group \(G\) of order \(N\), let \(A,B,C\) be nonempty proper aperiodic subsets with sizes \(a,b,c\). A degree at a point in one coordinate counts representations of its negative by the opposite pair. For an integer \(m\ge0\), call the trio **\(m\)-tight** if
\[
 a+b+c=N+2m+1,\qquad
 T(A,B,C):=\#\{(x,y,z)\in A\times B\times C:x+y+z=0\}=m(m+1),
\]
and each coordinate consists exactly of the points of degree at most \(m\). These are the normalized models of [the all-threshold theorem, Theorem 2][Pair]: divide by the exact common period of order \(h\), setting \(m=M/h\). The converse lift also gives the model identities.

A **common slice** means a nontrivial proper subgroup \(K<G\) with exactly one partially occupied \(K\)-coset in each coordinate, all others being full or empty. There need not be any full cosets. A **punctured-periodic** set differs in one point, by addition or deletion, from a periodic set.

**Theorem.** If an \(m\)-tight trio satisfies
\[
 \min(a,b,c)\ge\max(2,2m+1),
\]
then at least one of the following holds.

1. \(G\) is cyclic and \(A,B,C\) are progressions of one generating difference \(d\), with initial points \(\alpha,\beta,\gamma\) satisfying \(\alpha+\beta+\gamma=(1-m)d\).
2. The trio has a common slice. For any such \(K\), its three partial cosets sum to zero in \(G/K\). With \(k=|K|\), write \(m=sk+r\), \(0\le r<k\). After translating to \(K\) with the three translating elements summing to zero, the partial slices form an \(r\)-tight trio in \(K\).

The converse to 1 holds with the stated sizes and size sum. For 2 the precise if-and-only-if construction is in §2. For smaller coordinates use §3. The proof of the common-subgroup assertion is in §§4–5 and the three companion lemmas: [incidence connectivity](connection.md), [equality inside the transform](proper-lift.md), and [one-point perturbations](punctures.md).

## 2. The marked quotient: exact composition rule

Suppose first that a tight trio has a common slice \(K\), with no large-size assumption. In the degree function for the first coordinate, only a pairing of two partial cosets can vary inside a \(K\)-coset; every other contribution is constant there. The exact degree test and the existence of the first partial coset therefore force the three partial cosets to sum to zero in the quotient. Choose representatives summing to zero and subtract them. The three partial slices \(A',B',C'\) now lie in \(K\), with sizes \(a',b',c'\). In \(Q=G/K\) denote the sets of full cosets by \(F_A,F_B,F_C\subseteq Q\setminus\{0\}\). Write
\[
 D_A(x)=r_{F_B,F_C}(-x),
\]
and likewise cyclically.

**Rule.** Given any nontrivial proper \(K<G\), an \(r\)-tight trio in \(K\) and these full-coset data, the assembled sets form an \(m\)-tight trio if and only if
\[
 \begin{split}
 |F_A|+|F_B|+|F_C|&=|Q|+2s-1,\\
 T(F_A,F_B,F_C)&=s(s-1),\\
 D_A(0)=D_B(0)=D_C(0)&=s,
 \end{split} \tag{1}
\]
and, for every nonzero \(x\in Q\),
\[
 x\in F_A\quad\Longleftrightarrow\quad
 D_A(x)<s\quad\text{or}\quad
 [D_A(x)=s\ \text{and}\ -x\notin F_B\cup F_C], \tag{2}
\]
with the same rule cyclically. No group splitting is required.

**Proof of descent and the rule.** On \(K\), the first degree is \(kD_A(0)\) plus the degree against \(B',C'\), which is between zero and \(k\). Both sides of the degree cut occur. Thus \(D_A(0)=s\), and the local cut is exactly at \(r\). The same applies in the other coordinates. In particular each partial size is at least \(r+1\), by an absent local point, and each pair of partial sizes sums to at most \(k+r\), by pigeonholing at a present local point. Therefore
\[
 3(r+1)\le a'+b'+c'\le \tfrac32(k+r),\qquad a'+b'+c'\equiv 2r+1\pmod k.
\]
The only possibility is \(a'+b'+c'=k+2r+1\): the lower bound exceeds \(2r+1\) and the upper bound is below \(2k+2r+1\). This proves the first identity of (1).

A triple using two partial cosets must use all three. Counting separately the triples with zero, one or three partial coordinates gives
\[
 m(m+1)=k^2T(F_A,F_B,F_C)+ks(a'+b'+c')+T(A',B',C').
\]
Hence \(T(A',B',C')\equiv r(r+1)\pmod{k^2}\). Both quantities lie in \([0,k^2)\), since local member degrees are at most \(r<k\). This proves the exact inner count and the second identity of (1). Any period in \(K\) of a partial slice would stabilize its whole original coordinate, so the inner trio is aperiodic.

At a nonzero quotient point \(x\) the first degree is
\[
 kD_A(x)+b'\,1_{\{-x\in F_C\}}+c'\,1_{\{-x\in F_B\}}.
\]
Each nonzero extra term is at least \(r+1\), and their sum is at most \(k+r\). This proves (2). Conversely these calculations in reverse establish every size, count and degree test. A period of an assembled coordinate must fix its unique partial coset, so belongs to \(K\); local aperiodicity then forces it to be zero. This proves the rule. \(\square\)

## 3. Reduction and classical base cases

The following steps complete the recursive description once the theorem is proved.

* Every size is at least \(m+1\), by an absent point in an opposite coordinate. For \(m\ge1\) and \(a<2m+1\), complement \(B,C\) while retaining \(A\). By [Dichotomy, §2][Dich] this is an equivalence with an \(m'\)-tight trio, \(m'=a-m-1<m\). It is its own inverse with the parameter updated. Permute coordinates as needed.
* At \(m=0\), if \(A=\{x\}\), choose any nonempty proper aperiodic \(B\) and set \(C=-x-(G\setminus B)\). This is exact: any \(y\ne x\) has \(y+B\not\subseteq x+B\) by aperiodicity. The converse is immediate from the degree rules.
* The progression branch is sufficient by the interval counts in [Dichotomy, §5][Dich], also valid at \(m=0\). Common-slice descent strictly decreases the ambient order, and a small-coordinate reduction strictly decreases \(m\) at fixed order. Thus the procedure terminates.

To prove the theorem at \(m=0\) with all sizes at least two, we have \(A+B=-(G\setminus C)\) aperiodic of size \(a+b-1\). Use [Kemperman's structure theorem as stated by Lev, Theorem C and the elementary types, pp. 6–7][KST]. For a proper nonzero subgroup in that theorem, \(A,B\) each have at most one partial coset for it, as does \(A+B\); aperiodicity forces exactly one for each and hence for \(C\). Otherwise the pair is elementary. Type I is excluded by size; type III would give a periodic sumset. In type IV the sumset is a coset minus one point. The underlying subgroup must be proper since \(c\ge2\), and gives a common slice. In type II the pair consists of progressions with the same difference. A nongenerating difference gives a common slice under its cyclic subgroup, since \(A,B,A+B\) are each contained in one such coset and are aperiodic. A generating difference gives the first alternative with the stated alignment by taking the negative complement of the sum interval.

## 4. Returning from a lossless transform

We prove a transfer fact without assuming the large-size regime. Suppose the original trio is tight, \(C\) is not punctured-periodic, and
\[
 P=A\cup B,\quad Q_1=A\cap B,\qquad (P,Q_1,C)
\]
is tight at the same parameter and has a common slice. Then so does \((A,B,C)\).

By the transform identity the number of zero-sum triples from \(A\setminus B,\ B\setminus A,\ C\) is zero. Thus where points of \(P\setminus Q_1\) are colored by their unique original coordinate, two such points summing to a negative of \(C\) must have the same color.

Choose a common slice \(K\) of the transformed trio. Its three partial slices form a tight trio by §2. Write \(Z\) for the partial slice of \(C\) in local coordinates. Since \(C\) is not punctured-periodic, \(|Z|\ge2\). We may require \(\langle Z-Z\rangle=K\): if this subgroup is smaller, apply [one-coset descent](connection.md) to the inner trio. It gives one partial coset for each inner coordinate under the smaller subgroup; the surrounding full and empty cosets stay full or empty after refinement. The new partial slice of \(C\) is \(Z\) up to translation and generates that subgroup by differences.

Let the partial coset labels of \(P,Q_1,C\) in \(G/K\) be \(p,q,z\), so \(p+q+z=0\). For an ordinary coset other than \(p,q\) both transformed sets are full or empty there. The only ambiguous type is full in \(P\) and empty in \(Q_1\). Its partner under \(x\mapsto-z-x\) is also ordinary. If the partner has both original coordinates full or both empty, the degree deciding each color is constant throughout the original coset, since all other slices of \(C\) are full or empty. If both cosets are ambiguous, all vertices of the two copies of \(K\) joined by the relations \(x+y+w=0,\ w\in Z\), must have the same color along each edge. This graph is connected: two-step moves generate \(Z-Z\), and every vertex has neighbors. Here and below origins can be chosen summing to zero with the chosen origin of \(Z\); even a self-paired coset can be treated using two copies. In either case there is no partial original coordinate on an ordinary coset.

If \(p=q\), this suffices by aperiodicity. Otherwise, on \(p\) the set \(Q_1\) is empty, and on \(q\) the set \(P\) is full, since \(Q_1\subseteq P\). In local coordinates let \(U,V\) be the partial slices of \(P,Q_1\), respectively. The colorable vertices are precisely \(U\) on \(p\) and \(K\setminus V\) on \(q\). Their relation graph \(x+y+w=0,\ w\in Z\) is connected by [the incidence lemma](connection.md) applied to the tight trio \((U,V,Z)\), negating the right-hand vertices. All these vertices consequently have a single color. That original coordinate has slice \(U\) on \(p\) and is full on \(q\); the other coordinate is empty on \(p\) and has slice \(V\) on \(q\). This is the claimed common slice.

## 5. Synchronized induction

For \(m\ge1\), if all three coordinates are punctured-periodic, the [one-point perturbation lemma](punctures.md) proves the common-slice conclusion. Otherwise designate a non-punctured-periodic coordinate \(C\). This condition persists under translations and complementation. If it is a progression of generating difference, [Dichotomy, §5][Dich] gives all three progressions and their alignment. Assume henceforth that it is not.

Induct on \(m\), breaking ties by decreasing \(a^2+b^2+c^2\) at fixed \(G,m\). The order-zero case is §3. Exchange \(A,B\) so \(a\ge b\); adjust translates of \(B,C\) oppositely to get \(1\le q=|A\cap B|<b\). This is possible since otherwise every nonempty overlap contains the entire translate of \(B\), making \(A\) periodic under \(B-B\) with \(b\ge2\).

If \(q\ge m+1\), apply [the transform equality lemma](proper-lift.md). Either the common slice is already obtained or \((P,Q_1,C)\) is \(m\)-tight with no loss of triples. In the latter case:

* If \(q\ge2m+1\), all three sizes stay in range, while the sum of their squares increases by \(2(a-q)(b-q)>0\).
* If \(m+1\le q<2m+1\), complement opposite \(Q_1\). The new parameter \(m'=q-m-1<m\), and the sizes are \(q,\ c-2m-1+q,\ a+b-2m-1\), all at least \(\max(2,2m'+1)\).

In either case induction supplies a common slice, not progressions, since \(C\) or its complement is still not a progression of generating difference. Complementing back if necessary preserves the common slice. Section 4 transfers it to the original trio.

If \(1\le q\le m\), first complement \(B,C\) opposite \(A\), giving parameter \(m'=a-m-1\). The first two sets now overlap in \(A\setminus B\) of size \(a-q\ge m'+1\), so the transform equality lemma again applies. An immediate common slice survives undoing the complementation. Otherwise we have a lossless transform with tight output
\[
 \bigl(G\setminus(B\setminus A),\ A\setminus B,\ G\setminus C\bigr).
\]
Complement opposite the middle coordinate and interchange the first two. This gives the tight trio
\[
 (A\setminus B,\ B\setminus A,\ C),\qquad m''=m-q<m .
\]
Both changed sizes are at least \(2m+1-q\ge\max(2,2m''+1)\). Induction gives a common slice, since \(C\) is not a generating progression. Return through the last complementation, use §4 for the lossless transform, and undo the first complementation. The common slice survives each step, completing the proof. \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1#S2.SS1
[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Dich]: https://github.com/blakestone-x/math/blob/9514fde985e107835b2e83d73b553347a9a2be4d/Kneser-Pollard/normalized-tight-trio-dichotomy-3396/theorem.md
[KST]: https://arxiv.org/pdf/math/0508179#page=6