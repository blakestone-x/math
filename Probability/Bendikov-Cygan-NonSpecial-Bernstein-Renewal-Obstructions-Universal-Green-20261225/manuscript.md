# Subordinate random walks without the special-Bernstein assumption: renewal counterexamples and universal Green asymptotics

**Candidate research theorem, December 25, 2026.** Independent mathematical and priority audits required.

## Abstract

Bendikov and Cygan (2015, Remark 2.5) ask whether pointwise two-sided bounds for the discrete subordinator renewal sequence and the subordinate random walk Green function persist beyond special Bernstein functions. We show that the two questions have different answers. For each index \(0<\gamma\le1/2\) we construct a normalized Bernstein function, regularly varying at zero with index \(\gamma\), whose renewal values exceed the predicted scale by arbitrarily large factors along a subsequence. The example has a regularly varying Lévy density plus small sparse atoms; a marked macroscopic increment can occur at most once in any renewal path, and its Poisson-spread local mass is amplified by the cumulative renewals on the two sides. For \(\gamma>1/2\) the positive exact renewal asymptotic is already classical and given in Bendikov–Cygan's Lemma 2.1. Thus the universal pointwise renewal assertion in the exactly regularly varying class has threshold \(1/2\). In contrast, the Green comparability in the original question holds for every Bernstein function with the stated two-sided comparison at zero. Under exact regular variation it has the same explicit leading constant as in the special-Bernstein theorem. The Green proof uses the potential *measure* and the Poissonized heat kernel, not a potentially false local renewal estimate.

## 1. Source and statements

A Bernstein function \(\psi\) with \(\psi(0)=0\), normalized by \(\psi(1)=1\), has representation
\[
\psi(\lambda)=b\lambda+\int_{(0,\infty)}(1-e^{-\lambda t})\nu(dt), \qquad b\ge0,\quad
\int_{(0,\infty)}(1\wedge t)\nu(dt)<\infty .
\tag{1}
\]
It is special if \(\lambda/\psi(\lambda)\) is again a Bernstein function. Define the positive integer jump probabilities
\[
c_\psi(k)=b\,\mathbf1_{\{k=1\}}+\int_{(0,\infty)} e^{-t}\frac{t^k}{k!}\nu(dt),\qquad k\ge1.
\tag{2}
\]
Indeed their sum is \(\psi(1)=1\). Let \(R_1,R_2,\ldots\) be iid with probabilities (2), \(\tau_0=0\), \(\tau_j=R_1+\cdots+R_j\), and let
\[
C_\psi(k)=\sum_{j\ge0}\mathbb P(\tau_j=k),\quad k\ge0.
\]
Since increments are positive, epochs strictly increase; this is the probability that \(k\) is ever a renewal epoch, and \(C_\psi(0)=1\). Let \(S_k\) be simple symmetric nearest-neighbor random walk on \(\mathbb Z^d\), independent of the renewal process. Its subordinate walk \(X_j=S_{\tau_j}\) has Green function
\[
G_\psi(x)=\sum_{j\ge0}\mathbb P(X_j=x)=\sum_{k\ge0}p_k(x)C_\psi(k), \qquad
p_k(x)=\mathbb P(S_k=x).
\tag{3}
\]
These definitions match Bendikov–Cygan, *\(\alpha\)-Stable Random Walk Has Massive Thorns*, Colloq. Math. 138 (2015), 105–129, DOI 10.4064/cm138-1-7, arXiv:1307.4947, §2. Their \(\alpha\) equals \(2\gamma\); their slowly varying function \(l\) is used below in precisely the orientation
\[
\psi(\lambda)\asymp\lambda^\gamma/l(1/\lambda),\qquad 0<\gamma<1.
\tag{4}
\]
Here and below a positive slowly varying function is taken at infinity, and \(\asymp\) denotes comparison up to two positive constants eventually.

