# Efficient total domination on every cylinder: exact all-multiplicity classification

Two independent internal mathematical/source audits passed. No external peer review or first-priority claim.

## Source and scope

Moritz Wehrmann and Arie M. C. Koster, "Efficient total domination and related invariants in torus graphs", Discrete Applied Mathematics 389 (2026), 106–118, DOI 10.1016/j.dam.2026.03.047. Direct full text https://www.sciencedirect.com/science/article/pii/S0166218X26001964 , Section 6, first future-work paragraph explicitly identifies three unresolved problems for cylinder graphs P_m square C_n, m>=2,n>=3, among them characterizing those with an efficient total dominating set (ETD). This packet gives an internally audited resolution of the first of these and, further, determines existence for every exact positive neighborhood multiplicity. The separate total-domatic and injective-chromatic number questions are not claimed solved.

Dorota Kuziak, Iztok Peterin and Ismael G. Yero, "Efficient open domination in graph products", DMTCS 16(1) (2014), 105–120, DOI 10.46298/DMTCS.1267, full source https://dmtcs.episciences.org/articles/1267/download . Their Proposition 5.6 already proves the positive odd-height, circumference-divisible-by-four branch, and Sec.5 gives partial cylinder results (including width 2 and circumferences 3–7). The terminology efficient open domination, total perfect code, and efficient total domination is equivalent here. Their separate grid graph theorem and Wehrmann–Koster torus classification do not classify all cylinders.

Direct subsequent searches for Wehrmann/Koster and this exact cylinder problem, total perfect code and efficient open domination, and exact divisibility formulas found these sources but no full classification. Their newer arXiv:2606.27175v2 is about degree-three/complete multipartite signed Roman domination, rather than cylinder classification. Registered priority remains provisional; live repository source/title search on blakestone-x/math returned no Wehrmann–Koster cylinder result. The 2014 positive partial results are explicitly credited. The closed-neighborhood efficient domination problem is different and is not addressed.

## Theorem

Let m>=2,n>=3 be integers, G=P_m square C_n. For integer k>=1, a k-efficient total dominating set is a subset S with |N(v) intersect S|=k for every vertex v (open neighborhoods).

1. If m is odd, there is an ET1D set iff 4 divides n. There is always an ET2D set. There are no ETkD sets for k>=3.
2. If m is even, there is an ET1D set iff m+1 divides n, and there is an ET2D set iff m+1 divides n. The only ET3D case is m=2 (every n); the whole graph is then a solution. There are no ETkD sets for k>=4.

In particular the complete answer to the first of Wehrmann–Koster Section 6's cylinder questions is: 4|n for odd m, (m+1)|n for even m.

## Necessity by a scalar recurrence

Index rows i=1,...,m, columns j modulo n, extend membership variables f_{0,j}=f_{m+1,j}=0. The exact constraint is

 f_{i-1,j}+f_{i+1,j}+f_{i,j-1}+f_{i,j+1}=k.  (1)

Because n>=3 the two cycle neighbors are distinct, including n=3. Set s_i=sum_j f_{i,j}. Then

 s_{i-1}+2s_i+s_{i+1}=kn, s_0=s_{m+1}=0. (2)

The homogeneous solutions of (2) are (-1)^i(A+Bi); a particular solution is kn/4. Put L=m+1.

If m is even, L odd, boundary conditions uniquely determine

 s_i=kn c_i, c_i=(1-(-1)^i)/4+(-1)^i i/(2L), i=0,...,L.  (3)

In particular s_2=kn/L (valid m>=2), and s_1=kn(L-1)/(2L). For k=1,2, divisibility L|kn and gcd(L,k)=1 force L|n. For k=3 and m>=4, L>=5, s_1/n=3(L-1)/(2L)>1, impossible. For m=2 every vertex has degree 3, so k=3 is realized by the whole vertex set. k>=4 impossible at the boundary.

If m odd, L even, (2) has the unique scalar solution despite the alternating roots: s_0=0 fixes A=-kn/4 and s_L=0 fixes B=0. Thus every even row is empty, every odd row contains kn/2 selected vertices. k>=3 impossible. For k=1 the first row must satisfy f_{1,j-1}+f_{1,j+1}=1, since row2 is empty. Equivalently f_{1,j+2}=1-f_{1,j}. Any binary solution on a cycle therefore has period exactly four (and cannot also have period 1 or 2), so 4|n.

