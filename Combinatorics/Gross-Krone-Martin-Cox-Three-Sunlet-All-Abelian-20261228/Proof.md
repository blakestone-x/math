# Complete 3-sunlet expected dimension over all finite abelian groups of order at least five

Candidate theorem requiring independent mathematical and source/priority review. Ordinary Jacobian proof, not tropical sampling. New scope is the even-order general group-based model (B trivial); odd-order theorem already established. No identifiability of all networks or empirical biological claim.

## 1. Precise source and attribution

Elizabeth Gross, Robert Krone, Samuel Martin, Dimensions of Level-1 Group-Based Phylogenetic Networks, Bulletin of Mathematical Biology 86 (2024) 90, DOI 10.1007/s11538-024-01314-z, arXiv:2307.15166v2 (12 September 2023). The latest arXiv record directly checked (v2 latest). Direct PDF https://arxiv.org/pdf/2307.15166v2#page=24, §7 Conjecture 7.1, and journal Conjecture 25 https://pmc.ncbi.nlm.nih.gov/articles/PMC11182832/ . The conjecture prints lm+1 for the 3-sunlet and |G|>4. In the contracted semi-directed convention of Proposition 4.2 there are m=5 edges, since one edge incident to the reticulation vertex is contracted in the parameterization. Thus the intended number is 5l+1, not 6l+1 in the uncontracted 6-edge convention. The immediately following paragraph expressly calls l(2n−1)+1 the expected dimension (n=3 leaves), and Table 1 measures deficiency from that number. The following source restates it explicitly as 5l+1. No source typo claim.

Shelby Cox, Elizabeth Gross, Samuel Martin, Group-based phylogenetic models on 3-sunlet networks, Bulletin of Mathematical Biology 87 (2025) 132, DOI 10.1007/s11538-025-01506-1, arXiv:2409.17894. Direct journal https://link.springer.com/article/10.1007/s11538-025-01506-1, Theorem 1.1 and §2 Eq(1),(2) give precisely the expected affine dimension 5l+1 for the general group-based model when G is odd-order ≥5. §4.4 and §5 explicitly leave even-order groups open (some small even orders checked numerically, including products of Z/2 where their special tropical chamber does not have full rank). Theorem3.8 extends the odd-order formula to all level-1 networks. Their proof is based on a tropical Jacobian, whereas our mechanism keeps differential columns of both tree terms even when one coefficient is set to zero.

Current repo broad code search “sunlet” returned unrelated graph-span sunlet only, not phylogenetic models; exact source IDs 2307.15166 and 2409.17894 and “phylogenetic sunlet” each returned zero files. Latest arXiv:2409.17894 remains v1, 26 September 2024; 2025 journal is the follow-up. Targeted current literature searching 3-sunlet, even order, dimension, Conjecture 7.1, Cox/Gross/Martin, arXiv and indexed certXiv/aiXiv/Hexagon/AIProofWatch/Left to Solve found the two primary papers, not a complete even-order solution. Priority provisional, not exhaustive. Prior odd case, prior upper bound, finite even checks and gluing formula explicitly credited.

## 2. Theorem and reduction

Let G be any finite abelian group of cardinality M≥5, write group additively, and V_G the affine cone of the general group-based phylogenetic 3-sunlet model of these authors, over C (trivial automorphism subgroup B={id}). Then

dim V_G = 5M−4 = 5(|G|−1)+1.

Consequently every binary semi-directed level-1 phylogenetic network in the same source class has affine dimension (|G|−1)(m−c)+1 (m uncontracted edges, c cycles), by the cited cut-edge toric fiber product identity and already-known ≥4-sunlet and 3-claw formulas. This removes the triangle restriction and the odd-order restriction in the general group-based case. Does not address arbitrary nontrivial automorphism-subgroup orbit constraints, where the conjecture is not stated with V^{(G,B)}.

For leaves labelled g1=a, g2=b, g3=−a−b, exactly M² consistent triples. Source Eq(1),(2) gives polynomial coordinate
w1^a w2^b w3^{−a−b}(w4^{a+b} w5^a + w4^b w6^a),
with superscripts labels, not powers. Introduce independent reduced arrays
B_b=w2^b, C_c=w3^{−c}, D_c=w4^c, E_a=w1^a w5^a, F_a=w1^a w6^a.
Then the image is exactly the image of the reduced 5M-parameter polynomial map
f_{a,b}= B_b C_{a+b}(D_{a+b}E_a+D_b F_a).
One inclusion follows from substitution; conversely choose all w1^a=1, so all reduced parameters are realized, including zeros. Thus there is no hidden restriction from removing the w1 array.

