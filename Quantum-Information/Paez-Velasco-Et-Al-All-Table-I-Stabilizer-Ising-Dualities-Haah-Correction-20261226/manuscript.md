# All-size stabilizer/Ising dualities by labelled Pauli relation spaces, with a Haah size-condition counterexample

**Research manuscript, independently internally audited; publication priority and external peer review remain provisional.** We prove all seven previously unproved structural dualities in the intended domain of Páez-Velasco–Schilling–Scalet–Verstraete–Capel, Conjecture 1, Table I, and identify a false arithmetic description of the Haah domain. The two-chain Haah statement is true exactly at the sizes with four-dimensional ground space. The more expansive printed arithmetic condition is false. The proofs are algebraic unitary-equivalence statements, not physical locality or experimental implementation claims.

## 1. Primary source, theorem and prior art

Pablo Páez-Velasco, Niclas Schilling, Samuel O. Scalet, Frank Verstraete and Ángela Capel, *Efficient and simple Gibbs state preparation of the two-dimensional toric code via duality to classical Ising chains*, Phys. Rev. Research **8**, 023277 (2026), DOI 10.1103/sbxq-sqvp, arXiv:2508.00126v2, Definition 1 and Conjecture 1, Table I, Appendix C, give a polynomial-depth two-local Clifford conjugation for the 2D toric code. They conjecture the analogous exact Hamiltonian conjugations for seven further models, supported by finite-size tableaus. Here we establish these dualities for arbitrary sizes in their model domains, using labelled relation kernels rather than reproducing the detailed gate output of one elimination algorithm.

The precise conclusion of their Definition 1 is a polynomial-depth unitary taking the entire Hamiltonian to its dual, not merely equality of a ground energy or a partition function. We prove the stronger term-by-term correspondence, preserving every coupling, hence it holds for arbitrary real couplings. Their Definition 1 permits two-qubit gates and polynomial depth, not geometric locality or constant depth. Our source input models follow the published figures and the authors' concrete supplemental tableau builders at https://github.com/pablopaezv/Pauli_String_Diagonalization, especially the color and rotated-surface coordinate builders. Several prose typographical slips are clarified below.

The standard simultaneous diagonalization of commuting Pauli operators by polynomial Clifford circuits is credited, including the source's own procedure and E. van den Berg and K. Temme, *Circuit optimization of Hamiltonian simulation by simultaneous diagonalization of Pauli clusters*, Quantum 4, 322 (2020); S. Aaronson and D. Gottesman, Phys. Rev. A 70, 052328 (2004). Prior weaker partition-function dualities are in *Universality Classes of Stabilizer Code Hamiltonians*, arXiv:1907.04180 (source Ref. [25]), including the corresponding 3D toric, X-cube and low-degeneracy Haah systems. J. Haah, *Commuting Pauli Hamiltonians as maps between free modules*, arXiv:1204.1063, Example 7 and Corollary 9.1, gives the exact cubic-code ground degeneracy formula used below. We do not claim these standard inputs as new. Conventional search on 26 December 2026 found the source paper, authors' code and the prior partition-function work, but no proof of the fully labelled Table I all-size dualities or of the specific L=341 correction; priority remains unconfirmed.

## 2. The relation-kernel criterion

For an ordered commuting list P_1,…,P_m of Hermitian Pauli involutions on N qubits, assume there is no product −I. Define its binary relation space
 R(P)={c∈F₂^m : ∏_i P_i^{c_i}=I}.
The absence of −I implies that R(P) is exactly the left kernel of the binary symplectic support matrix of the ordered list. If the operators are CSS, consisting of positive X-only or Z-only strings, and commute, there is never a product −I: reorder the selected products into pure X and pure Z types, with no phase because they commute across types; a scalar product requires both supports zero, in which case the product is +I. The kernel is the direct sum of the relation kernels of the X-type list and the Z-type list, since zero total symplectic support requires each of these disjoint coordinate supports zero separately.

