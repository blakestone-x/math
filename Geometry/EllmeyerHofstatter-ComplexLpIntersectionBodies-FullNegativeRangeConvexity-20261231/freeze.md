# A two-step lifting proof of convexity of complex negative Lp-intersection bodies

31 December 2026. Source Ellmeyer–Hofstätter, *Complex Lp-intersection bodies*, Adv. Math. 431 (2023), 109247, arXiv:2304.00794v3, Definition 1.1 Eq(6), Eq(5), Theorem B and preceding explicit question whether pseudoconvexity for −2<p<−1 can be strengthened to convexity. We answer affirmatively for every admissible C and every S¹-invariant convex K, with no regularity assumption. We prove all −2<p<0 together; the portion −1≤p<0 was known (including endpoint by limit), and p>0 is outside the new scope. The mechanism is a lift to K×D, the classical complex Busemann theorem, and a Mellin layer-cake conversion to a Ball radial integral of a log-concave fiber-height function.

## Theorem

Let n≥1, K a full-dimensional convex body in C^n invariant under multiplication by complex scalars of modulus one (hence origin symmetric and origin interior), C a planar convex body containing 0 in its interior, and −2<p<0. For every u≠0 put
 F_{C,p}(u) = (∫_K h_{Cu}(x)^p dx)^{1/p},
where Cu={cu:c∈C}, support function uses real Euclidean inner product, and Lebesgue measure is real 2n-dimensional. Extend F_{C,p}(0)=0. Then F_{C,p} is a norm on C^n, is S¹-invariant, and {F_{C,p}≤1} is precisely the complex Lp-intersection body from source Definition 1.1 Eq(6). This settles its Theorem B open convexity question in −2<p<−1. No claim that arbitrary nonbalanced K has this property.

Write q=−p∈(0,2). For C=D (unit complex disk), h_{Du}(x)=|⟨x,u⟩_C|, where ⟨x,u⟩_C=Σ_j x_j overline{u_j}. It suffices to prove that
 H(u)=∫_K |⟨x,u⟩_C|^{−q} dx,     F(u)=H(u)^{−1/q}
defines a norm. For u≠0, H finite and positive: use unitary rotation carrying u to a coordinate vector, boundedness of K, and local integrability of |z|^{−q} on C for q<2; 0 interior makes integral positive. It is homogeneous H(λu)=|λ|^{−q}H(u), hence F(λu)=|λ|F(u) for complex λ≠0.

## 1. Complex section lift

Let \widehat K=K×D⊂C^{n+1}; it is convex and S¹-invariant. For a unit vector v∈C^{n+1}, the classical complex intersection body I_c(\widehat K) is normalized by area of its intersection with the complex line Cv equal to vol_{2n}(\widehat K∩v^{⊥_C}), as in source Eq(5); equivalently πρ²=section volume. Koldobsky–Paouris–Zymonopoulou, *Complex intersection bodies*, J. London Math. Soc. 88 (2013), 538–562, arXiv:1201.0437, Theorem 7.1, proves that the complex intersection body of every origin-symmetric complex convex body is convex. This theorem is our classical input. Scale it by √π, i.e. let L=√π I_c(\widehat K), so radial radius squared in unit direction equals section volume. L is a convex body with 0 interior, and its gauge G is a norm.

For u∈C^n, r>0, put
 V(u,r)=vol_{2n}{x∈K: |⟨x,u⟩_C|≤r}.
The complex hyperplane orthogonal to (u,r) consists of (x,z) with z=−⟨x,u⟩_C/r. Its intersection with \widehat K is the graph of this complex-linear functional over the set defining V. The real Euclidean graph volume Jacobian is (1+||u||²/r²): indeed the map x↦(x,−⟨x,u⟩/r) has squared singular values 1+||u||²/r² on one complex coordinate (multiplicity two over R) and 1 on the other n−1 complex coordinates. Therefore its real volume Jacobian is the square root of the determinant, exactly 1+||u||²/r², valid also for u=0. The section depends only on the direction of (u,r), and homogeneity gives
 G(u,r)^2 = (||u||²+r²) / [(1+||u||²/r²)V(u,r)]
          = r²/V(u,r).
