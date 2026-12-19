# A radius of 0.006 for the directional optimum

**Proposed local bound.** Under the model of the [directional heat paper](../2026-12-19-directional-heat/directional.md), take the stationary state $y_*=(v_*,a_*,b_*,d_*,e_*)$, prices $k_*=(A_*,B_*,C_*,D_*,\lambda_*)$ and power $P_{\rm d}$ certified there. Every feasible device, with all measurable doubly stochastic routings allowed, satisfies
$$
      P\le P_{\rm d}-.010\|y-y_*\|_2^2,\qquad
                      \|y-y_*\|_\infty\le .006 .
$$
At the center, equality still forces the thirteen sorted assignments almost everywhere. The cube is centered on the exact root. Each displayed decimal coordinate in [the root file](../2026-12-19-directional-heat/stationary.txt) differs by at most $10^{-22}$.

The two earliest price and occupation crossings can change order inside the cube. We estimate the benefit of changing the optimal assignment by charging each moved line crossing separately, even when the same two rows and columns exchange twice. This extends the [fixed-schedule method](../2026-12-19-basin/larger.md) to directional sorting.

## 1. Affine prices and the fixed assignment

Use the terminal order $H,A,B,C$, logits $z=(v+x/2,a+bx,d+ex,v+x)$ and occupations $f_i=F(z_i)$ with $F(s)=(1+e^s)^{-1}$. Set $h=y-y_*$ and $\rho=.006$. Use $k=k_*+Kh$ with the exact [decimal matrix](../2026-12-19-directional-heat/prices.txt) from the directional proof. Replace the hot price by
$$
 \widehat p_H=v-\lambda(2v+x)+2h_v K_5h,
 \qquad \tau=1+2h_v K_5h/v ,
$$
where $K_5$ denotes the fifth row of $K$. The other prices remain $A+Bx,C+Dx,0$ at $A,B,C$. Write $p$ for the resulting four prices. They and the logits are affine in $h$ at fixed $x$. On the cube $\lambda>0$ and $.999<\tau<1.001$.

Let $R_\sigma(h,x)=\sum_i p_i(f_i-f_{\sigma(i)})$. As in the directional paper, the maximum is obtained by matching increasing price and logit ranks. By probe balance and $Q\le Q_*$,
$$
 \tau(P-P_{\rm d})\le \lambda Q_*-\tau P_{\rm d}
                                +\int\max_\sigma R_\sigma(h,x)\,dx .
$$
First fix the maximizing assignment $\sigma_0(x)$ at the stationary center. Call this right side with $\sigma_0$ held fixed $J(h)$. Then $J(0)=0$, $\nabla J(0)=0$. Its Hessian at zero is the fixed-assignment Hessian using the original prices. Indeed the rescaling changes the fixed functional by
$$
          2h_v K_5h\,\left(I_H^{\rm fixed}(h)-P_{\rm d}/v\right),
$$
whose parenthesis vanishes at zero. The original fixed Hessian is $T^\top L''T$ with $T=\binom{I_5}{K}$, **less** the twelve projected boundary contributions of Section 3 of the directional paper. Here $L$ is the original maximized price functional at the root. The affine prices have the same gradients at the center as the original ones, so the same boundary formulas apply there.

## 2. Remainder on the fixed assignment

Regroup by columns, as in the stationary checker. For an assignment of column $j$ to row $i$, set $p=p_j-p_i$ in this paragraph and $z=z_j$. Its integrated term is $p(F(z)-\mathbf1_{x<0})$ with the step canceling after summation. Let $u=\nabla_h z$, $d=\nabla_h p$, $p_0=p(0,x)$, $\Delta=\rho\|u\|_1$ and let $G_k$ bound $|F^{(k)}|$ on the logits within $\Delta$ of their central value. Twice the absolute Taylor remainder through degree two is bounded pointwise by
$$
       \left( |p_0| G_3\,\Delta/3+\rho\|d\|_1 G_2\right)(u h)^2.     \tag{1}
$$
For $p_0$ use the cubic remainder of $F$. For $dh$ use its quadratic remainder after removing the constant and linear terms of $F$. For the nonintegral term $-\tau P_{\rm d}$, twice the absolute remainder is bounded by
$$
           \frac{4(.375)\rho\|K_5\|_1}{v_*(v_*-\rho)}h_v^2
$$
by the difference of $1/v$ from its central value.

