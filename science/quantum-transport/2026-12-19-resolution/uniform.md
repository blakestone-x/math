# A uniform resolution law and its oscillatory correction

Use the notation and hypotheses of the [finite-bin analysis](blur.md), with $s=\pi\sqrt{n/2}$, $\ell_n=1-R_n$, $a=2h/\kappa$ and $B(0)=4/3$. For each fixed $0<h_0<1$ one has uniformly on $0\le h\le h_0$
$$
 \boxed{\displaystyle
 \frac{1-x_{n,h}}{\ell_n}
 =B(a)+\frac{\log(1+a)}{3s}+O(1/s).}
 \tag{1}
$$
The positive crossing is unique for all sufficiently large orders throughout this interval. In particular no convergence assumption on the sequence of bin widths is needed. Here and below the asymptotic estimates hold at fixed $h_0$. The limiting edge factor oscillates around $2/3$ infinitely often. More precisely for $U=\log(4a)\to\infty$ and $f(U)=2U^2/\pi+\pi/3$,
$$
 B(a)=\frac23-\frac{\cos f(U)}{3U}+O(U^{-3}).
 \tag{2}
$$

A refined, piecewise formula has error $o(1/s)$ uniformly. For $0\le h\le s^{-3}$ use (6) of the finite-bin analysis, taking continuous values at zero. For $s^{-3}\le h\le h_0$ set
$$
 w=s+\log(h/2),\quad
 J_h=\frac14\log\frac{4-h^2}{h^2}-\frac1{4-h^2},\quad
 \operatorname{sinc}(u)=\frac{\sin u}u
$$
with $\operatorname{sinc}(0)=1$. Then
$$
 \boxed{\displaystyle
 \frac{1-x_{n,h}}{\ell_n}
 =1-\frac{2}{3(s+1/2)}\left[
 J_h+\frac14\operatorname{sinc}(2wh/\pi)\cos f(w)\right]+o(1/s).}
 \tag{3}
$$
For a fixed positive bin width the sinc term vanishes in the limit. In the intermediate range $h\asymp1/s$, it captures an oscillation of order $1/s$ from the unequal extents of the bin in the two reciprocal coordinates.

## 1. Edge oscillations

The limiting real phase $\theta(z)$ from section 2 of the finite-bin analysis obeys, for $z\to+\infty$,
$$
 \theta(z)=\frac{\log^2(4z)}\pi+\frac\pi6+O(1/z).
$$
Indeed use (6) of the [real-root analysis](../2026-12-19-geometry/roots.md) at $x=\sqrt{1+\kappa z}$ and let the order tend to infinity with $z$ fixed and sufficiently large. The error there is bounded by an absolute constant times $1/z$ in this limit, and $s+\log((x-1)/(x+1))\to\log(4z)$. The dilogarithm tends to $\pi^2/6$.

Using $2z\psi(z)=\sin(2\theta(z))$ and $A(+\infty)=\pi/4$ from the finite-bin analysis gives
$$
 \begin{aligned}
 A(a)&=\frac\pi4-\frac12\int_U^\infty\sin f(v)\,dv+O(1/a)\\
     &=\frac\pi4-\frac{\pi}{8U}\cos f(U)+O(U^{-3}).
 \end{aligned}
$$
The last line uses integration by parts twice with $f'(v)=4v/\pi$. Since $\phi(a)=1+O(a^{-2})$, this proves (2).

## 2. Uniformity down to zero

For $0<a\le1/4$ and $|t|=O(\kappa s)$ write $x=1+\kappa t/2$. At the linear coordinate $t+u$ the squared coordinate of the edge expansion is $t+u+\kappa(t+u)^2/4$. The odd $\phi$ has Lipschitz derivative near zero, and the even $\psi$ is locally Lipschitz, by their defining expressions on the two closed sides. Consequently the average of $\mathcal R_n$ on the bin centered at $x$ equals
$$
 \frac{\phi(a)}a t+\delta_n\frac{A(a)}a+
 \frac{\kappa}{4a} C(a)+O(\kappa^2s^2).
$$
Indeed average over $-a\le u\le a$ using Taylor's formula about $u$ in (3) of the finite-bin analysis. The odd term averages to zero and $\int_0^a u^2\phi'(u)\,du=C(a)$. All error bounds apply to the average itself and hence do not deteriorate for tiny $a$. The same formula holds at zero by continuity. Since $\phi(a)/a$ is bounded away from zero, this brackets the root at $t=O(\kappa s)$ and yields (6) there with error $O(\kappa s)$. Every positive crossing must have its center within distance $h$ of the nominal crossing. For such small bins this forces the entire bin into the interval of strict monotonicity of the nominal profile, so uniqueness holds.

For $1/4\le a$ and $h\le s^{-3}$ the original correction has error $O(\kappa s(1+a))=o(1/s)$. Uniqueness is uniform by compactness for bounded $a$ and by the original large-bin proof for divergent $a$. Since $C(a)=\tfrac12\log a+O(1)$ at infinity, $\phi(a)=1+O(a^{-2})$ there and $C(a)/\phi(a)$ is bounded near zero, the correction gives (1) throughout the small-bin range.

## 3. Paired tails for broader bins

Take $s^{-3}\le h\le h_0$. Put $I_n=\int_{1-h}^{1+h}\mathcal R_n(x)\,dx$. By the full positive-axis mass identity and the expansion of the error outside this bin in section 4 of the finite-bin analysis,
$$
 I_n=2\ell_n-\frac{\kappa^2}4(J_h-\mathcal O_h)+O(\kappa^4/h^3),