**Lemma.** Suppose P and Q are two such lists on the same N qubits, with matched row labels and identical R(P)=R(Q). There is a polynomial-size Clifford circuit U sending each P_i to Q_i by conjugation, simultaneously. In particular if Q is diagonal, any Hamiltonian −Σ J_i P_i is poly-depth dual to −Σ J_i Q_i, with unchanged arbitrary J_i∈R.

**Proof.** Use standard simultaneous Pauli diagonalization by a Clifford circuit for each list as needed. Then the P_i become (−1)^{s_i} Z^{v_i}, and Q_i become (−1)^{t_i} Z^{w_i}, with v_i,w_i∈F₂^N. For c in their common support relation space, both sign sums vanish (no −I). Therefore the sign vectors s,t represent linear functionals on the spans of the respective v_i,w_i. Extend the linear functional with values s_i to all F₂^N; conjugating by an X string implementing it removes all the s_i, and similarly t_i from the other list. Equivalently one can sign-correct after choosing independent generators. Define the linear map v_i↦w_i on their span; equality of the left kernels makes it well-defined, injective and onto the second span. Extend it to an invertible linear map of F₂^N by extending bases. Gaussian elimination factors this matrix into O(N²) elementary column additions and swaps, implemented on Z-supports by CNOT and SWAP gates. Compose these with the diagonalizers and sign corrections. The construction uses polynomially many two-local gates and can be computed from binary matrices by polynomial-time linear algebra (the source already supplies a polynomial simultaneous diagonalizer). This proves the lemma. No row multiplication is implemented as a physical change of an individual Hamiltonian coefficient; row algebra is used only to identify the relation space. ∎

For convenience define the m-row, (m−1)-column boundary-field chain matrix T_m, for m≥2, by
 v_1=e_1, v_j=e_{j−1}+e_j (2≤j≤m−1), v_m=e_{m−1}.
Its rank is m−1 and its left kernel is exactly span of the all-ones vector: solve the column conditions c_j+c_{j+1}=0, or note the first m−1 rows form an invertible bidiagonal matrix. It represents the Ising chain on m−1 spins with one field at each end. For m=1 use the 1×0 matrix (the lone row is zero, giving a constant term). We retain free qubits as unused columns to ensure equal total Hilbert-space dimension.

## 3. Three-dimensional toric code (Table I; Appendix C.2)

Let L≥2, with oriented positive-axis edges in the cubic periodic L×L×L lattice, one qubit per edge. In the L=2 case parallel edges with the same endpoints remain distinct, as in the source lattice builder. There are V=L³ vertices, E=3V edges, 3V plaquettes; star X terms at vertices and plaquette Z terms on four edges of each elementary face. Stars and plaquettes commute because their supports intersect in zero or two edges.

The binary star support matrix is vertex-edge incidence. A star relation requires that vertex coefficients agree at both endpoints of every edge, hence all agree since the lattice graph is connected. Therefore star relation dimension is exactly 1, and the star terms can be represented by T_V on V−1 independent classical spins.

Let M be the (3V)×E plaquette-edge binary incidence matrix; the plaquette relations are its left kernel. Choose a maximal independent collection of columns of M, delete all other columns and call the matrix M_b. The left kernel is unchanged since every deleted column is a linear combination of selected columns. This preserves row and column sparsity: each row has at most four ones, each column at most four ones. The resulting classical plaquette Hamiltonian thus has interactions on at most four spins, each spin in at most four interactions; its interaction graph has maximum degree at most 12. This is exactly the bounded-degree local-model property requested by Table I and Appendix C.2. We do not assert that it is a nearest-neighbor 3D Ising model, which the source expressly does not identify.

