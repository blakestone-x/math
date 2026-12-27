# Critical versus subcritical heat-semigroup decay: the literal operator conjecture fails for every weight

**Independently internally audited mathematical result.** This is a rigorous counterexample to the unrestricted self-adjoint *semigroup-norm* conjecture, not the separate elliptic heat-kernel conjecture, and not a claim about a real heat-transfer device.

## 1. Exact source and prior boundary

D. Krejčiřík and E. Zuazua, “The Hardy inequality and the heat equation in twisted tubes”, J. Math. Pures Appl. 94 (2010), 277–303, https://arxiv.org/abs/0906.3359, conclusion §6, final Conjecture, PDF p.32 (printed preprint page32; extracted lines3265–3283). It asks the weighted operator-norm ratio limit for two arbitrary self-adjoint operators on L² of a connected open subset of Euclidean space; no elliptic differential, heat-kernel positivity, locality, or unboundedness assumption is included. The first operator has spectral bottom zero and a criticality condition expressed there as H−V negative for every nonzero smooth nonnegative compact potential V. The second has spectral bottom zero and a smooth strictly positive Hardy multiplier.

Krejčiřík's July10 2012 OTAMP problem sheet, “Large-time behaviour of the heat equation: subcriticality versus criticality”, p.1, https://nsa.fjfi.cvut.cz/problems/02_OTAMP_2012/2012-03/2012-03_OTAMP_Krejcirik.pdf, states the criticality condition unambiguously as inf σ(H₀−V)<0. Conjecture 1 asks a positive weight w such that the ratio of norms of e^(−tH₊) and e^(−tH₀), both from L²(w dx) to unweighted L², tends to zero. Conjecture 2 explicitly adds the elliptic differential-operator hypothesis and asks a locally uniform heat-kernel ratio instead. The statement notes that no direct relation between the two formulations is known. The AIM 2015 workshop open problems §21.1 p.8 repeats exactly the same distinction, https://aimath.org/pastworkshops/nonselfadjointproblems.pdf. These direct sources establish the scope; we do not rely on an informal interpretation of the 2010 wording.

**Mandatory separate prior:** Kaiwen Jin, “A smooth counterexample to critical–subcritical heat-kernel comparison”, October15, 2026, exact primary TeX https://raw.githubusercontent.com/MColbrook/AIM/24edaadc6bb272737d8da0745c662c992db07b22/research/solutions/217-critical-subcritical-heat-ratio/paper/main.tex, Thm1.1 (lines57–73). Claims two smooth bounded-potential Schrödinger operators on the line with critical/subcritical Green-integral behavior and infinite limsup of their diagonal heat-kernel ratio; it explicitly targets source Conjecture2, not the existence of a weight in Conjecture1. Registry https://clopen.solutions/OP-00421 records Solution claimed October18, unverified. We do not independently certify that proof here and do not claim first disproof of heat-kernel comparison. The weighted norm counterexample below is a separate theorem: it exhibits a single pair with failure for every permissible weight, despite form ordering and simultaneous diagonalization. The Jin construction is a distinct spatially local Schrödinger model; our operators are bounded nonlocal. The existence of an earlier diagonal heat-kernel counterexample alone does not imply failure of the existential weighted operator norm statement. Other current targeted searches for the exact norm conjecture, including specialist registries (WRS/LeftToSolve/certXiv/Hexagon/AI Proof Watch), did not identify an exact prior result; priority not guaranteed. Live internal repository search at a05be856ac67805cd220282919dad223d0934886 for Krejcirik subcritical semigroup, critical subcritical heat ratio, 0906.3359, and workshop identifier returned no matching proof; other Krejčiřík magnetic/Robin work is distinct.

## 2. Exact theorem

For every d≥1 on the connected open cube Ω=(0,1)^d there exist bounded, real, nonnegative, simultaneously diagonalizable self-adjoint operators
  0 ≤ H₀ ≤ H₊ ≤ I,  infσ(H₀)=infσ(H₊)=0,  ker H₀=ker H₊={0},
such that:

(i) infσ(H₀−V)<0 for every nonnegative nonzero V∈C_c^∞(Ω);

(ii) H₊≥ρ as a form inequality for an explicit smooth everywhere strictly positive function ρ on Ω;