Their Remark 2.5, printed preprint p.14, states that when (4) holds and \(\psi\) is special, then \(C_\psi(k)\asymp k^{\gamma-1}l(k)\) and \(G_\psi(x)\asymp |x|^{2\gamma-d}l(|x|^2)\), and explicitly asks whether these bounds remain true for Bernstein functions which are not special. Their Theorem 2.4 has \(d\ge3\) in the motivating setting; our Green statements use the natural transient range \(d>2\gamma\) and in particular include all \(d\ge3\).

**Theorem A (negative part, pointwise renewal).** For each fixed \(\gamma\in(0,1/2]\) there exists a normalized Bernstein function which satisfies
\[
\psi(\lambda)\sim \lambda^\gamma/l(1/\lambda)\quad(\lambda\downarrow0)
\]
for a positive slowly varying \(l\), but
\[
\limsup_{k\to\infty}\frac{C_\psi(k)}{k^{\gamma-1}l(k)}=\infty .
\tag{5}
\]
It is necessarily not special, by the prior special-Bernstein result of Bendikov–Cygan. For \(0<\gamma<1/2\) we can arrange that \(l\) is constant; at \(\gamma=1/2\) we arrange \(l(t)\) a positive constant multiple of \(\exp(-\sqrt{\log t})\) for large \(t\). This refutes the universal pointwise comparability assertion in Remark 2.5 even under the stronger assumption of exact regular variation. Combined with the prior Lemma 2.1(i) of Bendikov–Cygan (which already proves \(C_\psi(k)\sim k^{\gamma-1}l(k)/\Gamma(\gamma)\) for arbitrary Bernstein \(\psi\) under exact regular variation at \(\gamma>1/2\), using Garsia–Lamperti), it gives the sharp threshold for universality over the exactly regularly varying class. We do not claim the positive pointwise renewal result under merely two-sided comparison for \(\gamma>1/2\), nor failure for every given slowly varying function at the critical index.

**Theorem B (positive part, Green function).** For any normalized Bernstein function satisfying (4), any integer \(d>2\gamma\), and the simple symmetric nearest-neighbor subordinated walk,
\[
G_\psi(x)\asymp |x|^{2\gamma-d}l(|x|^2)\qquad (|x|\to\infty).
\tag{6}
\]
If (4) is exact asymptotic equivalence, then
\[
G_\psi(x)\sim
\frac{(d/2)^\gamma\Gamma(d/2-\gamma)}
{\pi^{d/2}\Gamma(\gamma)}
\,|x|^{2\gamma-d}l(|x|^2).
\tag{7}
\]
This is the constant in their special-Bernstein result, extended here to the unrestricted Bernstein class without pointwise renewal estimates. In particular (7) still holds for every counterexample in Theorem A. The original joint assertion is therefore false at the renewal level but true at the spatial Green level.

## 2. Construction of a regularly varying Bernstein function with sparse Lévy atoms

Write \(L(t)=1\) for \(\gamma<1/2\), and \(L(t)=\exp(\sqrt{\log t})\) for \(\gamma=1/2\) and \(t\ge1\). In both cases \(L\) is positive and slowly varying. For the second case this follows directly from
\[
\sqrt{\log(ct)}-\sqrt{\log t}=\frac{\log c}{\sqrt{\log(ct)}+\sqrt{\log t}}\to0
\]
for each fixed \(c>0\). Extend \(L\) positively to \(t<1\) if desired; we use it only on \(t\ge1\).

Let \(n_j=2^j\), \(j\ge1\), and put
\[
w_j=\frac{1}{j}n_j^{-\gamma}L(n_j),\qquad
\nu_0(dt)=\frac{\gamma}{\Gamma(1-\gamma)}\mathbf1_{\{t\ge1\}}t^{-1-\gamma}L(t)\,dt,\qquad
\nu_*=\nu_0+\sum_{j\ge1}w_j\delta_{n_j}.
\tag{8}
\]
Here \(\delta_{n_j}\) denotes a unit point mass. Both parts have finite total mass: the density is integrable at infinity by slow variation (for example \(L(t)\le t^{\gamma/2}\) eventually), and \(w_{j+1}/w_j\to2^{-\gamma}<1\). Thus (8) is a legitimate finite Lévy measure on \((0,\infty)\). Define
\[
f(\lambda)=\int(1-e^{-\lambda t})\nu_*(dt),\quad
q=f(1)\in(0,\infty),\quad \psi(\lambda)=f(\lambda)/q.
\]
This is a Bernstein function with no drift or killing, \(\psi(0)=0\), \(\psi(1)=1\), Lévy measure \(\nu=\nu_*/q\). The use of \(q\) here as a positive scalar normalization is unrelated to dimension.

