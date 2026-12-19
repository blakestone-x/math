# Exact kill-location tail and Green equivalent for the separable derangement walk

**Theorem.** For the separable-derangement random-walk model and every fixed start $s$, the probability of eventual killing at a site beyond radius $r$ is asymptotic to $V(s)/\log^2 r$. The expected number of alive visits to site $y$ is asymptotic to $c_G V(s)/(\sqrt{|y|}\log^2 |y|)$ at either end of the line. Both have effective relative error $O_s((1+\log\log r)/\log r)$. Here $V$ is the established normalized harmonic function. The kill-location event differs from first alive exit. Two finite certificates for the separable-derangement prefactor result; no numerical evaluation or practical runtime is claimed. The prior 3679 computes an effective giant exterior Dirichlet radius using harmonic profile barriers. The reduction below instead certifies the error of an arbitrary finite-core fit to one universal payoff and does not require an exterior value of the true harmonic function, a numerical occupation calibration at a large radius, the unknown second-order shift B, or occupation slope estimates. The existing effective occupation and Green estimates are still needed.

## Exact kernels and baseline adjoint comparison

Write Q f(x)=E f(x+J) for the symmetric convolution, p=ψ′(h), K=diag(p) Q, A=Q diag(p)=Kᵀ. The occupation profile h=h_- solves h=b₀+Qψ(h), b₀=p₀(δ₀+ν). The identity p=ψ′(h) follows by differentiating the offspring sum; compare p(h) in 3672. If D(z)=z−ψ(z)=κ z²/(1+a z), then ψ(z)−zψ′(z)=κ z²/(1+a z)². Consequently
\[
(I-A)h=b_0+\kappa Q\bigl[h^2/(1+a h)^2\bigr]\ge b_0.
\]
Iterating this nonnegative supersolution gives baseline adjoint bound \(g(y)=\sum_{n\ge0} K^n(0,y)=\sum_{n\ge0} A^n(y,0)\le h(y)/b_0(0)\). Both \(h\) and \(g\) tend to zero; \(g=\delta_0+Ag\) by nonnegative summation.

Use \(L(x)=\log(2+|x|)\). In the notation of 3657/3663/3679, \(h(r)\sim b/(\kappa\sqrt r L(r))\) and \(\nu(j)=A_0 |j|^{-3/2}+O(|j|^{-2})\) off zero, \(b=2\pi A_0=1/(2c_G)\). The occupation profile asymptotic has a computable relative error envelope from 3679. From the convolution estimate of 3751, or by splitting jumps at \(r/2\) and at distances \(\varepsilon r\) from the landing origin, \(Q[h^2/(1+a h)^2](r)\sim h(r)^2\), effectively. To check the effective version: on \(|J|\le\varepsilon r\), the ratio to \(h(r)^2\) lies between \((1+\varepsilon)^{-1}(1+o(1))\) and \((1-\varepsilon)^{-1}(1+o(1))\) using 3679, uniformly for each fixed \(\varepsilon\). On \(|J|>\varepsilon r, |r+J|\ge r/2\), the ratio is uniformly bounded by the rough envelopes and the jump mass is \(O((\varepsilon r)^{-1/2})\). On \(|J|>\varepsilon r, |r+J|<r/2\), the jump atom is \(O(r^{-3/2})\) and \(\sum h^2<\infty\) with an explicit bound from \(h(y)\ll(1+|y|)^{-1/2}L(y)^{-1}\). Thus \((I-A)h(r)\sim b\,h(r)/(\sqrt r L(r))\); the source outside zero costs only \(O(r^{-3/2})\).

## Folded weighted logarithmic drift

Put \(Y=r+J\), \(\Delta=L(Y)-L(r)\), \(w(y)=p(y)h(y)\). For every fixed integer \(m\ge1\),
\[
 \mathbb E[w(Y)|\Delta|^m]\le C_m h(r)/\sqrt r,\qquad
 \frac{\sqrt r}{h(r)}\mathbb E[w(Y)\Delta]\longrightarrow -b.
\]
All associated constants and the convergence cutoff for any prescribed fixed positive tolerance are computable from 3679.