$$
where
$$
 \mathcal O_h=
 \left(\int_0^{1-h}-\int_{1+h}^\infty\right)
 \frac{\cos(2t_n(x))}{(x^2-1)^2}\,dx.
$$
Replacing the cosine by one yields $J_h$ by the antiderivative $x/(2(1-x^2))+\tfrac14\log|(1+x)/(1-x)|$.

Pair the two integrals by $r=|1-x|/(1+x)$. Their lower limits become $r_i=h/(2-h)$ and $r_o=h/(2+h)$, and their upper limit becomes one. The inner and outer weights are $(1+r)^2/(8r^2)$ and $(1-r)^2/(8r^2)$ respectively. Replace $2|t_n(x)|$ by
$$
 F_\pm(r)=\frac2\pi(s+\log r)^2-\pi+
 \frac8\pi\operatorname{Re}\operatorname{Li}_2(1\pm r),
$$
using the plus sign inside. Formula (6) of the real-root analysis bounds the total integrated error by $O(\kappa/h^2)=o(1)$.

On $[r_i,1]$ set $u=\log r$, $g_\pm(r)=8\operatorname{Re}\operatorname{Li}_2(1\pm r)/\pi$. The paired integral is the real part of an integral with phase $2(s+u)^2/\pi-\pi$ and amplitude
$$
 \frac{(1+r)^2 e^{i g_+(r)}-(1-r)^2e^{i g_-(r)}}{8r}.
$$
The amplitude and its derivative in $u$ are $O(1+|u|)$, since as $r\downarrow0$ both $g_\pm$ approach the same constant with errors $O(r(1+|\log r|))$, and their $u$ derivatives have the same bound. The phase derivative is bounded below by a constant times $s$, while $|u|=O(\log s)$. One integration by parts gives $O((1+\log^2 s)/s)=o(1)$.

The remaining outer interval $[r_o,r_i]$ enters with a minus sign. Set $v=1/r-2/h$. Its contribution is
$$
 -\frac18\int_{-1}^1 (1-r)^2\cos F_-(r)\,dv,
 \qquad r=\frac h{2+h v}.
$$
For $h\le s^{-2/3}$ the amplitude $(1-r)^2=1+o(1)$ and
$$
 F_-(r)=f(w)-2whv/\pi+O(sh^2+h(1+|\log h|))
       =f(w)-2whv/\pi+o(1).
$$
For $h>s^{-2/3}$ the phase derivative in $v$ has magnitude at least a constant times $sh$ and the second derivative is $O(sh^2)$. These follow by differentiation using $dr/dv=-r^2$ and $r\asymp h$. The amplitude has bounded derivative. Integration by parts gives $O(1/(sh))=o(1)$, as does the sinc factor in that range. Thus uniformly
$$
 \mathcal O_h=-\tfrac14\operatorname{sinc}(2wh/\pi)\cos f(w)+o(1).
$$

The averaged crossing lies within $O(\kappa)$ of one by the $L^1$ argument of the finite-bin analysis. There the moving integral has derivative $2+O(\kappa^2/h^2)$ by the spectral identity. This proves uniqueness and, substituting $\ell_n=3\kappa^2(s+1/2)/16+O(\kappa^3s)$, gives (3). Finally $J_h=\tfrac12\log(1/h)+O(1)$, $\log(1+a)=s+\log h+O(1)$ and $B(a)=2/3+O(1/s)$ here. This completes the proof of (1).

## 4. A constant fixed by matching

The same calculation determines a finite part of the universal edge integral,
$$
 \int_0^a z(1-\phi(z))\,dz
 =\frac U4+\frac18-\frac\pi{16U}\sin f(U)+O(U^{-3}),
 \qquad U=\log(4a)\to\infty .
 \tag{4}
$$
Indeed the integrand at large $z$ equals
$$
 \frac{1-\cos f(\log(4z))}{4z}+O(z^{-2})
$$
by the phase asymptotic. Integration with the same two integrations by parts gives (4) with an unknown constant $c$ replacing $1/8$. It follows that
$$
 C(a)=U/2+2c-1/4+\tfrac14\cos f(U)+o(1).
$$
Take $h=s^{-3}$ in both refined formulas. Then $U=w+O(\kappa)$, $w/s\to1$ and $\operatorname{sinc}(2wh/\pi)\to1$. Subtract one from the shift ratio and multiply by $s+1/2$. The small-bin expansion using (2) gives
$$
 \tfrac13\log(h/2)+4c/3-\tfrac16\cos f(w)+o(1),
$$
while (3) gives the same expression with $1/6$ replacing $4c/3$. Hence $c=1/8$.

These are asymptotic statements. In particular a small fixed order need not show the leading broad-bin correction accurately. The optional diagnostics compare the oscillation with quadrature and the broad correction with nominal polynomial centers.

## Numerical checks

Run `python3 -B oscillation.py` and `python3 -B moment.py` with the original `blur_check.py` available, and `python3 -B broad.py` with the [cubic certificate folder](../2026-12-19-cubic/README.md) as a sibling. All three require NumPy and SciPy. The [oscillation](oscillation.txt) and [constant](moment.txt) tests use the universal integrals. The [broad-bin comparison](broad.txt) uses polynomial centers at orders 12, 16 and 20. It illustrates that an asymptotic correction need not be accurate in the intermediate regime at these orders. For instance $s$ is only about ten at order 20. No numerical check enters the proof.