The unperturbed term satisfies
\[
\int(1-e^{-\lambda t})\nu_0(dt)\sim \lambda^\gamma L(1/\lambda)
\tag{9}
\]
by the standard regular-variation integral, which can be proved directly: substitute \(u=\lambda t\), divide by \(\lambda^\gamma L(1/\lambda)\). The integrand tends to \(\frac{\gamma}{\Gamma(1-\gamma)}(1-e^{-u})u^{-1-\gamma}\) for every \(u>0\). On \(t=u/\lambda\ge1\), Potter's bound or the elementary bounds for the two selected \(L\)'s dominate the ratio of slow variations by a constant times \(\max(u^\epsilon,u^{-\epsilon})\) for small \(\epsilon<\min(\gamma,1-\gamma)\), after possibly separating a fixed compact \(t\)-interval; that fixed interval contributes \(O(\lambda)=o(\lambda^\gamma L(1/\lambda))\). This is integrable with factor \((1-e^{-u})u^{-1-\gamma}\) at both ends. Integration by parts gives \(\int_0^\infty(1-e^{-u})u^{-1-\gamma}\,du=\Gamma(1-\gamma)/\gamma\), proving (9).

The atomic part is negligible in the small-\(\lambda\) asymptotic. Let \(H(t)=\sum_{j:n_j>t} w_j\) be its tail. If \(2^{J}\le t<2^{J+1}\), the sum from \(j=J+1\) onward is at most a fixed multiple of \(w_{J+1}\) for large \(J\), by the convergent ratio. Slow variation uniformly over the fixed factor range \(n_{J+1}/t\in(1,2]\) implies
\[
H(t)=O\bigl(t^{-\gamma}L(t)/\log t\bigr)=o(t^{-\gamma}L(t)).
\]
By Tonelli for \(1-e^{-\lambda n_j}=\lambda\int_0^{n_j}e^{-\lambda t}\,dt\),
\[
\sum_jw_j(1-e^{-\lambda n_j})=\lambda\int_0^\infty e^{-\lambda t}H(t)\,dt.
\]
The contribution of a fixed bounded \(t\)-interval is \(O(\lambda)\). On the remaining interval \(H(t)\le \epsilon t^{-\gamma}L(t)\) for any fixed \(\epsilon>0\) once its lower endpoint is large; the usual change of variables and Potter bounds give \(\lambda\int e^{-\lambda t}t^{-\gamma}L(t)\,dt\sim\Gamma(1-\gamma)\lambda^\gamma L(1/\lambda)\). Letting \(\epsilon\downarrow0\) proves the atomic contribution is \(o(\lambda^\gamma L(1/\lambda))\). Consequently
\[
\psi(\lambda)\sim q^{-1}\lambda^\gamma L(1/\lambda)=\lambda^\gamma/l(1/\lambda),\qquad l(t)=q/L(t).
\tag{10}
\]
This verifies the original orientation of \(l\), including the critical slow variation.

## 3. Local renewal blowup

For \(z\in[0,1)\), nonnegative series and (2) give
\[
\sum_{k\ge1}c_\psi(k)z^k=1-\psi(1-z),\qquad
\sum_{k\ge0}C_\psi(k)z^k=\frac1{\psi(1-z)}.
\tag{11}
\]
Karamata's Tauberian theorem for a nonnegative measure, applied to (11) at \(z=e^{-\lambda}\) and using (10), yields
\[
M(t):=\sum_{0\le k\le t}C_\psi(k)\sim\frac{t^\gamma l(t)}{\Gamma(1+\gamma)}
=\frac{q\,t^\gamma}{\Gamma(1+\gamma)L(t)} .
\tag{12}
\]
This cumulative statement is precisely the prior Bendikov–Cygan Eq. (2.5), valid without the special assumption. No pointwise renewal asymptotic is used.

