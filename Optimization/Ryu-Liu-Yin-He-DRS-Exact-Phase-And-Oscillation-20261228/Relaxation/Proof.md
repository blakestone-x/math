# Relaxed Douglas–Rachford: full power and regularly varying concave-mean phase diagram for every relaxation parameter

Independently internally audited same-program result, no additional named solve count. Exact dependencies: all-power 15228B and general RV 15962B previously frozen, with independent proofs and audits. Source Ryu–Liu–Yin arXiv1801.06618v3 §6 conjecture already refuted by Zixuan He WRS-P001707-v1 Dec3 2026 for one asymmetric power and specified starts; credit unchanged. Source §7 states the earlier pathological DRS analysis immediately extends to over/under-relaxation; it leaves relaxed ADMM as future work. Accordingly no claim of a new solution to an open §7 DRS relaxation question, only an extension of the previously established exact positive-gap family phase/cluster theorem. Here we prove complete phase and cluster law for the preceding family under every constant relaxation 0<λ<2, not arbitrary CPC pathologies or ADMM. No external priority guarantee; prior searches on preceding family and general averaged mappings credited.

## Theorem

Use exactly the general RV assumptions on m,h of the previous 15962-byte companion: m nonnegative finite continuous concave, m(0)=0, m,m' positive on (0,∞), m C¹ there, m(t)/t→0 at infinity, RV at zero index α∈(0,1); h finite convex lsc nonincreasing nonconstant. Define M(x,y)=y m(x/y) on positive quadrant, zero on axes, f=h(M) there and +∞ outside, g=indicator(x=0). For any γ>0, any finite start, and any fixed 0<λ<2, iterate
 u=prox_(γ f)(z), v=prox_(γ g)(2u−z), z'=z+λ(v−u).
Then the entire preceding RV theorem remains true, with no change in any limiting objective or cluster interval. In detail p*=h(0), d*=inf h, attained dual if finite; ||z_k||→∞, separation ||u−v||→0 and both shadows' distances to feasible set vanish. If α<1/2 objective→d*, if α>1/2 objective→p*. If α=1/2, ℓ(t)=m(t)/√t and H(η)=h(argmin_{r≥0}[h(r)+ηr²]), with H(0)=d*, H(∞)=p*, then the exact extended cluster interval is
 [H((limsup ℓ)^−2/γ), H((liminf ℓ)^−2/γ)].
In particular the previous explicit oscillatory m and h=e^-r realizes [0,1] for every λ as well. The source symmetric m=√t, h=e^-r exact objective exp(-W(γ/2)) is independent of λ. All power/all-profile plateau thresholds from the previous theorem likewise invariant.

## Proof

Convexity, duality, derivative ratio tm'/m→α, m/t→∞ and m'→∞ as t↓0, and e(t)=m(t)−tm'(t)>0 were proved explicitly in the RV dependency. Also e is nondecreasing: for 0<s<t, concave slopes give m(t)−m(s)≥(t−s)m'(t), and hence e(t)−e(s)≥s(m'(s)−m'(t))≥0. Both f coordinates nonincreasing in the positive quadrant, including axes: M monotone in x by m'>0, and monotone in y by e(t)>0; continuous zero extension preserves this. Thus for any z=(a,b) and shadow u=(x,y), x≥a and y≥b (if violating, increasing that coordinate up to its positive target lowers quadratic and cannot increase f). Projection gives v=(0,2y−b), hence a'=a−λx, b'=b+λ(y−b). Therefore a monotone nonincreasing and b monotone nondecreasing along every trajectory.

Let T be unrelaxed DRS, firmly nonexpansive as average of identity with composition R_g R_f. The relaxed S=I+λ(T−I) obeys
 ||Sz−Sw||² + ((2−λ)/λ)|| (I−S)z−(I−S)w ||² ≤ ||z−w||².
