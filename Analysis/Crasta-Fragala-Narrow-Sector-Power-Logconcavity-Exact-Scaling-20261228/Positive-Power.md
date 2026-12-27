# Positive power concavity in narrow circular sectors: exact optimum and prior credit for distinct power-log result

Candidate follow-up to exact power-log scaling manuscript (Crasta–Fragalà source); independent audit required. Not a separate broad source solve, no external priority claim.

## Mandatory new related prior
Zhiqin Lu, Malik Tuerkoen, *Positive power concavity of the Dirichlet ground state on convex domains*, arXiv:2612.36118v1 December 22, 2026, direct https://arxiv.org/pdf/2612.36118 . Theorem1.1 physical p1 proves positive power concavity u^p on every bounded convex domain for 0<p≤c0/(λD²), c0=1/(3+4/π²). Physical p2 Eq(3) uses circular sectors of radius η and opening θ, near vertex u(r,θ/2)~C r^(π/θ), to obtain necessary p≤θ/π, and concludes no uniform positive power exponent even among fixed diameter or fixed eigenvalue families. Corollary2.4 physical pp6–7 derives scaled α-logconcavity via monotone derivative-ratio composition, sufficient κ≤exp[−(1−α)/p] (for normalized maximum1); compares existing Crasta–Fragalà 2602.24093 and Qin–Sun–Wang 2606.03684. These are expressly prior: circular-sector geometry and lack of a uniform **positive power** exponent, general positive power-concavity existence, and sufficiency of scaled power-log via this composition. The already audited Crasta companion (exact optimal c_α/ν→C_α for 0<α<1, no uniform scale if α<2/3) uses a different transformation and tight Debye radial maximum, which Lu–Tuerkoen does not derive. No original claim for positive-power nonuniformity, nor source error.

Here prove their sector upper p≤θ/π actually attained as optimal power exponent for every θ≤π/3, not just asymptotically. This is a modest same-program sharpening, not claiming a universal optimal λD² dependence.

## Theorem
Let Ω_ν={(r,θ):0<r<1,0<θ<π/ν}, ν≥3, and u its positive first Dirichlet Laplacian eigenfunction (arbitrary positive scalar normalization). Then
    u^p concave on Ω_ν  iff  0<p≤1/ν.
By scaling same for any radius. In particular narrow sector L–T necessary Eq(3) is exact for this range.

## Proof
The separation u=const Jν(jr)sin(νθ), j=jν,1, positivity/H0¹ justify ground state. Adopt F=−log radial factor, G=−log sin, v=−log u=F+G, q=rF', b=r²F'', t=cot νθ. As derived in the exact power-log companion (or directly from DLMF 10.21.15 canonical Bessel product):
    q=−ν+Σ_{k≥1}2r²/(r_k²−r²), 
    b=ν+Σ_{k≥1}2r²(r_k²+r²)/(r_k²−r²)²,  r_k=jν,k/j.
Thus q≥−ν, b≥ν, b≥q+2ν, and q increases strictly from −ν to ∞. Indeed b−q=2ν+Σ4r⁴/(r_k²−r²)²≥2ν. There is unique radial maximum r_m with q=0. Bessel ODE gives exact 
    b=q²−q+(jr)²−ν². 
At r_m (jr_m)²−ν²=b(r_m)≥ν. Thus for r≥r_m, b≥q²−q+ν.
Polar Hessian and gradient as before:
    r∇v=(q,−νt), 
    r²D²v=[[b,νt],[νt,q+ν²(1+t²)]].
Determinant D=b(q+ν²)+(b−1)ν²t²>0 since q≥−ν and b≥ν>1. Let W=∇v^T(D²v)^−1∇v. Schur complement yields
    W=q²/b + ν²t²(b+q)²/[b(b(q+ν²)+(b−1)ν²t²)].
For fixed r, as t varies over R the second term increases with t²; its supremum equals (b+q)²/[b(b−1)]. Consequently exact angular supremum simplifies remarkably:
    sup_θ W = q²/b+(b+q)²/[b(b−1)]
              = 1+(q+1)^2/(b−1).                             (1)
At q≤0 we have −ν≤q≤0 and ν≥3, so |q+1|≤ν−1 and b−1≥ν−1, giving sup W≤ν. At q≥0, use b≥q+2ν≥q+6 and b≥q²−q+ν≥q²−q+3. For 0≤q≤3,
    q+6−[1+(q+1)²/2]=(9−q²)/2≥0.
For q≥3,
    q²−q+3−[1+(q+1)²/2]=(q−1)(q−3)/2≥0.
Thus b−1≥(q+1)²/2 and sup W≤3≤ν also on this branch. Overall W≤ν. As r↓0, q→−ν and b→ν by Bessel product; along central ray t=0, W=q²/b→ν. Hence sup_Ω W=ν exactly.
Since D²v positive definite, D²(u^p)=p u^p[p∇v∇v^T−D²v] negative semidefinite iff pW≤1 by rank-one matrix test. Convexity of Ω turns pointwise negative semidefinite Hessian into concavity; thus iff p≤1/ν. This also independently recovers corner upper exactly. No smoothness of u at corners needed; interior C² and convexity suffice (continuous boundary extension optional).

Equation (1) also gives exact radial-only characterization of optimal positive-power exponent for all ν>1 for which b≥ν>1:
    p*_ν = [sup_{0<r<1} (1+(q(r)+1)^2/(b(r)−1))]^-1,
with interpretation 0 if infinite (in fact endpoint control finite from product/ODE). For ν<3 no claim explicit maximizer or closed form.

## Consequence and scope
For ν≥3, this gives p of order (λ D²)^−1/2 on these sectors, whereas L–T general sufficient bound is O((λD²)^−1). The exact κ power-log scaling in separate main note remains more informative than simply using L–T composition with p=1/ν: this composition only gives c_α≤(1−α)ν, while exact C_α generally much smaller. No arbitrary convex body exponent bound or nonsmooth extension beyond sectors. 
