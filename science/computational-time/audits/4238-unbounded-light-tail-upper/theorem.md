# A one-sided log-log speed bound with unbounded light-tailed jumps

## Theorem

Consider the discrete fixed-\(N\) branching-selection walk of [v8 width.md](https://github.com/blakestone-x/math/blob/702a361f4b04464b98bfdacd538a37e4d1853634/science/computational-time/v8/width.md), except that child jumps need not be bounded. Assume finite families \(J\ge1\), \(1<\mathbb E J<\infty\), and an exponential tilt \(\theta>0\) with \(\psi(\theta)=\theta\psi'(\theta)\), \(v=\psi'(\theta)\) and \(\psi(t)=\log\mathbb E\sum_i e^{tX_i}\). Let \(Q\) be the tilted marked law, \(Y=\theta(v-X_i)\), and \(\sigma^2=Q(Y^2)>0\). Assume \(Q(e^{\delta|Y|})<\infty\) for some \(\delta>0\) (so all derivatives above exist), and \(\mathbb E[(\max_iX_i)^-]<\infty\). Then the largest of the \(N\) selected particles has deterministic speed \(v_N\), and with \(W=\log N+3\log\log N\),
\[
\theta(v-v_N)\ \ge\ \frac{\pi^2\sigma^2}{2W^2}-O(W^{-3}).
\]
In particular \(U_N=\sqrt{\pi^2\sigma^2/[2\theta(v-v_N)]}\le W+O(1)\). The estimate is one-sided and makes no claim to recover the family-tail-specific response in 4230 or 4233. Offspring within a family may be arbitrarily dependent; no \(J\log^p J\) moment is used.

## Centered tilt and exponential boundary corrections

Write \(\chi(s)=\log Q(e^{sY})\), choose \(\chi'(s)=a\) for small positive \(a\), and let \(dQ_a=e^{sY-\chi(s)}dQ\), \(Z=Y-a\), \(\lambda=1-s\), and \(\gamma=a+\chi(s)-sa\). Then \(Q_a Z=0\), \(s=O(a)\), \(\gamma=a+O(a^2)\), and the mean measure of centered child increments is \(e^{\gamma+\lambda Z}dQ_a\). All exponential moments in a fixed smaller neighborhood of zero remain uniform. At trial width \(w\to\infty\) let \(d>0\) be an eventually fixed pad, \(r=\pi/(w+2d)\), and choose \(\zeta\) with
\[
Q_a[e^{\zeta Z}\sin(rZ)]=0 .
\]
At \(\zeta=0\) the left side is \(O(r^3)\) by centering. Uniformly for \(|\zeta|\le C r^2\) its derivative is \(r[\sigma^2+O(a+r^2)]\) for each fixed \(C\). Choosing a sufficiently large \(C\) gives the root by continuity, \(\zeta=O(r^2)\). Then \(\ell=Q_a[e^{\zeta Z}\cos(rZ)]=1-\sigma^2r^2/2+O(r^4+a r^2)\). Set \(a=\sigma^2r^2/2-C_1w^{-4}\), making \(e^\gamma\ell\le1\) for sufficiently large fixed \(C_1\). Write \(\kappa=\lambda-\zeta=1+O(w^{-2})>0\).

Choose \(0<\eta<\delta/16\). For real \(y\) define
\[
u(y)=H_r(y+d)-e^{-\eta(y+d)}-e^{-\eta(w+d-y)},\quad H_r(z)=\sin(rz)/r.
\]
Sine addition and the choice of \(\zeta\) give an exact eigenvalue on the sine term. By strict Jensen \(Q(e^{\pm\eta Y})>1\) since \(QY=0\) and \(\sigma^2>0\), so \(Q_a(e^{(\zeta\pm\eta)Z})-\ell\ge c_\eta>0\) for all sufficiently large \(w\). Thus, for \(0\le x\le w\),
\[
Q_a[e^{\zeta Z}u(x+Z)]
\le \ell u(x)-c_\eta e^{-\eta d}(e^{-\eta x}+e^{-\eta(w-x)}).
\tag{A}
\]

## Clipping does not consume the boundary slack

Put \(f(y)=e^{-\kappa y}u(y)/u(0)\) on \([0,w]\), \(f=1\) for \(y<0\), \(f=0\) for \(y>w\), and \(G(y)=u(0)e^{\kappa y}f(y)\). For \(w\) large and \(d\) fixed large, \(u(y)\ge d/\pi-2e^{-\eta d/2}>0\) and \(|u'(y)|\le1+2\eta e^{-\eta d/2}\) on \([-d/2,w+d/2]\); use \(\sin t\ge(2/\pi)\min(t,\pi-t)\) on \([0,\pi]\). Hence \((\log u)'<\kappa\) throughout that interval. This proves \(0\le f\le1\), and \(G(y)\le u(y)\) on the whole interval, also on its two outer padded pieces.

For \(y<-d/2\), use \(|H_r(y+d)|\le|y+d|\), \(G(y)\le u(0)\le d\), and \(e^{-\eta(w+d-y)}\le1\). For \(y>w+d/2\), use reflected sine \(|H_r(y+d)|\le|w+d-y|\), \(G(y)=0\), and \(e^{-\eta(y+d)}\le1\). Consequently with \(b=x\) on the left and \(b=w-x\) on the right, the positive clipping error at \(y=x+Z\) is bounded by
\[
C[1+d+|Z|+e^{\eta|Z|}]\,\mathbf1_{\{|Z|>b+d/2\}}
\]
on the corresponding side; the exponential has no \(d\)-dependent prefactor because \(b+d\ge0\). Choosing \(a_0=\delta/4>2\eta\), the available exponential moment (uniform in \(Q_a\) for large \(w\)) now gives
\[
Q_a[e^{\zeta Z}(G(x+Z)-u(x+Z))_+]
\le C(1+d)e^{-a_0d/2}(e^{-a_0 x}+e^{-a_0(w-x)}).
\]
All constants here are independent of \(w,d\) once \(w\) is sufficiently large relative to the chosen \(d\); \(|\zeta|+|s|\) can be restricted by a fixed positive fraction of \(\delta\). Fix \(d\) so large that the last bound is at most the slack in (A). Then on \([0,w]\) the linear one-generation expected sum over children obeys
\[
\mathbb E\sum_i f(x+Z_i)
=\frac{e^{\gamma-\kappa x}}{u(0)}Q_a[e^{\zeta Z}G(x+Z)]
\le e^\gamma\ell f(x)\le f(x).
\]
The equality follows from the mean-measure change of law and does not assume independence within a family.

## Integrated leakage and speed

The nonlinear one-family expression \(\mathcal T f(x)=\mathbb E[1-\prod_i(1-f(x+Z_i))]\) is no larger than the linear sum, and is at most \(f(x)=1\) for \(x<0\) without any bound on the linear sum. If \(x>w\), then \(G(y)\le C_d(1+w-y)\) for \(y\le w\) by the reflected sine bound on the strip and \(G\le d\) to the left, while \(G=0\) above \(w\). In the contribution with \(y=x+Z\le w\), \(w-y\le |Z|\). Thus
\[
\mathcal T f(x)\le C_d e^{-\kappa x}Q_a[e^{\zeta Z}(1+|Z|)]\le C'_d e^{-\kappa x}.
\]
This proves \(\int(\mathcal T f-f)_+\le C''_d e^{-w}\), since \(\kappa=1+O(w^{-2})\).

For a finite scaled configuration \(z=(z_i)\) define
\[
\mathcal A(z)=\int_{\mathbb R}[1-\prod_i(1-f(t-z_i))-\mathbf1_{\{t<0\}}]dt.
\]
As in v8 §3, \(\max_i z_i\le\mathcal A(z)\le\max_i z_i+w\), it is translation-covariant, and selection can only decrease it versus keeping all children. Given the parent positions, the child families are independent, so integrating a telescoping bound on the product gives conditional expected increment \(\le C''_dNe^{-w}\) in the frame moving by \(\theta v-a\) per generation. This step remains valid for unbounded jumps: for every realized finite family list the functional is defined; the integrands converge absolutely in expectation by the integrability of the largest child position on both sides. To see integrability, the positive maximum has an exponential tail bounded by the finite tilted mean summed over finitely many parents, and the negative part is bounded by that from one parent of fixed position and its largest child.

For completeness, the largest unscaled selected positions \(M_n\) starting from zero are subadditive under the time shift in an i.i.d. rank-indexed family construction: at time \(n\), raising every rank to \(M_n\) gives an ordered domination of all subsequent ranks under common lists. The positive part of \(M_1\) is integrable and \(\mathbb E M_n\ge n\mathbb E\max_i X_i\) by advancing a frontmost parent with its best child. Kingman's theorem gives a deterministic speed \(v_N=\lim M_n/n=\inf_n\mathbb E M_n/n\). Iterating the conditional expectation bound, dividing by time, and using the two bounds on \(\mathcal A\) proves \(\theta(v-v_N)\ge a-C''_dNe^{-w}\). Set \(w=W\): then \(Ne^{-W}=(\log N)^{-3}=O(W^{-3})\), and \(a=\pi^2\sigma^2/[2(W+2d)^2]-O(W^{-4})=\pi^2\sigma^2/(2W^2)-O(W^{-3})\).

## Prior scope

[Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Mallein](https://arxiv.org/abs/1503.03762) concern the leading speed term, and [Mallein's habilitation §5.1, Eq. (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) states the conjectural next term in a standard light-tailed setting. This proves only its upper-speed direction, by an integrated proxy extending the bounded-jump approach in v8; it does not close the matching lower speed, heavy-jump laws, or any family-tail classification for unbounded jumps. No priority claim.

A fresh independent internal audit checked the tilt signs, positive padded layer, far clipping comparison, integrable leakage and rank-indexed subadditive speed existence. This is not external peer review.
