# Exact affine dimension of 3-sunlets for every cyclic group and every automorphism subgroup (order at least five)

Candidate companion awaiting independent math and priority reviews. This goes beyond general group-based B={id} source resolution by treating arbitrary orbit constraints for cyclic G, and a broad noncyclic criterion. Not a full classification for every (G,B).

Parent exact manuscript 13115 bytes:
 Gross-Krone-Martin-Cox-3Sunlet-Conjecture7-1-AllFiniteAbelianGroups-Exact-Dimension-OrdinaryJacobian-TranslationOrbit-GeneratingPartition-Editorial-20261228.md
Its ordinary Jacobian theorem covers every finite abelian G, |G|≥5, B={id}; it credits the previous odd-order solution, source upper bounds, network gluing and small computations. We use its B trivial case only.

Source: GKM 2024 arXiv2307.15166v2 Conj7.1 (journal Conj25), CGM 2025 DOI10.1007/s11538-025-01506-1 arXiv2409.17894v1. CGM §5 explicitly says nontrivial B unexplored, and standard tropical weights constant on B-orbits are insufficient for 3-sunlets. Their §2 gives actual orbit-parameter model, Lemma2.1 upper bound 5l+1. Direct prior searches “3-sunlet Jukes-Cantor dimension arbitrary states”, “3-sunlet automorphism dimension 2026”, even order and related cited works found source and earlier 4-state-specific JC/K2P/K3P dimensions and distinguishability, not the all cyclic/all B theorem below. Gross–Long 2018 distinguishing phylogenetic networks includes 4-state JC computations; GKM Table1 already records rank deficiency one for 4-state JC and K2P, and deficiency one K3P. We explicitly do not claim novelty for those. The parent repository exact source search was zero and no new competing matches from targeted conventional/indexed specialty searches; priority provisional. Both latest primary arXiv versions directly checked.

## 1. Statements

Let G finite abelian, |G|=M, B≤Aut(G), and r=|G/B| number of B-orbits (source l=r−1). Let V^{(G,B)} denote affine cone of the 3-sunlet model.

A. If M≥5, B is nontrivial, and there are two disjoint collections of nonzero B-orbits such that the union of each collection generates G, then dim V^{(G,B)}=5r−4 (the exact expected affine dimension). No assumption inversion lies in B. For B trivial, parent proves this dimension for every G of size≥5.

B. For every cyclic G of order M≥5 and EVERY subgroup B≤Aut(G),
dim V^{(G,B)} =
5, if M is prime and B=Aut(G);
5r−4 otherwise.
In the first case r=2, hence deficiency exactly one. This includes cyclic prime powers and proper or full automorphism subgroups, even orders, and arbitrary mixed-composite size.

C. More generally if M≥3 and B acts transitively on G\{0}, then dim V^{(G,B)}=5. This two-orbit family has Fourier parameters of generalized Jukes–Cantor type; classical 4-state JC case already known. We also prove its image closure is precisely the 5-dimensional coordinate subspace determined by the five zero-pattern classes, independent of which leaf is reticulate. This is algebraic equality of varieties, not statistical equality of actual positive-parameter images.

Consequently for any of the expected-dimension cases (A), (B) with nonexceptional parameters, and parent B trivial case, every binary semi-directed level-1 network with uncontracted edge count m and c cycles has dimension (r−1)(m−c)+1. For two-orbit family (C), M≥3, with t triangles, the dimension is m−c−t+1. Both by source cut-edge formula, not a new gluing theorem. No claim about other orbit models or full topology identifiability.

## 2. Orbit parameter reduction and Jacobian

Write [a] for the B-orbit of a, with [0] a singleton. For leaf labels a,b,−a−b and source edge labels Eq(1),(2) of CGM, combine the w1 array into each reticulation-edge array and rename w3^{−c} as C_[c] (negation permutes B-orbits). The map has precisely the image of the reduced polynomial map
f_{a,b}=B_[b] C_[a+b](D_[a+b] E_[a]+D_[b] F_[a]),
with five independent complex arrays, all indexed by B-orbits. To recover any reduced point choose w1 array identically 1; thus no constraint lost. The known upper bound 5r−4 follows additionally by independent scalings of B,C,D compensated on E,F, and varying E_[0],F_[0] with fixed sum. This holds on dense open nonzero B,C,D locus. Generic Jacobian rank over characteristic zero equals dimension of image closure.

