# Strictly exceeding the ellipsoid benchmark for Mustafaev's maximin cylinder problem

Source: Mustafaev, "Open Problems for Inscribed Cones and Circumscribed Cylinders of Centered Convex Bodies," (2023), DOI10.33790/cpam1100104, p.1 Problem 3 (verified original PDF screenshot), asks maximum over centered convex bodies B in dimension d≥3 of
 M(B)=min_{u∈S^{d-1}} [Vol_{d-1}(B|u^⊥) Vol_1(B∩Ru)/Vol_d(B)].
Martini–Mustafaev–Zarbaliev, "Some new minimax inequalities for centered convex bodies," Aequationes Math 99 (2025) 1143–1152 DOI10.1007/s00010-024-01109-6, introduction Eq.(2) and following text likewise explicitly lists maximizing that min as open. Mustafaev's Problem 2 and its ellipsoid conjecture are the different section×width functional, NOT our result. Classical Petty inequality minimizes the maximum instead of maximizing the minimum, with ellipsoid equality. We construct a centered three-dimensional convex body with M(B)>3/2, strictly better than every ellipsoid; strict lower bound on requested maximum, not full maximum or explicit author-stated conjecture disproof.

## Theorem
Let H be any regular centered planar hexagon (take inradius one), and for p>1 set
 B_p={(x,z)∈R²×R : ||x||_H^p+|z|^p≤1}.
There exists ε>0 such that for every p∈(2−ε,2), M(B_p)>3/2. In particular Problem 3's maximizing bodies in R³ cannot be ellipsoids.

### Ellipsoid benchmark and directional expression
Write h_{ΠB}(u)=Vol_{d−1}(B|u^⊥) for unit u, extended homogeneously as brightness support of projection body. Let ||u||_B denote Minkowski gauge. The direction-dependent expression is
 C_B(u)=2 h_{ΠB}(u)/(Vol(B)||u||_B), u≠0.
It is degree zero. For invertible A, h_{Π(AB)}(u)=|detA|h_{ΠB}(A^{-1}u), and ||u||_{AB}=||A^{-1}u||_B, so C_{AB}(u)=C_B(A^{-1}u). Brightness covariance follows by transforming oriented surface area vector n dS→|detA|A^{-T}n dS and Cauchy's projection formula. Unit ball therefore gives constant 2κ_{d−1}/κ_d, every ellipsoid same, d=3 equal 3/2.

### Exact brightness integral for B_p
B_p is centered compact convex with interior because gauge (||x||_H^p+|z|^p)^{1/p} is a norm by Minkowski. Let H area A, edge lengths L_j, outward unit normals ν_j, inradius a>0 so <ν_j,y>=a on edge j. Set ℓ_j(v)=<ν_j,v>/a, m=||v||_H=max_j |ℓ_j(v)|. All six edges have equal length L, and ∑_j aL=2A by planar area formula. At |z|<1 planar section is f_p(|z|)H with
 f_p(r)=(1−r^p)^{1/p}, g_p(r)=f_p(r)|f'_p(r)|=r^{p−1}(1−r^p)^{2/p−1}, 0<r<1.
Thus Vol(B_p)=2A I_p, I_p=∫_0^1 f_p(r)^2 dr.

On lateral surface of open edge j, parameterize (s,z)↦(f_p(|z|)y_j(s), z), with s arclength along straight edge. Except seams and tips (H²-null), outward oriented area element is
 f_p(|z|)(ν_j, −a (d/dz) f_p(|z|)) ds dz.
This follows by cross product of horizontal tangent f_p y'_j and vertical tangent ((d/dz)f_p y_j,1); orientation outward because first component positive multiple of ν_j. Piecewise C1 parametrization on compact subintervals −1<z<1 suffices by monotone exhaustion, seams rectifiable (scaling graph finite variation), tips isolated. Cauchy's formula h_{ΠB}(u)=½∫_{∂B}|<u,n>|dS gives after grouping ±z and using |α+β|+|α−β|=2 max(|α|,|β|),
 h_{ΠB_p}(v,t)=2A ∫_0^1 E_j max(f_p(r)|ℓ_j(v)|, g_p(r)|t|) dr.       (1)
Here E_j uniform over six edges. Therefore
 C_p(v,t)=2 J_p(v,t)/[I_p (m^p+|t|^p)^{1/p}], 
 J_p(v,t)=∫_0^1 E_j max(f_p(r)|ℓ_j(v)|,g_p(r)|t|)dr.       (2)

### Strict nonaxial excess at p=2
For regular hexagon outward normals opposite pairs at angles 0,π/3,2π/3. Three representative covectors satisfy ℓ_2=ℓ_1+ℓ_3 (middle direction sum of two outer directions). Consequently three absolute values form {m,b,m−b} for some 0≤b≤m: for any real x,y largest of |x|,|y|,|x+y| equals sum of other two. Each occurs equally in six-edge average. Let s=|t|. At p=2, f=√(1−r²), g=r, I=2/3. Define
 F(x,s)=∫_0^1 max(x√(1−r²),sr)dr
       =½(s+x arctan(x/s)) for s>0, x≥0,
 F(x,0)=πx/4.
Indeed switching point r=x/√(x²+s²), integrate circular arc and linear term; algebraic terms cancel. For fixed s≥0, F convex in x as integral of max of affine functions. Jensen gives J_2≥[F(m,s)+2F(m/2,s)]/3. For s>0 this is
 ½[s+(m/3)(arctan(m/s)+arctan(m/(2s)))].
Then
 C_2(v,t)≥(3/2) [s+(m/3)(arctan(m/s)+arctan(m/(2s)))]/√(m²+s²).     (3)
