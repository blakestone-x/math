# Quantitative local rigidity near every rational fence rotation

Fix coprime integers p,q with q odd and 0<p/q<1/2, and write u_*=2πp/q. Let a strictly convex planar wall have a normal-angle support-point parametrization X with X'=RT and positive Lipschitz curvature radius R. Suppose a continuous degree-one successor f has proper turns 0<u=f−id<π and satisfies the fixed-length chord law in [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md). In particular f is an increasing C¹ diffeomorphism and the two endpoint identities there hold. Normalize the radius bound by sup R+Lip(R)≤BL. Then there are constants c,C>0 depending on p,q,B such that if ||u−u_*||∞<c, and ρ is the rotation number in turns, then
\[
 \|u-u_*\|_\infty+\|f'-1\|_\infty\le C|\rho-p/q|,\qquad
 \|R-r_*\|_\infty+\inf_z\|h_z-r_*\|_{C^2}\le CL|\rho-p/q|,
 \quad r_* = L\,\frac{\tan((\pi-u_*)/2)}{\pi-u_*}.
\]
Here h_z=(X−z)·n. In particular an odd rational rotation number (not merely a globally exact return) forces the disk in this sufficiently near-uniform-turn regime. Applies to q=5 with both windings, and all odd q. Do not claim unrestricted far-from-round rigidity or any f from just area share. The third-turn case 4014 does not need advance proximity and is stronger there. The exact iterate result in 4003 applies to even q as well; the present odd proof has a spectral gap absent at even return matrices. May replace small advance deviation by small relative radius oscillation plus proximity of rotation number: the midpoint chord comparison of 4003 puts A(u,L) between min R and max R, and u attains values on both sides of 2πρ since each orbit average advance lies between min u and max u. Strict monotonicity of A on the proper interval then makes all turns uniformly close to u_* as radius oscillation and |ρ−p/q| vanish.

## Normalize L=1; small return defect without exact periodicity

Write E=||u−u_*||∞, d=|ρ−p/q|, θ_i=f^i(t), b_i=θ_i'(t), r_i=R(θ_i), u_i=θ_{i+1}−θ_i, U_i=u_i−u_*. Use i=0,…,q−1 for the turn vectors. Thus b_0=1. Let Δ=θ_q−t−2πp, which is periodic. The endpoint identities give, with C=C(u), D=D(u)>0 and A=C+D, the state transfer
\[
s_i=(b_i,r_i b_i)^t,\qquad
s_{i+1}=T_{u_i}s_i,\qquad T_u=
\begin{pmatrix}-C/D&1/D\\D-C^2/D&C/D\end{pmatrix}.
\]
Each T_u is a trace-zero involution of determinant −1. The C,D formulas and A'=-D cot(u/2) are as in 4003 and 3686. On a fixed neighborhood of u_*, the ratio bounds from both endpoint identities and sup R≤B give positive lower and upper bounds on f' and hence on the finitely many b_i.

For M=T_{u_{q−1}}⋯T_{u_0}, expansion around the common T_* gives M=T_*+O(E), tr M=O(E²): each possible linear term in the trace is, by cyclic permutation, tr(T'_* T_*^{q−1})=tr(T'_*)=0. Here q−1 is even. Since det M=−1, its positive and negative eigenvalues satisfy λ_+=1+O(E²), λ_−=−1+O(E²), with the spectral projections uniformly bounded and the positive eigenline's normalized vector e_+=(1,A(u_*))+O(E). The latter follows from the explicit projector and normalization near the simple +1 eigenvector of T_*. The endpoint periodicity and Lip R≤B give
\[
 Ms_0=b_qs_0+O_B(|\Delta|).
\]
Projection onto the negative eigenline, where b_q−λ_− is bounded below, gives s_0=e_++O_B(|Δ|) by using its first component 1. Applying the first component to the approximate eigenrelation now yields |b_q−1|=|Δ'|≲_B E²+|Δ|. The increasing lift f^q−2πp has translation number 2π(qρ−p), so min|Δ|≤2π q d: if Δ has a zero this is automatic; otherwise all iterated increments share sign and magnitude at least min|Δ|. Integrate the differential inequality from a point attaining that minimum over a full period, obtaining
\[
\|\Delta\|_\infty+\|\Delta'\|_\infty\ll_{p,q,B}E^2+d.
\]
Because 2πρ is in [min u,max u], d≤E/(2π). Propagating s_0=e_++O_B(|Δ|) through the first q−1 transfers, each T_{u_i}=T_*+O(E), yields b_i=1+O_B(E) and r_0=A(u_*)+O_B(E), including a uniform bound for f'−1.

## Compactness with errors smaller than the advance deviation