Thus
 (1)  V(u,r)= r² G(u,r)^{-2}.
The graph formula works without smoothness or strict convexity.

L is invariant under rotation of its last complex coordinate separately, because \widehat K is, the rotation is unitary and preserves all section volumes. L is also invariant under common rotation of its first n coordinates separately, because K is. In particular, for each y∈C^n, the fiber of L over y in the last coordinate is either empty or a centered closed disk (possibly a point). Let R(y)=sup{|w|:(y,w)∈L} on the projection P of L, and set R(y)=0 outside P. R≥0 finite, R(0)>0, positive on the interior of P: for y interior choose a little enlarged multiple y' in P, take (y',0)∈L and interpolate with a nonzero vertical point over 0. For y0,y1∈P, the points (y_i,R(y_i)) lie in L with nonnegative real last coordinate (compactness and rotation invariance), so convexity of L gives
 R((1−λ)y0+λy1)≥(1−λ)R(y0)+λR(y1).
Thus R is concave on P, finite continuous on int P and upper-semicontinuous on P by compactness. It is even (in fact S¹-invariant) by invariance of first coordinates. Hence f(y)=R(y)^{α}, α=2−q>0, is even log-concave on all C^n with the zero extension; weighted arithmetic-geometric mean on the nonnegative R values gives this directly. It is positive and continuous on int P, bounded, compactly supported, and f(0)>0. In particular on every ray from 0 it is positive continuous on the open interval before the boundary, with endpoint values irrelevant for integration.

## 2. Mellin conversion

For u≠0 use the elementary layer-cake identity a^{−q}=q∫_a^∞ r^{−q−1}dr for a>0 (and both infinite at a=0); Tonelli applies to nonnegative integrands. By (1),
 H(u)=q∫_0^∞ r^{−q−1}V(u,r)dr
     =q∫_0^∞ r^{1−q}G(u,r)^{−2}dr
     =q∫_0^∞ r^{α−1}G(u,r)^{−2}dr.
Using G(u,r)^{-2}=2∫_{G(u,r)}^∞ t^{-3}dt, apply Tonelli again. For t>0, the condition G(u,r)≤t is equivalent to (u/t,r/t)∈L. The positive-real r-section is [0,tR(u/t)] if the fiber is nonempty, and empty otherwise; at R=0 both contribute zero since r^{α−1} integrable near zero. Thus
 H(u)=2q ∫_0^∞ t^{−3} ∫_{0<r≤tR(u/t)} r^{α−1}dr dt
     =(2q/α) ∫_0^∞ t^{α−3} R(u/t)^α dt
     =(2q/α) ∫_0^∞ s^{q−1} f(su)ds,
where s=1/t, α=2−q. This is the exact identity, with no missing determinant or radial constant. Nonnegativity and H(u)<∞ already justify all steps, including endpoint behavior. The expression is homogeneous of degree −q.

## 3. Radial integral norm lemma (Ball's construction, direct proof for every q>0)

Let f≥0 be even log-concave on a real vector space of finite dimension, bounded with compact convex support P, positive continuous on int P containing 0. For any q>0, define J(x)=∫_0^∞ t^{q−1}f(tx)dt for x≠0, F_f(x)=J(x)^{-1/q}, F_f(0)=0. J finite positive; F_f positive homogeneous and even. Then F_f is a norm. This is the classical Ball radial norm mechanism; we include direct proof to avoid ambiguity about q<1 versus original p≥1 references.

It suffices to show the unit sublevel set is convex. In fact for x,y with J(x)=J(y)=1 and λ∈(0,1), z=(1−λ)x+λy, prove J(z)≥1 (if z=0 the sublevel property is immediate). This boundary statement plus homogeneity implies the triangle inequality: for arbitrary nonzero x',y', represent (x'+y')/(F_f(x')+F_f(y')) as convex combination of the two unit directions x'/F_f(x'), y'/F_f(y'). Cases x'=0,y'=0 or sum zero trivial.