For the dimension, rank M equals E−V+1−3=2V−2. Indeed over F₂ the cycle space of a connected graph has dimension E−V+1. Elementary square boundaries are cycles, and quotienting the cycle space by them gives the three independent winding parities of the cubic torus. An elementary demonstration is to decompose a cycle into closed walks: any two consecutive steps along different coordinate axes can be interchanged modulo an elementary square, even with negative directions, and reverse consecutive steps cancel. Sorting the steps by axis then gives a sum of full straight-coordinate periodic loops; moving such a loop through a transverse coordinate changes it by a sum of square boundaries. Finally the three winding parities vanish on every square and distinguish these loops. This works with the directed edge labels at L=2 as well. Equivalently it is the first homology of the cubical three-torus over F₂. Hence rank M=2V−2. In particular the combined target T_V⊕M_b uses (V−1)+(2V−2)=3V−3 spins, leaving three free ones, matching the source's degeneracy count.

The CSS left kernels coincide by construction, yielding the exact labelled poly-depth duality by the lemma. The proof also provides a uniformly sparse bounded-degree model at every L, not just the finite numerics. Standard high-temperature Gibbs sampling therefore transfers when the coupling magnitudes are bounded independently of size. No low-temperature 3D sampler is established.

## 4. Honeycomb color code (Table I; Appendix C.3)

Use the author's actual coordinate convention from color_honeycomb_matrices: put M=2(L+1) (L≥0). Qubits are labelled by row r∈Z_M and column c∈Z_{2M}; there are 2M² qubits. Plaquette labels are (r,c) with c≡r mod2, there are M² plaquettes, and its six qubits are the Cartesian product of rows r,r+1 with columns c−1,c,c+1, all coordinates periodic. There is a positive X term and a positive Z term on each such plaquette. At M≥2 this matches the authors' staggered support construction; overlaps of any two supports are even, since same-row plaquettes overlap in two qubits per common column pair and adjacent-row face centers have opposite parity, overlapping in zero or two common columns. For M=2, the row pairs are the same and overlaps remain even.

Let q_{r,c}∈F₂ be coefficients of an X-type relation or of a Z-type relation. The underlying face-incidence matrices are identical. At a qubit (r,c) with c≡r, the incident faces are (r,c), (r−1,c−1), (r−1,c+1), hence
 q_{r,c}+q_{r−1,c−1}+q_{r−1,c+1}=0.                                              (1)
At (r−1,c), the incidence equation instead reads
 q_{r−1,c−1}+q_{r−1,c+1}+q_{r−2,c}=0.                                              (2)
Subtracting gives q_{r,c}=q_{r−2,c}. Thus for each c, all admissible r (one parity) have the same value z_c, even at M=2. Equations (1)–(2) then reduce to
 z_{c−1}+z_c+z_{c+1}=0, with c periodic mod2M.
This second-order recurrence has exactly period three for any nonzero solution: z_{c+2}=z_{c−1}, and initial two bits determine the whole sequence. Consequently if 3∤M, every relation is zero. If 3|M, there are exactly two independent relations, with coefficients constant on the three c-mod-3 classes and the three values summing to zero. Each class contains h=M²/3 face labels.

If 3∤M, both X and Z lists are independent, all 2M² terms can be mapped to single fields on 2M² qubits. Since M=2(L+1), this is precisely L mod3=0 or1 in the source.

If 3|M, handle the two lists separately. Order the h−1 retained rows of class 0, all h rows of class 1, and h−1 retained rows of class 2; choose one omitted row each from classes 0 and 2. Write m=M²=3h. The rank m−2 and relation kernel established above mean that in the corresponding diagonal model the retained rows may be the identity rows e_1,…,e_{m−2}, with the omitted class-0 row equal to the sum of the first (2h−1) rows and the omitted class-2 row equal to the sum of the last (2h−1) rows. The two resulting relations are exactly class0+class1 and class1+class2, so this is the block I and two dependent rows of Appendix C.3.

