# Sharp interior threshold and complete gap shape for distinct subset sums of random orthant generators

## Abstract

Let A be the independent Bernoulli(p) subset of the nonnegative integer orthant of dimension d, and FS(A) its set of sums of finitely many distinct selected vectors. Put L=log(1/p). We prove the matching upper threshold to the distinct-summand entropy barrier, at product of the target coordinates

    c_d^* p^{-1} L^{d+1},     c_d^* = 1/[(d+1)^{d+1}(1−2^{-d}) ζ(d+1)].

This identifies the complete normalized gap shape and genus constant in every fixed dimension, including d=1. The proof does not attempt to repair representatives by repeating selected lattice basis vectors, which is invalid for distinct sums. Instead a finite binary type code produces at least p^{-1} times a diverging polylogarithmic factor distinct bounded-cost sums. Following the source’s residual repair, for each fixed target the residual vectors obtained by subtracting these sums are distinct, outside the entire exposed region, and therefore independently available as fresh Bernoulli generators. One successful residual produces the exact sum with all summands distinct. This completes the normalized gap-shape comparison with the monoid of unrestricted sums.

## 1. Setting and scope

Fix d≥1. Let each nonzero vector in ℤ_{≥0}^d be selected independently with probability p, forming A_p. Put S_p=⟨A_p⟩, the monoid of unrestricted nonnegative integer combinations, and F_p=FS(A_p), the set of sums of finite subsets of A_p, including zero. Here F_p denotes the set of distinct subset sums, not a Frobenius number.

Write L=log(1/p), X_p=p^{-1}L^{d+1}, G_p=p^{-1}L^{2d}, and for C>0 define the shifted hyperboloid

    R_p(C) = {x∈ℤ_{≥0}^d : ∏_i(x_i+L) ≤ C X_p}.

Write B_d=(1−2^{-d})ζ(d+1), c_d=1/[(d+1)^{d+1}ζ(d+1)], and c_d^*=1/[(d+1)^{d+1}B_d]=c_d/(1−2^{-d}).

The source is V. Bitonti and N. Kravitz, *Gap sets of random generalized numerical semigroups*, arXiv:2604.24891v1, https://arxiv.org/pdf/2604.24891v1 , §5.3, p.18. Their Theorem 1.3 gives a constant outer bound: for some C depending only on d, with high probability every point outside R_p(C) belongs to F_p. Their Appendix A, Lemma A.2 gives, for fixed positive C,

    |R_p(C)| ∼ C G_p/(d−1)!.                               (1)

We use these already proved source inputs exactly. In addition, their Proposition 3.6 proof, printed pp.12–13, already uses target-specific residuals x−z outside the exposed initial region to complete distinct subset sums at a sufficiently large constant. Their Lemma 3.3 provides a coarse bounded-sum diversity bound for that argument. The new ingredient below is the Fermi-entropy optimized type construction giving enough distinct bounded sums at the sharp constant, not the residual repair itself. Their §5.3 asks about improving the constant-factor gap and macroscopically distinguishing the gap shapes of S_p and F_p. Our preceding companion, *Sharp entropy thresholds and distinct gap shapes for random generalized numerical semigroups* (31 December 2026), establishes the exact bulk shape and genus for S_p, and the following pointwise entropy lower threshold for F_p (its Theorem A):

For every fixed ε>0 and compact interval [c0,c1]⊂(0,c_d^*), uniformly over integer targets x with min_i x_i≥p^{-ε} and ∏x_i/X_p∈[c0,c1], we have Pr(x∈F_p)→0.

That proof extends the entropy lower argument using a deterministic auxiliary prime rectangular grid and iid residue comparison; we invoke it as the precise lower half. The new contribution here is the matching pointwise upper threshold and hence the complete gap shape for F_p. It uses neither repetition nor selected lattice generators, and does not assert simultaneous coverage of the whole interior beyond the sharp threshold.

**Theorem 1 (matching pointwise upper barrier).** For each fixed ε>0 and compact interval [c0,c1]⊂(c_d^*,∞), uniformly over integer targets x with min_i x_i≥p^{-ε} and ∏x_i/X_p∈[c0,c1], we have Pr(x∈F_p)→1.

**Theorem 2 (complete distinct-sum gap shape).** In probability,

    |(ℤ_{≥0}^d \ F_p) Δ R_p(c_d^*)| / G_p → 0,
    |ℤ_{≥0}^d \ F_p| / G_p → c_d^*/(d−1)!,
    |S_p \ F_p| / G_p → (c_d^*−c_d)/(d−1)!.

Here Δ is symmetric difference. On the source's outer-coverage event all relevant gap sets are finite; this event has probability tending to one. The same conclusions hold on a coordinate face of dimension k with the corresponding k-dimensional normalized constants and scale. We make no all-fixed-moment claim or claim concerning the finer fluctuation regime.

