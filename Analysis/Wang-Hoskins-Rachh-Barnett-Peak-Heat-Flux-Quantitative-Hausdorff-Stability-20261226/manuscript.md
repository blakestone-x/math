# Quantitative Hausdorff stability by the zero-extension boundary-flux distribution

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [probability-audit.md](probability-audit.md), [energy-audit.md](energy-audit.md). Frozen pre-status SHA-256 0e492f62ad1e52badf84e14950933d368a66fbddbf7f4bce3eae6ba19376bee6. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Independent alternative candidate, 26 December 2026. Same WHRB sharp half-ball program; not separate named problem. This argument uses the exact aligned L² profile theorem already independently audited; no external verification or priority claim. It provides domain-distance control via local distributions, completely bypassing Harnack constants and quantitative eigenvalue domain monotonicity.

## Statement

For d≥2 let Ω be a bounded open convex domain with L²-normalized positive first Dirichlet eigenfunction u and eigenvalue λ>0. Let C_d be the sharp half-ball coefficient from WHRB main theorem and j=j_{d/2,1}. Put δ=1−||∂νu||∞/(C_d λ^{(d+2)/4})≥0. There are dimensional constants C,δ₀>0 such that if δ≤δ₀, some half-ball H_λ of radius j/√λ aligned with a supporting plane of Ω satisfies
  √λ d_H(cl Ω,cl H_λ) ≤ C δ^{1/(d+4)}.
In fact, in eigenvalue-one normalization and aligned supporting coordinates, for η=C δ^{1/(d+4)}<1/2,
  (1−η) H+η c ⊂ Ω ⊂ {x_d>0, |x|<j+Cη},
where H={x_d>0, |x|<j}, c=(j/2)e_d (constants adjusted). Thus symmetric difference has volume O_d(δ^{1/(d+4)}) in normalized coordinates, and the relative volume discrepancy of Ω and H_λ has the same order. No optimality of stability exponent, no boundary-gradient stability or physical cooling claim.

## 1. Alignment and an explicit positive interior lower bound

Use the already proved sharp profile theorem to normalize λ=1, translate and rotate so Ω⊂{x_d>0}, aligned comparison half-ball H as above, and zero-extended ground states U,V satisfy
  ε:=||U−V||₂ ≤ √(2δ).
The fixed half-ball function has V(x)=A f(r) x_d/r inside H, where f(r)=r^{−(d−2)/2}J_{d/2}(r), A>0, first zero at j. The function f(r)/(r(j−r)) extends continuously to [0,j], strictly positive at both endpoints: at zero f/r→b>0, at j the zero is simple with f'(j)<0. Thus there exists v_d>0 such that
  V(x) ≥ v_d x_d (j−|x|) on H.                         (1)
All constants depend only on the fixed dimension and j. For ε=0 rigidity already gives Ω=H.

## 2. Inner homothetic inclusion

For 0<η<1/2, define H_η=(1−η)H+η c. Each x∈H_η has x_d≥η j/2 and |x|≤(1−η)j+η j/2=j−η j/2. Thus on B(x,η j/4), which is contained in H, inequality (1) gives V≥v'_d η².

If x∉Ω, the separation theorem for an open convex set gives a hyperplane through x with Ω contained in one closed halfspace. This holds also for boundary x; if x is exterior to closure, translate a strict separating plane to x. At least half of B(x,η j/4) then lies outside Ω, where U=0. Therefore ε²≥c_d η^{d+4}. Choose η=C_d' ε^{2/(d+4)} with constant sufficiently large that this inequality is impossible (and restrict ε so η<1/2). Hence H_η⊂Ω. In particular B(c,R₀)⊂Ω for R₀=j/8, because B(c,j/4)⊂H and its shrink has radius at least j/8.

## 3. Outer deviation detected by local Helmholtz distribution

Let x∈Ω with |x|>j, t=min(|x|−j,t₀) for a fixed small t₀≤min(1,j/4). A point y on segment [c,x] has |y|=j+t by continuity, and lies in Ω. On segment [c,y], let z have |z|=j, so z=(1−s)c+s y, 0<s<1. Then
  1−s = |y−z|/|y−c| ≥ (|y|−|z|)/(|y|+|c|) ≥ t/(3j),
