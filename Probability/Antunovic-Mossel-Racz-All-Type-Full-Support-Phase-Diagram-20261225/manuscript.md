# The full-support phase diagram for type count and neighbor count in preferential attachment

Internally reviewed manuscript, 25 December 2026. Two independent internal mathematical reviews passed on the exact original source, 16960 UTF-8 bytes, SHA256 2dabe8e2ed450de72b8981e1aa88ef17838fd113468ce08bf947d9c36f57dff1; the mathematics is unchanged. Companion to the internally reviewed three-type sharp-neighbor theorem. We give a four-type two-neighbor example with strictly positive adoption probabilities and a unique linearly unstable equilibrium, and extend it to all numbers of types at least four. Combined with the three-type result and the known one- and two-type regimes, this classifies the entire type-count/neighbor-count plane for the existence of robust full-support nonconvergence. No new claim on the original unrestricted AMR conjecture, earlier disproved by Haslegrave–Jordan.

## 1. Statement and scope

Use the independent-endpoint preferential attachment competing-types process of Antunović, Mossel and Rácz (AMR), with N types, m≥1 new edges per birth, and strictly positive probabilities p_u^i for each possible type-count vector u among the m independently sampled old endpoints. All sampling probabilities are proportional to degrees before the birth, with replacement, and the initial graph has positive total degree for each type. The adoption probabilities form a finite stochastic table, with its ordinary Euclidean relative topology. Let x_n, a_n be degree and vertex type proportions.

**Theorem (complete full-support type-and-neighbor phase diagram).** In the following regions, both proportions converge almost surely to the same random interior equilibrium for every full-support adoption table:
- N=1 (trivial), and N=2 (all m);
- m=1 (all N);
- N=3 with m=2.

In the complementary region there are explicit rational full-support adoption tables with an open neighborhood of such tables, each giving almost-sure nonconvergence of both proportions and positive limiting inferior proportion of every type:
- N=3, m≥3;
- N≥4, m≥2.

The latter region is the new construction here. It gives a single interior deterministic drift equilibrium which is hyperbolically linearly unstable (not a pure repeller, since there are stable directions). The N=3 lines are exactly the earlier three-type sharp-neighbor result [2], which we do not rederive here or claim as an independent new resolution. Prior AMR already handles two types [1, §2]. The theorem is a classification of existence of robust nonconvergent examples, **not** a classification of every individual adoption table in the complementary region. It depends on strict positive adoption probabilities; the Haslegrave–Jordan original two-neighbor three-type example is on the boundary, so does not contradict the claim.

## 2. Stochastic approximation input

For completeness the drift framework is stated here. Let f_i(y)=Σ_{|u|=m} binom(m,u) y^u p_u^i and D=f−y on the simplex. Total degree S_n=S_0+2mn, and the source recurrence gives

    x_{n+1}=x_n+γ_n[D(x_n)+ξ_{n+1}],   γ_n=m/(S_n+2m),

where ξ_{n+1} is the bounded centered martingale increment from U/m+e_I. Here U is multinomial(m,x_n), I is the new type conditional on U, and e_i the coordinate vector. With δ=min p_u^i>0, f_i≥δ. The bounded martingale strong law for birth indicators gives liminf a_{n,i}≥δ, and each such birth adds at least m type-degree, giving liminf x_{n,i}≥δ/2. In particular all stochastic accumulation sets are in a compact subset of the open simplex.

Convergence of x_n implies convergence to a zero of D, by projecting the recurrence on any nonzero limiting D and using Σγ_n=∞ while the bounded centered noise series Σγ_nξ_{n+1} converges almost surely (Σγ_n²<∞). Summing actual degree increases and using the bounded martingale strong law for U−mx gives

    a_n=2x_n−(1/n)Σ_{j<n}x_j+o(1).

Thus convergence of x_n implies a_n has the same limit. Conversely if a_n→a, put b_n=(1/n)Σ_{j<n}x_j; then x_n=(a+b_n)/2+o(1). Hence

    b_{n+1}−a=(1−1/[2(n+1)])(b_n−a)+o(1)/(n+1),

which converges to zero by iteration of the coefficients, bounding the eventual error by ε and then sending ε↓0. Consequently convergence of a_n is equivalent to convergence of x_n.