## 2. Binary entropy and a type family below the coordinate budgets

Fix d, ε and the interval in Theorem 1. Put c=∏x_i/X_p∈[c0,c1] and use scaled coordinates

    t_i(a)=a_i L/x_i

for any vector a. Choose a fixed b∈(0,1) sufficiently close to one that

    (d+1)(c0 B_d)^{1/(d+1)} b^{d/(d+1)}>1,

and define λ=(c B_d/b)^{1/(d+1)}. This ranges over a compact positive interval. For u∈(0,∞)^d put z=λ∑u_i and consider the binary coefficient law

    ν_u(1)=1/(e^z+1),    ν_u(0)=1−ν_u(1).

Its entropy H(u)=−∑_{k=0}^1ν_u(k)log ν_u(k) satisfies

    H(u)=log(1+e^{-z})+z ν_u(1).

The exact integrals are

    ∫_{ℝ_{≥0}^d} log(1+e^{-λ∑u_i}) du = B_d/λ^d,
    ∫_{ℝ_{≥0}^d} u_i ν_u(1) du = B_d/λ^{d+1},
    ∫_{ℝ_{≥0}^d} H(u) du = (d+1) B_d/λ^d.                  (2)

Indeed log(1+e^{-z})=∑_{k≥1} (−1)^{k+1}e^{-kz}/k and 1/(e^z+1)=∑_{k≥1}(−1)^{k+1}e^{-kz} for z>0. Integrating the latter against u_i multiplies each term by (kλ)^{-d−1}; integrating the former multiplies by (kλ)^{-d}. Both termwise integrations are justified by absolute integrability of the series of terms after those factors, since ζ(d+1)<∞. Their alternating sums equal (1−2^{-d})ζ(d+1)=B_d, and the entropy formula gives the third identity. There is no problem at the origin, which is a measure-zero point; m=ν_u(1) is bounded, the entropy is at most log 2, and both decay exponentially up to a linear factor at infinity. The tails and integrals are uniform for λ in the compact interval.

Multiplying (2) by c, the coordinate costs become c B_d/λ^{d+1}=b<1, while the total entropy is (d+1)(c B_d)^{1/(d+1)}b^{d/(d+1)}>1 with uniform positive margins. Choose a finite rectangle [a,R]^d, 0<a<R, retaining the entropy margin for all c in the fixed interval (by uniform dominated convergence), and partition it into finitely many half-open rectangular boxes B_j with positive volumes v_j, upper coordinate endpoints u_{ji} and representatives u_j. Use the fixed half-open convention on all shared box boundaries. Write m_j=ν_{u_j}(1), H_j=H(u_j). Uniform continuity on the rectangle and compact parameter interval allows a sufficiently fine common mesh and a fixed η∈(0,1/4) with

    c∑_j v_j u_{ji} m_j ≤ 1−4η  for every i,
    c∑_j v_j H_j ≥ 1+4η.                                    (3)

Replacing u_i by the upper endpoint of its cell in the cost changes the sum by arbitrarily little as the mesh tends to zero. All m_j and 1−m_j are bounded below by a fixed positive constant. These constants are independent of p and of the target x in the specified range.

## 3. Deterministic cells and independent residue comparison

Fix σ with 0<σ<1/d. For each coordinate set h_i=ceil(x_i/L^{1+σ}), and Q=∏_i h_i. By the polynomial lower bound on each x_i, h_i=(1+o(1))x_i/L^{1+σ} uniformly. Hence

    Q=(c+o(1)) p^{-1} L^{1−dσ},    pQ→∞                    (4)

uniformly on the interval. No primality or random choice of modulus is needed. Use the finite abelian group H=∏_i ℤ/h_iℤ. Partition the orthant into rectangular cells

    C_z=∏_i {z_i h_i,...,(z_i+1)h_i−1},   z∈ℤ_{≥0}^d.

Every cell contains exactly one vector representing each residue of H.

For main bin j use all cells whose real half-open rectangles ∏[z_i h_i,(z_i+1)h_i) are entirely contained in the inverse-scaled box {a:t(a)∈B_j}. This ensures that all chosen sites of these cells lie inside that box, and in particular inside [a,R]^d in the t-coordinates; all distinct bins use disjoint cells. The t-diameter of each cell in every coordinate is h_i L/x_i=O(L^{-σ}) uniformly. In scaled coordinates the union of complete cells in a fixed box is contained in the box and contains its box shrunk on each face by O(L^{-σ}), ignoring continuous boundaries of zero volume. Every cell has volume and integer site count exactly Q. Transforming the volume from scaled coordinates gives

    # main sites in bin j = (v_j+O(L^{-σ})) ∏_i(x_i/L).

