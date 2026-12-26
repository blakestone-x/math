# Diffusive functional limit for a walk with weak barycentric self-interaction in all transient displacement regimes
26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen source SHA256 6415b39a0d2fd3d65b1437cb2b45c111609105b81080c3631fde2ac8552d7aa6. Original source and classical Bessel and angular skew-product tools credited; priority provisional. Not formally verified or externally peer reviewed.

## 1. Statement
The source is F. Comets, M. V. Menshikov, S. Volkov and A. R. Wade, *Random walk with barycentric self-interaction*, J. Stat. Phys. 143 (2011), 855–888, DOI 10.1007/s10955-011-0218-7, arXiv:1003.3121v2, https://arxiv.org/pdf/1003.3121v2 . Its Theorem 2.1 establishes transience of the barycentric displacement under the regimes below, and §2.4 asks for asymptotic behavior of the actual walk. A separate manuscript proves actual-position full angular recurrence in the same regimes. The present result is a functional distributional limit, not a substitute for that almost-sure angular theorem. No conclusions about recurrent displacement regimes or actual-position transience are claimed.

Let \(d\ge2,\beta\ge1\), and retain the exact original assumptions (A1),(A2): deterministic \(X_1\), bounded jumps, uniform directional ellipticity, and conditional moments uniformly in history and time as \(r_k=|Y_k|\to\infty\),
\[
b_k=\mathbb E_k\Delta_k=\rho r_k^{-\beta}\widehat Y_k+O(r_k^{-\beta}(\log r_k)^{-2}),\qquad
C_k=\mathbb E_k(\Delta_k\Delta_k^T)=\sigma^2 I+o((\log r_k)^{-1}),
\]
where \(G_k=k^{-1}\sum_{i=1}^k X_i,\ Y_k=X_k-G_k,\ \Delta_k=X_{k+1}-X_k\), and \(\sigma^2>0\). Suppose either \(\beta=1,\ \rho>(2-d)\sigma^2/2\), or \(\beta>1,d\ge3\). Set
\[
\gamma=\rho{\bf1}_{\{\beta=1\}},\quad
a=d\sigma^2+2\gamma,\quad
\delta=a/\sigma^2>2 .
\]

**Theorem.** There exists a unique-in-law continuous diffusion \(Z(u)\in\mathbb R^d\), \(u\ge0\), starting at 0, nonzero for \(u>0\), whose law away from zero has generator
\[
{\cal A}f(z)=\tfrac{\sigma^2}{2}\Delta f(z)+
\gamma\frac{z}{|z|^2}\cdot\nabla f(z).
\tag{1}
\]
Uniqueness here is among continuous processes from zero satisfying the martingale problem on every positive-time interval and nonzero there. In particular \(|Z(u)|/\sigma\) is a Bessel process of dimension \(\delta\), its one-time direction is uniform on the sphere independent of its radius, and its transitions away from 0 are the standard radial diffusion with independent spherical Brownian motion run at inverse-square radial clock.

Define continuous processes (at zero by continuity)
\[
{\cal Y}(t)=\frac{Z(t^3/3)}t,\qquad
{\cal G}(t)=\int_0^t\frac{{\cal Y}(s)}s\,ds,\qquad
{\cal X}(t)={\cal Y}(t)+{\cal G}(t).
\tag{2}
\]
Then for every finite \(T>0\), jointly in the Skorokhod topology on \([0,T]\) with continuous limits (and equivalently for polygonal interpolations in uniform topology),
\[
\left(\frac{Y_{\lfloor Nt\rfloor\vee1}}{\sqrt N},
\frac{G_{\lfloor Nt\rfloor\vee1}}{\sqrt N},
\frac{X_{\lfloor Nt\rfloor\vee1}}{\sqrt N}\right)_{0\le t\le T}
\ \Rightarrow\ ({\cal Y},{\cal G},{\cal X}).
\tag{3}
\]
In particular, at \(t>0\),
\[
|{\cal Y}(t)|^2\ \stackrel d=\ \frac{2\sigma^2t}{3}\operatorname{Gamma}(\delta/2,1),\qquad
\mathbb E|{\cal Y}(t)|^2=\frac{at}{3},
\tag{4}
\]
with uniform independent angle. If \(\gamma=0\), including all transient \(\beta>1\), the actual-position limit \({\cal X}\) is simply Brownian motion with covariance \(\sigma^2 t I\). For nonzero \(\gamma\), the expression (2) identifies the nontrivial joint diffusion-functional law; no claim of an elementary density or a global strong solution of the singular equation at zero.