Details of cutoff control: on \(|J|\le\varepsilon r\), \(w(Y)/h(r)\) is uniformly bounded for \(\varepsilon\le1/4\) and \(|\Delta|\le 2|J|/r\); the sum after scaling by \(\sqrt r\) is \(O_m(\varepsilon^{m-1/2})\), with the atom zero contributing nothing. On \(|Y|\le\sqrt r\), use \(\nu(Y-r)\ll r^{-3/2}\), \(|\Delta|\ll L(r)\), and \(\sum_{|y|\le\sqrt r}h(y)\ll r^{1/4}\). This gives \(O_m(r^{-1/4}L(r)^{m+1})\) on the scaled sum. On \(\sqrt r<|Y|\le\varepsilon r\) use \(w(Y)/h(r)\ll\sqrt{r/|Y|}\) and \(|\Delta|\le \log(r/|Y|)\); elementary sum-integral comparison bounds the scaled contribution by \(O_m(\sqrt\varepsilon(1+|\log\varepsilon|^m))\) (the integrand is decreasing in \(|Y|\)). On \(|Y|>Mr\), \(M\ge2\), use \(w(Y)/h(r)\ll\sqrt{r/|Y|}\), \(|\Delta|\le\log(|Y|/r)\), \(\nu(Y-r)\ll |Y|^{-3/2}\). Sum in dyadic shells to get \(O_m(M^{-1}(1+\log^m M))\). On the remaining compact region of the scaled landing variable \(z=Y/r\), cut away neighborhoods of 0 and 1. The occupation equivalent from 3679, the atom asymptotic, and \(p(y)\to1\) hold uniformly and effectively; the limit is a Riemann sum with ordinary bounded derivative away from these two points. Exhausting these cutoffs gives the uniform moment bound and the signed limit with coefficient
\[
A_0\int_{\mathbb R}\log|z|\,|z|^{-1/2}|z-1|^{-3/2}\,dz
=-A_0\int_{\mathbb R}\log|z|\,|z-1|^{-3/2}\,dz=-b.
\]
The first equality is \(z\mapsto1/z\) on the real line minus zero. Both integrals are absolutely integrable: at one use the first-order logarithm bound, at zero integrability of \(|z|^{-1/2}\log |z|\), and at infinity power decay. The second integral is the paired log integral \(2\pi\) of 3657/3679, after translating \(z-1\). No occupation derivative estimates are needed.

## A logarithmic gain in the killed Green function

