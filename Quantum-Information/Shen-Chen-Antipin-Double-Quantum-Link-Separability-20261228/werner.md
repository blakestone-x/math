# Exact separability polytopes for two Werner-twirled quantum links, including all unequal dimensions

## Source and prior scope

Yi Shen and Lin Chen, *Construction of genuine multipartite entangled states*, arXiv:1905.10505, J. Phys. A 53 (2020) 125302, Conjecture 9(ii), https://arxiv.org/pdf/1905.10505#page=6 , hypothesizes that the tensor product of any two bipartite entangled mixed states on AC1 and BC2 becomes genuinely tripartite entangled when C1 and C2 are grouped as party C. This broad conjecture has already been disproved in substance: Patricia Contreras-Tejada, Carlos Palazuelos and Julio I. de Vicente, arXiv:2106.04634, PRL 128, 220501 (2022), DOI 10.1103/PhysRevLett.128.220501, Theorem 1, https://arxiv.org/pdf/2106.04634#page=3, proves the isotropic PEN state on a tree biseparable whenever |E|≥dp/(1−p), p being visibility. The two-edge tree and d=2 give biseparability up to p=1/2, including p>1/3 where each edge is entangled. Hence no claim of first counterexample to Conjecture 9(ii).

The more precise Werner product threshold was studied by K. V. Antipin, *Construction of genuinely entangled multipartite subspaces from bipartite ones by reducing the total number of separated parties*, arXiv:2201.07918 (2022), https://arxiv.org/pdf/2201.07918#page=8, Eqs. (35)–(47). Using antisymmetric weight s, Eq. (42) provides the sufficient condition s1 s2>1/2 for genuine tripartite entanglement in equal link dimension d; it does not characterize the complete biseparable region. We give the exact threshold, even for distinct link dimensions, as a consequence of complete polytope classification of the entire independently Werner-twirled state family (allowing arbitrary classical correlations between the two symmetry-sector labels, not just product states).

Important prior: D. Chruściński and A. Kossakowski, *On multipartite invariant states I. Unitary symmetry*, arXiv:quant-ph/0601027v3 (2006), https://arxiv.org/pdf/quant-ph/0601027#page=9, Section III and Appendix Eq.(A.1), already introduce this double Werner twirl and give the same fixed equal-dimensional aligned two-versus-two swap-moment formulas and a PPT-equivalence assertion. We explicitly credit that family and fixed-cut mechanism. The distinct result is the complete convex hull over all three cuts after grouping C1,C2, its simple exact single facet and unequal-dimensional extension; the elementary fixed-cut proof below makes the dependencies and unequal dimensions explicit. Eggeling–Werner quant-ph/0003008 concerns U⊗U⊗U invariant tripartite states rather than two independent pair twirls. Recent Hexagon 2612.01438v1 concerns multipartite single-U permutation moments and dimension stability, a different symmetry family. Current repo exact searches 1905.10505,2201.07918 and broad Werner biseparable product returned zero at main f4cc8afe9f7bcee1271b88dba1af0acf03b44a34. Direct source and conventional targeted exact searches found the prior described above, no exact same all-three-cut facet. Direct specialty archives not exhaustively accessible; priority remains provisional.

## 1. Model and result

Dimensions d1,d2≥2; A,C1 each C^{d1}, B,C2 each C^{d2}. Define party C=C1⊗C2; the three physical parties for separability are A,B,C, not the four tensor factors. Let F1 be swap on A,C1 and F2 swap on B,C2. Define P_{i}^{(j)}=(I+(-1)^i F_j)/2, i∈{0,1}, where i=1 is antisymmetric. Write W_i^{(j)}=P_i^{(j)}/Tr P_i^{(j)}. All four sector dimensions strictly positive.

The independently Werner-twirled state family is the tetrahedron
ρ(q)=Σ_{i,j∈{0,1}} q_{ij} W_i^{(1)}⊗W_j^{(2)},
q_{ij}≥0, Σq_{ij}=1,
with tensor factors permuted into party order as appropriate. The independent U⊗U twirls on AC1 and BC2 are mixtures of local unitaries with respect to A,B,C (shared classical randomness, not global entangling operations). Twirling preserves every fixed bipartition separability, hence biseparability as convex hull of the three cuts. It preserves q_{ij}=Tr ρ P_i^{(1)}P_j^{(2)} and maps every state with these probabilities to ρ(q) by Schur's lemma. Conversely every ρ(q) is invariant under these twirls.

Let m=min(d1,d2), k=(m−1)/(m+1). Then:

**Theorem A. Exact biseparability.** ρ(q) is biseparable across A,B,C if and only if
 q11 ≤ q10+q01+k q00.                                 (1)
Outside this closed half-space it is genuinely tripartite entangled. Equality is biseparable. The six vertices of the biseparable polytope (coordinate order 00,10,01,11) are
 (1,0,0,0), (0,1,0,0), (0,0,1,0),
 (0,1/2,0,1/2), (0,0,1/2,1/2),
 ((m+1)/(2m),0,0,(m−1)/(2m)).