The proof uses only uniform conditional moment assumptions and the source displacement transience, not time-homogeneous Markov increments.

## 2. Exact transformed walk and moment bounds
The barycentric update is
\[
Y_{k+1}=\frac{k}{k+1}(Y_k+\Delta_k),\qquad
G_{k+1}-G_k=Y_{k+1}/k.
\tag{5}
\]
Hence
\[
a_k=2Y_k\cdot b_k+\operatorname{tr} C_k
\]
is uniformly bounded in absolute value, because \(\beta\ge1\) and jumps are bounded. The source Theorem 2.1 yields \(r_k\to\infty\) almost surely, so \(a_k\to a\) and \(C_k\to\sigma^2 I\) almost surely. No rate for this convergence is needed.

As in the angular companion, (5) gives \(\mathbb E_k r_{k+1}^2\le r_k^2+C\), and expansion of \(|Y_k+\Delta_k|^4\) yields \(\mathbb E_k r_{k+1}^4\le r_k^4+C(r_k^2+1)\). In particular
\[
\mathbb E r_k^2\le C k,\qquad
\mathbb E r_k^4\le C k^2.
\tag{6}
\]
We also use a maximal bound: for any integer \(m\) the nonnegative process \(r_k^2+C(m-k)\), \(1\le k\le m\), is a supermartingale, starting at \(C(m-1)\) since \(Y_1=0\). The nonnegative supermartingale maximal inequality yields
\[
\mathbb P\{\max_{1\le k\le m}r_k^2\ge h\}\le Cm/h.
\tag{7}
\]
In particular the rescaled displacement is bounded in probability uniformly on finite time intervals; its initial interval \([0,\varepsilon]\) has maximum \(O_{\mathbb P}(\sqrt\varepsilon)\) after diffusive normalization, in the precise sense that the probability of exceeding any fixed positive threshold there tends to zero uniformly as \(\varepsilon\downarrow0\), \(N\to\infty\).

For \(k\ge1\) and a scaling integer \(N\), put
\[
V_{N,k}=\frac{kY_k}{N^{3/2}},\qquad h_{N,k}=\frac{k}{N^{3/2}},\qquad
Q_{N,k}=|V_{N,k}|^2 .
\]
Crucially, these transformed coordinates satisfy the exact additive update
\[
V_{N,k+1}-V_{N,k}=h_{N,k}\Delta_k .
\tag{8}
\]
Use step processes \(V_N(t)=V_{N,\lfloor Nt\rfloor\vee1}\), \(Q_N(t)=|V_N(t)|^2\), for \(0\le t\le T\). Then \(V_N(0)=Q_N(0)=0\). The maximal bound (7) implies
\[
\lim_{R\to\infty}\limsup_N
\mathbb P\{\sup_{t\le T} Q_N(t)>R\}=0,
\tag{9}
\]
since \(\sup_{k\le NT}Q_{N,k}\le (T+1)^2\max_{k\le NT}r_k^2/N\). Likewise for small \(t\le\varepsilon\), \(V_N\) is uniformly small in probability by multiplying the corresponding bound for \(Y/\sqrt N\) by \(\varepsilon+1/N\).