On $[-60,60]$ the checker bounds the coefficient in (1) on cells of length at most .1, separately for each nominal interval. Enlarge the interval endpoints outward using their enclosures at the root. This is valid for the nonnegative quadratic charge even if adjacent cells then overlap. With $g=F(1-F)$ use $|F''|=g|1-2F|$ and $|F'''|=g|1-6g|$ on the interval of possible absolute logits. Integrate $(u h)^2$ exactly on the enlarged cells using the midpoint and the second central moment of a uniform interval. Thus off-diagonal matrix elements retain their signs.

Every logit intercept has magnitude at most two and every slope at least $1/2$. We have $|p_0|\le2(1+|x|)$ and $\|d\|_1\le5(1+|x|)$. Both derivative bounds can be replaced in the tails by $\exp(2-|x|/2)$. Since $\|u\|_1\le1+|x|$, on the two tails for all four columns together it suffices to add
$$
       48\rho e^2\int_{60}^{\infty}(1+x)^4 e^{-x/2}\,dx
$$
times the identity. The checker uses integration by parts for this term.

## 3. Allowance for moving the assignment

At each of the twelve cuts, one pairwise logit or price difference $a(h,x)$ vanishes at $x=c$ for $h=0$. Its slope in energy $s(h)$ retains its sign on the cube. Put $U=\nabla_h a(0,c)$, $s_{\min}=\inf|s(h)|>0$. Then
$$
      c(h)-c=-Uh/s(h),\qquad |c(h)-c|\le m=\rho\|U\|_1/s_{\min}.
$$
The $HC$ logit crossing is fixed at zero.

All resulting movement intervals are disjoint except possibly the first two, of types price and logit $HB$, and the next two, of types price and logit $AC$. For an isolated interval, agreement or disagreement of the central and moved ranks depends just on the single moving comparison. Where this comparison reverses, the assignment changes by one transposition. The reward difference is the magnitude of the corresponding price difference times the magnitude of the corresponding occupation difference. These pairs are the two tied rows and their assigned columns for a price cut, or the two tied columns and their assigned rows for a logit cut, using the assignment immediately left of the central cut.

For either exceptional pair of intervals the same two terminal names give the row pair and the column pair. This is checked on the central assignments. No third comparison can change throughout that pair's neighborhood. Reversing just one comparison changes the assignment by that same transposition, while reversing both restores it. Thus the benefit is bounded above by the **sum** of the transposition charges on each swept interval, regardless of any overlap or order reversal. This does not impose a fixed ordering of the two perturbed cuts. Outside the swept intervals all pairwise comparisons retain their signs.

For the transposition corresponding to a cut, denote the other affine difference by $b(h,x)$, a price difference for a logit cut and a logit difference for a price cut. On the swept interval bound the magnitude of the occupation difference by the magnitude of its logit difference times $G$, the maximum of $g$ on the hull of both possible logits there. Let $B_0$ bound $|b(h,c)|$ and $B_1$ bound $|\partial_x b(h,x)|$. The price or logit factor that vanishes at $c(h)$ has magnitude $|s(h)||x-c(h)|$. Therefore twice the integrated improvement charged to this cut is at most
$$
  2 |s(h)|G\int_0^\ell(\ell-r)(B_0+B_1 r)\,dr
       \ \le\ \frac{G(B_0+B_1 m/3)}{s_{\min}}(Uh)^2,\qquad
                          \ell=|c(h)-c| .                         \tag{2}
$$
For a price cut we may also bound the occupation difference directly throughout the movement interval and use the smaller of this bound and $G(B_0+B_1 m/3)$ in (2).

For comparison, the boundary contribution removed in Section 1 has the same quadratic form $(Uh)^2$. Its coefficient at a logit cut is the central absolute price difference times $g$ of the common logit divided by $|s(0)|$. At a price cut it is the central absolute occupation difference divided by $|s(0)|$. These are the coefficients from differentiating the adjacent tied rewards in the directional proof.

## 4. Matrix test and replay

Combining the fixed Hessian, remainder bounds and (2) gives $2\tau(P-P_{\rm d})\le h^\top A h$. The [checker](radius.py) imports the interval arithmetic, central assignment and sign tests of the [directional checker](../2026-12-19-directional-heat/verify.py). For each of sixteen orthants up to common sign reversal it takes the worst endpoint in each quadratic term, after a common symmetric hull. Exact positive elimination pivots for the negative of that endpoint matrix less $.02002 I_5$ imply $h^\top A h\le-.02002\|h\|_2^2$. Since $\tau<1.001$, the claimed penalty follows.

Run **python3 -B radius.py** with Python 3.11 or newer and assertions enabled. The directional heat and reciprocal local directories must be neighboring studies. For a separate copy set TRANSPORT_ROOT to the parent of both directories. The checker uses only the standard library. Its [output](radius.txt) includes rounded diagnostics. This is an AI-assisted proof proposal for independent review.