This follows by expanding S differences and using the FNE inequality for T. The approximate fixed state construction in the previous companion still applies: choose fixed r>0,c∈−∂h(r), t↓0, x=rt/m(t),y=r/m(t), z=(x−γ c m'(t), y−γ c e(t)). Its prox gives u=(x,y) and S displacement λ(-x,γc e(t))→0. Compare every orbit with an approximate-fixed-state orbit, sum the displayed inequality along both to show displacement differences→0, and bound other orbit's increments by its first increment via nonexpansiveness. Sending approximate displacement→0 proves actual S increments→0, i.e. x_k→0 and y_k−b_k→0. No fixed point exists: a fixed point would require x=0, y=b≥0, but (0,y>0) is never optimal prox because the chord decrease of h near0 and m(t)/t→∞ beat O(x) change. If y=0 then b=0; at (a,0) origin is not optimal (choose fixed small slope t with γ c1 m(t)>|a|t, perturb along ε(t,1) using h chord). Thus a fixed point is impossible. In particular both monotone state coordinates cannot be bounded, because finite limit would be fixed by continuity of S.

We next prove eventual strict state signs without assuming λ=1. If b remains≤0 forever, vanishing y−b with y≥0 gives b→0 and y→0. If a never becomes negative, both state coordinates bounded, impossible. Thus a≤−A0<0 eventually. At a boundary prox with y=0, x=0 when a<0 (h constant on axis and quadratic minimized at x=0); x=0,y>0 already excluded. Hence all steps with x>0 are interior. If only finitely many, a bounded and contradiction; otherwise along these steps M≤m(1)max(x,y)→0, so c∈−∂h(M) uniformly positive by the chord subgradient bound. The interior optimality y−b=γ c e(t) with t=x/y then forces e(t)→0 and t→0, using positivity and monotonicity of e. Put κ(t)=m(t)/(t m'(t))−1→κ=(1−α)/α>0. The simultaneous interior equations yield
 y−b=κ(t) x(x−a)/y.
Since y bounded and x−a≥A0, this implies x≤C(y−b) on all late interior steps. Boundary steps have x=0 and y−b≥0. The latter increments have finite sum (b bounded monotone), so x summable, a bounded, contradiction. It follows b>0 eventually.

If a stays≥0 forever, ∑x≤a0/λ finite, a→0, by no fixed point b necessarily→∞. On late steps y≥b>0 and x>0 (open axis excluded), t=x/y→0. Here x−a≤x, so y−b=κ(t)x(x−a)/y≤C x²/y, summable since ∑x finite, x bounded and y bounded below. This contradicts b→∞. Thus a<0 eventually. Monotonicity maintains a<0,b>0 from then on. Boundary y=0 excluded by y≥b; x=0 excluded; all such shadows interior with c>0.

Set A=−a>0,B=b>0,X=x,Y=y,t=X/Y,r=Y m(t). The exact equations are
 A+X=γ c m'(t),   Y−B=γ c e(t),  Y(Y−B)=κ(t)X(A+X),
 A'=A+λX, B'=B+λ(Y−B).
Both A,B strictly increase. At least one diverges by no fixed point, and t→0 since X→0,Y≥B0>0. Exact squared increment ratio
 (B'^2−B²)/(A'^2−A²)=κ(t)(A+X)/Y · (B'+B)/(A'+A).
The increments vanish and A,B bounded below, so (A+X)/A→1, (B'+B)/2B→1, Y/B→1, (A'+A)/2A→1. Hence ratio→κ; sum the positive increments and compare their tails to prove both A,B→∞, B/A→√κ.

Now c/(2r)= (A+X)/(2γY m(t)m'(t)) is the exact scalar parameter η>0 for unique minimizer r of h(s)+ηs². Since A/Y→ρ=κ^-1/2, tm'/m→α,
 η∼ ρ/(2γα) · t/m(t)^2.
This is exactly the previous unrelaxed expression. H(η) extended continuous nondecreasing from previous proof, so unequal α phases follow. At α=1/2, exact cluster interval needs t_next/t→1. The preceding no-skip proof transfers word for word with A' there replaced by A+X here: consecutive (A+X) ratios and Y ratios tend1. If t_next≤d t for d<1, r_next/r≤d^α+o<1 so c_next≥c, then (A_next+X_next)/(A+X)≥m'(dt)/m'(t)→d^(α−1)>1, impossible. If t_next≥d t for d>1, opposite inequalities bound the same ratio away below1, equally impossible. Thus consecutive t ratio→1. Every s_j→0 is approximated multiplicatively by t at its first downcrossing (positive t→0), and monotonicity plus RV squeeze gives m(t_down)/m(s_j)→1. Hence t/m(t)^2 realizes all extended cluster values of its continuous zero-limit oscillations. The extended H maps precisely to the claimed interval. Objective is h(r) as g(v)=0. First shadow x→0, second shadow y-coordinate 2Y−B≥B>0, so feasibility distances vanish. This proves theorem.

## Sharp power escape rates

For m=t^α the previous exact scalar power relation follows here with A+X and Y replacing the unrelaxed next coordinates; ratio (A+X)/Y→ρ. In symmetric case r→rγ>0, X=r²/Y, (Y−B)/X→1, Y/B→1. Therefore
 B'^2−B²=λ(Y−B)(B'+B)→2λ rγ²,
 so B_k∼A_k∼rγ√(2λ k), X_k∼rγ/√(2λ k), ||u−v||∼rγ/√(λ k).
This step scaling λ does not change rγ or objective threshold.

For h=e^-r and α>1/2, r→0 and c→1 from η→∞. With β=1−α, L=√(αβ), s=α/β, the formula A+X=γ c α r/X gives X∼(γL)^(1/β) Y^−s, and Y−B∼√(β/α)X. Since B'/B→1,Y/B→1,
 B'^(s+1)−B^(s+1)→λ(s+1)√(β/α)(γ L)^(1/β).
Taking powers gives B_k∼γ L^α (λk)^β. Substituting yields r_k∼γ L^(2α)(λk)^(1−2α), X_k∼γ L^(1+α)(λk)^−α, ||u−v||∼X_k/√α. Thus escape rates have k replaced by λk.

This is a same-family extension of the exact §6 positive-gap phase and cluster theorem to constant relaxation, not an open §7 claim. No claim of variable λ, endpoint λ=2, reverse prox order or ADMM.
