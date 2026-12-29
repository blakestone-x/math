---
title: "Linear metric rigidity of compact chord hosts from differentiable distance anchors"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "A finite-dimensional normed chord host has linear internal isometry rigidity when differentiable distance anchors span the dual at every point. We require differentiability only in the selected chord directions, not global smoothness. This applies to every compact set in a smooth strictly convex normed plane, and to every positive-relative-volume compact set in any finite-dimensional strictly convex norm, even nonsmooth and with empty interior. A linear fixed-host Hausdorff–Gromov–Hausdorff lower bound follows. The proof uses subgradient estimates, compactness, and rescaled iteration of arbitrary discontinuous approximate maps to obtain actual intrinsic isometries, without extending them to the ambient space."
---

# Context and attribution

Adams, Frick, Majhi and McBride [1], Question 4, ask about broader suitable hosts for Hausdorff versus Gromov–Hausdorff bounds. Our result concerns a fixed compact chord host versus a subset, and pairwise alignment with a mesh term. It does not prove a mesh-free estimate for all dense pairs. Adams et al. [2] study the whole finite-dimensional normed space at finite Hausdorff distance, a distinct problem.

We explicitly credit Zixuan He's two December 2026 preprints [3,4]. His smooth intrinsic Riemannian rigidity proof normalizes by a nearest isometry and recovers a limiting displacement via finitely many smooth distance landmarks, then uses Killing fields and boundary tangency; his packing paper iterates arbitrary near-isometries to derive packing moduli for compact hosts, homological sufficient conditions, and a fixed real-tree obstruction. These methods are important direct antecedents, not inventions here. Our extension uses pointwise norm-gradient frames on a fixed compact chord host, even a singular or disconnected one, and rescales iteration to obtain actual intrinsic isometries. No manifold regularity, ambient extension, local homology, retraction, or smooth Killing-field integration is required. The earlier intrinsic tree obstruction does not concern the ambient chord metric of arbitrary subsets.

The canonical Euclidean compact-host theorem and analytic strictly convex five-dimensional counterexample [5] are antecedents; our theorem is compatible with both. In the counterexample the full affine span is five-dimensional and norm gradients at the origin miss two vertical directions. Framework rigidity literature [6] is related but not the compact-host statement below. Primary sources [1,3,4] were directly inspected, including both WRS papers reached through their archive. A targeted second search did not identify the identical theorem; first priority remains unestablished.

# Theorem 1 (pointwise smooth anchors, no global smoothness)

Let E be a finite-dimensional real normed space with arbitrary norm N. Let K⊂E nonempty compact, work in its affine-span direction space translated to E. Assume for every p∈K there exist m=dim E anchors a_1,...,a_m∈K such that p−a_i≠0, N is differentiable at each p−a_i, and gradients DN(p−a_i) form a basis of E*. Then there is a finite host-dependent constant C_K such that

$$
\inf_{S\in\mathrm{Isom}(K)}\sup_{p\in K}N(f(p)-S(p))\le C_K\,\mathrm{dis}(f)
$$

for every set map f:K→K (no continuity/surjectivity assumed). Here Isom(K) denotes the surjective isometries of K for the chord metric; they need not extend to the ambient space. The distortion is defined by

$$
\mathrm{dis}(f)=\sup_{p,q\in K}|N(f(p)-f(q))-N(p-q)|.
$$

 Consequently d_GH(K,X)≥d_H(K,X)/(2C_K) for each nonempty compact X⊂K, and dense-pair alignment with mesh term holds by same corollary. Global smoothness or uniform neighborhood smoothness at anchors is not required. A zero-dimensional host is a singleton and trivial.

**Proof.**

**Step 1: compactness and normalization.** The group Isom(K) is compact in the uniform metric by Arzelà–Ascoli. A limit of its elements is an isometric self-embedding. Every isometric self-embedding of compact K is onto: if p lies outside its closed image with positive distance to that image, its iterates are pairwise separated by at least this distance, impossible in a compact space. Uniform distance from any map to this compact group attains its infimum because it is Lipschitz in the isometry variable.