The old upper bound is 5M−4 (GKM Prop4.2, CGM Lemma2.1). Also directly: on the open locus B,C,D entrywise nonzero, independently scale each of the B,C,D arrays by a nonzero constant and compensate both E,F by the reciprocal product. These give three independent kernel directions. The row a=0 depends on E_0,F_0 only through their sum, so varying their difference adds one kernel direction independent of the first three. Generic rank ≤5M−4. Over C the generic Jacobian rank of a polynomial map equals the dimension of its image closure, by separability / transcendence degree. We give an explicit algebraic specialization attaining this upper bound.

## 3. Generating partition lemma

There exist disjoint subsets P,Q⊂G\{0} each generating G, with the following additional property: any element of P or Q that individually generates G lies in that same subset together with its negative. We only need this property for chosen generating subsets; afterwards assign all other nonzero elements to either subset arbitrarily.

Proof. If G is cyclic of size M≥5 other than 6, Euler's totient φ(M)≥4, since φ(M)≤2 occurs only M=1,2,3,4,6 (elementary from prime factor formula). Generators form disjoint {a,−a} pairs since M>2. Choose distinct pairs for P,Q. If M=6, choose P={1,−1}, Q={2,3}; Q collectively generates and neither individually generates.

If G is noncyclic, no single element generates G. Take any direct cyclic decomposition into r≥2 factors of orders d_i≥2, with coordinate generators e_i. If some factor order≥3, relabel one such as e_2. Set P={e_1,…,e_r} and Q={e_1+e_2,e_1+2e_2} ∪ {e_1+e_i: 3≤i≤r}. Q consists of distinct elements outside P, all nonzero, because each listed element has two nonzero direct-summand coordinates and 2e_2≠0. Difference of its first two gives e_2, then e_1 follows, then all others. If all factors have order2, M≥5 implies r≥3. Set P as before and Q={e_1+e_2,e_2+e_3,e_1+e_2+e_3} ∪ {e_1+e_i:4≤i≤r}. The first three sum to e_2 and recover e_1,e_3, then all other generators; all are distinct nonzero and outside P. This covers arbitrary finite abelian groups of size≥5. Square brackets below always mean group elements as labels.

## 4. Specialization and tangent equations

Take a point over rational-function field K=C(D_g:g∈G), with D_g independent indeterminates, B_b=C_b=1. For a∈Q choose (E_a,F_a)=(0,1); for every other a choose (E_a,F_a)=(1,0), including a=0. These are legal points in the polynomial domain; restricting to nonzero E,F is not part of the affine variety definition. If desired, rank remains at least the computed rank on an ordinary nonempty Zariski-open set by nonvanishing minors, so interior parameter points exist. Generic rank is computed by minors; working over K proves some minor nonzero as a rational function and hence as a polynomial, giving a complex specialization as well.

Write tangent variations as v_b=δB_b/B_b, w_c=δC_c/C_c, r_c=δD_c/D_c, S_a=δE_a, T_a=δF_a. All are variables of the kernel over K. The ratios on B,C,D are valid because those entries are nonzero; E,F variations are additive, essential also when one array entry is zero. For c=a+b the zero derivative equation, divided only by B_b C_c, is
0=(v_b+w_c)(D_c E_a+D_b F_a)+D_c(E_a r_c+S_a)+D_b(F_a r_b+T_a).
In particular a=0 implies
v_b+w_b+r_b = H := −S_0−T_0   (all b).
Define x_b=v_b+r_b. Thus w_b=H−x_b. For first-type rows (E_a=1,F_a=0), divide by nonzero D_{a+b} to get
v_b−v_{b+a}+H+S_a+q_{a,b}T_a=0,  q_{a,b}=D_b/D_{b+a}.   (I)
For second-type rows (E_a=0,F_a=1), divide by D_b:
x_b−x_{b+a}+H+T_a+q_{a,b}^{−1}S_a=0.   (II)
These are exact for every b.

### 4.1. Translation orbits force invariance for nongenerators

Take nonzero a that does not generate G, so translation b↦b+a has ≥2 orbits, each same length ord(a)≥2. If that row is first type, sum (I) over b in any orbit O:
0=|O|(H+S_a)+T_a Σ_{b∈O} q_{a,b}.
Two distinct orbits have distinct rational-function averages: their variables D_b are disjoint, and each sum of Laurent monomials Σ D_b/D_{b+a} is nonconstant, with distinct monomials and coefficient +1. Therefore their equality cannot hold as rational functions over C. Subtracting the two summed equations forces T_a=0 in the field K and then H+S_a=0. Equation (I) yields v_b=v_{b+a} for all b. For the second type the same argument with q^{-1} yields S_a=0, H+T_a=0 and x_b=x_{b+a}. No restriction on order2: a two-point orbit has sum D_u/D_v+D_v/D_u, still nonconstant, and separate orbits still have disjoint variables.