(iii) for every measurable weight w:Ω→(0,∞) finite almost everywhere for which the displayed weighted norms are finite,
  limsup_(t→∞) ||e^(−tH₊)||_(L²(w)→L²) / ||e^(−tH₀)||_(L²(w)→L²) = 1.

In fact the same unbounded sequence of times works for every such weight. Since the operators commute and H₀≤H₊, the quotient never exceeds1. Both semigroups converge strongly to zero on unweighted L². The result thus is not an elementary zero-eigenfunction obstruction or caused by absence of form order.

## 3. Explicit orthonormal system

Write x=(x₁,x') and I_n=(2^(−n−1),2^(−n)), n=0,1,..., with slabs U_n=I_n×(0,1)^(d−1). Their union has full Lebesgue measure in Ω; every nonempty open ball in Ω meets the interior of some slab. Let e_j=|I_j|^(−1/2)1_(U_j), j≥1, orthonormal normalized slab constants.

Choose a sequence of pairs (r_j,k_j) with r_j≥0, k_j≥1, such that each pair occurs exactly once and for every fixed r the associated frequencies tend to infinity along its subsequence. For example enumerate (r,k) by increasing r+k, breaking ties by r. For j≥1 define
  g_j(x) = √(2/|I_(r_j)|) sin(2π k_j (x₁−2^(−r_j−1))/|I_(r_j)|) 1_(U_(r_j)).
These are orthonormal, including across distinct slabs; their means on their own slabs vanish, and every g_j is orthogonal to every e_i. All functions are real. For each r and each h∈L¹(U_r), oscillatory averaging (Riemann–Lebesgue, first integrate the other coordinates) gives along r_j=r:
  ∫ h|g_j|² → (1/|I_r|)∫_(U_r) h.
This works for general measurable h, not only smooth.

Take
  μ_j=2^(−16^j), λ_j=μ_j², a_j²=2^(−j) μ_j,
  φ_j=√(1−a_j²)e_j+a_j g_j.
Then (φ_j) is orthonormal. Put P=orthogonal projection onto their closed span, P_j=|φ_j><φ_j|. Define
  H₀=(I−P)+Σ_(j≥1) λ_j P_j,
  H₊=(I−P)+Σ_(j≥1) μ_j P_j.
The series converge in operator norm because the orthogonal coefficients tend to zero (the norm of each tail is its largest coefficient). These bounded self-adjoint nonnegative operators commute; their order and top bound are immediate. Spectral bottom zero follows from λ_j,μ_j→0. Neither has kernel because every coefficient is strictly positive and the complement has eigenvalue one.

## 4. Criticality of H₀

Let V as in (i) and fix r such that ∫_(U_r)V>0. On infinitely many j with r_j=r and j≠r, g_j and e_j have disjoint supports, so
  ⟨Vφ_j,φ_j⟩≥a_j²∫ V|g_j|².
Along this subsequence the integral converges to strictly positive mean by §3. Since λ_j/a_j² = 2^j μ_j→0, eventually
  ⟨(H₀−V)φ_j,φ_j⟩=λ_j−⟨Vφ_j,φ_j⟩<0.
The Rayleigh principle gives the exact printed criticality condition for every V. No pointwise nonnegative ground state or irreducibility property is invoked because this is the abstract source condition.

## 5. Strict smooth Hardy multiplier for H₊

Let ρ₀(x)=exp(−x₁^(−4)), smooth strictly positive in Ω and ≤1. On U_j with j≥1, ρ₀≤exp(−16^j). Hence
  ||√ρ₀ φ_j||² ≤2 exp(−16^j)+2a_j².
Consequently S=Σ_j μ_j^(−1)||√ρ₀ φ_j||² is finite: first summands ≤2 exp(−(1−log2)16^j); second summands ≤2·2^(−j). For any u, write u=u_⊥+Σ c_jφ_j. Weighted Cauchy–Schwarz (or the triangle inequality followed by Cauchy–Schwarz) for finite sums and then convergence yields
  ||√ρ₀ Pu|| ≤ √S (Σ μ_j |c_j|²)^(1/2).
Also ||√ρ₀ u_⊥||≤||u_⊥||. Therefore by scalar Cauchy–Schwarz
  ||√ρ₀ u||² ≤ (1+S)(||u_⊥||²+Σ μ_j|c_j|²) = (1+S)⟨H₊u,u⟩.
Thus ρ=ρ₀/(1+S) is strict smooth Hardy multiplier. Note the absence of any singularity in the open cube.

## 6. Every admissible weight: same bad subsequence

Let w be finite strictly positive a.e. If e^(−tH) is bounded from L²(w) to L² at a positive time for either bounded H above, then the embedding L²(w)→L² is bounded: its inverse after the semigroup is multiplication in spectral calculus e^(tH), bounded by e^t on L². More explicitly for all f∈L²∩L²(w),
 ||f||₂≤e^t ||e^(−tH)f||₂≤constant||f||_(L²(w)).
Testing indicators where w is arbitrarily small (the domain has finite measure) proves ess inf w>0. Conversely this condition suffices for both norms finite. Thus no possible admissible weight is omitted. If w is merely positive measurable but ess inf zero, both norms are infinite and their ratio is not a real-valued limit as asked. By the isometry f↦√w f, write M for the bounded multiplication w^(−1/2) on L² and D_i(t)=||e^(−tH_i)M||² = ||M e^(−2tH_i)M||, i=0,+.

Take t_j=μ_j^(−1/2), and consider the subsequence of j≥2 with r_j=0. This subsequence is universal, independent of w. The functions e_j and g_j have disjoint supports there. Since h=w^(−1) is bounded, finite and positive almost everywhere, oscillatory averaging yields
  ||Mφ_j||² ≥ a_j²∫_(U_0) w^(−1)|g_j|² ≥ c_w a_j²
for all sufficiently large j on the subsequence, with c_w>0. By projecting onto φ_j, D₀(t_j)≥e^(−2t_jλ_j)||Mφ_j||²≥(c_w/2)a_j² eventually.

Split the spectral basis at j. On the infinite spectral tail span{φ_k:k≥j}, e^(−2t_j H₊)≥e^(−2t_j μ_j) e^(−2t_j H₀), because μ_k≤μ_j and e^(−2t_jλ_k)≤1. On its orthogonal complement the nonnegative operator e^(−2t_jH₀) is bounded above by e^(−2t_jλ_(j−1))I (the complement eigenvalue1 and earlier λ's are not smaller). Combining the two orthogonal blocks gives the whole-space form inequality
  e^(−2t_j H₊) ≥ e^(−2t_j μ_j)[e^(−2t_jH₀) − e^(−2t_jλ_(j−1))I].
Sandwich with M and take the supremum over unit vectors. This gives
  D₊(t_j) / D₀(t_j)
    ≥ e^(−2t_jμ_j) [1 − e^(−2t_jλ_(j−1))||M||² / D₀(t_j)].
Now t_j μ_j=√μ_j→0 and μ_j=μ_(j−1)^16, so t_j λ_(j−1)=μ_(j−1)^(−6). In particular
  e^(−2t_jλ_(j−1)) / a_j²
    = exp(−2 μ_(j−1)^(−6)+j log2+16^j log2) →0.
The quotient squared tends to one along the universal j-subsequence. Upper bound D₊(t)≤D₀(t) for all t follows from e^(−2tH₊)≤e^(−2tH₀) in the common basis, followed by sandwiching. Taking square roots proves (iii).

Finally e^(−tH_i)→0 strongly by spectral dominated convergence and absence of kernel. The proof does not depend on an unknown weight or alter operators after the weight is chosen. It actually disproves even convergence along all large times with a universal subsequence of almost exact equality.

## 7. Scope and further check

This candidate is a full negative answer to the literal unrestricted bounded-or-unbounded self-adjoint semigroup-norm conjecture of Krejčiřík–Zuazua (2010), clarified by Krejčiřík (2012/2015). It does not prove failure of the same norm statement in the narrower class of local elliptic generators, let alone positive semigroups. The separate Jin 2026 prior claim already concerns local elliptic heat kernels and is explicitly credited. No claim of experimental or hardware relevance, no first-priority guarantee. Independent auditors should check source exact roles, the bounded inverse argument for arbitrary weights, orthogonality/oscillatory averaging in the slabs, and form comparison at the chosen times.