To obtain the desired lasso interaction graph, replace each retained row e_j by e_{j−1}+e_j for j≥2 and e_1 by itself, an invertible column change on the m−2 spins. The first omitted row telescopes to e_{2h−1}, and the second telescopes to e_{h−1}+e_{m−2}. Thus the Hamiltonian is an ordinary nearest-neighbor path with a field at its first spin, a field at its spin 2h−1, and one extra edge from its last spin to the interior spin h−1. This is precisely a lasso Ising chain as in Fig. 22 and Appendix C.3, up to relabeling of the arbitrary interaction coefficients. The same construction yields a second disjoint lasso for the other Pauli type. Four free spins remain. The lemma proves the exact labelled duality for all L mod3=2. The dimension counts here use the correct row totals M²=4(L+1)² per type; the printed omission of the exponent 2 in one Appendix C.3 sentence is not a mathematical restriction.

## 5. Rotated surface code with open boundaries (Table I; Appendix C.4)

Use the model specified by the source Fig. 23 and the supplemental rotated_surface_matrices builder: vertices (x,y)∈{0,…,L}², L² interior squares with lower-left coordinate (x,y) for 0≤x,y<L. Red squares have x+y even and support positive X terms; blue squares odd and support positive Z terms, each on its four corners. Additional X terms are on vertical boundary edges adjacent to a blue interior square, and Z terms on horizontal boundary edges adjacent to a red interior square. These are external half-plaquettes of the opposite checkerboard color to the interior square (Fig. 23; the prose identifying the boundary edge with a square is ambiguous, while the figure and code are explicit). There are precisely 2L such edge terms across all four sides: for even L each side has L/2; for odd L the horizontal sides have ceil(L/2) and the vertical sides floor(L/2) with the stated corner coloring. Thus there are L²+2L=(L+1)²−1 terms on (L+1)² qubits. All opposite Pauli supports meet in an even number of vertices: interior squares share either zero or two vertices when opposite colors, boundary terms meet opposite-color interior squares in two vertices or zero, and chosen vertical X and horizontal Z boundary terms never share a corner (at a corner with blue interior the vertical term is chosen, with red interior the horizontal term is chosen). This verifies commutation.

For each color separately, in any relation the coefficients of diagonally adjacent interior squares of that color agree, because the common vertex lies strictly inside the lattice and has exactly those two same-color plaquettes. The same-color diagonal-adjacency graph of the L×L array is connected for L≥2: move diagonally stepwise towards the top row, choosing the horizontal step to remain in the array; the top-row cells of a fixed parity are connected by two-step diagonal excursions through the next row. For L=2, a same-color top-row cell may have no other of that parity and this still gives connectivity.

At a top or bottom boundary vertex incident to a red square, there are no red boundary half-plaquettes on that horizontal side. For L≥2 choose a noncorner vertex of a red square on the top row, which is possible since both colors occur there. Such a vertex contains exactly one red interior square and no red boundary term. Its relation equation forces this coefficient zero. All red interior coefficients are therefore zero by connectivity. Similarly choose a noncorner vertex of a blue square along a vertical side (no blue vertical boundary terms) to force all blue interior coefficients zero. With these zero, every remaining selected red vertical edge term or blue horizontal edge term has a vertex containing no other same-color boundary term (the selected intervals alternate along the side and distinct parallel sides are disjoint). Hence each coefficient is zero. For L=1 the single red square and two disjoint blue horizontal edges are directly independent within each type. The CSS relation space is therefore zero for every L≥1. The lemma maps all terms to independent single-site classical fields, leaving exactly one free qubit. This is the all-size duality of Appendix C.4. If instead one literally chose same-color interior edges on the boundary, this would not in general give the commuting source model.

## 6. Cylindrical X-cube code (Table I; Appendix C.6)

Use the periodic x,y directions of period L≥2 and z=0,…,L open, with one qubit per edge. There are 3L³+2L² edge qubits. Cube X terms are on twelve edges of the L³ elementary cubes. At each interior vertex v=(x,y,z), 1≤z≤L−1, three cross Z terms B,C,D act on the four incident edges in the yz,xy,xz planes respectively. These commute with cube checks: a cross at a corner of a given cube meets its edges in two directions or none. There are L²(L−1) interior vertices with three terms each.