Any sequence with distortion tending to zero has a subsequence uniformly convergent to an exact isometry: on a countable dense set take pointwise compact subsequences, extend the distance-preserving limit by completion, and use a finite net and the distortion upper bound to obtain uniform convergence. Hence near-isometry distance to the group tends to zero. If no linear bound, choose f_j with δ_j=min uniform distance to group > j ε_j, ε_j=dis f_j. Compose with the minimizing isometry inverse on the codomain. Its action preserves distances and takes the isometry group bijectively to itself, so identity is nearest and sup_N(f_j−id)=δ_j, δ_j→0, ε_j/δ_j→0. Define v_j(p)=(f_j(p)−p)/δ_j, supremum of N(v_j(p)) over p is one.

**Step 2: uniform velocity compactness** with only differentiability at individual anchors. Basic convex fact: if N differentiable at nonzero w, then all subgradients φ of N at w' close to w are uniformly close (dual norm) to DN(w). Indeed norm subgradients at nonzero w' have dual norm1 and φ(w')=N(w'), thus lie compact dual unit sphere. Any sequence w'→w and φ_{w'} subsequence limit has norm1 and supports w, and differentiability at w makes support functional unique. Therefore convergence uniform in choice of φ. This does not imply differentiability nearby and does not assume it.

Fix tolerance τ>0. For any p choose its smooth anchor basis and let M_p:E→R^m have rows φ_i=DN(p−a_i). Use sup norm in target and N in domain; inverse operator norm B_p finite. Choose η_p>0 with 4 B_p η_p≤τ (or any smaller). By the convex fact, take neighborhood U_p of p such that all subgradients of N at q−a_i and sufficiently small perturbations thereof, for q∈U_p∩K, lie within η_p of φ_i. Explicitly take nonzero ball about p−a_i where all subgradients close, then choose U half radii and require perturbations <remaining half radii. For sufficiently large j, perturbation δ_j(v_j(q)−v_j(a_i)) has N≤2δ_j, so both base and displaced difference are in this fixed neighborhood, uniformly q. Convex subgradient inequality at each endpoint of displacement h gives lower φ_base(h) and upper φ_shifted(h) for norm increment; since these functionals within η_p of φ_i, after dividing by δ_j difference from φ_i(v_j(q)−v_j(a_i)) is ≤2η_p. Distortion ε_j bounds actual norm increment, yielding
 |φ_i(v_j(q)−v_j(a_i))|≤ε_j/δ_j+2η_p.
Thus with w_{p,j}=M_p^{-1}(φ_i(v_j(a_i)))_i,
  sup_{q∈U_p∩K} N(v_j(q)−w_{p,j}) ≤ B_p(ε_j/δ_j+2η_p).
For fixed tolerance finite cover of K by such U_p. Construct covers for τ=1,1/2,1/3,..., each finite; union of their selected anchor sets is countable. By boundedness extract single diagonal subsequence along which v_j(a) converges at every one of these anchors. 

For any fixed cover, w_{p,j} converge at its finitely many centers. The sup error bound on each neighborhood has limsup ≤2 B_p η_p≤τ/2. Comparing v_j and v_l via constant approximate w_{p,j},w_{p,l}, uniform on finite cover, gives limsup_{j,l→∞} sup_K N(v_j−v_l)≤τ. Since τ arbitrary, v_j uniformly Cauchy, converges to V. For every τ and p there is cover neighborhood containing p in which V differs from same limiting constant by ≤τ/2, so oscillation ≤τ; hence V continuous on K. sup_N V=1. This works despite f_j/v_j potentially discontinuous and N nonsmooth on other directions.

**Step 3: rescaled iteration.** Define rescaled iterations Φ_j(t,p)=f_j^{floor(t/δ_j)}(p) have time movement ≤|t−s|+δ_j and spatial distortion ≤T ε_j/δ_j on [0,T]. Dense-net diagonal and asymptotic equicontinuity give uniform convergent subsequence to Φ_t(p)∈K, every Φ_t exact self-isometry onto. For n=floor(t/δ_j), the exact telescoping identity is