For differential proof specialize B,C identically1, D independent indeterminates indexed by B-orbits over field K=C(D_O), E_[0]=1,F_[0]=0. Write v_b,w_b,z_b for relative tangent variations of B,C,D, constant on B-orbits, and S_a,T_a additive tangent variations of E,F, also orbit-constant. Let x_b=v_b+z_b. Vanishing differential at rows a=0 gives
v_b+w_b+z_b=H:=-S_0−T_0 (all b), so w_b=H−x_b.
For q_{a,b}=D_[b]/D_[b+a], the general row equation after dividing by nonzero D_[a+b] is
E_[a](v_b−v_{b+a})+q_{a,b} F_[a](x_b−x_{b+a})+K_a+q_{a,b} L_a=0,       (1)
where K_a=E_[a] H+S_a and L_a=F_[a] H+T_a.
All divisions on B,C,D justified; E,F can vanish, still their additive derivative columns present. We work over rational-function field K; a nonzero Jacobian minor in K means a nonzero polynomial minor and thus some complex specialization, and a nonempty Zariski-open full-rank set.

## 3. Every pure row enforces translation invariance when B nontrivial

Take a nonzero orbit O, choose first pure type E_O=1,F_O=0. Equation (1) becomes
v_b−v_{b+a}+K_a+q_{a,b} T_a=0 for all a∈O, b∈G.
K_a and T_a independent of a∈O because orbit parameters. Show T_a=K_a=0 and v invariant under all translations by members of O.

