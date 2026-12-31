## Appendix: Two bounded first-passage profiles, with no moment assumptions

This is an alternative identifiability and compatibility result for the same one-dimensional inverse diffusion setting. It uses observations at two positive discount rates, not two first-passage moments. The starting coordinate and the absorbing boundary remain known.

Let $L=D(x)\partial_x^2+b(x)\partial_x$, with $D,b$ locally $C^1$ on $(0,\infty)$ and $D>0$. Consider the regular diffusion up to its exit from $(0,\infty)$, absorbed at zero and with no finite-time exit at $+\infty$. Write $T$ for the absorption time with the convention $T=\infty$ if absorption never occurs. Assume initially that zero is accessible and that the hitting transforms tend to one at zero (regular immediate absorption). Let $0<\lambda_1<\lambda_2$, and define
$$
f(x)=\mathbb E_x e^{-\lambda_1T},\qquad g(x)=\mathbb E_x e^{-\lambda_2T},
$$
with $e^{-\lambda\infty}=0$. Then $f,g$ are locally $C^3$, take values strictly between zero and one, and $f',g'<0$ throughout the open interval. With $y=f(x)$ and $v(y)=g(f^{-1}(y))$ on the open image interval, we have
$$
v''(y)>0,\qquad \lambda_2v(y)-\lambda_1 yv'(y)>0.
$$
In particular the coefficients are uniquely recovered by
$$
a(y)=\frac{\lambda_2v(y)-\lambda_1 yv'(y)}{v''(y)},\qquad
D(x)=\frac{a(f(x))}{f'(x)^2},\qquad
b(x)=\frac{\lambda_1 f(x)-D(x)f''(x)}{f'(x)}.\tag{A.1}
$$

Conversely, suppose $f,g$ are locally $C^3$ on $(0,\infty)$ with $0<f,g<1$, $f',g'<0$, $f(0+)=g(0+)=1$, and the above two strict inequalities for $v=g\circ f^{-1}$. Formula (A.1) gives locally $C^1$ coefficients with $D>0$. If the resulting diffusion has no finite-time exit at the upper endpoint, its two actual zero-hitting transforms equal $f,g$. In particular there is no need to assume finite absorption moments, almost-sure absorption, or an arbitrarily chosen boundary condition at infinity.

**Proof.** The backward equations $Lf=\lambda_1 f$, $Lg=\lambda_2g$ follow from the ordinary local exit representation on any compact subinterval, using the strong Markov property. The associated ordinary differential equation and locally $C^1$ coefficients give the stated regularity. Accessibility and regularity yield strictly positive transforms; strict inequality from one follows from positivity of the elapsed time from each interior start. For $x>x_0>0$, every path reaching zero must first hit $x_0$. If $T_{x_0}$ denotes its first hit, the strong Markov property gives $f(x)/f(x_0)=\mathbb E_x e^{-\lambda_1T_{x_0}}$, and similarly for $g$. Thus both profiles are nonincreasing. If $f'$ vanished inside, it would attain a local maximum of zero there, forcing $f''=0$ at that point; this contradicts $Lf=\lambda_1f>0$. The same argument works for $g$.

Fix an arbitrary interior $x_0$, and abbreviate $F=f/f(x_0)$, $G=g/g(x_0)$, $p=\lambda_2/\lambda_1>1$. On $x\ge x_0$, Jensen's inequality applied to the random variable $e^{-\lambda_1T_{x_0}}\in[0,1]$ gives $H=G-F^p\ge0$, with $H(x_0)=0$. Consequently $H'(x_0)\ge0$. If equality held, the backward equations and the chain rule, evaluated at $x_0$ where $F=G=1$, would give
$$
D(x_0)H''(x_0)=-D(x_0)p(p-1)F'(x_0)^2<0,
$$
contradicting the one-sided minimum by Taylor's theorem. Therefore $g'(x_0)/g(x_0)>p f'(x_0)/f(x_0)$. Dividing by the negative derivative $f'(x_0)$ proves $v'(f(x_0))<p\,v(f(x_0))/f(x_0)$. Since $x_0$ was arbitrary, the numerator of $a(y)$ in (A.1) is positive everywhere. Applying $L$ to $g=v(f)$ gives
$$
D(f')^2v''=\lambda_2v-\lambda_1f v',
$$
so $v''>0$ and (A.1) follows. This is the strict nondegeneracy needed for inversion; a merely formal system of two linear equations would not by itself provide it.

For the converse, the assumed inequalities give $D>0$, the local $C^3$ regularity and inverse function theorem give $D,b\in C^1_{\rm loc}$, and substitution gives the two backward equations. Let $h=f$ at rate $\lambda_1$, or $h=g$ at rate $\lambda_2$. For $0<\epsilon<x<R$ and fixed $t$, stop the bounded discounted local martingale $e^{-\lambda s}h(X_s)$ at $t\wedge T_\epsilon\wedge T_R$. On compact intervals its coefficients and derivatives are bounded, so optional stopping is valid:
$$
h(x)=\mathbb E_x[e^{-\lambda(t\wedge T_\epsilon\wedge T_R)}h(X_{t\wedge T_\epsilon\wedge T_R})].
$$
For fixed $\epsilon,t$, send $R\to\infty$. Nonexplosion at the upper endpoint implies paths stopped before $T_\epsilon\wedge t$ have finite supremum almost surely. This is the usual exhaustion property of the regular one-dimensional diffusion, with no killing in the interior; in particular its stopped process cannot exit every compact interval by a finite-time oscillation. Bounded convergence gives the identical formula stopped at $t\wedge T_\epsilon$. Let $t\to\infty$. On $T_\epsilon=\infty$, the discount drives the remaining term to zero; otherwise path continuity gives the terminal value $h(\epsilon)$. Hence $h(x)=h(\epsilon)\mathbb E_x e^{-\lambda T_\epsilon}$. Finally $T_\epsilon\uparrow T$ as $\epsilon\downarrow0$, with $T=\infty$ on paths that never exit at zero. A finite increasing limit is precisely the accessible lower-boundary lifetime of the one-dimensional regular diffusion. Bounded convergence and $h(\epsilon)\to1$ now identify $h(x)$ with the claimed transform. In particular, the candidate conditions together with upper nonexplosion enforce positive-probability lower absorption because $h(x)>0$. The global boundedness of the profiles is essential, and no vanishing-at-infinity requirement has been silently added. This completes the proof.

For a single rate one cannot generally recover both coefficients: at rate one the two pairs $(D,b)=(1/4,-3/4),(1/2,-1/2)$ both give $f(x)=e^{-x}$ with almost-sure absorption. For two rates $1,3$, the profiles $f=e^{-x}$, $g=e^{-2x}$ give $v(y)=y^2$, $D=1/2,b=-1/2$. At rates $1,4$, those same spatial profiles instead give $D=1,b=0$: Brownian absorption with infinite mean. The latter is a control where the bounded-observation inversion still applies, but finite-moment inversion does not.

The elementary observables are bounded in $[0,1]$ and may also be interpreted as the indicators of hitting before independent exponential deadlines, averaged across repetitions. If observation is censored at a fixed horizon $H$, assigning zero to unreached paths gives a bias at most $e^{-\lambda H}$ in each Laplace transform. This addresses moment existence and observation truncation, not derivative-estimation stability or conditioning of an inversion from noisy data.

**Classical antecedents and scope.** The backward equations and first-hitting transform ratio are classical; see Pitman–Yor, *Hitting, occupation, and inverse local times of one-dimensional diffusions*, Bernoulli 9 (2003), 1–24, DOI 10.3150/bj/1068129008, especially equations (9), (17). Bal–Chou, *On the reconstruction of diffusions from first-exit time distributions*, arXiv:cond-mat/0310681, treat an inverse spectral problem based on the first exit distribution at one fixed start, with additional coefficient information. Keidar–Reuveni–Sokolov arXiv:2611.03831 formulate the inverse mean profile with fixed diffusivity. Here the two observations are entire spatial functions at distinct positive rates. The strictly nondegenerate chain-rule reconstruction and bounded converse are a useful alternative to the previous mean/variance result. No priority claim over classical inverse diffusion methods, finite-sample claim, or assertion of experimental stability is required or made.