Write p(x,y,z) for coefficients of a cube relation, with slice z=0,…,L−1 indexed by lower cube height. At each horizontal x-edge in the bottom z=0 slice the cube coefficients on its two incident cubes agree, forcing p(x,y,0)=p(x,y−1,0). At each bottom horizontal y-edge similarly p(x,y,0)=p(x−1,y,0). Thus the bottom slice is constant. At an interior horizontal x-edge at height z, the coefficient condition sums the two cubes in each adjacent slice z−1,z around that edge. If the lower slice is constant, its two contributions cancel, again imposing equality along y for the upper slice. The analogous y-edges impose equality along x. Induction shows every slice constant; the vertical-edge or top-edge conditions are then automatic (four corners in one constant slice for a vertical edge, two equal coefficients at top). Therefore cube relation space consists of independent all-ones relations in the L slices. Each slice with m=L² cubes maps to T_m on m−1 spins, giving L decoupled Ising chains exactly as in Table I.

For cross relations write b(v),c(v),d(v) for coefficients of B,C,D. Every vertical edge touches interior vertices at one or both endpoints, and receives only B and D contributions. Set b+d zero at the excluded boundary vertices by convention; the edge condition says b+d is constant along z for each x,y column and the endpoints are zero. Thus b=d at every interior vertex. Along horizontal x-edges the constraint is equality of c+d at neighboring x positions (C and D are the two crosses containing the x-axis). Along horizontal y-edges it is equality of b+c at neighboring y positions. Since b=d, these both say h=b+c is constant in each xy slice. Conversely these conditions guarantee zero on every edge. Thus at each slice the entire relation space is
 b_j=d_j, c_j+d_j=h all j, with arbitrary bits b_j and one bit h,
 where j enumerates M=L² vertices in that slice. The dimension is M+1, rank 2M−1, and there is no coupling of relation spaces between distinct slices.

A representative diagonal block for a slice uses 2(M−1)+1 spins with binary coordinates u_j,v_j (1≤j<M) and w. Assign its row supports
 B_j=u_j, C_j=v_j, D_j=u_j+v_j  for j<M,
 B_M=w, C_M=Σ_{j<M} v_j, D_M=w+Σ_{j<M}v_j.                                           (3)
Here names u_j,v_j,w also denote unit support vectors. To check the left kernel, the u_j column enforces b_j=d_j, the v_j column enforces c_j+d_j=c_M+d_M, and the w column enforces b_M=d_M. Thus (3) exactly realizes the previously derived relation space. This is the D blocks of source Eq. (C3), with the second column in each pair used in the two dependent final rows, up to row ordering. Change columns invertibly by u_j→u_{j−1}+u_j and v_j→v_{j−1}+v_j, where u_0=v_0=0, and w unchanged. The sum of the v_j telescopes to v_{M−1}. Every interaction now acts within one site or two adjacent sites in the chain of two-spin blocks (u_j,v_j), with last single spin w. This is exactly the nearest-neighbor one-dimensional structure in Appendix C.6, with L−1 independent slices. It has fixed local state-space size 4 (last site 2), even though some terms contain four binary spins across adjacent blocks.

The total active classical spins are
 L(L²−1)+(L−1)(2L²−1)=3L³−2L²−2L+1.
Subtracting from 3L³+2L² leaves 4L²+2L−1 free spins, agreeing with the source's boundary degeneracy. The lemma now proves all-size exact labelled duality of the cylindrical X-cube model, without assuming any periodic-z counterpart.

## 7. Stabilizer-only subsystem toric model (Table I; Appendix C.7)