Fix a large atom index \(j\), write \(n=n_j\) and \(h=\lfloor\sqrt n/2\rfloor\). For every integer \(0\le s\le2h\le\sqrt n\), (2) and the Lévy atom at \(n\) imply
\[
c_\psi(n-s)\ge \frac{w_j}{q}\,\mathbb P\{\mathrm{Pois}(n)=n-s\}
\ge c\,\frac{w_j}{q\sqrt n}.
\tag{13}
\]
The last lower bound has an absolute positive \(c\) for all large integer \(n\) and all such \(s\). For a proof, \(\mathbb P(\mathrm{Pois}(n)=n)\asymp n^{-1/2}\) by Stirling; the ratio of the probability at \(n-s\) to that at \(n\) is \(\prod_{r=0}^{s-1}(1-r/n)\). For \(s\le\sqrt n\), all \(r/n\le1/2\) eventually, and \(\log(1-r/n)\ge-2r/n\), giving ratio at least \(\exp(-s(s-1)/n)\ge e^{-1}\). This proves (13) uniformly.

For a strictly increasing renewal path having epoch \(n\), consider paths with a marked jump of length \(n-a-b\), preceded by a renewal segment of total length \(a\le h\) and followed by one of total length \(b\le h\). Such a jump exceeds \(n/2\) for large \(n\), so there is at most one marked jump in any path ending at \(n\). As increments are positive, the path ending at \(n\) itself is unique when it exists. Summing their probabilities over the disjoint path classes specified by \(a,b\), and over the number of prior and later jumps, yields
\[
C_\psi(n)\ \ge\ \sum_{a=0}^h\sum_{b=0}^h C_\psi(a)\,c_\psi(n-a-b)\,C_\psi(b).
\tag{14}
\]
In more detail the factor \(C_\psi(a)=\sum_r\mathbb P(\tau_r=a)\) counts all finite increment words of total length \(a\); similarly for \(b\). Concatenating those words with the marked large jump gives distinct words of total length \(n\), because any such word can have only one jump exceeding \(n/2\). The independent increment probabilities multiply. Empty outer words correspond to \(a=0\) or \(b=0\) and are included via \(C_\psi(0)=1\). No substring labeling of the atom or additional independence assumption is needed.

Combining (12)–(14) and \(h\sim\sqrt n/2\), using slow variation at fixed factor \(1/2\), gives
\[
C_\psi(n)\gtrsim \frac{w_j}{q\sqrt n}\,M(h)^2
\gtrsim \frac{q\,w_j n^{\gamma-1/2}}{L(\sqrt n)^2}
=\frac{q\,n^{-1/2}}{j}\frac{L(n)}{L(\sqrt n)^2}.
\]
Upon division by the conjectured pointwise scale \(n^{\gamma-1}l(n)=q n^{\gamma-1}/L(n)\),
\[
\frac{C_\psi(n_j)}{n_j^{\gamma-1}l(n_j)}
\gtrsim \frac{1}{j}n_j^{1/2-\gamma}
\left(\frac{L(n_j)}{L(\sqrt{n_j})}\right)^2.
\tag{15}
\]
For \(\gamma<1/2\), \(L=1\) and the right side diverges exponentially in \(j\) up to the factor \(j^{-1}\). For \(\gamma=1/2\), the power factor \(n_j^{1/2-\gamma}\) equals one, but
\[
\log\left(\frac{L(n_j)}{L(\sqrt{n_j})}\right)^2
=2(1-2^{-1/2})\sqrt{\log n_j};
\]
its exponential divided by \(j=\log n_j/\log2\) diverges. Thus (5) holds in both cases. This completes Theorem A.

The established positive theorem in the regime \(1/2<\gamma<1\) under exact regular variation is source Lemma 2.1(i), citing Garsia–Lamperti. No claim is made that the corresponding local renewal theorem has a novel proof here. The counterexamples are instead valid Bernstein realizations of the failure regime, including the critical index with an explicit slow variation.