Consequently the selected count n_j in bin j has binomial law with mean

    E n_j=(c v_j+o(1))L

and variance no more than its mean. For small fixed relative count tolerances, Chernoff bounds show that all counts satisfy those tolerances with failure exp(−Ω(L)), uniformly in the target. In particular on their good event total selected slots are O(L) and every bin has Θ(L) slots.

Condition on the individual selected counts in each complete cell. Conditional on its count r, each cell's selected sites form a uniformly random r-subset of its Q vectors. Order them independently uniformly, by auxiliary randomness (labels consist of cell index and position). Their residues are uniform ordered distinct r-tuples of H, independently over all cells. Compare this to independent uniform residues for every selected slot. An iid r-tuple conditioned on distinctness is exactly the actual cell residue law; therefore a coupling has failure probability at most binom(r,2)/Q on each cell. Summing over cells bounds total conditional failure by

    O(L²/Q)=o(1)                                            (5)

on the total-count good event, uniformly. We will prove residue assertions under the iid comparison and then transfer them through (5). The deterministic coordinate bounds on selected actual sites remain valid. This argument makes no assertion of independence between a selected site's actual coordinates and its residue.

## 4. Many distinct bounded-cost subset sums

For each main bin j let r_j=floor(n_j m_j). Consider every assignment of exactly r_j coefficients equal to one and n_j−r_j equal to zero among its labeled selected slots. Let V be the product family of all such coefficient assignments, and N=|V|=∏_j binom(n_j,r_j). For all sufficiently small fixed count tolerances, (3) and Stirling give uniformly on the count-good event

    log N = ∑_j n_j H_j+o(L) ≥ (1+2η)L.                    (6)

The error is uniform because the number of bins is fixed, each has Θ(L) slots, and m_j stays a fixed positive distance from zero and one. Every profile has a fixed positive total number ∑r_j of unit entries and all profiles have that same total. If the actual selected vectors labeled by the slots are a_v, every sum s_ω=∑_v ω_v a_v for ω∈V uses pairwise distinct generators. Since a_{v,i}≤u_{ji} x_i/L for slots in bin j, the shared cost bound (3) gives

    0≤s_{ω,i}≤ (x_i/L)∑_j r_j u_{ji} ≤ (1−2η)x_i        (7)

for each i, uniformly after reducing the count tolerances if needed.

