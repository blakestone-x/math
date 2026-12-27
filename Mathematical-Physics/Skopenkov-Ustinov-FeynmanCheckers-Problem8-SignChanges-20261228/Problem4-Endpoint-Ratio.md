# Feynman checkers §11 Problem4: corrected endpoint order parameter on both sides of the caustic

Candidate full answer, including disproof of the printed low-velocity formula. Source Skopenkov–Ustinov, *Feynman checkers: towards algorithmic quantum theory*, Russian Math Surveys77:3 (2022), DOI10.1070/RM10025, arXiv2007.12879; direct https://www.mathnet.ru/php/archive.phtml?jrnid=rm&option_lang=eng&paperid=10025&wshow=paper and printed p.29 https://repository.kaust.edu.sa/server/api/core/bitstreams/b4a2663b-ebf3-4daa-b055-4236ab327d1e/content#page=30, §11 Problem4 proposes for 0<v<1/√2 the limit

 F_print(v)=(1/2)[1+v−sqrt(1−v²)+log((1+sqrt(1−v²))/2)]

of Σ_{0≤x≤vt} (2/t)|a2(x,t)/a(x,t)|², and asks for the same limit above the caustic. Their preceding discussion conjectures nonanalyticity of the order parameter at the caustic. We show the exact limit on both sides and identify the missing relative phase in the printed conjecture. Prior source Theorems2,4 (9),(10),(17),(18) are explicitly the amplitude asymptotics used; classical Sunada–Tate estimates cited there are prior. No new amplitude asymptotic claimed. Kuyanov–Slizkov arXiv2210.07306 addresses sign/dips (Problem3); Nov2026 Kuyanov–Drmota–Skopenkov–Ustinov arXiv2611.30403 gives uniform large-time amplitudes, not found to address this ratio average. Direct current indexed conventional and specialty searches of title/ID/Problem4 found no exact corrected formula; live source-ID query empty. Negative not exhaustive; no first claim beyond provisional. Pure mathematical checker model, not physical spin-chain measurement.

## Theorem

Use source Definition1 (m=ε=1), t positive integer, x integers of accessible parity x+t even, 0≤x≤vt. Opposite-parity sites are excluded because amplitude zero and ratio undefined; the source's 2/t factor uses this accessible mesh. Let c=1/√2, R(x,t)=a2²/(a1²+a2²). Source cites nonvanishing of the amplitude inside cone (Novikov, source ref37, Thm1); if any simultaneous zeros occur, defining R arbitrarily in [0,1] there does not change proof since all sites on compact interior velocity intervals are eventually nonzero and pointwise outside estimates are nonzero. Then for 0≤v≤1,

  lim_t (2/t)Σ_{0≤x≤vt, x+t even} R(x,t) = F(v)=∫_0^v h(u)du,

where

 h(u) = (1/2)[1+u/(1+sqrt(1−2u²))],           0≤u<c,
 h(c) = (1+c)/2,
 h(u) = (u+sqrt(2u²−1))²/[(u+sqrt(2u²−1))²+(1−u)²],  c<u≤1.

For v≤c this integrates explicitly to

 F(v)=v/2+(1/4)[1−sqrt(1−2v²)+log((1+sqrt(1−2v²))/2)].

For v>c the one-dimensional explicit quadrature of the displayed algebraic h gives the requested exact limit (add F(c)). In fact F(v)>F_print(v) for every 0<v<c: both vanish at0, but the correct derivative exceeds the printed derivative (1/2)[1+v/(1+sqrt(1−v²))]. Thus the proposed equality is false, while the qualitative nonanalyticity is correct: F is C¹ at c, but its derivative has a nonzero square-root cusp on either side, so F is not C².

## 1. Actual relative phase from source Thm2

Put T=t−1 and θ(X,T)=T arcsin[T/sqrt(2(T²−X²))]−X arcsin[X/sqrt(T²−X²)]+π/4. This is exactly source equation following (9),(10) with m=ε=1. For X/T on any fixed compact subinterval inside (−c,c), differentiating cancels the two arcsin derivative terms, obtaining

 θ_X(X,T)=−arcsin[(X/T)/sqrt(1−(X/T)²)] =−q(X/T),
 θ_XX(X,T)=−1/[T(1−(X/T)²)sqrt(1−2(X/T)²)].

For accessible x at actual time t, source (9) gives a1(x,t)=A(x,T)sin θ(x,T)+O(T^−3/2), with A=sqrt(2/π)(T²−2x²)^−1/4. Source (10) instead gives a2(x,t)=A(x−1,T) sqrt((T+x−1)/(T−x+1)) cos θ(x−1,T)+O(T^−3/2). Those are valid because x+T odd and x−1+T even, respectively. Uniformly on each compact interior interval with u=x/t,

 A(x−1,T)/A(x,T)=1+O(T^−1),
 θ(x−1,T)=θ(x,T)+q(u)+O(T^−1),
 r(u)=(1+u)/(1−u).

Hence the two normalized amplitudes are sin θ and sqrt(r) cos(θ+q), up to uniform O(T^−1). Their squared norm has a strictly positive uniform lower bound over that compact × θ∈R: the two linear forms in (cos θ,sin θ) are independent since cos q>0 there. Thus R=H(u,θ(x,T))+O(T^−1) uniformly, with

 H(u,φ)=r cos²(φ+q)/(sin²φ+r cos²(φ+q)).