## 3. Radial square limit without a small-displacement condition
By (8),
\[
D_{N,k}=Q_{N,k+1}-Q_{N,k}
=2h_{N,k}V_{N,k}\cdot\Delta_k+h_{N,k}^2|\Delta_k|^2.
\]
Because \(V_{N,k}=h_{N,k}Y_k\), its exact conditional mean is \(h_{N,k}^2 a_k\). Its conditional second moment is
\[
\mathbb E_kD_{N,k}^2=
4h_{N,k}^2 V_{N,k}^T C_k V_{N,k}
+O(h_{N,k}^3\sqrt{Q_{N,k}}+h_{N,k}^4).
\tag{10}
\]
The same expansion applies to the centered conditional variance, since \(|a_k|\le C\). All constants here deterministic. On a fixed finite time horizon, \(h_{N,k}\le (T+1)/\sqrt N\). On the stopped region \(Q_{N,k}\le R\) the jumps of \(Q_N\) are bounded by \(C_{R,T}/\sqrt N\), conditional drift by \(C_T/N\), and conditional variance by \(C_{R,T}/N\). These remain valid on the crossing step, and the stopped process is then frozen. For stopping times bounded by \(T\), over mesh-time increments of length \(\theta\) the conditional drift variation is bounded by \(C_T(\theta+2/N)\); the martingale increment has conditional second moment bounded by \(C_{R,T}(\theta+2/N)\) by optional sampling and orthogonality. Thus the stopped processes satisfy Aldous tightness criterion and have vanishing jumps. With (9) this proves C-tightness of \(Q_N\): tightness in the step-function Skorokhod space with continuous subsequential limits.