On the cubic periodic lattice of even L≥2, place qubits on all 3L³ edges. Color cubes red if the sum of the lower corner coordinates is even, blue otherwise. Take the twelve-edge X term on every red cube and the twelve-edge Z term on every blue cube. Opposite-color cubes overlap in an even number of edges (face adjacency gives four common edges; edge-only adjacency is same color; vertex-only gives none), verifying commutation, including L=2 when different incidences may occur in parallel but counts stay even.

For a pure red-cube relation, every physical edge lies on precisely two red cubes in its four incident cubes, and its parity condition equates their coefficients. The analogous condition holds separately for blue. The neighbor graph of same-color cubes paired in this way has edges between lower corners that differ by ±e_i±e_j, i≠j (choose the coordinate axes transverse to the physical edge). These vectors generate the even-sum parity sublattice in Z³: e_i−e_j moves counts between axes and (e_i+e_j)+(e_i−e_j)=2e_i changes an axis by two. Modulo an even L, they are therefore transitive on each parity class. Consequently each color has exactly one independent relation, the all-ones relation; its number of terms is m=L³/2. Use T_m separately for each type. There are 2(m−1)=L³−2 active spins and 3L³−(L³−2)=2(L³+1) free spins. By the lemma this produces the exact two decoupled Ising-chain duality for all even L.

## 8. Commuting-check subsystem toric model (Table I; Appendix C.8)

Use exactly the subset of checks defined in the source, not the full subsystem Hamiltonian. On each red cube, take the three-edge X operators at its four corners of odd local parity relative to the lower cube corner. On each blue cube take the three-edge Z operators at its four corners of even local parity. In both cases the participating vertex has odd global coordinate parity. A check at vertex v contains the three incident cube edges in its octant; it acts on the three physical edge qubits along the corresponding positive or negative coordinate directions at v. This interpretation follows source Fig. 30 and the definition of V_1^b,V_2^b.

Every edge has a unique odd endpoint because L is even. Thus different odd vertices' check supports are disjoint; it suffices to analyze one fixed odd vertex. There are four red-cube octants and four blue-cube octants incident at this vertex, each family characterized by one parity of the three axis-direction signs. Two octants in the same family have either identical signs or differ by exactly two signs, so distinct same-type octants share exactly one edge. Opposite parities differ by one or three signs, so red and blue supports share either two or zero edges. Hence the checks commute, even locally.

For one fixed vertex and one color there are four three-edge rows on six incident edge qubits. Each of the six columns corresponds to a fixed coordinate direction and is contained in exactly two of the four rows. Moreover each pair of distinct rows shares exactly one column; thus the column-incidence matrix is precisely the incidence of the complete graph on four rows. Its left kernel consists of the all-ones relation alone by connectivity. There are no additional relations across vertices since their supports are disjoint, nor across Pauli types by CSS. Therefore each odd vertex and each of the two colors gives an independent block of four terms with rank three and sole all-ones relation. There are L³/2 odd vertices, so L³ independent blocks.

For any four such terms, a 4×3 target block may be T_4, representing a three-spin chain with both end fields, or equivalently three single-spin fields and one three-spin product: both have the same sole all-ones relation, and one invertible column change relates them. The source finite tableau described in Appendix C.8 is the latter star column pattern, and the prose identifies the former chain. The lemma gives both representations exactly. They use 3L³ spins (no free spin), with every block of four terms coming specifically from one vertex and one color, which also resolves the source's unidentified grouping. This yields the all-size duality.

## 9. Haah's cubic code: exact domain, and a counterexample to its arithmetic description

The source Appendix C.5 restricts Haah's cubic code to sizes at which its all-positive unit-coupling Hamiltonian has exactly four ground states. It then tries to describe these as odd L not divisible by 4^p−1 for every p≥2. The actual-degeneracy restriction is the right condition for the claimed two-chain model; the proposed arithmetic description is too broad.