Pemantle's 1990 Theorem1 [3] excludes almost-sure convergence to any specified linearly unstable equilibrium for every full-support table. Verify the noise condition: given U and the past, the only randomness in v·(U/m+e_I) is v_I, for any unit tangent v with Σv_i=0. Its conditional variance is at least δ²(max v−min v)²≥δ²/N. Conditional total variance gives same lower bound for v·ξ. Boundedness of centered ξ implies E[(v·ξ)_+|past]≥δ²/(2BN) for a fixed bound B on |ξ|. Multiplying by γ_n gives positive directional expectation of order 1/n and bounded noise of order 1/n. Drift is C² polynomial. These are the Pemantle gain and noise hypotheses at any zero having a derivative eigenvalue of positive real part. No unproved phase-orbit characterization is needed for the nonconvergence theorem.

The standard stochastic approximation asymptotic-pseudotrajectory theorem [4] also applies: bounded iterates, Lipschitz drift on compact region, vanishing gain, divergent total gain, convergent noise series imply that the limit set is compact, connected, invariant and internally chain-transitive for the drift flow. We use this only for the m=1 universal assertion and cite [2] for the more involved N=3 m=2 convergence.

## 3. Four types, two neighbors: explicit positive table

Distinguish three active types indexed cyclically i=1,2,3, and a reservoir type 4. First use the following auxiliary rule on the two independently sampled endpoint positions:
- Two identical active types: adopt their common type.
- Two distinct active types: with probability 3/4 adopt their cyclic rock-paper-scissors winner (i beats i+1); with probability 1/4 adopt reservoir.
- One active and one reservoir: adopt the active type.
- Two reservoir: choose one active type uniformly.

Finally, with probability 1/100 disregard that auxiliary rule and choose a type uniformly among all four; otherwise use the auxiliary rule. This defines a symmetric rational table conditional on the endpoint counts, and every entry is at least 1/400. It does not use any position bias or sequential preference update.

Write x=(x_1,x_2,x_3), t=Σ_i x_i, r=1−t=x_4. For i=1,2,3 the exact adoption expectation and drift are

    f_i=(99/100)(x_i²+(3/2)x_i x_{i+1}+2r x_i+r²/3)+1/400,
    D_i=f_i−x_i.                                             (1)

Indeed the mixed active pair with cyclic neighbor has multinomial probability 2x_i x_{i+1}, and its 3/4 winner probability yields the displayed 3/2. The reservoir formulas follow by complement. The mutation is an independent mixture, not an additive perturbation that risks negative table entries.

### Unique equilibrium

Full support guarantees no equilibrium lies on the simplex boundary. Put z=x−(t/3)(1,1,1) and Jz=(x_2−x_3,x_3−x_1,x_1−x_2), the skew tangent map on the three active coordinates. The total and radial terms in (1) vanish when paired with Jz, since ΣJz=0 and Jz·x=0. Set

    A=Σ_i x_i(x_{i+1}−x_{i+2})²,
    V=(x_1−x_2)(x_1−x_3)(x_2−x_3).

The quadratic part x_i²+(3/2)x_i x_{i+1} decomposes exactly as

    (1/4)x_i²+(3/4)t x_i+(3/4)x_i(x_{i+1}−x_{i+2}).

Hence the angular component equals (99/100)[V/4+3A/4]. Here Σ x_i²(x_{i+1}−x_{i+2})=V by direct Vandermonde expansion. Sorting active coordinates a≥b≥c≥0, and writing u=a−b,v=b−c, gives

    |V|=uv(u+v),  A=a v²+b(u+v)²+c u²≥v(u+v)²≥|V|.

Thus the angular component is ≥(99/200)A. At any interior point A=0 forces equality of all three active coordinates. Therefore the only possible equilibrium has x_i=t/3.

At such points, sum the adoption probabilities before subtracting the active total:

    Σ_i f_i=(99/100)[(5/6)t²+2t(1−t)+(1−t)²]+3/400
            =(99/100)(1−t²/6)+3/400.

So t solves

    g(t)=(99/100)(1−t²/6)+3/400−t=0.                         (2)