## 4. Green function by Poissonized potential-measure averaging

Let \(U\) be the potential measure of the continuous-time subordinator with Laplace exponent \(\psi\). Concretely if \((A_t)_{t\ge0}\) is that subordinator, then \(U(B)=\int_0^\infty\mathbb P(A_t\in B)\,dt\) and
\[
\int_{[0,\infty)}e^{-\lambda s}U(ds)=1/\psi(\lambda),\qquad\lambda>0.
\tag{16}
\]
This follows immediately by integrating \(\mathbb E e^{-\lambda A_t}=e^{-t\psi(\lambda)}\). An atom at zero is allowed; no density is assumed. In particular \(U([0,R])<\infty\) for every finite \(R\), since it is bounded by \(e\int e^{-s/R}U(ds)\) for \(R>0\).

Using (11) and (16) for \(z\in[0,1)\), expand by Tonelli:
\[
\frac1{\psi(1-z)}=\int e^{-(1-z)s}U(ds)
=\sum_{k\ge0} z^k\int e^{-s}\frac{s^k}{k!}U(ds).
\]
Uniqueness of power-series coefficients gives the exact identity
\[
C_\psi(k)=\int_{[0,\infty)}e^{-s}\frac{s^k}{k!}\,U(ds),\quad k\ge0.
\tag{17}
\]
The convention at \(s=k=0\) is \(0^0=1\). No special-Bernstein condition enters. Substituting into (3), another nonnegative interchange yields
\[
G_\psi(x)=\int_{[0,\infty)} P_s(x)\,U(ds),\qquad
P_s(x)=e^{-s}\sum_{k\ge0}\frac{s^k}{k!}p_k(x).
\tag{18}
\]
Here \(P_s\) is the transition kernel of the rate-one continuous-time version of the original nearest-neighbor walk, not the subordinate walk. Equation (18) removes the lattice parity obstruction exactly and uses a potential measure, not a potential density.

### 4.1. Cumulative potential estimates

Write \(V(R)=U([0,R])\). If exact regular variation in (4) holds, applying Karamata's Laplace–Stieltjes Tauberian theorem to (16) gives
\[
V(R)\sim\frac{R^\gamma l(R)}{\Gamma(1+\gamma)}\qquad(R\to\infty).
\tag{19}
\]
If merely the comparison (4) holds, we still have
\[
V(R)\asymp R^\gamma l(R).
\tag{20}
\]
For a direct proof of (20), the upper estimate follows from \(V(R)\le e/\psi(1/R)\). Let \(A\ge1\) be fixed for the moment. By (4) and fixed-ratio slow variation,
\[
1/\psi(A/R)\ge c A^{-\gamma}R^\gamma l(R)
\]
for all sufficiently large \(R\) (with a fixed \(c>0\) independent of \(A\) after allowing the threshold in \(R\) to depend on \(A\)). Potter bounds and the upper estimate already established give
\[
\int_{(R,\infty)}e^{-As/R}U(ds)
\le\sum_{j\ge0} e^{-A2^j} V(2^{j+1}R)
\le C R^\gamma l(R) \sum_{j\ge0}e^{-A2^j}2^{(j+1)(\gamma+\eta)}
\]
for any fixed \(\eta>0\) and large \(R\). Constants in this upper bound may be chosen independently of \(A\ge1\), and the sum is \(O(e^{-A})\) uniformly as \(A\to\infty\), since for \(A\ge1\), \(e^{-A2^j}\le e^{-A}e^{-(2^j-1)}\). Fix \(A\) large enough that it is less than half the lower coefficient \(c A^{-\gamma}\). Since by (16) the Laplace integral on \([0,R]\) is at most \(V(R)\), this proves the lower bound of (20).

Under (19) the rescaled locally finite measures
\[
U_R(B)=\frac{U(R B)}{R^\gamma l(R)}
\]
on \([0,\infty)\) have cumulative measures \(U_R([0,s])\to s^\gamma/\Gamma(1+\gamma)\) for every \(s>0\), and their atoms at 0 tend to zero because \(R^\gamma l(R)\to\infty\). Equivalently they converge on each compact interval (at its continuity boundaries) to the measure with density \(s^{\gamma-1}/\Gamma(\gamma)\) on \((0,\infty)\). This is the elementary Stieltjes convergence criterion. With merely (20), no such exact scaling limit is assumed; upper bounds and a positive lower window mass will suffice.

