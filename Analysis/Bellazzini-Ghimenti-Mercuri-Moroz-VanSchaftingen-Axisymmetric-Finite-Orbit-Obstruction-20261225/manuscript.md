# Axisymmetric Coulomb–Sobolev embeddings cannot improve the nonsymmetric range: a finite-orbit obstruction

Status: candidate direct mathematical observation, not independent novelty established. This note addresses only the axisymmetric example in §1.5.3 of Bellazzini–Ghimenti–Mercuri–Moroz–Van Schaftingen, arXiv:1612.00243, *Sharp Gagliardo–Nirenberg inequalities in fractional Coulomb–Sobolev spaces*, Trans. AMS 370 (2018). Their own nonsymmetric optimality construction supplies the main method, and must be credited. No claim is made about arbitrary symmetry groups without finite nonzero orbits.

## Exact scope

Their §1.5.3 (arXiv PDF p. 7) proposes that the universal critical α for improved Coulomb–Sobolev embeddings with a given symmetry may equal the number of variables needed to describe functions of that symmetry; specifically they expect α=2 for axisymmetric functions of three variables. Under the usual axisymmetric meaning, invariance under all rotations around a fixed axis, this prediction is false. In fact, their Theorem 1.1 nonsymmetric range remains exact for every compact subgroup G of O(d) with a finite nonzero orbit. This includes standard axisymmetry, axisymmetry supplemented by reflection across the equatorial plane, all finite orthogonal groups, and rotational symmetry around a positive-dimensional fixed subspace. There is also no compact embedding into any finite L^p in this setting, even within an otherwise admissible range.

Write
  H(u)^2 = ∫ |ξ|^{2s}|û(ξ)|² dξ,
  C(u) = ∬ |u(x)|^q |u(y)|^q / |x-y|^{d−α} dx dy,
  E(u)^2 = H(u)^2+C(u)^{1/q}.
The harmless positive Fourier convention constant in H has no role. Assume d≥1, 0<α<d, s>0, q≥1, 1≤p<∞. Let
  D=d+α−q(d−2s),
  p0=2(2qs+α)/(2s+α).
For s<d/2 set pS=2d/(d−2s).

**Theorem.** If G≤O(d) has a finite nonzero orbit, then the G-invariant Coulomb–Sobolev space embeds continuously into L^p if and only if:
- s≥d/2: p≥p0;
- s<d/2 and D>0: p0≤p≤pS;
- s<d/2 and D<0: pS≤p≤p0;
- D=0: p=pS=p0.
The same ranges hold for the scale-invariant inequality (1.3) when D≠0 and refined Sobolev inequality (1.7) when D=0. This theorem is not a claim about a sharp inequality constant.

Sufficiency is exactly the cited Theorem 1.1 and Theorem 1.2, restricted to the invariant subspace; there is nothing novel about that direction. We give complete necessity, including the degenerate case.

### 1. Finite-orbit bump construction

Fix a nonnegative nonzero radial η∈C_c^∞(B(0,1)) and a nonzero v with finite orbit O=Gv={v_1,...,v_k}. All |v_i|=|v|. For integer m≥1 and a>0 define
  w_{a,m}(x)=∑_{r=1}^m∑_{i=1}^k η(x−ar v_i).
It is G-invariant because radial η is unchanged by every orthogonal transformation and G permutes O. For fixed m the km distinct center positions diverge pairwise as a→∞: distinct r have distinct radii; equal r and distinct i have distinct directions. Thus the supports eventually are disjoint. Consequently
  ||w_{a,m}||_p^p=km||η||_p^p.
The diagonal terms of H² equal km H(η)². Cross terms are Fourier transforms at vectors tending to infinity of |ξ|^{2s}|η̂(ξ)|²∈L¹. By the Riemann–Lebesgue lemma they tend to zero. The diagonal terms of C equal km C(η). The cross integrals tend to zero by the positive gap between supports and the bound |x−y|^{−(d−α)}≤gap^{−(d−α)}; disjoint supports give exactly |w|^q=∑ |η translated|^q. For each m choose a sufficiently large a_m for both quadratic and Coulomb energies to lie between half and twice their diagonal values. Writing M=km, w_m=w_{a_m,m},
  H(w_m)^2 ≍ M, C(w_m) ≍ M, ||w_m||_p^p=M||η||_p^p,
with constants independent of m. This is the finite-orbit invariant form of the authors' own optimality construction (3.7)–(3.9), pp.10–11. The crucial new observation is simply that an axis has nonzero fixed points.

### 2. Necessity of the nonsymmetric p0 endpoint

