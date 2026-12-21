# Infinite clipped family third-log moment forces a diverging width correction

Work in the discrete fixed-\(N\) branching-selection model and hypotheses of [4238](../4238-unbounded-light-tail-upper/theorem.md): the finite nonempty family has \(1<\mathbb EJ<\infty\); its best displacement has integrable negative part; and the marked displacement tilt has an exponential moment, with finite positive critical tilt \(\theta\) and nonzero variance \(\sigma^2\). Let \(Y_i=\theta(v-X_i)\), let \(A=\sum_i e^{-(Y_i)_+}\) for one realized family, and put \(W=\log N+3\log\log N\), \(U_N=\sqrt{K/[\theta(v-v_N)]}\), \(K=\pi^2\sigma^2/2\). If \(\mathbb E[A(\log_+ A)^3]=\infty\), then \(W-U_N\to+\infty\). No one-child marginal, count-independence, sibling-independence or regular variation assumption is required. This is a sufficient condition for divergence, not a general heterogeneous-family equivalence or a rate.

Let \(V(t)=\mathbb E[A\,\mathbf1_{A\ge e^t}]/\mathbb EA\). Since \(0<A\le J\), this is a nonincreasing tail with positive finite denominator; its truncated third moment diverges by Tonelli. In particular \(V(t)>0\) for every finite \(t\).

## The repaired strip profile

Write x for strip coordinate, w for trial width, Z for the child distance increment at tilt a, and Lφ=E_Qa[e^{ζZ} φ(x+Z)]. Fix η small as in 4238; for the large-increment estimates below it can be chosen such that c>η for a fixed exponent c extracted from the jump exponential moment. Fix d large independently of D, the arbitrary positive desired width improvement. For w large put r=π/(w+d−D), a=σ²r²/2−C₁w⁻⁴, with C₁ large independently of D (for w sufficiently large depending on D). The sine tilt is as in 4238: LH_r(x−D)=ℓH_r(x−D), where H_r(t)=sin(rt)/r and e^γℓ≤1. Moreover L1−ℓ=O(w⁻²), and E_Qa[e^{ζZ}Z]=O(w⁻²).

Choose R>10(D+d+1), C≥1 and ε>0 as fixed by the following paragraph. Set b(t)=ε(1+t)V(2C(1+t))1_[R,T](t), tuning T so ∫tb(t)dt=D+d, possible by the divergent third moment. Let m=∫b≤(D+d)/R≤.1 and h(x)=∫(t−x)_+b(t)dt. Then h is linear on (−∞,R], zero on [T,∞), and h''=b a.e. Set B(x)=H_r(x−D)+h(x), u(x)=B(x)−e^{−η(x+d)}−e^{−η(w+d−x)}. On [−d/2,T], B=x+d−∫min(x,t)b(t)dt+o_w(1) uniformly; thus B≥d+.9x−o(1) for x≥0 there and ≥d/2−o(1) on the left pad. For x∈[T,w+d/2], B is the sine and ≥(2/π)min(x−D,w+d−x), hence ≥c min(x+d,w+d−x), using T≫D+d. Also B globally 1.1-Lipschitz. Thus all clipped-proxy positivity and log-derivative bounds in 4238 hold with uniform constants: u'/u<κ on both pads and the strip. Put f=1 to left, f=e^{−κx}u/u(0) on [0,w], f=0 to right, G=u(0)e^{κx}f. Then G≤u on [−d/2,w+d/2]. The far-left clipping bound uses |B(x)|≤d+1+1.1|x| for x≤0 (from B(0)=d+o(1)); the far-right one uses |B(x)|≤d+1.1|x−w| for x≥w. Hence the estimate of 4238 absorbs clipping into, say, half of the two negative exponential edge slacks, uniformly in D,T, by fixing d large first.


The lower bounds just described yield a constant \(c_d>0\) with the property below; it does not depend on the future displacement cutoff \(M\). Choose \(C\) large enough to guarantee \(e^{C(1+x)}g_x\ge4\) when \(g_x=c_d(1+x)e^{-\kappa x}\) and \(\kappa\le2\). Then pick \(\varepsilon>0\) small enough to absorb the two Taylor remainder estimates against the fixed fraction of tail loss and the left slack. 
**Saturation with a late cutoff.** Write \(A_M=\sum_{i:Y_i\le M}e^{-(Y_i)_+}\) for \(M\ge1\), without any lower displacement cutoff. For every finite family \(A_M\uparrow A\); hence dominated convergence (dominator \(A\le J\)) lets us take finite \(M\) so
\[
\mathbb E[A\,\mathbf1_{\{A_M<A/2\}}]
\le\tfrac12\mathbb E[A\,\mathbf1_{\{A\ge e^{C(1+2T)}\}}].
\]
Choose \(w\) sufficiently large relative to \(D,T,M\), also ensuring the uniform clipping/eigenvalue bounds and \(|\kappa-1|M\le1\). For \(0\le x\le2T\), every retained child satisfies
\[
f(x+Z_i)\ \ge\ c_d(1+x)e^{-\kappa x}e^{-(Y_i)_+}.
\]
Indeed, \(Z_i\le0\) uses the monotonicity of the clipped \(f\), proved by the padded logarithmic derivative inequality. If \(Z_i>0\), then \(0<Z_i=Y_i-a\le Y_i\le M\) because \(a>0\) for sufficiently large \(w\), and \(0\le x+Z_i\le2T+M\le w/2\). Apply \(u(x+Z_i)\ge c(1+x+Z_i)\), \(u(0)\le2d\), and \(e^{-\kappa Z_i}\ge e^{-1}e^{-Y_i}\). The asserted \(c_d\) only uses the uniform strip constants.