### 4.2. Inverse generator pair forces invariance in cyclic exceptional case

Suppose a individually generates G; then a and −a are distinct for M≥5. If both assigned first type, combine (I) for (a,b) with (I) for (−a,b+a). Their v differences cancel and the reciprocal q appears:
0=2H+S_a+S_{−a}+q_{a,b}T_a+q_{a,b}^{−1}T_{−a} (all b).
There are at least three distinct q_{a,b} in K (for nonzero a, distinct b give distinct Laurent monomials D_b/D_{b+a}; M≥5). A quadratic polynomial over the field K with these three roots, obtained by multiplying by q, must be identically zero. Thus T_a=T_{−a}=0. Summing (I) along its full orbit now gives H+S_a=0 and v invariant under translation by a. The second-type pair is identical with x and S,T exchanged, and q inversed. Tangent coefficients themselves are allowed to depend on all D variables: the polynomial-root argument takes place over K, so does not presume their constancy as rational functions of D.

### 4.3. Exact kernel dimension

All elements of generating subset P first type, so 4.1 or 4.2 gives invariance of v under all of P. Since P generates G, v is a constant vector V. All elements of Q second type similarly give x a constant vector X. Therefore r=x−v is constant X−V and w=H−x is constant H−X.

For each nonzero first-type row a, equation (I) becomes H+S_a+q_{a,b}T_a=0 for every b. As q varies in b (at least two distinct Laurent monomials), this gives T_a=0, S_a=−H. For each nonzero second-type row, S_a=0 and T_a=−H. At row zero, S_0+T_0=−H only, leaving one free splitting variation. Hence the entire kernel is determined by the four arbitrary scalars V,X,H,S_0, with T_0=−H−S_0; these indeed give solutions to all equations, including a=0. Its dimension is exactly4, so the reduced Jacobian rank is 5M−4. Upper bound gives equality for the source model. All group sizes in theorem are analytic, including Z/5 and Z/6.

## 5. Whole level-1 network consequence

Let N be a binary semi-directed level-1 network in GKM/CGM convention (no degree-two vertices after suppressing the root, cycles and nontrivial cut edges in their definitions). Here m counts uncontracted edges, unlike Prop4.2's contracted-edge convention. Each block with no nontrivial cut edge is a 3-claw or a sunlet. For M≥5, 3-claw dimension 3(M−1)+1 by GKM Lemma4.1; n-sunlet n≥4 has dimension (2n−1)(M−1)+1 by GKM Theorem4.7. The only gap was n=3, now established. 
If a nontrivial cut edge splits N into N1,N2 (with the source cut construction keeping an edge in both), their affine dimensions satisfy 
dim V_N = dim V_N1 + dim V_N2 − M
by GKM Corollary3.4 (journal Corollary10) codimension-zero toric fiber product application. The edge counts obey m1+m2=m+1 and cycle counts c1+c2=c. Induction gives (M−1)(m−c)+1. This is exactly the proof pattern of CGM Theorem3.8 for odd-order G, now all M≥5. Their Proposition3.9 corresponding sufficient distinguishability criterion for networks with equal cycle count and a restriction having distinct cycle counts, one tree and one reticulated network, or distinct trees also transfers by its identical source proof. No general all-topology distinguishability claim; the last paragraph of GKM explicitly notes such stronger problem.

## 6. Reproducibility and limitations

The attached exact modular checker computes the ordinary reduced Jacobian directly, not its rearranged kernel equations, over F_1009. For each test group it constructs generating sets as above, chooses nonzero D entries by deterministic integer recurrence, reduces all arithmetic modulo prime1009 and eliminates by modular Gaussian elimination. All 19 tests gave full rank, including cyclic orders5,6,7,8,9,10,12,16, Z2×Z4, Z2×Z6, Z3², Z3×Z6, Z2³, Z2²×Z4, Z2⁴, Z4², Z2×Z8, Z5², Z2³×Z3. Ranks 21,26,31,36,41,46,56,76,36,56,41,86,36,76,76,76,76,121,116 respectively. Since each fixed modular witness certifies a nonzero integer minor before reduction, this is a rigorous finite sanity check although the general proof does not depend on these computations. No claim all positive characteristic since dividing orbit lengths matters. No external peer review or formal verification claimed. No public edits.