On the open positive supports (0,T_x) and (0,T_y) of ray functions, form the normalized cumulative distributions with densities f(tx)t^{q−1}, f(sy)s^{q−1}. Both densities continuous strictly positive there, integrals 1, so their increasing matching s=s(t) is C¹ on (0,T_x), s'>0, s→0 at t→0, and
 (2) f(tx)t^{q−1}=f(sy)s^{q−1}s'.
Set r=((1−λ)/t+λ/s)^{-1}, a=(1−λ)r/t, b=λr/s. Then a+b=1, at+bs=r, and
 r z=a tx+b sy.
The function r(t) increases differentiably, since t,s(t) increase; at t→0 also r→0. Differentiating gives
 r'=r²[(1−λ)/t²+λs'/s²]=r(a/t+b s'/s)≥r t^{-a}(s'/s)^b
by weighted AM–GM. Log-concavity gives f(rz)≥ f(tx)^a f(sy)^b, and using (2),
 [f(rz) r^{q−1} r'] / [f(tx)t^{q−1}]
 ≥ (r^q t^{-a} (s'/s)^b) · [f(sy)/f(tx)]^b / t^{q−1}
 = (r/(t^a s^b))^q ≥ 1,
where the final inequality is weighted AM–GM for r=at+bs. Integrating over t∈(0,T_x) and substituting the increasing r (its image is a subinterval of (0,∞), starts at zero) yields J(z)≥1. This proves the lemma for all q>0, including q<1. No differentiability of f off the ray or boundary needed.

Apply to f=R^α in §1. By §2, F_D,p(u)=H(u)^{-1/q}=(2q/α)^{-1/q} F_f(u), a positive scalar multiple of a norm. It is S¹-invariant by original H identity.

## 4. General planar C

For full-dimensional C containing 0 in its interior, h_C on the unit circle is continuous and strictly positive. For u,x, using the complex inner product convention, h_{Cu}(x)=h_C(⟨x,u⟩_C). Because K is invariant under x↦e^{iθ}x and Lebesgue measure is preserved, integrating over rotations gives (Tonelli, nonnegative functions)
 ∫_K h_{Cu}(x)^{−q} dx
 = ∫_K (1/(2π))∫_0^{2π} h_C(e^{iθ}⟨x,u⟩_C)^{−q} dθ dx
 = c_{C,q} ∫_K |⟨x,u⟩_C|^{−q}dx,
where c_{C,q}=(1/(2π))∫ h_C(e^{iθ})^{−q}dθ∈(0,∞). This is source's Eq(27)–(28) averaging in direct integral form. The set ⟨x,u⟩_C=0 has Lebesgue measure zero for u≠0; no difficulty. Thus F_{C,p}=c_{C,q}^{−1/q} F_D,p is a norm. By Definition1.1, on unit directions ρ_{I_{C,p}K}^{−p}=H_C, i.e. ρ=H_C^{1/q}; its reciprocal is H_C^{-1/q}=F_{C,p}. Positive homogeneity establishes the exact unit ball equivalence. QED.

## Scope and priority

Primary direct source arXiv2304.00794v3 Eq(5),(6),(27),(28), Theorem B §1 p4–5 and §4 pseudo result, actual open convexity statement. KPZ Theorem7.1 direct source arXiv1201.0437 §7 p25 gives prior complex Busemann convexity. Ball 1988 radial norm construction classical; direct transport proof here works for all q>0, see also all-exponent logconcave radial-body sources (Brazitikos–Giannopoulos–Valettas–Vritsiou, *Geometry of isotropic convex bodies*, Thm2.5.5 and subsequent results; 2025 *A discrete approach to Zhang's projection inequality* p11). We claim only the product lift plus exact Mellin conversion and resulting previously-open convexity, not classical inputs. Own exact ID zero, raw WRS/AIRR exact source ID and complex intersection body/title zero; prior independently confirms 2024 Hofstätter Busemann–Petty type and 2025 quaternion Busemann adjacent only, not exact. Fresh cold requested. No smoothness, no C outside admissible full planar range for −2<p<−1, no nonbalanced K claim.