This continuous polynomial is strictly decreasing on [0,1], positive at 0, negative at 1; hence unique root t_*∈(0,1). Moreover g(7/8)<0 (substitute t²=49/64), so t_*<7/8. Conversely the cyclic symmetry makes each component f_i=t_*/3 at this root, and reservoir drift vanishes by conservation. The full simplex therefore has precisely one equilibrium.

### Exact hyperbolic instability

The tangent decomposition into the two-dimensional active contrast space E={v: v_4=0,Σ_{i≤3}v_i=0} and one-dimensional symmetric active/reservoir direction is invariant under the Jacobian, by cyclic symmetry. In the contrast space t,r stay fixed to first order. Differentiating (1) at x_i=t_*/3 gives

    D'|_E = [(99/100)(7t_*/6+2r_*)−1] I
               +(99/100)(t_*/2) P,

where P shifts active coordinates cyclically. Its two eigenvalues use P=e^{±2πi/3}, so real part

    (99/100)(2−13t_*/12)−1
       > (99/100)(2−(13/12)(7/8))−1
       = 133/3200 >0.

Their imaginary parts are nonzero. The last equality follows 2−91/96=101/96, then (99/100)(101/96)−1=399/9600. The remaining tangent eigenvalue is the derivative of (2), g'(t_*)=−1−(99/100)t_*/3<0. Thus the equilibrium is hyperbolic with two unstable directions and one stable direction, not a full repeller. All possible convergent limits would be this zero, and Pemantle's theorem excludes convergence to it almost surely. The exact asymptotic degree/vertex relationship excludes both limits, as wanted.

## 4. Arbitrary type number N≥4

Replace reservoir 4 by a group of k=N−3 reservoir subtypes. Map each endpoint type to its aggregate label in {1,2,3,4}; apply the preceding four-type table, and if the output aggregate label is 4 choose a reservoir subtype uniformly. Thus every active adoption probability remains at least 1/400 and every reservoir subtype has probability at least 1/(400k). All table entries rational and strictly positive. Aggregate adoption vector obeys the four-type polynomial exactly because independently sampled endpoint positions remain iid after mapping to labels.

Write reservoir subtype coordinates r_j, j=1,...,k and r=Σ_j r_j. Their differential equations are

    D_{r_j}=f_4(x,r)/k−r_j.

Therefore any equilibrium must have r_j=r/k. Its aggregate coordinates must be the unique equilibrium of §3; conversely the uniform split of that equilibrium is a genuine equilibrium. In coordinates consisting of four-type aggregate state plus k−1 reservoir contrasts r_j−r/k, the drift is exactly a block system with four-type aggregate drift and independent contrast derivatives −1:

    (r_j−r/k)' = −(r_j−r/k).

Hence the enlarged tangent Jacobian has the same unstable pair and additional stable eigenvalues −1. Every N≥4 thus has a unique hyperbolic linearly unstable equilibrium and the same nonconvergence proof.

For any m≥2, choose a uniformly random unordered pair of distinct endpoint positions and apply the N-type two-neighbor table to their labels. Its probability conditional on the full endpoint type-count vector is a hypergeometric rational average; it preserves the uniform entrywise positive bound. Unconditionally the two chosen distinct iid positions have the same joint type distribution as two iid draws, so f and D are unchanged. The stochastic approximation gain remains Θ(1/n) and earlier noise condition applies. Thus all N≥4,m≥2 examples are exact.

Finally robust openness holds for each fixed N,m. The drift and derivative depend continuously on finitely many table entries in C² on the compact simplex. IFT near the hyperbolic equilibrium yields one nearby zero for every sufficiently small table perturbation, with the unstable pair persisting. On the complementary compact region norm of the original drift has strictly positive minimum, so no further zero can appear. Entries remain positive under sufficiently small perturbations. The same stochastic theorem ensures a.s. nonconvergence throughout this open neighborhood.

## 5. Complementary convergence regions

For N=1 trivial. For N=2 arbitrary m, AMR [1, Theorem1.2] already proves the two-type convergence in the nonlinear model (no full-support restriction needed there), and the full-support hypothesis excludes the exactly linear rule because adoption of a missing type has positive probability. Alternatively the scalar polynomial drift has opposite strict boundary signs, finitely many zeros, and every bounded one-dimensional asymptotic-pseudotrajectory has connected internally chain-transitive limit set contained in its zeros. The vertex/degree and interior assertions follow §2.