Moreover the diagonal-independent witness inequality (1) holds for every biseparable state whatsoever, whether invariant or not; it becomes sufficient precisely in the invariant family.

**Theorem B. Complete fixed-cut classification.** The condition for A|BC is exactly q11≤q01 and q10≤q00; for B|AC exactly q11≤q10 and q01≤q00. To express C|AB, introduce swap expectations
a=Tr ρ F1=q00+q01−q10−q11,
b=Tr ρ F2=q00+q10−q01−q11,
c=Tr ρ F1F2=q00+q11−q10−q01.
Then C|AB separability iff
 c≥0, a≥c/m, b≥c/m, q_{ij}≥0.
Equivalently in (a,b,c) its polytope is the convex hull of
 (0,0,0),(1,0,0),(0,1,0),(1,1,1),(1/m,1/m,1).          (2)
All conditions in Theorem B refer to normalized sector tetrahedron so Σq=1 automatic.

## 2. Fixed singleton-leaf cuts

Suppose a general state separable across A|BC. Condition on the two commuting projections P_j^{(2)} on B,C2, which are entirely on the BC side. For each outcome j of nonzero weight q0j+q1j, the normalized conditional state remains A|BC separable, because projection acts locally to this bipartition. Reducing to AC1 preserves separability. For any product density σ_A⊗τ_C1, swap expectation equals Tr στ≥0; hence antisymmetric probability ≤1/2, also for separable mixtures. Therefore q1j≤q0j, including trivial zero outcome. Conversely if these inequalities hold, write ρ(q) as mixture over j with weight q0j+q1j, using on AC1 a Werner state of antisymmetric weight s_j=q1j/(q0j+q1j)≤1/2 and on BC2 W_j^{(2)}. A Werner state of antisymmetric weight s≤1/2 is separable: twirl a product of pure vectors having squared overlap 1−2s, possible in dimension≥2. Thus each mixture term A|BC separable. This proves leaf cut condition. Swap A,B for second cut.

## 3. Grouped central cut: exact pure-product swap inequalities

A general C|AB-separable state is a convex combination of pure projectors on vectors |X⟩_{AB}⊗|Y⟩_{C1C2}. Choose orthonormal bases identifying C1 with A and C2 with B. Coefficient arrays X,Y are complex d1×d2 matrices, normalized ||X||_F=||Y||_F=1. By direct swap trace identity,
 a=Tr(XX* YY*)=||X*Y||_F²,
 b=Tr(X*X Y*Y)=||XY*||_F²,
 c=|⟨X,Y⟩_F|²=|Tr(X*Y)|²=|Tr(XY*)|².
For b, the actual B reduced matrix in standard vectorization is (X*X)^T and similarly Y; trace of product of their transposes is the same real trace by cyclicity. Thus formulas valid over the complex field, no hidden real assumption or conjugation swap. The c formula follows because F1F2 exchanges the complete two-factor AB and C1C2 systems in the fixed bases.

Each of X*Y and XY* is square with rank at most m. For any square complex rank-r matrix M, |Tr M|≤||M||_1≤√r||M||_F, by the trace-norm dual bound or singular-value decomposition and Cauchy–Schwarz. Apply to the two matrices to obtain c≤ma and c≤mb. Also 0≤c≤1 by Cauchy–Schwarz. Convexity extends these linear inequalities to every C|AB separable state. No PPT implication or unknown Werner separability theorem invoked.

Now show these are sufficient after twirling. Invert the coordinate transformation:
q00=(1+a+b+c)/4,
q10=(1−a+b−c)/4,
q01=(1+a−b−c)/4,
q11=(1−a−b+c)/4.
Hence q≥0 implies c≤1 (q10+q01=(1−c)/2), |a−b|≤1−c, and a+b≤1+c. Assume c≥0,a,b≥c/m. Choose a real z satisfying
max(c/m,(a+b−1+c)/2) ≤ z ≤ min(c,a,b).
The interval is nonempty: c/m≤c,a,b; (a+b−1+c)/2≤c follows a+b≤1+c; its value ≤min(a,b) follows |a−b|≤1−c. Define α=a−z≥0, β=b−z≥0. Then α+β≤1−c. If c>0, point (z,z,c) equals c times a point on segment between (1/m,1/m,1) and (1,1,1), since z/c∈[1/m,1]. If c=0, z=0. The residual (α,β,0) is realized by weights α,β of (1,0,0),(0,1,0) and weight 1−c−α−β of (0,0,0). This constructs the convex representation (2), also valid at c=1.

All five vertices are realized by actual pure product across C|AB before twirl. Use matched/disjoint computational basis choices for X,Y to obtain (1,1,1),(1,0,0),(0,1,0),(0,0,0): choose both X,Y product matrices, matching either, both, or neither local coordinate. For (1/m,1/m,1), choose X=Y=m^{-1/2} times the rectangular matrix with m leading diagonal ones and zeros elsewhere, corresponding to maximally entangled rank-m states within AB and within C1C2, but independent across grouped C cut. Both Gram reduced overlaps equal 1/m and c=1. Thus twirls of these actual products are separable across the grouped cut and realize every point of the polytope.