On the periodic cubic lattice with two qubits per vertex, there are N=2L³ qubits and exactly N checks, half of X-type and half of Z-type, with standard cubic-code-1 supports as in the source Fig. 26. The all-ones relation in each type always holds: translating one cube check over all cubes covers each qubit an even number of times (four times for regular sizes), hence identity. For positive CSS commuting checks, ground energy with unit positive coefficients is attained by their joint +1 space of dimension 2^{N−rank}. To justify nonemptiness and multiplicity, choose rank-many independent generators; the joint +1 projector is the average of the 2^{rank} products of generators. Every nonidentity Pauli has trace zero, only identity contributes 2^N, so projector rank=2^{N−rank}. All remaining checks are products with positive phase. Thus when this dimension is exactly four, the complete relation space has dimension two. Its two known all-ones relations on separate types are independent, so there are no other relations.

It follows immediately from the lemma that both lists, each of m=L³ terms, map to separate T_m chains, leaving exactly two free qubits, for EVERY size of actual degeneracy four. Conversely, that dual model (with all couplings +1) has ground degeneracy four and unitary equivalence preserves it, so the duality is impossible at any size of different degeneracy. This proves the intended statement with the exact and necessary domain condition, rather than an unverified sufficient condition. The model for L≥2 is the standard cubic-code-1 plaquette definition; at collapsed one-cell sizes one should treat coalesced edges/vertices algebraically in the periodic group ring (the check signs and relation theorem still apply in their intrinsic form), not assign duplicate support indices once as if occurrences did not cancel.

**A rigorous arithmetic counterexample to the printed sufficient condition.** Haah's own exact primary formula (arXiv:1204.1063, Example 7 and Corollary 9.1) states that if the ground degeneracy of cubic code 1 is 2^k, then
 (k+2)/4 = deg gcd((1+t)^L+1, (1+ωt)^L+1, (1+ω²t)^L+1) over F₄,
 with ω²+ω+1=0. This prior formula is not claimed new. For L=341=11·31, odd and not divisible by 3, no 4^p−1 can divide L since all of them are divisible by 3. Yet the polynomial h=t⁵+t³+1 divides all three polynomials in the gcd. Indeed exact repeated squaring modulo h in F₄ gives
  (1+t)^341 ≡ (1+ωt)^341 ≡ (1+ω²t)^341 ≡ 1 (mod h).                              (4)
The common gcd also contains t (its constant terms are zero), so its degree is at least 6 and the ground degeneracy cannot be four. For additional specificity the exact gcd has degree 61, with all its coefficients in F₂:
 t^61+t^58+t^49+t^46+t^40+t^34+t^31+t^22+t^19+t^16+t^13+t^10+t^7+t^4+t.
Thus k=4·61−2=242. This was checked by two independent arithmetic representations (bit-plane mod-2 operations and ordinary F₄ coefficient-array polynomial multiplication/Euclidean division); the following small self-contained exact reference checker provides reproducibility, including (4). It uses no numerical approximation.

```python
# F4 encoding 0, 1, w, 1+w by 0,1,2,3.
M = ((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
inv = (0,1,3,2)
def trim(a):
    while a and a[-1] == 0: a.pop()
    return a
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] ^= M[x][y]
    return trim(c)
def rem(a,b):
    a=trim(a[:])
    while len(a)>=len(b):
        j=len(a)-len(b)
        z=M[a[-1]][inv[b[-1]]]
        for i,y in enumerate(b): a[i+j] ^= M[z][y]
        trim(a)
    return a
def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return [M[x][inv[a[-1]]] for x in a]
def powmod(a,n,h):
    r=[1]
    while n:
        if n&1: r=rem(mul(r,a),h)
        a=rem(mul(a,a),h); n//=2
    return r
h=[1,0,0,1,0,1]
ps=[]
for c in (1,2,3):
    assert powmod([1,c],341,h)==[1]
    p=[1]
    for _ in range(341): p=mul(p,[1,c])
    p[0]^=1
    ps.append(trim(p))
g=gcd(gcd(ps[0],ps[1]),ps[2])
assert len(g)-1==61
assert set(g)<= {0,1}
assert [i for i,x in enumerate(g) if x]==[1,4,7,10,13,16,19,22,31,34,40,46,49,58,61]
```