after decreasing fixed t₀ if needed. Since y_d≥0, z_d≥(1−s)j/2≥t/6.
By convexity, combining y with every point of fixed B(c,R₀) shows
  B(z,(1−s)R₀)⊂Ω.
Choose ρ=c_* t, where c_*>0 dimensional fixed sufficiently small that ρ≤(1−s)R₀/2, ρ≤z_d/4 and ρ≤j/8. This makes B(z,ρ) compactly contained in Ω and above flat plane.

Fix smooth nonnegative bump ψ₀ on unit ball, equal to one on radius1/2 and supported strictly inside unit ball. Set ψ(w)=ψ₀((w−z)/ρ). It is a compact smooth test in Ω, hence distribution (Δ+1)U paired ψ equals zero. For V, in the support of ψ, the only relevant boundary is the spherical face |w|=j, away from the equator, so classical integration by parts gives
  ⟨(Δ+1)V,ψ⟩=∫_{|w|=j,w_d>0} ψ(w)(−∂_out V(w)) dσ(w).
Indeed radial eigenfunction solves (Δ+1)V=0 inside, V=0 on curved face; integrate by parts with outward normal exactly yields −∂_out V. On sphere, −∂_out V=A(−f'(j)) w_d/j, strictly positive, and on |w−z|≤ρ/2, w_d≥z_d−ρ/2≥t/8. Fixed-radius sphere surface measure in B(z,ρ/2) is bounded below by c_d ρ^{d−1} (e.g. canonical local tangent graph). Consequently
  ⟨(Δ+1)V,ψ⟩ ≥ c_d t ρ^{d−1} ≥ c'_d t^d.            (2)
On the other hand, because (Δ+1)U vanishes against ψ,
  ⟨(Δ+1)V,ψ⟩=∫ (V−U)(Δψ+ψ) ≤ ε ||Δψ+ψ||₂
      ≤ C_d ε (ρ^{d/2−2}+ρ^{d/2}) ≤ C'_d ε t^{d/2−2}. (3)
Since t>0, (2)–(3) imply ε≥c''_d t^{(d+4)/2}. For sufficiently small ε, t cannot equal fixed t₀; thus |x|−j≤C ε^{2/(d+4)} for every x∈Ω. This also excludes arbitrarily remote thin protrusions without a diameter assumption. Nothing requires boundary smoothness of Ω: the distribution equation is used only in the test ball strictly inside Ω; V has smooth curved face there.

## 4. Hausdorff and volume consequences

From H_η⊂Ω, for every x in cl H, the affine image (1−η)x+η c belongs to cl Ω and distance ≤η|x−c|≤(3j/2)η. From outer bound and supporting plane, any x∈cl Ω lies in closed upper halfspace and |x|≤j+C ε^{2/(d+4)}; radial projection onto cl H has distance at most C ε^{2/(d+4)}. Hence d_H≤C ε^{2/(d+4)}≤C'δ^{1/(d+4)}. The sandwich between a shrink of H and half-ball of slightly enlarged radius controls missed/excess volumes by O(η) using explicit homothety factors. Undo unit eigenvalue dilation (rigid transform immaterial), obtaining stated dimensionless distance and volume ratio.

## 5. Prior, scope and relation to other approaches

Main source Wang–Hoskins–Rachh–Barnett arXiv:2603.16452 Conj3 concerns sharp functional value only, not this quantitative distance. The present bound is a direct new consequence of the audited main theorem and aligned L² corollary; classical separation, sphere geometry, Bessel simplicity and distribution IBP credited. Another lane is investigating Harnack-based stability; this is independent distribution-test mechanism, not intended as a duplicate named result. Priority provisional, separate direct literature check and independent cold validation required. No claim of sharpness in stability exponent. Physical model still ideal first-mode Dirichlet flux; not measured thermal performance.