## 4. Convex hull across all cuts

Necessity of (1): for A|BC leaf cut q11≤q01 and for B|AC q11≤q10, already stronger. On C|AB use a+b≥2c/m and c≤1. Multiplying the desired inequality by 4, its left-hand deficit is
4[q11−q10−q01−kq00]
 = −(1+k)−(1+k)(a+b)+(3−k)c
 ≤ −(1+k)+c[(3−k)−2(1+k)/m].
For k=(m−1)/(m+1), the bracket equals 1+k, making upper bound (1+k)(c−1)≤0. Thus inequality holds in every cut and hence convex mixtures. Alternatively evaluate on the five exact central-cut vertices. It is sharp because the matched rank-m vertex saturates.

Sufficiency: intersect normalized nonnegative tetrahedron with the one half-space (1). Exactly one of the four tetrahedron vertices, the all-11 vertex, lies outside. All other three vertices remain; the cutting plane intersects the three edges joining the removed vertex to the other three. This yields the six claimed vertices, with exact intersection q11=1/2 on the edges to 10 or 01 and q11=k/(1+k)=(m−1)/(2m) on edge to 00. For an explicit algebraic decomposition rather than relying on polytope geometry, distribute q11 across the three capacities q10,q01,kq00 (possible by inequality). A contribution x≤q10 uses weight 2x of (0,1/2,0,1/2), a contribution y≤q01 uses 2y of (0,0,1/2,1/2), and a contribution z≤kq00 uses weight (1+1/k)z of central edge vertex. These remove exactly the allocated 11 mass and no more than available other masses. Remaining mass is mixture of the three base vertices, since all coordinates nonnegative. All weights sum to one. Every vertex is biseparable: base vertices 00,10,01 have at least one normalized symmetric Werner factor separable (antisymmetric weight zero), so isolate corresponding leaf party; mid-edge vertices have one Werner factor antisymmetric weight 1/2 (separable) and the other antisymmetric weight 1; the central vertex from Section 3 is C|AB separable. Exact constructive classification follows.

## 5. Consequences for product Werner links

Let each link independently be Werner with antisymmetric probability s,t∈[0,1]. Then q11=st, q10=s(1−t), q01=(1−s)t, q00=(1−s)(1−t). Theorem A simplifies to

**GME iff (2m+4)st > 2(s+t)+m−1.**

Equality belongs to biseparable regime; no ambiguity about threshold. This is complete for all two-link Werner products, including when either link separable (s≤1/2 or t≤1/2), extreme pure antisymmetric/symmetric endpoints, and arbitrary d1,d2.

For equal antisymmetric weights s=t the exact critical value is
s_*(m)=[2+√(4+(2m+4)(m−1))]/(2m+4).
For m=2 this is (1+√3)/4≈0.6830127. As m→∞ it increases to 1/√2 (monotonicity directly from k increasing and q00≥0). Antipin Eq.(42) gives sufficient st>1/2, strictly weaker than exact region at each finite m. Example m=2,s=t=69/100: st=4761/10000<1/2, while 8st−2(s+t)−1=488/10000>0. Thus genuine entanglement certified beyond old sufficient threshold without numerical procedures.

For any m≥2, choose s=t=3/5. Both Werner factors entangled because antisymmetric weight >1/2 (any separable state has swap expectation≥0), while joint product satisfies (1) strictly. A direct biseparable decomposition uses 2 st of the two A/B facet midpoint states in equal shares, remaining base weights s(1−s)−s²/2=3/50 each on 10 and 01, and (1−s)²=4/25 on 00; total 18/25+3/25+4/25=1. This is an illustrative explicit counterexample; not claimed as first disproof of Shen–Chen conjecture, prior PRL already gives two qubit examples. For two-qubit Werner state locally equivalent to isotropic visibility p, s=(1+3p)/4, the exact equal threshold is p_*=(4s_*−1)/3=√3/3, whereas PRL sufficient biseparability through p=1/2 is distinct earlier partial bound.

For Antipin's p convention Eq.(35), namely (I+pF)/(d²+pd) with p∈[-1,1], s=(d−1)(1−p)/(2(d+p)). This conversion is exact and valid independently for each link. The antisymmetric-weight formulation avoids dimension-specific notation confusion.

## Verification and limits

Pure-state matrix trace identities, complex trace-norm inequality, exact fixed cuts, explicit convex weights and boundary examples are algebraic. Mixed states across each cut reduce to convex hulls of pure products finite-dimensional; no closure assumptions beyond standard compact separable sets. Two independent internal mathematical/source reviews passed; external review and priority provisional. This is theoretical quantum-information mathematics; no physical experiment, general multipartite state classification, network-entanglement resource theory statement, all arbitrary states, or full PPT-mixture equivalence claimed. Antipin's sufficient region, Chruściński–Kossakowski's fixed-cut framework, Werner twirled separability and Contreras-Tejada–Palazuelos–de Vicente's prior negative answer expressly credited. Priority provisional, not a separate first solution of broad original conjecture.