### 4.2. Heat kernel estimates needed

For completeness we show the elementary estimates for \(P_t\) used here. Its convolution semigroup and Fourier representation give
\[
P_t(x)=\frac1{(2\pi)^d}\int_{[-\pi,\pi]^d}
e^{-i\theta\cdot x}e^{-t(1-\widehat p(\theta))}\,d\theta,
\quad \widehat p(\theta)=\frac1d\sum_{j=1}^d \cos\theta_j.
\]
Because \(1-\widehat p(\theta)\ge c_d|\theta|^2\) on the cube (e.g. \(1-\cos u\ge2u^2/\pi^2\) for \(|u|\le\pi\)), it follows that \(\sup_x P_t(x)\le C(1+t)^{-d/2}\) for all \(t\ge0\). If \(S_{N_t}\) is the same continuous-time walk realized at an independent Poisson(\(t\)) count \(N_t\), then for every positive even integer \(M=2m\),
\[
\mathbb E|S_{N_t}|^M\le C_M(1+t)^{M/2}.
\tag{21}
\]
Indeed for a deterministic \(k\ge1\), in each coordinate expand the \(2m\)-th moment of a sum of \(k\) centered bounded independent increments. Terms with any index appearing exactly once vanish; all others have at most \(m\) distinct indices, giving \(O_m(k^m)\), and \(|x|^{2m}\le C_{d,m}\sum_\ell |x_\ell|^{2m}\). The Poisson moments of integer order \(m\) are polynomials of degree \(m\) in \(t\), giving (21), including \(k=0\).

Let \(r=|x|\ge1\). In the convolution \(P_t(x)=\sum_y P_{t/2}(y)P_{t/2}(x-y)\), either \(|y|\ge r/2\) or \(|x-y|\ge r/2\). Bound the other factor by the global sup, and sum the large factor via Markov's inequality and (21). Together with the global sup this yields
\[
P_t(x)\le C_M(1+t)^{-d/2}
       \min\{1,(\sqrt{1+t}/r)^M\}\qquad(t\ge0,r\ge1).
\tag{22}
\]
For \(t\) bounded this gives arbitrarily large polynomial decay in \(r\).

The uniform compact-scale local limit is
\[
r^d P_{r^2 s}(x)=\left(\frac{d}{2\pi s}\right)^{d/2} e^{-d/(2s)}+o(1)
=:h(s)+o(1),\quad |x|=r\to\infty,
\tag{23}
\]
uniformly for \(s\in[\epsilon,M_0]\) for any fixed \(0<\epsilon<M_0<\infty\). To see it directly, change variables \(y=r\theta\) in the Fourier formula. The exponent \(r^2(1-\widehat p(y/r))\to |y|^2/(2d)\) at every fixed \(y\), and the previous quadratic lower bound gives a dominating integrable Gaussian \(e^{-\epsilon c_d|y|^2}\), including the expanding Fourier cube indicator. The exponential convergence of the integrands holds uniformly over \(s\) in the compact interval, and the modulus of \(e^{-iy\cdot x/r}\) is one, so the integral difference tends uniformly to zero regardless of direction \(x/r\). Its limit is the Gaussian Fourier inverse with covariance \(sI/d\) evaluated at a unit vector, giving (23).

### 4.3. Exact asymptotic and tail control

Use \(R=r^2\). By (18), normalize \(G_\psi(x)\) by \(r^{-d}R^\gamma l(R)\). Its integral over \(t\in[\epsilon R,M_0R]\), expressed in \(s=t/R\), becomes \(\int_{[\epsilon,M_0]}r^dP_{Rs}(x)\,U_R(ds)\). By (19), (23), and boundedness of compact interval mass, it tends to
\[
\frac1{\Gamma(\gamma)}\int_\epsilon^{M_0}h(s)s^{\gamma-1}\,ds.
\tag{24}
\]

