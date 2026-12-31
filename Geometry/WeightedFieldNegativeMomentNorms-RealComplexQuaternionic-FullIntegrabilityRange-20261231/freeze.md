# Negative moment norms for real, complex, and quaternionic log-concave densities: unified section lifting

31 December 2026. Companion to the affirmative Ellmeyer–Hofstätter complex Lp-convexity theorem (main packet freeze10321B SHA6a61a2a4de58e20fa242cea9e58e486713ef68ae98b39b8ce1e186278b7fb1ef). We extend the lifting mechanism to weighted log-concave densities directly, all division algebras F=R,C,H and all negative exponents in the full integrability range. We also supply a short real/complex/quaternionic weighted section convexity proof using the radial norm lemma. Classical Busemann theorem and its complex and κ-balanced extensions are antecedents: Koldobsky–Paouris–Zymonopoulou arXiv1201.0437 Thm7.1, Dann–Zymonopoulou *Sections of convex bodies with symmetries*, Adv.Math.271(2015)112–152 DOI10.1016/j.aim.2014.11.023, arXiv1307.3206v2 §6 Thm8/Cor9 (block SOκ-balanced convex bodies). No first quaternionic Busemann or weighted Busemann claim. Saroglou–Wannerer Math.Ann.393(2025)1797–1825 arXiv2409.01057 Thm1.3 is the adjacent sharp intersection inequality, not this negative moment statement. Scope of new result is direct all-F log-concave negative moment norm, especially quaternionic and complex q>1; real q<1 and complex q≤1 unweighted were known.

## Theorem

Let F=R,C,H with real dimension d=1,2,4, respectively, and n≥1. Treat F^n as a right vector space with Hermitian inner product u* x=Σ_i overline{u_i} x_i (right-linear in x) and Euclidean norm ||x||=(x*x)^{1/2}. Let f:F^n→[0,∞) be an integrable log-concave density, with 0<∫f<∞, represented as f=e^{-V} for proper lower-semicontinuous convex V:F^n→R∪{∞}, finite near zero, invariant under simultaneous multiplication of every coordinate on the right by any norm-one scalar. In particular 0<f(0)<∞ and maximum is at 0 by convexity and evenness. This includes all full-dimensional right-unit-invariant log-concave probability laws, with their upper-semicontinuous log-concave representative. Let A⊂F be any real d-dimensional convex body with 0 interior, and 0<q<d. Then
 N_{f,A,q}(u)=(∫_{F^n} h_{uA}(x)^{−q} f(x) dx)^{−1/q}   (u≠0),  N(0)=0
is a norm and respects right-scalar homogeneity N(uc)=|c|N(u). Here uA={ua:a∈A}, support function uses real inner product Re(x*y), and dx is real Lebesgue measure. For A the Euclidean unit ball D, h_{uD}(x)=|u*x|. For indicator f=1_K this yields all weighted-field negative Lp analogues of intersection bodies in their natural range p=−q.

## 0. Tail bounds and radial norm lemma

By multiplying f by a positive constant assume V(0)=0; V≥0 since even convex. The sublevel S={V≤1} contains a ball about zero and has finite volume since f≥e^{-1} on S. It is closed convex; if unbounded, convex hull of its fixed inner ball with points arbitrarily far has arbitrarily large volume (e.g. fixed-base cone), contradiction. Pick R with S contained in the open ball radius R. For ||x||≥R, t=R/||x||, convexity V(tx)≤t V(x), but V(tx)>1; hence V(x)>||x||/R (also if infinite). This proves f(x)≤e·e^{-||x||/R} globally. It is bounded below by a positive constant on a small ball at zero by continuity of finite convex V in the interior of its domain.

For a real or F-linear orthogonal splitting into W⊕W⊥, its marginal g(w)=∫_{W⊥} f(w+z) dz is log-concave by Prékopa's theorem, invariant under right units when W is F-linear, and positive continuous on the interior of its convex positive set (log-concavity and finiteness). Bounds: g(w)≤C exp(−c||w||), because ||w+z||≥(||w||+||z||)/√2; g positive and uniformly bounded below locally around zero by f lower bound. The case W⊥=0 uses zero-dimensional singleton counting measure. In particular both bounded and unbounded ray supports are allowed, and all weighted radial integrals of nonzero directions of every positive exponent finite and positive.