## Odd-height constructions

For k=1 and 4|n, let row1 have periodic word 1100, row2 all zero, row3 the complement 0011, row4 all zero, repeat. Each odd row has exactly one selected horizontal neighbor, and every even row has exactly one selected vertical neighbor. Both boundary rows are odd, so the zero virtual row contributes correctly. This is the known positive branch of Kuziak–Peterin–Yero Prop.5.6, reproduced for completeness. For k=2 at any n select precisely all odd rows; each selected or unselected vertex then has respectively two horizontal or two vertical selected neighbors. All boundary cases follow because m odd.

## Even-height construction by discrete waves

Assume L=m+1 odd and L|n. Choose integer h satisfying 4h congruent to -1 mod L; exists since L is odd. h is coprime to L. For j modulo n, define a(j)={h j/L}, where braces mean fractional part in [0,1). It is well defined with period L and hence n. Let c_i be (3) for k=1. For i=0,...,L, put

 f(i,j)=c_i+(-1)^i(a(j+i)-a(j-i)). (4)

The crucial binary property holds as follows. Define y=a(j+i)-a(j-i), so -1<y<1 and y congruent to 2hi/L modulo 1.

For even i=2r strictly between 0 and L, c_i=r/L, and 2hi/L congruent to -r/L modulo 1. Therefore y is either -c_i or 1-c_i. Formula (4) is c_i+y, hence binary.

For odd i=2r+1 strictly between 0 and L, c_i=(L-i)/(2L) in (0,1/2). Here 2hi congruent to (L-i)/2 modulo L because 4h=-1 modulo L and multiplication by 2 invertible modulo L. Thus y is c_i or c_i-1, and (4)=c_i-y is binary. At i=0,L, c_i=0 and both arguments of a coincide modulo L, so f vanishes as desired.

Let y_i(j)=a(j+i)-a(j-i). It satisfies the discrete wave equation

 y_{i-1}(j)+y_{i+1}(j)=y_i(j-1)+y_i(j+1),

as is checked by expanding four terms each side. Consequently (-1)^i y_i(j) has zero four-neighbor sum. The scalar c_i has four-neighbor sum 1 by (2) normalized. Therefore (4) satisfies (1) for k=1 at every vertex, including both boundary rows. This gives an explicit O(mn)-time certificate without optimization or recursion.

## Even-height disjoint translates and k=2

We detail the support shape of (4). Fix i. Let b=a(j-i), t={2hi/L}. Then a(j+i)={b+t}, so y=t when b+t<1 and y=t-1 otherwise. For even i, t=1-c_i, and f=1 exactly when b<c_i. For odd i, t=c_i and f=1 exactly when b>=1-c_i. Thus each selected row consists of a cyclic interval of precisely L c_i integer residues in the coordinate x=h j mod L (up to the fixed shift h i), consecutive in cyclic order, and repeated in the n/L blocks. The cardinality Lc_i is an integer and at most (L-1)/2 for every i=1,...,L-1.

Choose integer d modulo L with h d congruent to (L-1)/2 mod L. The indicator g(i,j)=f(i,j+d) is another ETD pattern. For any circular interval of integer length r<=(L-1)/2, its translate by (L-1)/2 is disjoint: the two directed start-point distances are (L-1)/2 and (L+1)/2, each at least r. Hence f and g have disjoint supports in every row, including their repeated mod-L copies. Their sum is binary and satisfies (1) for k=2. This completes the all-k existence classification.

## Independent finite diagnostic (not a proof dependency)

Given an initial binary row b and virtual zero row a, equation (1) uniquely forces the next row c_j=k-b_{j-1}-b_{j+1}-a_j; reject if any entry is not 0 or 1. After m updates require the last virtual row all zero. Enumerating initial rows exhausts every candidate, including even/odd n. For k=1, initial execution across m=2,...,12 and n=3,...,15 exactly agreed with the theorem. An additional checker can test all k=1,2,3 and the explicit closed form independently. Formula (4) uses exact residues and fractions with denominators 2L, so integer-only implementation is immediate.

No claim is made that every ETD solution is of form (4), that the number of solutions has been determined, or that the total domatic or injective chromatic numbers of cylinders have been resolved.

## Proof status

Two independent cold mathematical/source audits passed. No external review or Lean verification asserted. Source partial results credited.