Suppose the asserted E≤C d fails arbitrarily close to E=0. Then we can choose walls with E→0, E>0, and d/E→0. This also allows hypotheses fixed rational rotation d=0. Work in cyclic length q vectors with forward shift S. Differentiate the chord law at indices to match the endpoint formulas:
\[
D(u_i)b_{i+1}-D(u_{i-1})b_{i-1}+(C(u_i)-C(u_{i-1}))b_i=0.
\]
For i=1,…,q−1 this is exact if using actual b_q in the i=q−1 term, and for i=0 it incurs only O_B(|Δ|+|Δ'|) by matching the last endpoint r_q b_q instead of r_0, using r_q=r_0+O_B(|Δ|). Thus as a cyclic system, Taylor expansion and b_i=1+O_B(E) give
\[
 D(u_*)(S-S^{-1})b=-A'(u_*)(I-S^{-1})U+O_B(E^2+d),\qquad
 U'=(S-I)b+O_B(E^2+d),
\]
where only the final derivative component needs the b_q−1 error. On the mean-zero subspace, S−S^{-1} is invertible for odd q. Also ∑U_i=Δ, and the constant vector in b is killed by S−I. Therefore with Q the mean-zero projection, the normalized column g=QU/E obeys
\[
g'=\cot(u_*/2)(S-I)(S+I)^{-1}g+o(1),
\]
uniformly. Its sup norm tends to one because U_0 has sup norm E and every U_i is a composition of U_0 with a circle diffeomorphism. Its entries differ from U_i/E by o(1) uniformly. These periodic vectors are uniformly Lipschitz, so take a uniform subsequential limit g_* with unit sup norm solving the limiting ODE. The exact composition relation U_i(f(t))=U_{i+1}(t) for i<q−1 gives g_{*,i}(t+u_*)=g_{*,i+1}(t) there by the uniform convergence and f(t)−t−u_*=O(E). The last identity follows from their zero sum. Thus the cyclic shift relation holds at all indices. For any Fourier mode n, it gives S ĝ(n)=e^{inu_*}ĝ(n), constants in index excluded. The ODE implies n tan(u_*/2)=tan(nu_*/2). [Van Cyr's rational-angle theorem](https://arxiv.org/abs/1103.5072) excludes all |n|≥2 at these rational turns; negative n follow by oddness. (n=0 already excluded by index mean zero.)

For ±1 use the *actual* polygon closure error, not just derivative matching. The chord law telescopes:
\[
\sum_i A(u_i)[n(\theta_{i+1})-n(\theta_i)]=X(t+\Delta)-X(t)=O_B(|\Delta|).
\]
Subtract the constant A(u_*) term with total O_B(|Δ|) too, divide by E, and take the limit. Since θ_i=t+i u_*+O(E) and |Δ|/E→0, this gives
\[
A'(u_*)(e^{iu_*}-1)e^{it}\sum_i g_{*,i}(t)e^{iiu_*}=0.
\]
Taking the −1 angular Fourier coefficient inside the sum gives q ĝ_{*,0}(−1)=0; conjugation rules out +1. Thus g_*=0, contradiction. This proves the existence of uniform c,C in the statement for E≤Cd. The endpoint consequences already proved for r_0 and f' give the other bounds. Integrating (X−r_*n)'=(R−r_*)T after choosing the translation at one basepoint gives C¹ support closeness; h_z''=R−h_z gives C². Restore L.

## Scope and prior credit

The new part is replacing exact f^q return by odd rational rotation, plus linear stability near a constant-advance branch. For q=5 this rules out the isolated cycles permitted by 3972 in a quantitatively bounded near-round regime. 4003 supplies the predecessor finite cyclic/Van Cyr method, 3972 the negative-eigenline projection; no external priority claim. [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://arxiv.org/abs/1011.6248) gives context for the original fence problem, not a claim of unrestricted all-area extremality here. The odd proof was independently reconstructed. The even-denominator conclusion is proved below.


## Even denominators: a transverse return estimate

Use the geometric assumptions and notation above, except q is now even, still with 0<p/q<1/2 coprime. With fixed normalized supremum/Lipschitz radius bound B, for sufficiently small E=||u−u_*||∞ around u_*=2πp/q, the conclusions are
\[
 E\le C|\rho-p/q|,\quad
 \inf_z\|h_z-r_*\|_{C^1}\le CL|\rho-p/q|,\quad
 \|f'-1\|_\infty+L^{-1}\|R-r_*\|_\infty\le C|\rho-p/q|^{1/2}.
\]
In particular any rational even rotation forces disk locally, with no exact return assumption. This result does not replace quarter-rotation 4009 without advance proximity, nor does it claim a sharp square-root radius exponent.

Normalize L=1. Retain state transfers T as in odd proof. Set M=T_{u_{q−1}}⋯T_{u_0}. Since q even and T_*²=I, use the derivative of T_*²=I to anticommute T'_* and T_*:
\[
 M=I+\sigma K+O(E^2),\quad K=T'_*T_*,\qquad
 \sigma=\sum_{j=0}^{q-1}(-1)^{q-1-j}U_j .
\]
The sign follows because the jth linear term is T_*^{q−1−j}T'_*T_*^j; anticommute the left power past T'_*, then T_*^{q-1}=T_*. Let A=C+D and B_-=C−D at the varying turn u. Differentiate T_u(1,A(u))^t=(1,A(u))^t and T_u(1,B_-(u))^t=−(1,B_-(u))^t. Using (0,1)^t=(e_+−e_-)/(2D), e_±=(1,C±D)^t, yields
\[
 K e_+=-\frac{A'}D e_-,\qquad K e_-=\frac{B_-'}D e_+.
\]
Both derivatives are strictly negative. For A use A'=-D cot(u/2). For B_- use z=π−u and
\[
 B_-=\frac{2-z\cot(z/2)}{z^2}=
 \sum_{n\ge1}\frac1{(n\pi)^2-(z/2)^2};
\]
the equality is the usual partial fractions for cotangent, as in 4009, and the right side has strictly positive derivative in z>0 by uniform convergence on compact subsets. Thus K has imaginary, nonzero eigenvalues and no nonzero real eigenvector. Since s_0=(1,R(t))^t lies in a fixed compact segment, |det(s_0,Ks_0)| has a positive lower bound. The actual endpoint relation M s_0=b_q s_0+O_B(|Δ|), with b_q bounded by the endpoint identities, still holds. Cross with s_0, giving |\sigma|≲E²+|Δ|. Read the first component to get |Δ'|=|b_q−1|≲E²+|Δ|. Identical translation-minimum and Gronwall give
\[
\|\Delta\|_\infty+\|\Delta'\|_\infty+\|\sigma\|_\infty\ll E^2+d,\qquad d=|\rho-p/q|.
\]
Thus both mean and alternating components of U are O(E²+d), a conclusion obtained without any near-constant assumption on R itself beyond the bound B.

If a sequence had E→0 with d=o(E), let Q project away from constants and e_i=(-1)^i. First, the endpoint identity f'=(R−C(u))/D(u) implies a uniform Lipschitz bound on f': R is Lipschitz, D is bounded below on the compact turn interval, f' is already bounded, hence u is Lipschitz. Landau interpolation gives ||f'−1||∞=||u'||∞=O(E^{1/2}), using the difference quotient of u−u_* at scale E^{1/2}. Thus b_i=1+O(E^{1/2}) uniformly.

The cyclic matching relation for b incurs error O_B(E²+d) at its last and first indices, exactly as in the odd proof. Let M_0=D_*(S−S^{-1}), and let M_1(U) denote its linear-in-U perturbation. Taylor expansion now gives
\[
 M_0 b=-A'_*(I-S^{-1})U+O_B(E^{3/2}+d),
\]
since M_1(U)(b−1)=O(E^{3/2}) and the quadratic remainder is O(E²). The mean and alternating components of U are O(E²+d) by the defect estimate above. Since S−S^{-1} is invertible on ran Q and U'=(S−I)b+O_B(E²+d) cyclically, for g=QU/E we obtain
\[
 g'=\cot(u_*/2)(S-I)(S+I)^{-1}g+O_B(E^{1/2}+d/E)
\]
on ran Q. This gives uniform Lipschitz bounds and a periodic subsequential limit satisfying the exact limiting ODE and having sup norm one. The cyclic shift identity again follows from U_i(f(t))=U_{i+1}(t) for all except the last index, then the zero mean. Neither cyclic constant nor alternating mode survives Q. The angular Fourier test and actual chord closure from the odd proof now exclude |n|≥2 and n=±1, respectively, giving contradiction. This proves E≲d. (The angular Fourier modes ±1 here are different from the cyclic alternating/constant modes.)

The first endpoint identity gives R−r_*=D_*u'+O(E), using bounded u'; hence radius error O(E^{1/2}). For C¹ support error integrate (X−r_*n)'=(R−r_*)T and integrate u'T by parts over a period after choosing a center at one basepoint; ||u−u_*||∞≤E bounds the boundary term and integral by O(E). This controls the whole normal-angle support-point vector difference, whose normal and tangent components equal the support function and its first derivative after translation. Restore L.

This proof uses 4003's exact-order Fourier exclusion, but its new defect estimate via the imaginary eigenvalues of T'_*T_* needs only the rotation number. Same primary inputs as odd proof. A separate reconstruction checked the signs, return expansion, curvature bounds, and Fourier limit.