For D≠0 put ℓ=M^{(q−1)/D}, A²=M^{-1}ℓ^{−(d−2s)}, and u_m(x)=A w_m(x/ℓ). Dilation preserves symmetry. The exact scaling laws give H(u_m)^2 ≍ 1 and C(u_m) ≍ 1, while
  ||u_m||_p^p = ||η||_p^p M^{1−p/2+(q−1)(d−p(d−2s)/2)/D}
             = ||η||_p^p M^{[2qs+α−p(2s+α)/2]/D}.
If D>0 and p<p0, or D<0 and p>p0, the positive exponent shows unbounded L^p on a bounded E ball. This works for all s>0, including s≥d/2, and q=1 (ℓ=1 in that case). D<0 is possible only for s<d/2.

### 3. Necessity of the Sobolev endpoint and degenerate case

For s<d/2 test the radial single-bump family u_ℓ(x)=ℓ^{−(d−2s)/2}η(x/ℓ), automatically G-invariant. Then H(u_ℓ)^2 is constant, C(u_ℓ)=ℓ^D C(η), and ||u_ℓ||_p^p=ℓ^{d−p(d−2s)/2}||η||_p^p. If D>0 let ℓ↓0 and exclude p>pS. If D<0 let ℓ↑∞ and exclude p<pS. If D=0 both directions leave the E norm fixed, and exclude every p≠pS. Together with sufficiency these establish the entire stated ranges. The bounds p0 versus pS have the asserted order since D has that sign.

Any of inequalities (1.3) or (1.7) implies the continuous E embedding in its admissible range (with nonnegative powers); outside that range, the constructions above even exclude the embedding itself. In particular, for D≠0, the p0 family has both H and C bounded away from zero as well as above, so it directly excludes (1.3) even if a proposed exponent were negative. For the opposite Sobolev-endpoint failures, the exponent of H in (1.3) is positive but the Coulomb exponent is negative, so failure of continuous embedding by itself need not imply failure of an inequality with negative exponents. To exclude those p directly, add a fixed invariant radial bump disjoint from the scaled radial test by replacing the test center with the exploding finite orbit of radius L_ℓ≫ℓ+1 (use k copies, not m). The norms of the test copies are H²≈k H(η)² and C≈k ℓ^D C(η)→0, and the fixed bump gives H and C bounded above and below, by choosing L_ℓ large to suppress H cross terms (Riemann–Lebesgue for each fixed ℓ) and Coulomb cross terms. L^p still diverges. Thus even the formal scaling inequality cannot hold for these p, irrespective of exponent signs. At D=0 use (1.7) at its prescribed p only.

### 4. Noncompactness

Take m=1, a→∞ in §1, so every support escapes to infinity and E is bounded. L^p mass is constant k||η||_p^p>0; any norm-convergent subsequence would converge to zero on each fixed ball, hence to zero globally, impossible. Thus ordinary compactness fails even for interior admissible p. This is also consistent with the standard symmetry compactness principle based on size of group orbits, rather than the dimension of an orbit-space coordinate description.

## Interpretation and prior audit

The exact finite-orbit statement corrects the conjectured α=2 for the usual axial symmetry in d=3: for all α∈(0,3) there is no improvement at all, even α>2. For example s=1,q=2,α=5/2 gives p0=26/9>2; every axisymmetric p below p0 fails by a sequence of bumps on the axis. Important distinction: a product rotation group whose every nonzero orbit is infinite may behave differently; this paper neither proves nor disproves a modified conjecture for such groups. The original authors' radial result is unchanged.

Primary source directly examined: arXiv:1612.00243 PDF, Theorem 1.1 pp.4–5, Theorem 1.2 p.4, §1.5.3 p.7 and the explicit translation proof (3.7)–(3.9) pp.10–11; their latter proof follows Ruiz §5. The present argument is an immediate adaptation of that published method, not a claim of a new general functional-analytic technique. Broad search on 2026-12-25 UTC for axisymmetric/cylindrical Coulomb–Sobolev improvement and fixed-point subspace counterexample returned related but no exact source addressing this paragraph. Direct WRS full-text index 12,635 versions: all four queries (1612 00243; axisymmetric coulomb sobolev; cylindrical coulomb sobolev; bellazzini ghimenti mercuri moroz van schaftingen) zero. Direct Hexagon search for axisymmetric coulomb and Coulomb Sobolev both zero visible matching works; arXiv-ID query timed out. EvidencePress API cached 454 papers, zero exact ID, axisymmetric coulomb, coulomb-sobolev, Bellazzini matches. Internal repository scoped search axisymmetric Coulomb Sobolev zero. Priority remains provisional; the result is best labeled a concise source-based correction/clarification rather than an original breakthrough.

No external outreach or repository mutation performed. A separate cold audit is required before any verified label.