For m=0, C_2=3/2; for s=0 and m>0, C_2≥π/2>3/2. For m,s>0, put y=m/s and τ=y/(1+√(1+y²))∈(0,1), so y=2τ/(1−τ²). Need arctan(y)+arctan(y/2)>3τ, exactly equivalent to numerator (3) exceeding denominator. This is inequality
 D(τ)=2 arctan τ+ arctan(τ/(1−τ²))−3τ>0.
Since D(0)=0 and
 D'(τ)= 2/(1+τ²)+(1+τ²)/(1−τ²+τ⁴)−3
       =3τ⁴(1−τ²)/[(1+τ²)(1−τ²+τ⁴)]>0,
done. Thus C_2(v,t)>3/2 every nonaxial direction (m>0), equality precisely pure vertical axis.

### Perturb p downwards: strict all-direction improvement
Normalize directions by m+s=1, compact set D={(v,t):||v||_H+|t|=1}. Restrict p to [7/4,9/4]. For r∈(0,1), f_p,g_p positive C1 in p. Functions and their p derivatives dominated by integrable r-only function uniformly in compact p interval. Explicitly, 1−r^p comparable to 1−r (1−r≤1−r^p≤(9/4)(1−r)),
 ∂_p log f_p = −p^{-2} log(1−r^p) − [r^p log r]/[p(1−r^p)],
 ∂_p log g_p = log r − (2/p²)log(1−r^p) −(2/p−1)[r^p log r]/(1−r^p).
Ratio r^p log r/(1−r^p) uniformly bounded (set x=r^p and use x|log x|≤1−x). Since 2/p−1≥−1/9, g_p≤C(1−r)^−1/9; f_p≤1. Thus e.g. C(1−r)^−1/9 [1+|log r|+|log(1−r)|] dominates f,g and derivatives; also f² and derivative after enlarging C. Integrable.

Therefore (2) jointly continuous in p and direction on compact product by dominated convergence. On neighborhood s>1/2 of axis it is moreover jointly C1 in p, derivative continuous in (p,v,t). For each fixed direction/p within 0<r<1, max(f_p|ℓ_j|,g_p s) has at most one tie: |f'_p(r)|=r^{p−1}(1−r^p)^{1/p−1} strictly increasing zero→infinity for p>1 (both positive factors strictly increasing). If ℓ_j=0 no ties. Thus almost everywhere in r max chooses a strictly larger branch, and its p derivative is that branch derivative. Difference quotients bounded by sum of derivative majorants via mean value/Lipschitz max, allowing dominated differentiation. For convergent (p,v,t) sequences with s>1/2, at almost every r the strict branch at limit remains selected eventually, so its derivative converges. Gauge denominator in (2) positive, continuous, jointly C1 in p even when m=0 (m^p log m extends continuously by 0).

At two vertical axis points m=0,s=1, J_p=∫g_p=1/2 (integrate −½(f_p²)' from 0 to1). Hence C_p=1/I_p. Displayed derivative ∂p log f_p strictly positive at interior r (both logs negative), so I'_p>0 and C'_p<0 at both axis points. Joint derivative continuity gives δ>0, η>0,c>0 such that if m≤δ and |p−2|≤η then ∂p C_p(v,t)≤−c uniformly over compact normalized directions near both axis points. Integrate derivative to get C_{2−e}(v,t)≥C_2(v,t)+ce≥3/2+ce for 0<e≤η. On complementary compact directions m≥δ, strict p=2 inequality and continuity yield uniform positive gap g>0, persists ≥g/2 for all p sufficiently close2 by uniform continuity. Combine regions proving min_D C_{2−e}>3/2 for every sufficiently small positive e. Entirely explicit family existence, not numerical direction sample. QED.

## Elementary benchmark on odd-dimensional crosspolytopes
For K={||x||_1≤1}⊂R^d, facets indexed ε∈{−1,1}^d have equal area and normals ε/√d, supporting distance 1/√d. Cauchy and total surface area d√d Vol(K) give direction expression
 C_K(u)=d E_ε |ε·u|/||u||_1.
Map on nonnegative coordinate magnitudes convex and permutation-invariant; averaging permutations of vector fixed ℓ1 sum gives equal-coordinate vector, at which expectation minimal. For all d,
 M(K)=E|ε_1+...+ε_d|=d 2^{−(d−1)} binom(d−1,⌊(d−1)/2⌋).
Binomial formula follows E|S_d|=E[S_d sign S_d]=d E[ε_1 sign(S_{d−1}+ε_1)] =d P(S_{d−1}=0) for d odd, and d[ P(S_{d−1}=1)+P(S_{d−1}=−1)]/2 for d even (sign0=0). For odd d equals 2κ_{d−1}/κ_d exactly by half-integer Gamma recurrence. Nonellipsoids attain ellipsoid benchmark every odd dimension, but d=3 benchmark not optimal. Simple ancillary calculation, not asserted principal novelty.

## Prior gates
Own GitHub exact "Martini Mustafaev Zarbaliev minimax" zero. Historical/current direct searches minimum circumscribed cylinder crosspolytope Petty centered convex body, maxmin circumscribed cylinders octahedron Mustafaev, maximin brightness centered convex bodies Petty projection radius Martini 2026, exact source DOI/title returned source 2023 Problem3, subsequent 2025 open statement, classical Petty and adjacent inscribed-cone results, no hexagonal ℓ_p counterexample surfaced. Need independent prior gate. Result does NOT purport to solve actual maximum. No claim about 2025 Theorem2 or Problem2.