Under the iid residue comparison, let Y_v be the independent uniform H-valued residue of slot v, and T_ω=∑_v ω_v Y_v. Every profile has a unit entry, so T_ω is uniform on H. Any two distinct binary profiles of the same total necessarily have at least one slot v with coefficient pair (1,0) and another with (0,1): their supports are distinct finite sets of the same cardinality. Conditional on all other slot residues, these two independent uniform residues show that (T_ω,T_{ω'}) is exactly uniform on H×H. This uses only the exclusive unit entries and is valid for arbitrary composite coordinate moduli.

For any y∈H let N_y count profiles of residue y. Pairwise independence gives

    E N_y=N/Q,    Var(N_y)≤N/Q,
    Pr(N_y=0)≤Q/N.

By (4) and (6), Q/N≤exp(−η L) for all sufficiently small p uniformly. Averaging over all y shows that the expected fraction of missing residues is no more than exp(−η L); Markov's inequality bounds the probability that more than half the residues are absent by 2exp(−η L). Thus with conditional probability 1−o(1) at least Q/2 residues occur. Transfer this assertion to the actual site residue law through the coupling (5), then remove the count conditioning. The failure probability remains o(1), uniformly over the target x.

Sums with distinct residues modulo H are distinct as integer vectors. We have consequently proved, with probability 1−o(1), the existence of at least Q/2 distinct actual main subset sums satisfying (7). This is a statement about the chosen generators in the complete main cells alone. We do not need to cover all residues, to find a selected lattice basis or to repeat any vector.

## 5. Independent exact residual repair

Reveal the complete Bernoulli selections in all the actual main cells, and, if desired, the auxiliary orderings. Nothing outside these deterministic cells has yet been revealed. For a realized collection of distinct sums s_ω as in Section 4, define residuals

    a_ω = x−s_ω.

They are integer vectors, and by (7) every coordinate satisfies a_{ω,i}≥2η x_i>0. In scaled coordinates, t_i(a_ω)≥2η L, which exceeds the fixed R for small enough p. Hence every residual lies outside the entire main-cell region, not merely outside the selected subset or some one bin. Distinct actual main sums give distinct residual vectors.

Conditional on all the revealed information, the Bernoulli selections of these residual vectors are independent with their original probability p. This remains true though the residual list depends on the already exposed main data: the list is finite and measurable with respect to those data (choose one actual sum per attained residue using a fixed ordering), and the residual locations lie in the independent complement. On the success event of Section 4 at least Q/2 such residuals exist. The conditional probability that none is selected is at most

    (1−p)^{Q/2} ≤ exp(−pQ/2) = exp(−Ω(L^{1−dσ})) →0       (8)

uniformly by (4). If any residual a_ω is selected, the exact representation

    x=s_ω+a_ω

uses finitely many distinct selected generators: s_ω uses binary coefficients in the main region and a_ω lies strictly outside that region. No generator can be duplicated. Equations (6)–(8) establish Theorem 1.

The residual mechanism is precisely the one in the source’s Proposition 3.6, used here after a sharp entropy-profile count instead of its preceding coarse diversity lemma, and differs from modular repair using repeated axis or near-axis generators. We use residues only as a simple certificate of MANY distinct bounded sums; the final fresh generator is the target-specific vector of exact missing coordinates. Its independence supplies pointwise coverage. The failure probability in (8) is not enough for a union bound over exponentially many integer targets, and we do not claim uniform simultaneous coverage.

## 6. From uniform pointwise membership to normalized gap shape

Fix C>0. Within R_p(C), for d≥2 the normalized count of points with some coordinate <p^{-ε} is O_{d,C}(ε)+o(1) for each fixed ε>0. For clarity, cover each integer point by its unit half-open orthant cube. The resulting volume is contained in the shifted continuous product bound C X_p(1+1/L)^d, and the strip in coordinate i imposes z_i≤p^{-ε}+1. The logarithmic variables y_i=log((z_i+L)/L)≥0 have Jacobian L^d e^{∑y_i}. The product bound is ∑y_i≤W=L+O(log L); the strip means y_i≤M≤ε L+O(1). Thus its volume is bounded by

    L^d ∫_0^W e^s ∫_0^{min(M,s)} (s-u)^{d−2}/(d−2)! du ds
       ≤ L^d M e^W W^{d−2}/(d−2)! = O_{d,C}(ε G_p)+o(G_p).

For d=1 the strip count ≤p^{-ε}+1=o(G_p) when 0<ε<1. We take ε↓0 after p→0. Outside the strips the plain and shifted products differ by relative o(1), uniformly.

Take fixed 0<C_-<c_d^*. Using the preceding companion's uniform pointwise lower statement for F_p on R_p(C_-) excluding a smaller fixed positive product cutoff and excluding coordinate strips, the expected number of occupied points in this interior portion is o(G_p) by (1). Markov's inequality makes it o_P(G_p); send the smaller cutoff and strip width to zero after p→0. Thus

    |F_p∩R_p(C_-)|=o_P(G_p).                                (9)

Take fixed C_+>c_d^*. Enlarge the source's outer constant C if necessary to exceed C_+. With high probability every gap of F_p lies in R_p(C). In R_p(C)\R_p(C_+) outside the strips, the uniform plain-product approximation puts each target in some fixed compact interval strictly above c_d^* for all sufficiently small p. Theorem 1 bounds the gap probability there by a common o(1). Hence the expected number of gaps there is o(G_p), again by (1), and Markov gives o_P(G_p). The strips in R_p(C) contribute O(ε)G_p+o(G_p), arbitrarily small on letting ε↓0. Therefore

    |(ℤ_{≥0}^d\F_p)\R_p(C_+)|=o_P(G_p).                  (10)

For the normalized symmetric difference at c_d^*, add (9), (10), and the normalized annulus count converging to (C_+−C_-)/(d−1)! by (1). Send C_-↑c_d^* and C_+↓c_d^*. The genus limit follows since two cardinalities differ by at most their symmetric difference. The preceding companion establishes the same genus convergence for S_p at c_d/(d−1)!; since F_p⊂S_p and both complements are finite with high probability, subtracting these limits gives the exact normalized count of S_p\F_p. This proves Theorem 2. Restriction to a coordinate face is identical to the lower-dimensional Bernoulli orthant model: nonnegative coordinates cannot cancel a positive coordinate to zero, so no off-face selected point participates. The same theorems apply within that face.

## 7. Scope and attribution

This completes the matching normalized shape for distinct subset sums in the exact Bitonti–Kravitz Bernoulli orthant model, refining the source's constant-factor gap and distinguishing shapes quantitatively. The source's Theorem 1.3 and Appendix A Lemma A.2 are explicit prior inputs, and the preceding companion supplies the lower entropy barrier and unrestricted-monoid genus. Binary type coding and modular sampling are natural variants of the preceding proof; the entropy-optimized binary type construction is what reaches the sharp constant. Independent residual selection itself is directly credited to source Proposition 3.6 and is not claimed new. No new general subset-sum covering theorem, all-target sharp outer containment, full boundary-layer law, or convergence of moments is claimed.
