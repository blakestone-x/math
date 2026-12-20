# A single period-three global fence orbit forces the disk in C²

Theorem. Let a strictly convex plane oval have a C² unit-speed parametrization X. Suppose it admits a continuous degree-one proper fixed-length orthogonal-chord successor f: every forward normal turn u is strictly between 0 and π and satisfies
  X(f(s))−X(s)=A(u(s))[n(f(s))−n(s)],  A(u)=L cot(u/2)/(π−u), L>0.
If there is a period-three orbit (in particular, if the rotation number is 1/3), the wall is a circle. No curvature lower bound, quasianalyticity, assumed equal orbit turns, or global finite-order hypothesis is needed. This is an obstruction conditional on a global proper successor; do not infer that merely smooth local extremizers admit the successor or that this settles the fence conjecture.

## Successor regularity and orbit data

Use arclength period P, normal angle lift θ, κ=θ′≥0, normal n and tangent T. Strict convexity makes θ strictly increasing even through zero curvature. Since A′<0 in the proper range (write A=L tan(z)/(2z), z=(π−u)/2 and differentiate), D=−A′ tan(u/2)>0; put C=A−D.

In the chord residual the terminal partial is (1−A κ(f(s)))T(f(s))−A′κ(f(s))[n(f(s))−n(s)]. The directions are linearly independent because the chord-normal difference is parallel to the midpoint tangent and 0<u<π. The two coefficients cannot both vanish: if terminal curvature is zero, the first is 1. The source partial is nonzero by the same reasoning. Some scalar residual component has a nonzero terminal derivative, so the continuous successor agrees with a local C¹ implicit function. Differentiating the full residual now gives f′ nowhere zero and hence positive by degree one. From n(f)−n=tan(u/2)[T(f)+T], compare the tangent coefficients to recover 1=Cκ+Dκ(f)f′=Aκ+D u′ and f′=Dκ+Cκ(f)f′. The second identity is equivalent to 1=Aκ(f)−D u′/f′.

At a three-cycle the three positive turns are all less than π, so their sum is 2π. Telescoping the three chord equations gives Σ A(u_i)e_i=0, where e_i are the three successive directed edges of the triangle of unit normals. The normals are distinct and noncollinear, and the only linear dependence of the edges is the all-ones relation. Thus the three A(u_i) and then the three turns coincide, with u_*=2π/3 and A_*=A(u_*).

At the orbit vertices use the two arclength identities and the now constant A,D. Writing η_i for the arclength derivative of the turn at vertex i gives η_{i+1}=−η_i/f′(s_i). The product of three positive derivatives cannot be −1, so all three η_i=0, and κ(s_i)=1/A_*>0. Thus normal angle is a C¹ coordinate in neighborhoods of these three points, despite possible curvature zeros elsewhere.

## The three-turn polygon defect

In those neighborhoods let F be the normal-angle lift, write u(t)=F(t)−t in the new coordinates, and use radius ρ(t)=1/κ, continuous there. For t near a cycle point t_*, all three iterates stay in the corresponding neighborhoods. Put t_i=F^i(t), e_i=n(t_{i+1})−n(t_i), q=F³(t)−t−2π, v_i=u(t_i)−u_* for 0≤i≤2. Then Σv_i=q. Writing X for the local wall in normal angle, X′(t)=ρ(t)T(t); periodicity and the chord equations give
  Σ[A(u_*+v_i)−A_*]e_i = ∫_t^{t+q}[ρ(τ)−A_*]T(τ)dτ = o(|q|).
The bound follows only from continuity of radius at t_*; the right side is exactly zero when q=0. Define B_i=[A(u_*+v_i)−A_*]/v_i with B_i=A′(u_*) when v_i=0. The three columns (B_i e_i,1) form an invertible real 3×3 matrix at the orbit by the triangle kernel, with bounded inverse in a neighborhood. Substituting v_i=q/3+w_i gives a zero third coordinate and o(|q|) first two coordinates for the residual: indeed Σ B_i e_i=o(1) at the orbit. Consequently v_i=q/3+o(|q|) uniformly as t→t_*, and v_i=0 exactly if q=0.

## Differentiate the defect only once

In normal angle the same tangent identities read
  ρ(t_i)=C(u_i)+D(u_i)F′(t_i),  ρ(t_{i+1})=C(u_i)+D(u_i)/F′(t_i)
with u_i=u(t_i). Let p_i=u′(t_i)=F′(t_i)−1 (angular derivative in this paragraph). The radius equations at consecutive vertices, D>0, smoothness of C,D in turn, and |u_{i+1}−u_i|=O(|q|) for i=0,1 give
  p_{i+1}=−p_i/(1+p_i)+O(|q|).
Indeed D(u_{i+1})(1+p_{i+1})=D(u_i)/(1+p_i)+C(u_i)−C(u_{i+1}); derivatives 1+p_i stay bounded away from zero. The map M(p)=−p/(1+p) is a locally Lipschitz involution around zero. Thus 1+p_1=(1+p_0)^(−1)+O(|q|) and p_2=p_0+O(|q|). The derivative of the triple iterate is therefore
  1+q′=(1+p_0)(1+p_1)(1+p_2)=1+p_0+O(|q|).
Since v_0′=p_0, w=q−v_0 satisfies |w′|≤K|q|; the polygon estimate gives |w|≥|q|/2 near the orbit, including q=0. From w(t_*)=0, elementary differential Gronwall in both directions yields w=0, hence q=0 on a neighborhood.

Thus the set of three-cycle points is open and closed on the arclength circle. It is nonempty by assumption; alternatively rotation 1/3 gives a fixed point of the lift f³−P: without one its displacement has fixed sign and is uniformly bounded away from zero, contradicting translation number zero. Hence every point lies on a three-cycle and the orbit argument gives κ=1/A_* everywhere. The wall is a circle.

## Prior scope and status

Wang–Wang, [A note on the convex body isoperimetric conjecture in the plane](https://arxiv.org/abs/2104.04954), address two-axis symmetric domains and perturbations of a disk, not this dynamical case. Repo 3686 treats equal-turn periodic orbits with Lipschitz curvature radius in normal coordinates; 3702 permits curvature zeros in a quasianalytic framework for global successor existence. The present proof, assuming a global proper fixed-length successor, derives equal turns on the 3-cycle, needs only continuous radius locally, and allows curvature zeros elsewhere without quasianalyticity. It reuses the successor identities of 4057 but not its bound on curvature reversals. Main conjecture and other rotation numbers remain open. No claim of historical priority. All steps analytic; no numerical verification required. Independent internal audit reconstructed the scalar implicit-function argument at zero curvature, the two tangent coefficients, the divided-difference matrix, and the single differentiation of the return deficit. This is not external peer review.