$$
\Phi_j(t,p)-p=\delta_j\sum_{r=0}^{n-1}v_j(f_j^r(p)).
$$

Replacing v_j by V costs a uniform error bounded by T times their uniform difference; the resulting sum is the integral of V composed with the step function Φ_j, up to an interval of length at most δ_j. Uniform convergence and continuity of V permit passage to the limit, giving

$$
\Phi_t(p)=p+\int_0^t V(\Phi_s(p))ds.
$$

 Since movement≤s, continuity of V gives Φ_t=id+tV+o(t) uniformly. At t=δ_j, this exact isometry approximates f_j by o(δ_j), contradiction to minimal δ_j. No ODE or ambient extension needed. This proves the theorem.



# Corollary A (all smooth strictly convex normed planes)

Let E be two-dimensional with norm N C¹ off zero and strictly convex unit ball. Every nonempty compact K⊂E has the preceding conclusions, including arbitrary fractal and disconnected sets, no smooth manifold/reach/topology hypothesis. 

If K is not collinear, choose three noncollinear anchors. For every p∈K, among vectors p−a (nonzero) at least two are nonparallel (otherwise all three anchors would be collinear). 

Their norm gradients cannot be linearly dependent: norm gradients have dual norm1 by differentiability and homogeneity (supporting norm functional). Linear dependence would mean equal up to sign; a common support functional of strict convex unit ball has unique supporting point, so normalized vectors would agree up to sign, contradiction. Thus gradient span full dual at every p. Apply Theorem1. 

If K is collinear, work in 1D affine span, where induced norm is scalar absolute value and any nonzero difference has nonzero gradient, so criterion holds for K≥2 points; singleton trivial. In particular all l_p planes for 1<p<∞ (including p>2 zero curvature cases, 1<p<2 not C² everywhere) satisfy positive linear fixed-host lower bound. In particular the higher-dimensional analytic counterexample does not extend automatically to dimension two.



# Theorem 2 (all positive-volume compact hosts in strictly convex norms)

Let E any finite-dimensional real strictly convex normed space (norm may be nonsmooth). Let K be compact of positive Lebesgue measure in its affine span. Then Theorem1 applies. In particular every compact convex body in its affine span, any compact set with relative interior, and any positive-measure compact sets even with empty interior, have linear internal isometry rigidity and d_GH≥c_K d_H.

Proof: translate to affine-span direction space, restrict norm (strict convexity preserved), m=dim E. Singleton trivial when m=0. Norm is globally Lipschitz on finite-dimensional E (equivalent to Euclidean norm), so differentiable Lebesgue-a.e. by Rademacher. Fix p∈K. Suppose gradients at all differentiable nonzero w∈p−K do not span E*. Then choose nonzero v∈E annihilating all these gradients. The set of smooth nonzero w∈p−K has full measure in p−K and thus positive measure. (Differentiability locus of Lipschitz map is measurable; alternatively take a full-measure measurable subset where differentiable.) By Fubini in direction v, there exists an affine line parallel v whose intersection with this set has positive 1D measure, hence contains two distinct points w_1,w_2. On the line, convex function t↦N(w_0+t v) has derivative zero at these two points (ambient differentiability, v annihilator). Both points are global minimizers on line by convex derivative inequality, with same minimum value; convexity implies entire connecting segment constant at that value. If value0, norm zero only at zero so points cannot be distinct; if positive, normalized segment lies on unit sphere, contradict strict convexity. Thus gradient span full. Pick m basis gradients from p−K smooth points as anchors. This proves pointwise assumption of Theorem1 for all p. This proves the claim.

Remark: positive-measure assumption does not imply nonempty interior, so theorem substantially extends smooth-relative-interior result. Works in all finite dimensions, no strong convexity curvature condition. Smooth strictly convex planar compact hosts, even zero measure, remain covered by core note; in nonsmooth plane zero-measure case the smooth-anchor condition may not hold. No assertion all such hosts. If K has at each p more than countably many directions from p in strictly convex normed plane, then smooth anchors do exist: a planar convex norm is nondifferentiable in at most countably many directions (corners of unit circle), so choose two smooth nonparallel directions; gradients independent by strict convexity. Indeed, the interiors of the normal cones at distinct nonsmooth points of the planar unit circle give disjoint open angular intervals, so there are only countably many of those points. This auxiliary observation does not require positive area.