Fix rational \(0<\alpha<1\) and set \(H=h L^{-\alpha}\). For \(f(t)=t^{-\alpha}\) and \(l=L(r)\), Taylor on \(|\Delta|\le l/2\) gives remainder \(O_\alpha(l^{-\alpha-2}\Delta^2)\). Use the fourth absolute weighted moment to restore the discarded contributions to the expectation of \(f(l+\Delta)-f(l)-f'(l)\Delta\): \(f\) is bounded on \([\log2,\infty)\), so the bound is \(O_\alpha(h(r)r^{-1/2}(l^{-4}+l^{-\alpha-4}))\). Thus
\[
\begin{split}
 (I-A)H(r)
 &=f(l)(I-A)h(r)-\mathbb E[w(Y)(f(l+\Delta)-f(l))]\\
 &=(1-\alpha+o(1))\,b h(r)/(\sqrt r\,L(r)^{1+\alpha}).
\end{split}
\]
The error is effective for fixed \(\alpha\). Choose an integer \(R_\alpha\) by the previous explicit cutoff estimates so that \(H\ge AH\) throughout \(|y|>R_\alpha\). On the core \(|y|\le R_\alpha\), \(g(y)\le D H(y)\) for \(D=L(R_\alpha)^\alpha/b_0(0)\) by the baseline bound. The same holds everywhere: otherwise the positive maximum of \(g-DH\) is attained outside the core because both terms vanish at infinity; there \(g-DH\le A(g-DH)\), impossible since every row sum of \(A\) is strictly less than one. Hence
\[
 0\le g(y)\le\frac{h(y)}{b_0(0)}
   \min\{1,[L(R_\alpha)/L(y)]^\alpha\}.
\]

## Exterior-free residual summation and finite certificate

The normalized harmonic function \(V\) of 3663 satisfies \(V/L^2\to1\). Let \(U\) be any explicitly specified trial with \(U=L^2\) outside an arbitrary fixed core (e.g. a numerical fit inside and the exact universal payoff outside), and \(r_U=(I-K)U\). On the exterior the generator/killing envelopes of 3679 give
\[
 |r_U(y)|\le C_U (1+|y|)^{-1/2}(1+\log L(y)).
\]
For bare \(L^2\) this follows by subtracting \(P\) times the leading drift \(2b L/\sqrt{|y|}\) from the corresponding killing term \((1-P)L^2\); the difference costs \(O(|y|^{-1/2}(1+\log L))\). Anticipated finite-core changes cost at most an explicit \(O_U(|y|^{-3/2})\) outside twice the core radius by the atom envelope. With the improved Green bound, the absolute residual tail is bounded by a computable multiple (including the factor \(D\)) of
\[
 \int_{\log(2+R)}^\infty (1+\log t)t^{-1-\alpha}\,dt
 =(\log(2+R))^{-\alpha}
 \left[\frac{1+\log\log(2+R)}{\alpha}+\frac1{\alpha^2}\right].
\]
For the lattice sum take integral comparison with \(r+2\), allowing a fixed multiplicative slack or \(R-1\) as start; the integrand in \(r\) is positive decreasing for sufficiently large explicitly chosen \(R\). This proves absolute summability of \(g\,r_U\).

The exact certificate is
\[
 V(0)=U(0)-\sum_{y\in\mathbb Z}g(y)r_U(y).
\]
Indeed telescope \(U-K^nU=\sum_{j<n}K^j r_U\); these sums converge absolutely at zero by the previous bound. Also \(K^n(U-V)(0)\to0\): for \(|y|\) sufficiently large \(|U(y)-V(y)|\le\varepsilon V(y)\), and the corresponding term is at most \(\varepsilon V(0)\) by harmonicity. On a fixed finite core use \(K^n(0,y)\le\nu^{*n}(y)\to0\) (dominated Fourier inversion). Let \(\varepsilon\downarrow0\). All first-step and iterated expectations are finite because \(L^2\ll1+V\) and \(K^n V=V\).

To evaluate the finite residual sum, choose \(M>2R\). Truncate the killed walk at its first alive exit from \(|x|<M\). Then \(g_M(0,\cdot)\) comes from a finite substochastic Neumann series / Dirichlet inverse. For \(|y|\le R\),
\[
0\le g(y)-g_M(0,y)\le g_+/\sqrt{1+M-R}.
\]
Condition at the exit and bound the remaining future occupation by the unrestricted Green envelope \(G(z-y)\le g_+/\sqrt{1+|z-y|}\); the exit probability is at most one. Multiply by \(\sum_{|y|\le R}|r_U(y)|\) to bound truncation bias, or use the actual finite computed exit distribution to improve it. The finite \(p(y)\), atom values, and jump sums against \(U\) admit directed enclosures as in 3672/3679 (for the \(U\) tail use \(j^{-3/2}\log^2 j\)); finite inverse certificates can use the positive minimum killing in the ball. Combine the interval for \(V(0)\) with the already effective \(P(0)\) to get \(C_{\rm sep}=V(0)(1+1/P(0))/2\).

This provides a first finite certificate whose trial requires only the leading universal profile and whose asymptotic residual tail is integrable even without removing its leading logarithmic error. It neither estimates unknown \(B\) nor assumes any harmonic boundary data. The generic tail rate remains logarithmic, and large instantiated core thresholds in the existing 3679 majorants are still a practical obstacle. No numerical interval is claimed. Scope is the benign separable-permutation enumeration problem only.


## Sharp two-sided logarithmic order of the adjoint Green function

The gain can be taken to be one full logarithm, both upper and lower, by extracting a rate in the preceding two asymptotics. For all large \(r\), with \(l=L(r)\),
\[
\frac{(I-A)h(r)}{b h(r)/(\sqrt r\,l)}
   =1+O\!\left(\frac{\log l}{l}\right),\qquad
\frac{\sqrt r}{h(r)}\mathbb E[w(Y)\Delta]
   =-b+O\!\left(\frac{\log l}{l}\right),
\]
with computable constants.

For the first estimate use the same three-range proof but take \(\varepsilon=r^{-1/8}\). On \(|J|\le\varepsilon r\), the occupation envelope of 3679 bounds the normalized convolution integrand by \(1+O(\varepsilon+(\log l)/l)\), uniformly in the range. Outside this jump cutoff the lost mass is \(O(r^{-7/16})\) (the sharper exponent is unimportant); where \(|Y|\ge r/2\) the normalized integrand is uniformly bounded and where \(|Y|<r/2\) the previous \(O(r^{-3/2})\sum h^2\) bound suffices. The source term is negligible at this precision. Conversion from \(\kappa h(r)^2\) to \(b h(r)/(\sqrt r l)\) uses 3679.

For the second estimate put \(\delta=r^{-1/100}\), for large \(r\) so \(\delta<1/4\), and compare sum and integral on the retained region \(\delta\le |z|\le\delta^{-1}\), \(|z-1|\ge\delta\), where \(z=Y/r\). The previous cut bounds make the discarded terms power-small times fixed logarithmic factors, both in the sum and integral. On the retained region \(L(Y)/l\) is bounded between \(1/2\) and \(2\), and 3679 yields
\[
 \frac{w(Y)}{h(r)}=|z|^{-1/2}
 \left[1+O\left(\frac{\log l+|\log|z||}{l}\right)\right].
\]
This follows by replacing \(L(Y)\) by \(l+\log|z|+O(r^{-1}\delta^{-1})\) in the ratio and estimating \(1-p(Y)=O(h(Y))\) by a power-small bound. The jump atom differs from \(A_0(r|z-1|)^{-3/2}\) by relative \(O((r\delta)^{-1/2})\), and \(\Delta-\log|z|\) has absolute error \(O(r^{-1}\delta^{-1})\). To use the ratio error without losing a logarithm, sum against \(|z|^{-1/2}|z-1|^{-3/2}(|\log|z||+|\log|z||^2)\); the integrals are finite, and the corresponding discrete sums on the retained region are uniformly bounded. In detail, for the absolute first/second logarithmic powers and the constant-log-free envelope, their pointwise magnitudes are \(O(\delta^{-2}(1+|\log\delta|^2))\) and Lipschitz constants \(O(\delta^{-4}(1+|\log\delta|^2))\) on each retained interval, also for the signed first power. Thus mesh \(1/r\), length at most \(2/\delta\), and finitely many endpoint cells give power-small sum-to-integral errors. The log-free envelope integral has at worst \(O(\delta^{-1/2})\) from near one, still power-small when multiplied by \(O(r^{-1}\delta^{-1})\). This proves the claimed rate.

Choose a sufficiently large positive rational \(T\), let
\[
 f_\pm(t)=t^{-1}\exp(\mp T\log t/t),\qquad H_\pm=h f_\pm(L).
\]
Then \(t f_\pm'(t)/f_\pm(t)=-1\pm T(\log t-1)/t\); \(|f_\pm''|\le C t^{-3}\) for sufficiently large \(t\) with a universal \(C\) once \(T\log t/t\), \(T/t\) are small enough. The functions are globally bounded on \(t\ge\log2\) for fixed \(T\). The previous weighted-moment Taylor argument gives
\[
 (I-A)H_\pm(r)
 =\frac{b h(r) f_\pm(l)}{\sqrt r\,l}
 \left[\pm \frac{T(\log l-1)}{l}
            + O\!\left(\frac{\log l}{l}\right)\right].
\]
The implicit constant can be taken independent of \(T\): the two leading error constants are from the previous estimates and \(|l f'_\pm/f_\pm|\le2\) eventually; Taylor uses the universal derivative bound on \(|\Delta|\le l/2\) and the finite global \(f_\pm\) bound outside costs \(O_T(l^{-4})\) before division by \(f_\pm(l)/l\asymp l^{-2}\), absorbable by increasing the cutoff after \(T\) is fixed. Hence choose \(T\) large enough and then a computable finite core such that \(H_+\) is exterior-superharmonic, \(H_-\) exterior-subharmonic. Scale these profiles by positive constants to sandwich \(g\) on the core. For the lower comparison, \(g(0)\ge1\) and \(g(y)\ge p(0)\nu(y)>0\) at every \(y\ne0\), so its core constant is strictly positive and effectively bounded below (use the binary-record atom lower bound and an effective positive lower bound for \(p(0)\)). The same exterior maximum principle gives
\[
 g(y)\asymp\frac{h(y)}{L(y)}
       \asymp \frac1{\sqrt{1+|y|}\,L(y)^2}.
\]
These are two-sided order bounds, not an exact Green asymptotic. They improve the effective signed-residual tail bound for universal \(L^2\) to \(O((1+\log\log R)/\log R)\). Cutoffs and constants have not been evaluated, and numerical \(C_{\rm sep}\) remains unevaluated.


## Exact Green equivalent and kill-site tail

The two-sided Green order upgrades to an exact equivalent using Green cancellation and a two-function flux. For the alive-start walk \(K\) from zero let \(X_{\rm kill}\) denote the site at which killing occurs (before the jump at that step). Then
\[
 \Pr_0(|X_{\rm kill}|>r)=\frac{V(0)}{L(r)^2}
 \left[1+O\!\left(\frac{1+\log L(r)}{L(r)}\right)\right],
 \qquad
 g(r)=\frac{c_G V(0)}{\sqrt r\,L(r)^2}
 \left[1+O\!\left(\frac{1+\log L(r)}{L(r)}\right)\right].
\]
The relative rate is effective in the sense of the earlier estimates, not numerically instantiated.

Let \(f=p g\), \(W=(1-p)g\), \(B(r)=\sum_{|y|>r}W(y)\). The kernel equation \(g=\delta_0+Ag=\delta_0+Qf\) gives \((I-Q)f=\delta_0-W\). In fact \(\sum W=1\): \(W(y)\) is the probability of being killed at \(y\), by sum over disjoint kill times in the substochastic model. The probability of eventual death is one by the established survival equivalent of 3663. Thus \(B\) is the kill-site tail. We have \(f=G-G*W\): the right hand side solves the same equation and vanishes at infinity because \(W\) is summable and \(G\) bounded and vanishing. Their difference is \(Q\)-harmonic and vanishes, hence zero by the attained-maximum argument (unbounded jump support excludes equality in the averaging step). Also \(p(r)\to1\), \(1-p(r)=2\kappa h(r)+O(h(r)^2)\). The sharp two-sided Green order implies \(W(r)\asymp1/(rL(r)^3)\) and \(B(r)\asymp L(r)^{-2}\), effectively.

For the following cancellation use the known Green shape \(G(r)=c_G/\sqrt r+O(1/r)\):
\[
 f(r)=G(r)B(r)+O\bigl(r^{-1/2}L(r)^{-3}\bigr).
\]
Indeed initially split \(G-G*W\) at \(|y|\le r/2\). There the replacement \(G(r-y)\mapsto G(r)\) has total error at most \(C r^{-3/2}\sum_{|y|\le r/2}|y|W(y)+C/r\), by the elementary leading power derivative and the uniform Green remainder. The sum is \(O(\sqrt r+r/L(r)^3)\) by splitting at \(\sqrt r\) and using total mass one below it. For \(r/2<|y|\le2r\), \(W(y)\ll(rL(r)^3)^{-1}\), and summing \(G(r-y)\) costs \(O(\sqrt r)\); for \(|y|>2r\) sum the pointwise envelope \(C|y|^{-3/2}L(y)^{-3}\). Finally replacing \(B(r/2)\) by \(B(r)\) costs \(O(L(r)^{-3})\) inside the coefficient of \(G(r)\).

Combining with the 3679 occupation remainder and \(2bc_G=1\) yields
\[
 W(r)=\frac{B(r)}{rL(r)}
 \left[1+O\left(\frac{1+\log L(r)}{L(r)}\right)\right].
\]
All terms are even, so \(B(r-1)-B(r)=2W(r)\). Consequently the increments of \(\log[B(r)L(r)^2]\) have absolute value at most a computable multiple of \((1+\log L(r))/(rL(r)^2)\): take the logarithm of \(1+2W(r)/B(r)\), and use \(\log[L(r)/L(r-1)]=1/(rL(r))+O(r^{-2}/L(r))\). This is summable. There is a finite positive limit \(B_*=\lim B(r)L(r)^2\), and the tail of the same increment bound gives a relative error \(O((1+\log L(r))/L(r))\) with effective coefficient and threshold. In particular \(g(r)\sim c_G B_*/(\sqrt r L(r)^2)\).

To identify \(B_*\), multiply \((I-A)g=\delta_0\) by \(V(x)\), subtract \(g(x)(I-K)V(x)=0\), and sum over \(|x|\le R\). The inner-inner cross terms cancel by symmetry of \(\nu\), giving the exact flux
\[
 V(0)=\sum_{\substack{|x|\le R\\|y|>R}}
  \nu(y-x)\,\bigl[f(x)V(y)-V(x)f(y)\bigr].
\]
For each fixed \(R\) all sums converge absolutely by the jump tail and logarithmic growth of \(V\). Under \(x/R\to u\), \(y/R\to v\) at fixed nonzero values away from boundaries and singularities, the scaled summand \(R^2\) converges uniformly on compact sets to \(A_0 c_G B_*(|u|^{-1/2}-|v|^{-1/2})|u-v|^{-3/2}\). Here \(V(y)\sim L(y)^2\), \(p(y)\to1\), and all logarithmic ratios tend to one. For checking exhaustion of the Riemann cuts:
- When \(|y-x|\le\varepsilon R\), \(0<\varepsilon<1/4\), both radii are comparable to \(R\); the expression in square brackets has magnitude \(O(R^{-1/2})\), and there are at most \(2k\) cross pairs with \(|y-x|=k\). Their sum is \(O(R^{-1/2}\sum_{k\le\varepsilon R}k^{-1/2})=O(\sqrt\varepsilon)\).
- When \(|x|\le\sqrt R\), the sum of \(f(x)\) is \(O(R^{1/4})\), while for \(y\) outside the ball \(\sum\nu(y-x)V(y)=O(R^{-1/2}L(R)^2)\). The other product is bounded by \(\sum_{|x|\le\sqrt R}V(x)\ll\sqrt R L(R)^2\) times \(O(R^{-1}L(R)^{-2})\). These contributions vanish. For \(\sqrt R<|x|\le\varepsilon R\) use \(L(x)\gg L(R)\); the two products cost \(O(\sqrt\varepsilon)\) and \(O(\varepsilon)\) respectively.
- For \(|y|>MR\), \(M\ge2\), all \(|y-x|\ge|y|/2\). Use \(\sum_{|x|\le R} f(x)\ll\sqrt R/L(R)^2\), from a split at \(\sqrt R\), and \(\sum_{|x|\le R}V(x)\ll RL(R)^2\). Weighted outer jump tails give \(O(M^{-1/2}(1+\log^2 M))\) for the first product and \(O(M^{-1})\) for the second.
The same homogeneous power estimates control discarded pieces of the continuous integral. In particular the near-boundary singularity is integrable across the corner even without cancellation.

Thus \(V(0)=A_0 c_G B_* I\) where
\[
 I=\int_{|u|\le1,\,|v|>1}
   \frac{|u|^{-1/2}-|v|^{-1/2}}{|u-v|^{3/2}}\,du\,dv
   =2\int_1^\infty (\log t)(1-t^{-1/2})
       \bigl((t-1)^{-3/2}+(t+1)^{-3/2}\bigr)\,dt.
\]
For the latter equality use reflection to take \(0<u<1\), combine \(v\) signs, substitute \(|v|=ut\), and integrate \(du/u\) from \(1/t\) to one; all terms nonnegative. The ordinary drift integral \(\int_{\mathbb R}\log|z|\,|z-1|^{-3/2} dz=2\pi\), after folding at zero, has a split at \(z=1\). Invert \(z=1/t\) in its piece \(0<z<1\), giving exactly half the last display. Therefore \(I=4\pi\), and \(4\pi A_0 c_G=1\) by the known leading constants. Hence \(B_*=V(0)\), proving the two equivalents.

A second effective route to \(C_{\rm sep}\) is now to evaluate \(B(r)=1-\sum_{|y|\le r}(1-p(y))g(y)\) using finite killed inverse at larger \(M\), with the previous explicit Green error per site, then normalize by \(L(r)^2\) and use the effective log-increment tail. In this route no approximate trial \(U\) is needed; finite matrices use only \(p\) in their finite domain, with no estimates of a harmonic boundary value. Standard 3672/3679 approximations for the finitely many \(p\) and atom values suffice. Isolated constants are not guaranteed small; this is not a numerical interval or practical runtime claim.


The exact equivalent and kill-site tail hold for every fixed start \(s\), with \(V(s)\) in place of \(V(0)\), and effective constants allowed to depend on \(s\). Indeed the adjoint source is now \(\delta_s\), and the initial domination is \(g_s(y)\le h(y)/b_0(s)\) since \(b_0(s)>0\). Include \(s\) in the exterior-barrier core; the lower finite-core bound follows from \(g_s(s)\ge1\) and \(g_s(y)\ge p(s)\nu(y-s)\) for \(y\ne s\). Thus the same two-sided Green order holds. The convolution representation is \(f_s(y)=G(y-s)-(G*W_s)(y)\). In the cancellation estimate replacing \(G(y-s)\) by \(G(y)\) costs \(O_s(|y|^{-1})\), and the weighted \(|y|\) estimates used above did not require \(W_s\) to be even. At both \(+r\) and \(-r\), one obtains \(W_s(\pm r)=B_s(r)/(rL(r))[1+O_s((1+\log L(r))/L(r))]\) for the same radial tail \(B_s(r)\). Summing these two terms gives the same logarithmic increment proof. The flux has left side \(V(s)\) for \(R\ge |s|\), and exactly the same homogeneous integral determines the constant. In particular both ends yield the same Martin-kernel ratio \(g_s(y)/g_0(y)\to V(s)/V(0)\). No uniformity over moving starts is claimed.

A local corollary is \(\Pr_s(X_{\rm kill}=y)=W_s(y)\sim V(s)/(|y|L(y)^3)\) on either end, with the same effective relative error. Summation gives \(\Pr_s(X_{\rm kill}>r)\sim V(s)/(2L(r)^2)\) and the corresponding negative half. These are consequences of the proved local recurrence and not additional hypotheses.

The fixed-start order can alternatively be transferred directly from zero without using an atom lower bound for every displacement: take the monotone finite paths with unit jumps \(0\to s\) and \(s\to0\). Each has a positive effective alive weight (all finitely many \(p>0\), and \(\nu(\pm1)>0\)). By the first-step path identity their weights give \(g_0(y)\ge a\,g_s(y)\) and \(g_s(y)\ge b\,g_0(y)\), uniformly in \(y\). Death eventually from \(s\) follows either from 3663 directly or from the path \(0\to s\) and death from zero. All later flux and decomposition estimates then apply exactly as above.


## Independent verification

A cold audit reconstructed the signed-residual certificate, both sides of the Green order, the exact equivalent by flux, and the extension to every fixed starting site. In particular it checked killed-site mass one, cancellation of the free Green kernel, and the normalization via the absolutely convergent integral 4π. This analysis builds on the existing separable-derangement spine and harmonic potential results (3657, 3663, 3672, 3679 and 3751). No decimal enclosure for the prefactor, no claim of priority, and no uniformity for moving starting points are asserted.