If O contains distinct a,a', write the two translation difference equations. The commutativity of the two shifts gives the discrete-curl identity
T_a(q_{a,b}+q_{a',b+a}−q_{a',b}−q_{a,b+a'})=0.
At b=−a, the expression in parentheses is 
D_[−a]/D_[0] + D_[0]/D_[a'] − D_[−a]/D_[a'−a] − D_[a'−a]/D_[a'].
Here [a']=[a]; a'−a and −a are nonzero, so the latter two terms independent of singleton variable D_[0], whereas first two have nonzero Laurent coefficients with D_[0] exponents −1,+1, respectively. Thus the rational function is nonzero even when some nonzero orbit labels coincide. T_a=0 follows in K. Summing along any finite translation orbit telescopes v and yields K_a=0 (over C). Hence invariance for each a∈O.

If O={a}, then a is fixed by all B. Because B nontrivial, a cannot generate G individually (an automorphism fixing generator is identity), so the cyclic subgroup <a> is proper and has size≥2. Sum the row over b in <a> and over any other coset b0+<a>. On <a> all elements fixed by B, so q sums contain D_[0] through b=0 and b=−a with distinct Laurent exponents +1 and −1 (even if a=−a, still distinct). No other coset contains identity, so no D_[0] appears in the other sum. Distinct rational sums force T_a=0, K_a=0, and translation invariance follows. Same argument for second pure type E_O=0,F_O=1 with q inverse and x replacing v: S_a=0, L_a=0 and x invariant. In discrete curl, swapping q to its inverse retains distinct D_[0] exponents in first two terms.

Choose all orbits generating first union pure first, all of second disjoint union pure second, assign leftovers first. Then v invariant under translations by generating first union and x invariant under second union, so v=V, x=X constant. Thus z=X−V and w=H−X constants. Each nonzero row with first/second pure type has already forced unused variation zero and used variation −H. Row zero only S_0+T_0=−H. Kernel dimension exactly4, with free V,X,H,S_0, all satisfy equations. Rank 5r−4 proves A.

## 4. All cyclic groups, including mixed unit orbit

Identify G with Z/M. Each orbit of B on the set of generators (units modulo M) consists solely of generators. If at least two such orbits exist and B nontrivial, they directly give the two generating unions for A. If B trivial, prior parent theorem covers. If there is exactly one unit orbit, then B=Aut(G): action by multiplying units is simply transitive on units, so orbit has size |B|=φ(M). If M has at least two distinct prime divisors, nonzero nonunits collectively generate (two distinct prime residue representatives have gcd1), while unit orbit generates separately. Thus A applies. Remaining M=p^k with p prime and full automorphism group B. Its orbit labels are 0 and the p-adic valuations j=0,…,k−1; nonzero units one orbit. k=1 is two-orbit case C below. For k≥2 and M≥5, we prove maximal rank by making the unit orbit a **mixed** row instead of a pure row.

Specialize E=F=1 on unit orbit; all nonzero nonunit orbits pure first; zero as in §2. Pure p-row (p is nonzero) by §3 makes v invariant under addition of p, so v constant on all nonunits, which are the subgroup pG. Also full automorphisms have one unit orbit, so v constant on all units, possibly a different value. Write A for v_nonunit−v_unit. In mixed rows use a=1 and a'=−1, which share the unit orbit; abbreviate K=H+S_1, L=H+T_1 (here L is tangent scalar, not orbit number). Set q_b=q_{1,b}, Δv=v_b−v_{b+1}, Δx=x_b−x_{b+1}. The two equations at b and b+1, respectively, are
Δv+q_b Δx+K+q_b L=0,
−Δv−q_b^{-1} Δx+K+q_b^{-1} L=0.
For q_b≠1, solve:
Δv = [(q_b²+1)K+2q_b L]/(q_b²−1).         (2)
No q_b=−1 identically because D variables independent and ratios have sign +1. When q_b=1, b and b+1 are in same orbit, so Δv=Δx=0 and K+L=0.

If p odd, choose b=1, so b+1=2 also unit, forcing K+L=0. For b=0 and b=p both are nonunits and b+1 units, hence same Δv=A. Their q values are distinct rational monomials (0 vs valuation1) and neither1. Substituting L=−K into (2) gives A=K(q_b−1)/(q_b+1). The distinct q values yield distinct fractions, so K=L=0 and A=0.

If p=2, M≥5 and k≥2 implies k≥3. Compare b=0,2,4, all distinct modulo M, all nonunit and b+1 unit. Their q values distinct (zero, valuations1 and2). Equation (2) and Δv=A says all three are roots of quadratic
(A−K)q²−2Lq−(A+K)=0.
Hence identically zero over K, giving A=K=L=0 (characteristic zero). Works already M=8. This treats even prime powers without any distinct-orbit counting assumption beyond the three displayed labels.

Now v globally constant in both cases. Original mixed equation forces x_b−x_{b+1}=0 for all b because q≠0 and K=L=0, hence x globally constant. Thus z and w constant. The mixed variations S_1=T_1=−H forced by K=L=0; all remaining pure orbits have used variation −H and unused zero by §3. Row zero one free split. Exact kernel dimension4. This proves B except prime/full case, next.

## 5. Exact two-orbit/Jukes–Cantor rank, including every prime/full model

If B acts transitively on the nonzero group elements and M≥3, denote the two orbit labels 0,1. For any (a,b) the three group elements a,b,c=a+b have either all zero, exactly one zero, or all nonzero (never exactly two zero). All five types occur: last by choosing nonzero a and b outside {0,−a}, possible M≥3. Therefore the image lies in 5-dimensional linear coordinate subspace of the M² consistent Fourier coordinates with equal values on each zero-pattern class. The five independent coordinate expressions are
B0 C0 D0(E0+F0),
B1 C1 D1(E0+F0),
B0 C1(D1 E1+D0 F1),
B1 C0(D0 E1+D1 F1),
B1 C1 D1(E1+F1).
Choose B=C=1, D0,D1 nonzero distinct, E0=E1=1,F0=F1=0. Restrict to five differential variables S0,S1,T1,v0,w0, with others zero. A zero derivative of all five gives from second S0=0, from first v0+w0=0, from fifth S1+T1=0, and from third and fourth
(D1−D0)S1+D1 v0=0, −(D1−D0)S1+D0 w0=0.
Combining v0+w0=0 gives (D1−D0)^2 S1/(D0D1)=0. Thus all five variations zero. Rank≥5; already ≤5. The image closure is irreducible (domain affine space), equals ambient five-dimensional linear subspace containing it, since a proper closed subset has smaller dimension. Consequently same variety for any of the three choices of reticulation leaf, since zero-pattern subspace is unchanged under permuting leaves. This is the exact generalized two-orbit JC algebraic non-identifiability of reticulation orientation for a triangle, not a claim of identical stochastic model images. Prime/full-aut gives exactly this case and completes cyclic classification. Known 4-state JC is this argument's special case, explicitly prior credited.

## 6. Level-1 gluing and verification

Apply GKM arXiv2307.15166v2 Corollary3.4 (journal Cor10) affine dimension sum minus r along each nontrivial cut edge; ≥4-sunlet dimension (2n−1)(r−1)+1 and claw dimension 3(r−1)+1 previously established when |G|>2. Use exact 3-sunlet dimension above. With m uncontracted edges, c cycles, t triangles, an expected case has (r−1)(m−c)+1; a two-orbit case has one deficit per 3-cycle, yielding m−c−t+1 (t additive under the same cut splitting). This is an explicit source-derived consequence; no claim general group-based identifiability.

Exact checker attached uses direct actual orbit-coordinate Jacobian over prime F_1009, deterministic nonzero D array values, subgroup enumeration by adjoining units and all finite unit powers, and ordinary modular elimination. Tested all 150 subgroups across cyclic orders 5,…,26,27,32,49: 136 pure partition cases, seven full prime-power mixed cases, seven two-orbit JC cases. Every test attained claimed dimension. The finite checks are not needed for the analytic proof. The analytic proof is characteristic zero, as source; no blanket positive-characteristic claim. No public edits or external acceptance claims.