We justify extending the integral to \((0,\infty)\); the same bounds suffice under comparison (20). For \(t\in[0,1]\), (22) with even \(M>d\) gives \(P_t(x)\le C r^{-M}\), while \(V(1)<\infty\). Dividing by \(r^{-d}R^\gamma l(R)\) makes this part vanish because \(R^\gamma l(R)=r^{2\gamma}l(r^2)\) and \(\gamma>0\) with \(l\) slowly varying. For \(1\le t\le\epsilon R\), (22) implies
\[
r^dP_t(x)\le C_M ((1+t)/R)^{(M-d)/2}\le C_M' \epsilon^{(M-d)/2}
\]
for fixed \(\epsilon>0\) and all large \(r\). Multiply by \(V(\epsilon R)/(R^\gamma l(R))\le C\epsilon^\gamma l(\epsilon R)/l(R)\) from (20); for fixed \(\epsilon\), the slow-variation ratio tends to one. Thus the limsup of the normalized small-time integral is at most \(C \epsilon^{\gamma+(M-d)/2}\), tending to zero as \(\epsilon\downarrow0\).

For the large-time tail \(t\ge M_0 R\), \(M_0\ge1\), split into dyadic intervals \([2^j M_0R,2^{j+1}M_0R]\). By the uniform sup estimate, \(r^dP_t(x)\le C(2^jM_0)^{-d/2}\). By (20) and Potter's bounds, for any fixed \(0<\eta<d/2-\gamma\) and all sufficiently large \(R\),
\[
\frac{V(2^{j+1}M_0R)}{R^\gamma l(R)}
\le C (2^{j+1}M_0)^{\gamma+\eta}.
\]
The resulting normalized tail sum is bounded by \(C M_0^{\gamma+\eta-d/2}\sum_{j\ge0}2^{j(\gamma+\eta-d/2)}\), which tends to zero as \(M_0\to\infty\). These bounds also show that the underlying Green integral is finite for every \(x\) in the transient parameter regime, since the large \(t\) power is summable and finite bounded-time potential mass.

Letting \(\epsilon\downarrow0\), \(M_0\to\infty\) in (24), the exact limiting constant is
\[
\begin{aligned}
\frac1{\Gamma(\gamma)}\left(\frac d{2\pi}\right)^{d/2}
\int_0^\infty s^{\gamma-1-d/2}e^{-d/(2s)}\,ds
&=\frac{(d/2)^\gamma}{\pi^{d/2}\Gamma(\gamma)}
\Gamma(d/2-\gamma).
\end{aligned}
\]
The substitution is \(u=d/(2s)\), and the last gamma integral is finite because \(d/2>\gamma\). This proves (7), under the full Bernstein assumptions with exact regular variation.

### 4.4. Two-sided comparison without exact regular variation

Suppose only (4), so (20) holds. The above small/large-time bounds plus the global heat-kernel bound over a fixed compact-scale interval and its bounded normalized potential mass yield the upper comparison in (6), without using (19).