For m=1 arbitrary N, let P=(p_{e_j}^i)_{i,j} be the positive column stochastic adoption matrix, so f(y)=Py and D(y)=(P−I)y. Perron–Frobenius gives unique probability fixed point π>0, simple eigenvalue 1 and all other eigenvalues strictly inside the unit disk. Hence on tangent zero-sum space e^{(P−I)t} contracts exponentially in norm up to a fixed constant; π is globally exponentially attracting. Any nonempty compact invariant set for the flow confined to the simplex is {π}: for each y in such set and every t≥0 take a preimage in the invariant compact set (using flow invariance), bound distance to π by uniform exponential contraction and send t→∞. The stochastic approximation limit set therefore consists of π. No nonlinear two-type theorem needed for this arbitrary-N one-neighbor case.

For N=3,m=2, [2] proves universal full-support convergence via strict weighted Dulac divergence and finiteness of quadratic drift equilibria. For N=3,m≥3, [2] constructs explicit robust nonconvergence by a three-neighbor majority/RPS/positive mutation rule lifted to higher m. Combining these with §§3–4 completes the exact stated phase diagram. The earlier result [2] supplies the entire three-type region, not a claim of independent novelty here.

## 6. Prior and scope

[1] T. Antunović, E. Mossel, M. Z. Rácz, *Coexistence in preferential attachment networks*, Combinatorics, Probability and Computing 25 (2016), 797–822, arXiv:1307.2893v2. Exact Conjecture3.2 in §3 is unrestricted nonlinear almost-sure convergence of vertex proportions; Eq9–10 specify multinomial endpoint counts then adoption. This conjecture was already disproved by Haslegrave–Jordan [5], and the present theorem is a different robustness classification.

[2] *Three neighbors are the sharp threshold for robust full-support nonconvergence of three competing types*, exact original internal mathematical companion 19094 UTF-8 bytes SHA256 7b3334efcb2c39a8ba2f7e7db9ee7bf55180ff7269053ff85b920f8d3bb1215a, independently reconstructed and mathematically reviewed. This manuscript depends only on its precise N=3 theorem. No additional first claim of the quadratic planar argument or cubic construction.

[3] R. Pemantle, *Nonconvergence to unstable points in urn models and stochastic approximations*, Ann. Probab.18 (1990), 698–712, Theorem1.

[4] M. Benaïm, *Dynamics of stochastic approximation algorithms*, Séminaire de Probabilités XXXIII (1999), 1–68, Proposition4.2 and Theorem5.7(i).

[5] J. Haslegrave and J. Jordan, *Non-convergence of proportions of types in a preferential attachment graph with three co-existing types*, ECP23 (2018), DOI10.1214/18-ECP157, arXiv:1805.10071. Earlier exact unrestricted conjecture counterexample at a boundary adoption table, and logarithmic phase behavior. B. Andrews and J. Jordan, *Fragility of nonconvergence in preferential attachment graphs with three types*, Involve14 (2021), DOI10.2140/involve.2021.14.531, arXiv:2102.00704, earlier convergence of specific positive mutation and knockout rules. Both credited. Their single-community, three-type scope differs from the four-type example and complete phase diagram here. The related community-structured model in Haslegrave–Jordan–Yarrow arXiv2212.13235 is a different graph model, not used to derive the present construction.

Conventional exact-source targeted searches found the original AMR, HJ and AJ literature and adjacent discrete-time quadratic stochastic operators, not this four-type positive adoption construction. Direct WRS supplemental searches 'preferential attachment four competing types adoption' and 'preferential attachment two neighbor robust types nonconvergence' returned zero. Earlier exact-source ID searches 1307.2893,1805.10071,2102.00704 also returned zero. Internal GitHub math repository searches for exact source ID 1307.2893 and preferential attachment reservoir found zero files, broader competing types full support and four types nonconvergence returned unrelated older results. Other direct supplemental catalog screening is pending. Priority provisional, no external referee or Lean review. Only the four-or-more type two-neighbor construction and its robust lifting are asserted as potentially distinct; the complementary phase proof regions credit existing results as above. No exact limiting orbit or stochastic phase claim in four or more dimensions.