We use the following radial norm lemma, an extension to unbounded support of the direct Ball construction in our preceding manuscript. For any even log-concave g finite, positive continuous on the interior of its support containing a neighborhood of zero, and with exponential upper bound or bounded compact support, and any s>0, B_s(w)=(∫_0∞ t^{s−1}g(tw)dt)^{−1/s} for w≠0 and zero at zero is a norm. If g is right-unit-invariant, B_s has the corresponding scalar homogeneity. Proof: positivity, real homogeneity and symmetry immediate. Normalize two vectors x,y with radial integrals one. For z=(1−λ)x+λy with λ∈(0,1), z≠0, match the one-dimensional ray density cumulative integrals by a strictly increasing C¹ map t↦v(t) on the open ray supports, satisfying g(tx)t^{s−1}=g(vy)v^{s−1}v'. The supports may extend to ∞; their integrals finite, both densities positive continuous on the interior, and endpoint values do not matter. Put r=[(1−λ)/t+λ/v]^{-1}, a=(1−λ)r/t, b=λr/v. Then a+b=1, at+bv=r, rz=atx+bvy, and r'=r(a/t+b v'/v)≥r t^{-a}(v'/v)^b. Log-concavity g(rz)≥g(tx)^a g(vy)^b and the matching equality give
 [g(rz)r^{s−1}r'] / [g(tx)t^{s−1}] ≥ (r/(t^a v^b))^s ≥1.
The final inequality is weighted AM–GM. Integrate on the open t support, substitute increasing r(t) and bound its image by (0,∞). Then radial integral at z≥1, so B_s(z)≤1. By homogeneity any two nonzero summands can be normalized and combined, giving triangle; cases z=0 or null summands trivial. This is the Ball theorem mechanism, proved directly for all s>0 to avoid parameter-convention ambiguity. Original Ball1988 Studia Math.88, 69–84; general all-exponent versions in Brazitikos–Giannopoulos–Valettas–Vritsiou book §2.5.

## 1. Weighted Busemann norm, direct two-F-plane proof

For any f as above on F^N, define
 S_f(u)=∫_{u^⊥} f(x) dvol_{d(N−1)}(x), 
 G_f(u)=||u|| S_f(u)^{−1/d} for u≠0, G_f(0)=0,
where u^⊥={x:u*x=0}. We claim G_f is a norm. Finiteness/positivity follows from §0 tail and neighborhood lower bound; if N=1 the section is {0} with counting measure and G_f=f(0)^{−1/d}||u||, trivial. Homogeneity on right scalar lines follows because (uc)*x=bar c(u*x) so the section is unchanged for c≠0; symmetry included.

Take nonzero u,v. If F-linearly dependent, v=u c and triangle follows from scalar norm |1+c|≤1+|c|. If independent, W=span_F(u,v) has F-dimension2; W⊥ right-linear complement. Let g(w)=∫_{W⊥} f(w+z)dz as §0. For ξ∈W nonzero, u^⊥ split W⊥⊕(W∩ξ^⊥); hence
 S_f(ξ)=∫_{W∩ξ^⊥} g(w)dw.
The latter is an F-line. For any nonzero θ∈W∩ξ^⊥, g is constant on norm spheres of that line, since right scalar units act transitively. Thus, by polar integration in d real dimensions with sphere area ω_{d−1}=d vol_d(D),
 S_f(ξ)=ω_{d−1} ∫_0∞ t^{d−1}g(tθ/||θ||)dt.
If ||θ||=||ξ||, this says G_f(ξ)=ω_{d−1}^{−1/d} B_d(θ), with B_d from radial lemma for g.

Now choose F-orthonormal basis of W by Gram-Schmidt from u,v, so coordinates u=(a,0), v=(b,c), where a=||u||>0, c=||v−proj_u v||>0 real, b arbitrary scalar F. Define
 θ_u=(0,a),   θ_v=(−c,bar b),   θ_{u+v}=θ_u+θ_v=(−c,a+bar b).
They have the same respective Euclidean norms as u,v,u+v. Direct multiplication gives u*θ_u=0, v*θ_v=bar b(−c)+c bar b=0, and (u+v)*θ_{u+v}=(a+bar b)(−c)+c(a+bar b)=0, since a,c real; this explicitly handles quaternion noncommutativity without assuming a globally quaternion-linear perpendicular map. Then
 G_f(u+v)=ω^{−1/d}B_d(θ_u+θ_v)≤ω^{−1/d}(B_d(θ_u)+B_d(θ_v))=G_f(u)+G_f(v).
This proves the claim. Its unit ball is compact convex with nonempty interior because any finite positive definite real norm in finite dimension is equivalent to Euclidean norm (upper by basis triangle inequality, lower by continuous positivity on compact sphere). For f=1_K this is Busemann section convexity in these fields, with classical antecedents credited, not asserted new. The direct weighted proof will allow the next step without approximation.

## 2. Lift through one field coordinate and exact Mellin conversion

Let D be unit Euclidean ball of F, real dimension d. Consider product log-concave density fhat(x,z)=f(x)1_D(z) on F^{n+1}, which satisfies hypotheses of §0: invariant under simultaneous right units (D invariant), positive near zero, finite integral. Let G=G_fhat from §1, and L={G≤1} its convex unit ball.

For u∈F^n, r>0 put V(u,r)=∫_{|u*x|≤r} f(x)dx. The hyperplane orthogonal to (u,r) is graph z=−u*x/r, and fhat restricted to it is f(x)1_{|u*x|≤r}. The graph map F-linear, has real-volume Jacobian (1+||u||²/r²)^{d/2}: choose orthonormal quaternionic/complex/real basis so u=(||u||,0,...), squared singular value on first F-coordinate is 1+||u||²/r², with real multiplicity d, others1. Thus
 S_fhat(u,r)=(1+||u||²/r²)^{d/2}V(u,r),
 G(u,r)^d=(||u||²+r²)^{d/2}/S_fhat(u,r)=r^d/V(u,r).
Valid u=0 too; no regularity beyond integrability required. Hence V=r^d G^{-d}.

L's fibers over y∈F^n in the final F-coordinate are centered Euclidean balls. Indeed the product density is invariant under left multiplication by any unit scalar on the last coordinate alone, which is an F-right-linear Euclidean unitary even for H. Thus its weighted section gauge is invariant under that unitary (sections map via U and volumes preserved). Left units act transitively on last-coordinate spheres; convex fiber implies centered ball. This argument deliberately uses left multiplication, not independent right multiplication in the quaternionic coordinate, which need not be F-linear. Let R(y) be its radius on projection P of L, zero outside. R concave on P (take last coordinates nonnegative real and interpolate), positive continuous on int P, compactly supported, bounded, R(0)>0, as preceding primary proof. R is even since sign reversal of first coordinates alone preserves product density and is F-linear orthogonal. Thus h(y)=R(y)^{d−q} is even log-concave for 0<q<d.

For u≠0, H_f(u)=∫ |u*x|^{-q} f dx finite positive by §0 exponential tail, coordinate rotation, q<d local integrability. Set α=d−q>0. Tonelli gives
 H_f(u)=q∫_0∞ r^{−q−1}V(u,r)dr
       =q∫_0∞ r^{α−1}G(u,r)^{−d}dr.
Use G^{-d}=d∫_{G}∞ t^{−d−1}dt. As before, G(u,r)≤t iff (u/t,r/t)∈L, so positive r in [0,t R(u/t)] or empty. Then
 H_f(u)=(d q/α)∫_0∞ t^{α−d−1}R(u/t)^α dt
       =(d q/α)∫_0∞ s^{q−1}h(su)ds.
All integrands nonnegative, change s=1/t. The exact exponent and constant generalize complex proof. Radial norm lemma §0 implies H_f^{-1/q} a norm. Right-unit homogeneity follows directly from |(u c)*x|=|c||u*x|. This fully proves result for A=D.

## 3. General support body and scope

For any real d-dimensional A⊂F containing 0 interior, use h_{uA}(x)=sup_{a∈A} Re(x* u a)=h_A(u*x), because Re(overline{u*x} a) is real scalar Euclidean pairing. Haar probability over unit scalars (±1, S¹, S³) and f invariance under x↦x a imply
 ∫ h_{uA}(x)^{−q} f(x)dx
 =∫ ∫_{|a|=1} h_A((u*x)a)^{−q} da f(x)dx
 = c_{A,q} H_f(u),
where c_{A,q}=E_{|a|=1} h_A(a)^{−q} finite positive, since h_A on unit sphere positive continuous and right-unit action transitive. Tonelli applicable and hyperplane u*x=0 null. Thus N_{f,A,q} is positive constant times H_f^{-1/q}, a right-scalar homogeneous norm.

No novelty claim for prior Busemann body convexity or Ball theorem; direct weighted two-plane proof and division-algebra lifting produce unified negative moment convexity. Original complex open question already resolved in primary companion; this result adds quaternionic full integrability range and log-concave densities, including all uniform and weighted measures. Earlier general real negative Lp intersection body convexity is Berck Adv.Math. 222 (2009) 920–936, and classical complex p≥−1 source credited. Prior screening requested for exact functional/full quaternionic scope. No claim for arbitrary k-dimensional real projections or nonsymmetric densities, no octonions (nonassociative).