For a lower bound, from (20) there exist \(0<c\le C<\infty\) such that \(c R^\gamma l(R)\le V(R)\le C R^\gamma l(R)\) eventually. Choose fixed \(a\in(0,1)\) so small that \(2C a^\gamma<c/2\). Since \(l(aR)/l(R)\to1\),
\[
U((aR,R])=V(R)-V(aR)\ge (c/2)R^\gamma l(R)
\]
for large \(R\). On \(s\in[a,1]\), \(h(s)\) from (23) is continuous and strictly positive, so the uniform local limit yields \(P_{Rs}(x)\ge c_a r^{-d}\) for all large \(r\). Restrict (18) to \(t\in(aR,R]\) and combine to obtain the lower comparison \(G_\psi(x)\ge c_a' r^{2\gamma-d}l(r^2)\). This proves (6), answering the Green-function part of the source's exact two-sided-comparison question.

## 5. Prior and limitations

* A. Bendikov and W. Cygan, \(\alpha\)-Stable Random Walk Has Massive Thorns, Colloq. Math. 138 (2015), 105–129, DOI10.4064/cm138-1-7, arXiv:1307.4947, https://arxiv.org/pdf/1307.4947 . Exact Remark2.5, Lemma2.1, Eqs2.3–2.5 and Theorem2.4 checked. Their normalizations, cumulative renewal theorem, strong renewal positive regime \(\gamma>1/2\), special-Bernstein result, and Green constant under their hypotheses are prior. The exact renewal generality failure and separation from the spatial Green assertion are the intended new conclusions.
* Classical renewal theory of Feller, Garsia and Lamperti; specifically Garsia–Lamperti, A discrete renewal theorem with infinite mean, Comment. Math. Helv. 37 (1962/63), 221–234, positive strong-renewal regime. We invoke the precise positive statement as directly proved for the present model in Bendikov–Cygan Lemma2.1(i).
* F. Caravenna and R. Doney, Local large deviations and the strong renewal theorem, Electron. J. Probab. 24 (2019), DOI 10.1214/19-EJP319, arXiv:1612.07635. The sharp threshold for universal strong renewal asymptotics and necessary and sufficient criteria below the threshold for arbitrary increment distributions, including the established general possibility of failure, are prior. Our distinct assertion is that these failures really occur in the much more restrictive Bernstein-realizable, Poisson-mixture discrete-jump class, with an explicit atomic Lévy measure and also the critical exponent in that class.
* A. Mimica, On subordinate random walks, Forum Math. 29 (2017), 653–664, DOI 10.1515/forum-2016-0031, arXiv:1510.05215, Proposition 1.2 (preprint proposition introductory section). Its Poissonized discrete/continuous subordination identification is a direct antecedent of the potential-measure formula used here, not a new subordination principle. Our argument applies the identity to the Green kernel, including full Bernstein comparability and the explicit constant under exact regular variation, without a local renewal assumption.
* N. H. Bingham, C. M. Goldie and J. L. Teugels, Regular Variation, Cambridge University Press (1987), Karamata Laplace–Stieltjes Tauberian theorem, Potter bounds and the standard regular-variation integrals used in this text. No new assertion in general Tauberian theory.
* R. L. Schilling, R. Song and Z. Vondraček, Bernstein Functions, de Gruyter (2012), foundational subordinator representation and potential measure.
* A. Bendikov, W. Cygan and B. Trojan, Limit theorems for random walks, Stochastic Process. Appl. 127 (2017), 3268–3290, DOI10.1016/j.spa.2017.02.008, exact Remark2 raises Green asymptotics after transition results for general regularly varying Bernstein functions. Their discussion explains limitations of local renewal route; our direct potential-measure argument answers that Green issue under the stated nearest-neighbor model. No claim for general arbitrary heavy-tailed base walks.
* Related prior, Harnack Inequality for Subordinate Random Walks, arXiv1701.07690, and Transition Probability Estimates for Subordinate Random Walks, arXiv1812.03471, assume complete-Bernstein and scaling conditions in their results. Their results do not constitute a counterexample for the pointwise general-Bernstein assertion above.
* The separate monotonicity question for special Bernstein renewal sequences (earlier source text) is not claimed answered here: direct indexed repository pudim-ai-demo-zetalaw APPLICATIONS.md explicitly reports a solution to that question by Gamma smoothing, and the monotonicity issue is separate.

Indexed searches on December 25, 2026 for the original non-special Bernstein renewal and Green questions, strong-renewal counterexamples in subordinate random walks, and later Green estimates located these sources but no matching explicit atomic Lévy construction or full scope Green formula. Independent direct WRS gate: exact 1307.4947 zero works; title/abstract queries 'Bernstein subordinate renewal strong renewal counterexample' and 'Bendikov Cygan renewal' both zero; full-text 'Bendikov Cygan non special Bernstein renewal Green' and 'Bernstein subordinate renewal strong renewal counterexample' both zero among 12,447 works and 12,637 PDF versions. Priority remains provisional. The proof is analytic and exact, no numerical evidence needed, no independent human or formal proof verification claimed.