We identify every subsequential limit by the martingale problem. For smooth compactly supported test \(f\) on the real line, Taylor expansion gives
\[
\mathbb E_k[f(Q_{N,k+1})-f(Q_{N,k})]
=h_{N,k}^2\{a_k f'(Q_{N,k})+2f''(Q_{N,k})V_{N,k}^T C_k V_{N,k}\}
+\text{error}.
\tag{11}
\]
The sum of absolute errors over \(k\le NT\) is \(O_f(N^{-1/2})\): when \(Q_{N,k}\) lies in a fixed bounded neighborhood of the support, its jump is \(O(N^{-1/2})\), so Taylor's cubic remainder and the last terms of (10) are summable at this order. For \(Q_{N,k}\) outside a sufficiently large fixed neighborhood the increment of \(f\) and all its derivatives are zero for large \(N\), since \(|V_{N,k+1}-V_{N,k}|\le C_T/\sqrt N\) cannot bring \(|V|\) from there to the support's radial range. This justifies the error bound without a global supremum condition on \(Q_N\).

The difference between the right side in braces and
\(a f'(Q_{N,k})+2\sigma^2 Q_{N,k} f''(Q_{N,k})\) is in absolute value at most \(C_f(|a_k-a|+\|C_k-\sigma^2I\|)\). The errors are uniformly bounded, and converge almost surely to zero in \(k\) by source transience; therefore their sum weighted by \(h_{N,k}^2=k^2/N^3\) tends to zero almost surely uniformly in terminal time \(t\le T\). This follows by splitting into finitely many initial indices (each weight tends to zero) and a tail on which the errors are arbitrarily small; the total weights are bounded. The exact time-dependent compensator of \(f(Q_N)\) in (11) thus differs by \(o_{\mathbb P}(1)\) uniformly from
\[
\int_0^t s^2\{a f'(Q_N(s))+2\sigma^2 Q_N(s)f''(Q_N(s))\}\,ds,
\tag{12}
\]
using boundedness of the integrand and the mesh error, since \(k^2/N^3=(k/N)^2/N\). Endpoint alignment begins at \(k=1\), with negligible first interval. The compensators are bounded uniformly in \(N\): all displayed derivative-bearing terms and sum errors are uniformly bounded; the martingale obtained by subtracting the exact compensator is therefore uniformly bounded on \([0,T]\). Passing the martingale identities with bounded continuous cylinder functions along any continuous-limit subsequence is legitimate by bounded convergence in distribution and the compensator error estimate. Thus the continuous nonnegative limit \(Q(t)\), \(Q(0)=0\), has martingale generator
\[
s^2\big(a\partial_q+2\sigma^2q\,\partial_q^2\big).
\tag{13}
\]

The deterministic time change \(u=t^3/3\) reduces (13) to the classical squared-Bessel martingale problem \(dR_u=a\,du+2\sigma\sqrt{R_u}\,dW_u\) with \(R_0=0\). This has unique nonnegative law (squared Bessel of dimension \(\delta=a/\sigma^2\), multiplied by \(\sigma^2\)); its transition Laplace transform from \(r\ge0\) over time \(u\) is
\[
(1+2\sigma^2\lambda u)^{-\delta/2}
\exp[-\lambda r/(1+2\sigma^2\lambda u)],
\qquad\lambda\ge0.
\tag{14}
\]
For completeness, this transform follows by the exponential-affine bounded backward solution to the generator in (13) after time change; localized martingale problem and boundedness yield the conditional transform. It determines the transitions and all finite-dimensional distributions. The usual squared-Bessel construction supplies existence. The law at positive time from 0 is gamma with shape \(\delta/2\) and scale \(2\sigma^2u\), hence strictly positive. From any positive start, a squared-Bessel process with \(\delta>2\) cannot hit zero: the generator annihilates \(q^{1-\delta/2}\), and optional stopping between two finite positive barriers followed by the lower barrier tending to zero gives zero probability of hitting zero before an upper barrier. Countably many upper barriers, then countably many positive rational starting times, establish that the process from zero is strictly positive for all \(u>0\). The upper barrier localization is valid by continuity and the standard nonexplosive construction (or the bounded constant mean drift for its stopped nonnegative coordinate). These standard Bessel facts also imply a.s. positive minimum on each compact positive-time interval.

Consequently all radial subsequences have the same law and
\[
Q_N(t)\Rightarrow Q(t)=R(t^3/3)
\tag{15}
\]
as processes, with \(R\) the stated squared-Bessel law. In particular, no separate claim about a singular vector scaling limit at the origin has been used to obtain radial positivity.

## 4. Vector tightness and positive-time generator
For every fixed \(0<\varepsilon<T\), (15) and the almost-sure strict positivity of \(Q\) there imply
\[
\lim_{r\downarrow0,R\uparrow\infty}\limsup_N
\mathbb P\{\inf_{\varepsilon\le t\le T}|V_N(t)|\le r
\ \text{or }\sup_{\varepsilon\le t\le T}|V_N(t)|\ge R\}=0.
\tag{16}
\]
To see this, use continuity of min/max as functionals at continuous limits; for a fixed sufficiently small/larger threshold use closed-set bounds, then send thresholds to their endpoints.

On \(r\le|V_{N,k}|\le R\), (8) and original conditional asymptotic estimates yield the uniform expansions
\[
\mathbb E_k[V_{N,k+1}-V_{N,k}]
=h_{N,k}^2\gamma V_{N,k}/|V_{N,k}|^2+o(h_{N,k}^2),
\quad
\mathbb E_k[(\Delta V)(\Delta V)^T]
=h_{N,k}^2(\sigma^2 I+o(1)).
\tag{17}
\]
Here \(Y_k=V_{N,k}/h_{N,k}\) and thus \(r_k\ge r\sqrt N/(T+1)\). For \(\beta=1\), the first equation follows by multiplying the exact asymptotic radial drift by \(h_{N,k}\), and its uniform logarithmic error tends to zero. For \(\beta>1\), the mean is \(O(h_{N,k}^{\beta+1})=o(h_{N,k}^2)\) uniformly for \(k\le NT\). The covariance estimate uses the raw second moments in the source; the mean-square subtraction, if needed, is lower order. This derivation does not rely on any limit of the conditional distribution beyond its moments.

On \([\varepsilon,T]\), stop the vector process upon leaving the annulus (immediately if the starting point is already outside). Before the stopping step (17) bounds its drift increments by \(C_{r,R,T}/N\), conditional centered second moments by \(C_T/N\); jumps are bounded by \(C_T/\sqrt N\) everywhere by (8). The same optional-sampling tightness argument as for the radial square gives C-tightness of this stopped vector process, with tight starting values (from (9)). The omission probability tends to zero as in (16), so \(V_N\) is C-tight on \([\varepsilon,T]\). The uniform small-time bound following (9) extends C-tightness over \([0,T]\): for any fixed tolerance, choose \(\varepsilon\) to make the maximum on \([0,2\varepsilon]\) small with high probability, then apply positive-time tightness on \([\varepsilon,T]\). This directly covers any short time increments crossing the join. Every vector subsequential limit \(V\) is continuous, starts at zero, and by (15) its radial square has the law of \(R(t^3/3)\), so \(V(t)\ne0\) at every \(t>0\).

For \(f\in C_c^\infty(\mathbb R^d\setminus\{0\})\), the exact conditional Taylor expansion using (8),(17) yields
\[
\mathbb E_k[f(V_{N,k+1})-f(V_{N,k})]
=h_{N,k}^2 {\cal A} f(V_{N,k})+o(h_{N,k}^2)+O(h_{N,k}^3).
\tag{18}
\]
The \(o(1)\) coefficient after division by \(h_{N,k}^2\) is uniform for \(k\le NT\) and all relevant states: when the increment of \(f\) can be nonzero, the starting state lies in a fixed enlarged support annulus for sufficiently large \(N\) by the bound on \(\Delta V\). Outside it the increment and derivatives vanish. The cubic errors and uniform small errors sum to zero, and compensators are bounded. By the same cylinder-test martingale passage as for (12), \(V\) has generator \(t^2{\cal A}\) away from zero. Positivity of its radial path on any positive-time compact interval allows localization with arbitrary compact annuli, so it solves the usual local generator martingale problem there. Set \(Z(u)=V((3u)^{1/3})\); this continuous process starts at 0, is nonzero for \(u>0\), and solves (1) on positive-time intervals. It remains to show that its entrance law is uniquely determined, rather than assume singular-vector SDE uniqueness.

## 5. Uniqueness of the nonzero entrance from zero
From any nonzero initial point, the vector generator (1) has smooth locally Lipschitz coefficients away from zero, so the corresponding stochastic differential equation has unique law up to boundary exit. Its radial square follows the squared-Bessel law above with nonzero initial radius; for \(\delta>2\) it never hits zero, and it is nonexplosive. Hence it defines a unique global transition law \(P_t(z,\cdot)\) for \(z\ne0\) (with nonexplosion following from radial square nonexplosion). A solution started at positive time has these conditional transition kernels, even if originally non-Markov: conditional on its history at that time the localized martingale problem is the same well-posed problem with its current point as initial state. One can equally use standard deterministic-time Markovian uniqueness of the localized martingale problem and send the boundaries out.

We show that for each \(t>0\), \(P_t(z,\cdot)\) has a unique weak limit as \(z\to0\) from arbitrary directions, also allowing \(t'\to t\). Let \(r=|z|>0\). Let \(J_s\) be the radial Bessel process of diffusion coefficient \(\sigma\), dimension \(\delta\), starting from \(r\). Independently let \(\Theta_v\) be Brownian motion on the connected sphere \(\mathbb S^{d-1}\), with generator \(\tfrac12\Delta_{\mathbb S^{d-1}}\), starting from \(z/r\). Define
\[
U_s=J_s\Theta_{H_s},\qquad H_s=\sigma^2\int_0^s J_w^{-2}\,dw .
\tag{19}
\]
The inverse-square clock is finite for each finite time from \(r>0\), because the radial path is continuous and never zero. In polar coordinates, the generator of the independent radial/spherical time-change construction is
\[
\tfrac{\sigma^2}{2}\partial_{rr}
+\tfrac{\sigma^2(\delta-1)}{2r}\partial_r
+\tfrac{\sigma^2}{2r^2}\Delta_{\mathbb S^{d-1}},
\]
which equals (1) since \(\sigma^2(\delta-d)/2=\gamma\). This follows by Itô's formula and independent radial/angular driving martingales; their cross bracket is zero. By nonzero-start uniqueness, (19) gives the transition law \(P_s(z,\cdot)\). This is the classical Bessel skew product in this radial drift case.

For \(t'\to t>0\) as \(r\downarrow0\), (14) implies \(J_{t'}^2\) converges to the gamma law from 0, with strictly positive limit. Thus \(\log(J_{t'}/r)\to+\infty\) in probability. The radial Itô identity is
\[
\log(J_s/r)=M_s+(\delta-2)H_s/2,\qquad
\langle M\rangle_s=H_s .
\tag{20}
\]
For each fixed \(K<\infty\), the martingale stopped when \(H\) reaches \(K\) has second moment at most \(K\). On \(\{H_{t'}\le K\}\), the random quantity on the right of (20) is bounded in probability uniformly in \(r,t'\) by that stopped martingale plus \((\delta-2)K/2\). Combining this with the diverging log-ratio yields \(\mathbb P(H_{t'}\le K)\to0\). Explicitly, for any \(A>(\delta-2)K/2\), this probability is at most
\(\mathbb P(\log(J_{t'}/r)\le A)+K/(A-(\delta-2)K/2)^2\); first let \(r\downarrow0\), then \(A\to\infty\). Thus \(H_{t'}\to\infty\) in probability. This argument proves the needed angular mixing clock rather than postulating instantaneous independence.

Brownian motion on the connected compact sphere has transition distribution tending uniformly over starting angles in total variation to the normalized surface measure as its time goes to infinity (e.g. the compact sphere heat kernel spectral expansion, or positive continuous transition density at a fixed time and Doeblin contraction). Since the sphere Brownian motion in (19) is independent of the radial path, conditional on that path its angle at \(t'\) has precisely the sphere transition at time \(H_{t'}\) from the starting angle. The distance of this conditional law to uniform tends to zero in probability, uniformly in the starting angle, and hence in expectation as it is bounded. Consequently the pair \((J_{t'},\Theta_{H_{t'}})\) converges to the product of the radius law from 0 at \(t\) and the uniform sphere law. Applying the continuous polar map shows \(P_{t'}(z,\cdot)\) has a unique limit \(\nu_t\) as \(z\to0,t'\to t\), independent of approach angle. No entrance assumption is hidden in this limit from strictly positive radii.

For every subsequential process \(Z\) obtained in §4, continuity gives \(|Z(s)|\to0\) almost surely as \(s\downarrow0\). For \(t>s>0\), the conditional law at time \(t\) is \(P_{t-s}(Z(s),\cdot)\), with nonzero \(Z(s)\). For bounded continuous \(f\), the convergence just proved shows \(P_{t-s}f(Z(s))\to\int f\,d\nu_t\) almost surely; dominated convergence gives \(Z(t)\sim\nu_t\) for all \(t>0\). Its joint laws at all positive times are determined by these marginals and the unique positive-time kernels. Together with continuity and \(Z(0)=0\), these determine its process law uniquely. Existence of such an entrance follows already from tightness and subsequential martingale limits, so no independent construction at a singular origin is required. This proves the entrance statement and convergence of \(V_N\) to \(V(t)=Z(t^3/3)\).

## 6. Recovering barycentric displacement and actual position
On every positive-time compact interval the relation
\[
\frac{Y_{\lfloor Nt\rfloor}}{\sqrt N}
=\frac{V_N(t)}{\lfloor Nt\rfloor/N}
\]
gives convergence to \(V(t)/t={\cal Y}(t)\). The bound (7) ensures the omitted initial interval has maximum negligible in probability, as described after (7). For the limit itself, the gamma radial law is not alone needed for continuity at zero: using convergence on positive-time intervals and (7), for every \(h>0\),
\[
\mathbb P\{\sup_{0<t\le\varepsilon}|V(t)/t|>h\}\le C\varepsilon/h^2
\tag{21}
\]
by first applying the continuous-limit open-set lower bound on a truncated interval \([\epsilon',\varepsilon]\), then taking \(\epsilon'\downarrow0\). The discrete right bound follows from (7), with the negligible floor endpoint. The limiting probability bound and monotonicity in \(\varepsilon\) imply that \(V(t)/t\to0\) almost surely as \(t\downarrow0\): for each positive rational \(h\), the event of a maximum exceeding \(h\) on all shrinking intervals has probability zero. Thus \({\cal Y}\) is continuous after defining its value zero, and the converging-together argument gives full displacement convergence jointly with \(V_N\). Formula (4) follows from (14) at \(u=t^3/3\) upon dividing by \(t^2\).

For the scaled barycentre, (5) gives
\[
\frac{G_{\lfloor Nt\rfloor\vee1}}{\sqrt N}
=\frac{X_1}{\sqrt N}+
\sum_{k=1}^{\lfloor Nt\rfloor-1}\frac{Y_{k+1}}{k\sqrt N},
\tag{22}
\]
where the sum is zero if its upper index is less than 1. On a fixed interval separated from zero, the sum converges jointly with \({\cal Y}\) to the corresponding Riemann integral of \({\cal Y}(s)/s\); its index shift and floor errors vanish by continuous-limit tightness. The expectation of the supremum of the absolute initial contribution over \(k\le N\varepsilon\) is at most
\[
\frac{|X_1|}{\sqrt N}+\sum_{k\le N\varepsilon}\frac{\sqrt{\mathbb E r_{k+1}^2}}{k\sqrt N}
\le C\sqrt\varepsilon+O(N^{-1/2})
\tag{23}
\]
by (6). In the limit, (4) implies \(\mathbb E\int_0^\varepsilon |{\cal Y}(s)|/s\,ds\le C\sqrt\varepsilon\), so the integral exists absolutely almost surely and its initial portion tends to zero almost surely and in mean. Cut off both discrete and continuous integrals at \(\varepsilon\), then use (23) and send \(\varepsilon\downarrow0\). This gives joint process convergence of the barycentre to \({\cal G}\); \({\cal X}\) follows by addition. All limits continuous; jump sizes of the original normalized \(X\) are bounded by \(B/\sqrt N\), those of \(G,Y\) vanish uniformly in probability by (5),(7), ensuring the equivalent polygonal versions.

If \(\gamma=0\), (1) is the ordinary Brownian generator and the unique entrance is \(Z(u)=\sigma B_u\). The process \(V(t)=\sigma B_{t^3/3}\) then has the representation \(\sigma\int_0^t s\,dW_s\) with a standard vector Brownian \(W\). On \([\varepsilon,t]\), integration by parts yields
\[
\frac{V(t)}t+\int_\varepsilon^t\frac{V(s)}{s^2}\,ds
=\frac{V(\varepsilon)}{\varepsilon}+\int_\varepsilon^t\frac1s\,dV(s).
\]
The first term tends to zero almost surely by (21); the integral on the right is \(\sigma(W_t-W_\varepsilon)\) under the stochastic integral representation. Thus (2) gives \({\cal X}(t)=\sigma W_t\) in this case. This also holds at \(\beta=1,\rho=0\) whenever the source transient regime includes it.

## 7. Prior/limitations
The original source's exact A1/A2 conditional raw second moments and asymptotic drift, its Theorem 2.1 displacement transience, and §2.4 question were directly checked. The December23 repository CMVW compact-shift counterexample concerns the reverse transience equivalence in a strongly attractive \(\beta=0\) model; it is distinct. Ordinary contemporary author/title arXiv searches on the barycentric functional limit returned the original paper, related excluded-volume barycentric models and centre-of-mass limits for ordinary random walks, and the work of Georgiou, Menshikov, Mijatović and Wade on invariance principles for different spatially nonhomogeneous zero-drift walks and generalized skew-product behavior. These latter diffusion tools and classical Lamperti/Bessel invariance ideas should be credited as related methodology; the present proof transforms the source's barycentric recursion and does not claim first angular skew-product or general singular diffusion theory. Exact repository ID gate in the angular companion found no matching functional limit; the two cold mathematical audits are recorded and direct specialty archive screening remains incomplete.

The full functional limit is scoped to the original transient displacement regimes and \(d\ge2\); no recurrent Y case, global vector entrance classification in recurrent Bessel dimensions, universal actual transience, or strengthening to almost-sure scaled convergence is asserted. The Young measure or actual physical polymer experiments are not claimed. The almost-sure angular companion is logically distinct from convergence in law here.