For each realized family the branching loss \(L_f=\sum_i f(x+Z_i)-[1-\prod_i(1-f(x+Z_i))]\) is always nonnegative. On the event \(E_x=\{A\ge e^{C(1+x)},\ A_M\ge A/2\}\) the sum is at least \(g_x A_M\ge g_xA/2\ge2\), so \(L_f\ge g_x A_M/2\ge g_x A/4\). Since \(x\le2T\), the choice of \(M\) implies
\[
\mathbb E[A\mathbf1_{E_x}]\ge\tfrac12\mathbb E[A\,\mathbf1_{\{A\ge e^{C(1+x)}\}}].
\]
Thus the scaled expected loss \(u(0)e^{\kappa x-\gamma}\mathbb E L_f\) is at least \(c'_d (1+x)V(C(1+x))\) for all \(x\in[0,2T]\), with \(c'_d>0\) independent of \(D,T,M,w\); the fixed positive \(\mathbb EA\) can be incorporated into that constant.


## The nonlinear comparison and uniform leakage

Put φ(x)=(1+x)V(C(1+x)). The repair residual is Lh−ℓh=(L1−ℓ)h+(E_Qa e^{ζZ}Z)h'+τ, with τ the averaged Taylor remainder. On |Z|≤x/2 and x≥0, for t between x and x+Z we have 2C(1+t)≥C(1+x), and 1+t≤1.5(1+x); hence b(t)≤1.5εφ(x), proving this part of τ≤C₀εφ(x). On |Z|>x/2 use b(t)≤ε(1+x+|Z|), yielding a bound Cε e^{−c x}, with c>η by the choice of η. On [0,2T] the first term is absorbed by part of the family loss and the second by part of the left slack, taking ε small independently of D. The terms involving h,h' are O_{D,T}(w⁻²) on [0,T] and zero later, absorbed by the remaining family loss since inf_[0,T] φ>0. On x>2T, h=h'=0 and the small-jump Taylor term vanishes because |Z|≤x/2 leaves the entire segment above T. The large-jump bound is absorbed by the same reserved left slack. In the notation of 4238, the unpruned linear mean is e^{γ−κx} LG/u(0). The allocated slacks and the scaled family loss give nonlinear Tf≤ f on [0,w], and trivially on x<0.

Integrated leakage constant independent of D,T: for y∈[0,T], |B(y)|≤T+2D+d≤w/2 for w eventually large relative to T,D, so G(y)≤C(1+w−y). For T≤y≤w the same follows from reflected sine; for y<0 from G(y)≤u(0)≤2d, and for y>w G=0. Exactly as in 4238, ∫(Tf−f)_+≤C_d e^{-w} and θ(v−v_N)≥a−C_d N e^{-w}. Use w=W; Ne^{−W}=(log N)^{−3}≤2W^{−3} eventually. Then expand: θ(v−v_N)≥K/W²+[2K(D−d)−C_*]/W³+O_D(W⁻⁴) with C_* independent of D. Since D arbitrary, W−U_N→∞.


## Consequences

If for a fixed \(M\) the number \(J_M\) of children with \(|Y_i|\le M\) satisfies \(\mathbb E[J_M(\log_+J_M)^3]=\infty\), then \(A\ge e^{-M}J_M\) gives the hypothesis. If instead the conditional mean intensity satisfies \(\mathbb E[\sum_i\delta_{X_i}\mid J]=J\mu\) for a fixed \(\mu\), then \(\mathbb E[A\mid J]=pJ\), with \(p=\int e^{-\theta(v-x)_+}\mu(dx)>0\). The function \(z(\log_+z)^3\), taken to be zero at zero, is convex and nondecreasing, so Jensen gives divergence when \(\mathbb E[J(\log J)^3]=\infty\). Thus within the matched class of [4249](../4249-pruned-log-moment-width/theorem.md), including the best-child negative-square and conditional pair bounds, \(U_N=W+O(1)\) holds if and only if \(\mathbb E[J(\log J)^3]<\infty\). Sufficiency is the distinct pruned-bridge proof there.

## Prior work

[Mallein, Habilitation §5.1 Eq. (5.2)](https://www.math.univ-paris13.fr/~mallein/publications/hdrBMallein.pdf#page=103) states the bounded-error conjectural denominator; [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Mallein](https://arxiv.org/abs/1503.03762) give leading results. Existing local 4230/v8 gives bounded-jump necessity; 4238 unbounded upper bound has no family-specific response. Targeted search did not locate this particular one-sided unbounded necessity. No external priority or peer-review claim.
Two fresh internal audits checked the uniform padded strip comparison, and an independent reconstruction confirmed the weighted saturation extension and its ordering of cutoffs. This is not external peer review.