To see an infinite family of failures, every odd multiple L=341m with 3∤m again obeys the printed sufficient condition since 3∤L, while (4) persists by raising those congruences to the m-th power. Thus h divides the corresponding common gcd and actual ground degeneracy exceeds four. This is a correction of the claimed arithmetic sufficient criterion, not a disproof of the true statement restricted to sizes with actual degeneracy four. The same arithmetic criterion appears in the earlier partition-function duality paper arXiv:1907.04180 §2, where the actual GSD-four assumption is independently stated; the correction applies to that description too, not to their partition-function result on its true domain. We have not attempted to classify all integer L with degeneracy four; Haah's exact polynomial test is the decision criterion. We do not claim a new formula for all Haah degeneracies.

## 10. Synthesis, implications and limits

Every remaining Table I model now has an exact labelled two-local polynomial-depth Clifford target in its intended domain, and the Haah domain is corrected sharply with an explicit arithmetic counterexample. The source already proves the 2D toric code case, so it contributes no new named result here. The entire argument uses a single invariant, the left kernel of the ordered commuting Pauli list, and elementary incidence equations. It is stronger than finding that a partition function factorizes, since arbitrary independent real couplings are preserved term by term. The source conjecture is answered affirmatively on its actual intended domain, but a literal unconditional reading on all sizes satisfying its printed Haah arithmetic criterion is false. The rotated boundary convention is likewise that of the figure and actual code, not a potentially noncommuting reading of the ambiguous sentence.

For the noninteracting models, independent 1D chains, lassos and finite-block nearest-neighbor 1D systems, classical Gibbs distributions can be sampled by finite-state transfer-matrix/dynamic programming in polynomially many arithmetic operations for every finite β, with standard precision qualifications for specified real couplings. Free spins are sampled uniformly. Composing with the circuit transfers the well-defined Gibbs state by the source Lemma 1. For the 3D toric case the sparse plaquette model has bounded degree, giving the familiar high-temperature regime for uniformly bounded couplings, not an all-temperature algorithm. These are computational and algebraic consequences, not claims of local physical implementability, improved topological protection or experimentally established devices. Neither does the proof reproduce the source's empirical tableau exactly if their gate order is stipulated; the conjecture asks for poly-depth equivalence, not a particular tableau-elimination order.

## References

- P. Páez-Velasco, N. Schilling, S. O. Scalet, F. Verstraete, Á. Capel, *Efficient and simple Gibbs state preparation of the two-dimensional toric code via duality to classical Ising chains*, Phys. Rev. Research 8, 023277 (2026), https://doi.org/10.1103/sbxq-sqvp ; https://arxiv.org/pdf/2508.00126v2. Definition 1, Conjecture 1, Table I, Appendix C.2–C.8.
- Authors' supplemental tableau builders, https://github.com/pablopaezv/Pauli_String_Diagonalization. Direct file: https://raw.githubusercontent.com/pablopaezv/Pauli_String_Diagonalization/main/Implementation_Pauli_Operator_Diagonalization_Final.py.
- J. Haah, *Commuting Pauli Hamiltonians as maps between free modules*, https://arxiv.org/pdf/1204.1063, Cubic Code Example 7 and Corollary 9.1.
- *Universality Classes of Stabilizer Code Hamiltonians*, https://arxiv.org/pdf/1907.04180, prior partition-function equivalences and actual-GSD-four restriction.
- E. van den Berg and K. Temme, *Circuit optimization of Hamiltonian simulation by simultaneous diagonalization of Pauli clusters*, Quantum 4 (2020), 322.
- S. Aaronson and D. Gottesman, *Improved simulation of stabilizer circuits*, Phys. Rev. A 70, 052328 (2004).