# Corollary B (Hausdorff–GH linear bound)

For every nonempty compact X contained in K with the host K satisfying Theorem 1,

$$
\frac{1}{2C_K}d_H(K,X)\le d_{GH}(K,X)\le d_H(K,X).
$$

(take C_K≥1). Upper standard common ambient inclusion. For any correspondence R⊂K×X select map f:K→X with graph in R; dis(f)≤dis(R). Theorem1 gives S exact onto isometry of K with uniform distance≤C_K dis(R). Hence each y∈K, y=S(p), lies within C_K dis(R) of f(p)∈X. Thus H≤C_K dis(R), inf gives lower. Nonclosed X can pass compact closure if definition allows. This is the fixed-host vs subset scope, no all dense-pair pure H inequality.



# Dense-pair alignment with mesh term

Let X,Y be nonempty compact subsets of K and correspondence R with distortion D. Set h_X=d_H(K,X); choose f:K→Y by nearest x(p)∈X and associated y(p) with (x(p),y(p))∈R. Then dis f≤D+2h_X. Approximate by S∈Isom(K) at uniform distance≤C_K(D+2h_X). For any (x,y)∈R choose f(x) via x(p)=x (possible since x∈X), so d(f(x),y)≤D. Hence d(Sx,y)≤(C_K+1)D+2C_K h_X. If h_Y smaller, reverse correspondence, obtain inverse S and analogous bound. Therefore inf_S sup_R d(Sx,y)≤C'_K(D+min(h_X,h_Y)), and d_GH(X,Y)≤inf_S d_H(SX,Y)≤C'_K(2d_GH(X,Y)+min mesh). This is intrinsic host-isometry alignment (not ambient alignment) with necessary mesh term, consistent with prior interval examples. Main new result is linear one-host vs subset and internal rigidity, not pure dense-pair estimate.



# Limits and independent verification

Two independent referees reconstructed the smooth anchor proof, near-isometry compactness, arbitrary-map rescaled iteration and integral identity; two independently reconstructed the stronger pointwise-differentiability refinement, including subgradient uniformity, finite-cover diagonal compactness and the positive-volume Fubini argument. They checked line and singleton cases, the affine-span convention, dense-pair mesh term, and the exact prior-method distinctions. One directly verified the full-span counterexample's ambient vertical gradient annihilator. All passed. This is deductive mathematics, not an experimental claim or Lean formalization.

We make no claim for every zero-measure compact host in arbitrary nonsmooth higher-dimensional norms, nor any uniform or effective constant independent of the host. The fixed-host bound does not imply a pure Hausdorff lower bound for arbitrary dense pairs. No external peer review or established priority.

# References

[1] H. Adams, F. Frick, S. Majhi and N. McBride, Hausdorff vs Gromov–Hausdorff distances, arXiv:2309.16648v5, Section 9 Question 4.

[2] Adams et al., Gromov–Hausdorff distance and Jung constant of finite-dimensional normed spaces, arXiv:2607.18447.

[3] Z. He, Linear intrinsic rigidity for arbitrary maps and dense correspondences, World Research State WRS-P006793-v1 (10 December 2026).

[4] Z. He, Packing moduli, singular linear bounds, and a fixed-tree obstruction, World Research State WRS-P006794-v1 (10 December 2026).

[5] Canonical repository, Geometry/Brahme-Ott-Adams-Frick-Majhi-McBride-Fixed-Compact-Euclidean-GH-20261228, README and Strictly-Convex-Analytic-Norm-Counterexample.md; fixed Euclidean theorem and higher-dimensional obstruction.

[6] S. Dewar, Infinitesimal rigidity in normed planes, arXiv:1812.06022.