The unit spatial shift between the arguments in source (9) and (10) has a macroscopic order-one phase effect, not negligible; setting it to zero gives exactly the proposed but incorrect formula.

## 2. Discrete phase averaging

On a fixed closed velocity interval J⊂(−c,c), H continuous on J×R/πZ, uniformly approximable by finite sums of continuous coefficients in u times trigonometric modes exp(2iℓφ) (Stone–Weierstrass or uniform Fejér approximation then uniform continuity). For ℓ≠0, sum exp(2iℓθ(x,T)) over accessible parity x=x0+2j in any subinterval of Jt. By the derivative formula in §1 its second derivative as a function of real j has constant sign and magnitude between C1(ℓ,J)/t and C2(ℓ,J)/t. The classical van der Corput second derivative bound |Σ e^{if(j)}|≤C[(#terms)√λ+1/√λ] for λ≤|f''|≤C'λ gives O_{ℓ,J}(√t), uniformly over subintervals. Multiplication by a continuous coefficient of x/t remains o(t) by uniform step-function approximation and finitely many intervals, no differentiability needed. The zero mode is an ordinary parity-mesh Riemann sum. Thus the macroscopic summed ratio limit on J is its phase mean h(u)=(1/π)∫_0^π H(u,φ)dφ integrated over J.

Evaluate using unit vector z=(cosφ,sinφ), A=vv^t+ww^t, v=(0,1), w=√r(cos q,−sin q). Then H=z^t B z/(z^t A z), B=ww^t. For any 2×2 positive symmetric A, uniform circle averaging E[zz^t/(z^t A z)] = A^−1/2/tr(A^1/2). In an orthogonal eigenbasis the offdiagonal average vanishes; diagonal entries for eigenvalues a,b are 1/[√a(√a+√b)],1/[√b(√a+√b)] by elementary tangent substitution (or subtract the two equations trace and integral 1/(a cos²+b sin²)=1/√ab). Also A^-1/2=(I+√det(A) A^-1)/sqrt(tr A+2√det A), by Cayley–Hamilton or eigenvalues. Here tr A=1+r, √det A=√r cos q, tr B=r and tr(BA^-1)=1 (A is invertible sum of two independent rank-one forms). Consequently

 h=(r+√r cos q)/(1+r+2√r cos q)
   =(1/2)[1+u/(1+sqrt(1−2u²))].

Since 0≤R≤1 and mesh count on omitted velocity intervals of width η is at most ηt/2+O(1), endpoints at u=0 and c cause no averaging difficulty. Integration by substitution w=sqrt(1−2u²) yields the displayed antiderivative. Replacing q by zero would give sqrt(1−u²) under the inner square root and F_print exactly. This pinpoints the error.

## 3. Exact exterior ratio from source Thm4

Fix c<u<1 and choose x_t nearest accessible parity to ut (or either floor/ceiling within 2). Then both x_t and x_t−1 differ from uT by O(1). Source (17),(18) (Thm4) apply to these two sequences at T=t−1, respectively, and have the same positive asymptotic prefactor apart from sqrt(r(u)); signs vanish when squared. Their exponential factors are exp(−T H0(x_t/T)/2) and exp(−T H0((x_t−1)/T)/2), where

 H0(u)=−2 arcosh[1/sqrt(2(1−u²))]+2u arcosh[u/sqrt(1−u²)].

Direct differentiation cancels the arcosh derivative terms just as inside the cone, giving H0'(u)=2κ(u), κ=arcosh[u/sqrt(1−u²)]. Consequently the squared modulus ratio a2²/a1² tends to r exp(H0'(u))=r exp(2κ) = (u+sqrt(2u²−1))²/(1−u)². Thus R→h(u) as displayed. This argument needs only source Thm4 along each bounded-offset sequence, not an unproved uniform exterior estimate. For each t extend R as a step function in u assigning each parity site an interval of length 2/t; for every fixed u in (c,1) its selected x_t satisfies the same bounded offset. DCT with R∈[0,1] gives the exact integrated exterior limit. Boundary cells contribute O(1/t); arbitrary narrow intervals near c and1 disappear in the integral. Combining with the interior averaging proves all claimed limits including endpoints.

## 4. Nonanalyticity and scope

Continuity at c follows from sqrt(1−2u²)→0 inside and κ→0 outside, giving h(c)=(1+c)/2 on both sides. For u=c−η, sqrt(1−2u²)=2sqrt(cη)+O(η^{3/2}); hence h(c−η)=h(c)−c sqrt(cη)+O(η). This nonzero square-root cusp makes h not differentiable with finite derivative at c, so F C¹ but not C². Exterior expansion κ=√(8cη)+O(η^{3/2}); derivative of r exp(2κ)/(1+r exp(2κ)) in κ at c is 2r/(1+r)²=(1−c²)/2=1/4, giving h(c+η)=h(c)+c sqrt(cη)+O(η), agreeing with sign reversal. No new assertion on source Problem5, which uses a different midpath amplitude and is not answered. Source Novikov nonzero and Theorems2,4 credited; no physical finite-temperature applicability or measured probability claim. Independent audit required; no public edits.
