# Outer bound with unequal mode counts

**Proposed extension of the two-probe outer estimate.** This note uses the notation and the two dual estimates of [the outer proof](../2026-12-19-two-probes/outer.md). The external counts are $h\ge m>0$, in either temperature order. Let $n_A,n_B>0$ be the probe counts, labeled by limiting slope as in the outer proof, and let $n_-=\min(n_A,n_B)$, $n_+=\max(n_A,n_B)$. Put
$$
\alpha=\min(h,n_A),\qquad \gamma=\min(h,n_B),\qquad
T=\alpha+\gamma,\qquad R=\max(T,n_-).
$$
The generalized target, in units of $K_*$, is
$$
C=\max(m+T,\min(h+n_-,m+n_+))\ge m+R .
$$
Every outer sequence considered below obeys $\limsup P/(\delta^2 K_*)\le m+R$. This includes all sequences with $\max(|u|,|w|)/L\to\infty$, every escaping bias or offset, and all large or coalescent slopes excluded by the reduction below. Only bounded crossings with finite positive bias and $u,w=O(L)$ remain.

Use the outer proof's slope parameters $a\le b$, $p=1-a$, $q=1-b$, $\ell=|a|$, $n=|q|$ and $s=\ell+n$. Its offsets $u,w$ are unscaled. Its $M$ is the maximum of $x^3g(x)$ and $H(x)=g(x)^{-1/2}$. The edge capacities in its estimates (1) and (2) can be replaced by any upper bounds on the actual pair capacities. We may use $m$ on $HC$, $\alpha$ on $HA,AC$, $\gamma$ on $HB,BC$ and $n_-$ on $AB$. Bounding both external contact capacities by their values at the larger lead loses nothing needed here.

## 1. Slope reduction

If either probe slope diverges, price both probes equally at the remaining finite slope clamped to $[0,1]$, or at zero if both diverge. The costs of external edges to a diverging slope vanish. Each finite probe contributes at most its external capacity bound, because its price $t$ satisfies $t\le |a|$, $1-t\le |1-a|$ when $a$ denotes its slope. The common-price internal term is zero.

For finite slopes with $s\ge1$ take the common price $t$ satisfying
$$
0\le t\le\min(|a|,|b|),\qquad 0\le1-t\le\min(|1-a|,|1-b|).
$$
Every sum of one bound of each kind is at least one by the triangle inequality, the slope order, or $s\ge1$. Thus $t$ exists. The two probe costs sum to at most $T(t^2+(1-t)^2)\le T$.

Now $s<1$ implies $p,b,b-a>0$. Use prices $\chi_A=\ell$, $\chi_B=1-n$. The five costs beyond $HC$ sum to at most
$$
 W=\alpha(\ell^2+(1-\ell)^2)+\gamma(n^2+(1-n)^2)+n_-(1-s)^2.
$$
Indeed $p\ge1-\ell$, $b\ge1-n$, $b-a\ge1-s$, and zero price differences contribute nothing. If $W\le R$ the proof is complete. **Otherwise**
$$
 p\ge\alpha/T,\qquad b\ge\gamma/T. \tag{A}
$$
For $n_-\le h$, we have $n_-\le\min(\alpha,\gamma)$, so
$$
 2\alpha\ell(1-\ell)<n_-(1-s)^2\le\gamma(1-\ell)^2.
$$
This gives $p\ge1-\ell>2\alpha/(2\alpha+\gamma)>\alpha/T$. The other inequality follows by exchange. For $n_->h$ both exterior bounds equal $h$. If $s\ge1/2$ then
$$
 W\le 2h[1-s(1-s)] + n_-(1-s)^2
 \le R[1-s(1-s)+(1-s)^2]\le R
$$
because $\ell(1-\ell)+n(1-n)\ge s(1-s)$. Hence $s<1/2$ and (A) follows.

One can additionally retain the older uniform reduction $s\le1/4$ whenever $n_-\ge h$ by scaling the equal-exterior argument by $h$ and setting $N=n_-/h$. Its proof allows every real $N\ge1$. For $n_-\le h$, the earlier convex interpolation also gives $s\le1/9$. To see this let $0<s<1$ and use $\chi_A=t\ell/s$, $\chi_B=1-tn/s$. As in the outer proof define $F(z)=(tz/s)^3/z+(1-tz/s)^3/(1-z)$ with the continuous endpoint value. For fixed $t$, the contact sum is bounded by the convex function $\alpha F(\ell)+\gamma F(n)$, maximized at one of $(s,0),(0,s)$. At either endpoint the cost is at most $T$ if
$$
 F(s)+(1-t)^3/(1-s)=t^3/s+2(1-t)^3/(1-s)\le1,
$$
since the internal cost has weight $n_-\le\min(\alpha,\gamma)$. The minimum over $t$ is $2/(\sqrt{2s}+\sqrt{1-s})^2\le1$ for $1/9\le s<1$.

## 2. Escapes

Assume (A) and $s<1$. If $v\to\infty$ and all inverse temperatures have positive finite limits, give the bounded-chemical-potential-difference class of $H$ price zero and all others price one. All separating edges are inactive by the original proof. If $\beta_A\to0$ then $a<0$, $p>1$ and $\beta_B$ stays positive. At least one of $BC,HB$ is inactive because the two external chemical potentials diverge apart. If $BC$ is inactive the common probe price zero leaves at most $\alpha/p\le T$ beyond the inactive $HC$.

If $|\mu_B-\mu_H|\to\infty$, use the hot cut $\chi_H=0$, $\chi_A=\chi_B=\chi_C=1$. Only $HA$ could be active. Its slope gap $|a|$ stays positive. If its crossing logit diverges it is inactive too. Otherwise pass to a subsequence with bounded crossing logit $X=X_{HA}$. Replace each potential $\chi_i x_i$ in the original proof by $\chi_i(x_i-X)$ at this device. On $HA$ the bracket is now exactly a negative multiple of $x_A-x_H$ since the affine difference of the two shifted logits vanishes at that crossing and the coefficient from the price is $O(\lambda)$. The $HC$ and $HB$ crossing logits diverge, so they remain inactive under this bounded shift. To justify the last statement, $HB$ can be selected here specifically when $|\mu_B-\mu_H|\to\infty$ and $b$ stays positive, hence its crossing logit diverges. The positive range of $x_j-x_H$ has length $O(\lambda|X_{Hj}-X|)$ and the original exponential estimate applies. The integrated lower bound on the dual expression becomes $\lambda(v/3-X)I$ or greater. Since $X=O(1)$ and $v\to\infty$, the normalized power tends to zero.

For bounded $v$, if $|u|\to\infty$ then $HA$ is inactive. Pricing both probes at one costs at most $m+\gamma/b\le m+T$. If $|w|\to\infty$ use the common price zero and $m+\alpha/p\le m+T$. The same applies when $\ell\to0$ with a nonzero limiting $u$ or $n\to0$ with a nonzero limiting $w$, since the respective contact is inactive by the collapsing-slope estimate.

When $v\to0$, the argument of the original outer proof applies without change of order. For $u,w=O(L)$ use the cut $\{H,A\}\mid\{B,C\}$, whose crossing logits tend to zero. Otherwise pass to $\max(|u|,|w|)/L\to\infty$. Use the identity (3) of the original proof with the larger absolute offset to estimate $|I-I_{HC}|$ by a constant times $|I_{HB}|+|I_{AC}|$ plus $o(I)$. Its coefficients are bounded since $p,b$ have positive limits. On $HC,HB,AC$ one has $\int|j_{ij}|\le C_0(R_0 L)^2+D_{ij}/(R_0 L)$ for fixed $R_0>0$, with a finite constant depending on the fixed mode counts and slope limits. Choosing $R_0$ large gives $I=O(L^2)$ by absorption. Thus $P/\delta^2\to0$.

## 3. A weighted entropy estimate for separated offsets

It remains to take bounded offsets, $v\to v_0\in(0,\infty)$ and $\max(|u|,|w|)/L\to\infty$. Use the same scaled current limits $i,j,i_{ij}$ as the original proof, with $j=\lim (I-I_{HC})/\delta^2$. The bounds on their existence follow from nonzero gaps on $HC,HB,AC,AB$ and particle balance. If $j=0$ the direct-edge estimate suffices.

First let $k=\lim|w/u|$ be finite. Divide the hot identity (3) by $u\delta^2$. The result is
$$
 |i_{HA}|=r|i_{HB}|,\qquad r=\ell k/b .
$$
If $\ell>0$ the two crossing logits $X_{HA},X_{HB}$ stay bounded and the hot moment equation yields
$$
 X_{HA}i_{HA}+X_{HB}i_{HB}=v_0 j .
$$
The cost of the two hot contacts in units of
$(2\sqrt2/(3\sqrt{c M}))|v_0j|^{3/2}$
is therefore bounded below by
$$
 A=\sqrt{\frac{b}{\gamma(1+r)}}\left(\frac{\ell r\gamma}{b\alpha}\right)^{r/[2(1+r)]}. \tag{B}
$$
Indeed before dividing by these units, estimate (2) gives the cost factor
$$
 |i_{HB}|^{3/2}\left[\sqrt{b/\gamma}\,H(X_{HB})
       +r\sqrt{\ell r/\alpha}\,H(X_{HA})\right]
$$
in units $2\sqrt2/(3\sqrt c)$. Apply weighted AM-GM with weights $1,r$ and log-convexity of the even function $H$, assigning each crossing logit its current's sign. Then use $H(x)\ge |x|^{3/2}/\sqrt M$. For $r=0$ take $A=\sqrt{b/\gamma}$. This remains valid if $\ell=0$ because $u,w\to0$ and $X_{HB}\to v_0$.

For $k>0$, insert $\ell r/b=r^2/k$ into (B). With $t=r/(1+r)$, the binary weighted AM-GM inequality gives
$$
 A=\sqrt{\frac b\gamma}\,\sqrt{1+r}\,
 t^t(1-t)^{1-t}\left(\frac{\gamma}{\alpha k}\right)^{t/2}
 \ge \frac{\sqrt b}{\sqrt\gamma+\sqrt{\alpha k}}.
$$
Here $t^t(1-t)^{1-t}z^t\ge1/(1+1/z)$ follows by applying AM-GM to $1/(1-t)$ and $1/(zt)$ with weights $1-t,t$, or by continuity at the endpoints.

Apply the same argument to the cold contacts with $p,n$ in place of $b,\ell$, $\alpha,\gamma$ interchanged, and $1/k$ in place of $k$. Their normalized cost is at least
$$
 B\ge\frac{\sqrt{p k}}{\sqrt\gamma+\sqrt{\alpha k}}.
$$
The contact sets are disjoint. By (A),
$$
 A+B\ \ge\ \frac{\sqrt b+\sqrt{p k}}{\sqrt\gamma+\sqrt{\alpha k}}
 \ \ge\ 1/\sqrt T .
$$
At $k=0$ use just the hot estimate $\sqrt{b/\gamma}$. At $k=\infty$ use just the cold estimate $\sqrt{p/\alpha}$. Both suffice without any restriction on the other contact's limiting crossing.

Discard internal dissipation and include the direct edge of capacity $m$. Convexity gives
$$
 \liminf D/\delta^3\ge
 \frac{2\sqrt2\,v_0^{3/2}}{3\sqrt{cM}}
 \left(\frac{|i-j|^{3/2}}{\sqrt m}+
       \frac{|j|^{3/2}}{\sqrt T}\right)
 \ge \frac{2\sqrt2\,(v_0 i)^{3/2}}{3\sqrt{cM(m+T)}}.
$$
Together with $D\le(2/3)LI$, this bounds the separated contribution by $(m+T)K_*$. The previous slope-only cases use the possibly larger $m+R$ bound. No assumed signs of net link currents enter.

## Remaining regime

The only open part of this reduction is the compact dimensionless problem with $u,w=O(L)$ at finite positive limiting bias. By Section 1 one may restrict to $s\le1/9$ when $n_-\le h$ and $s\le1/4$ otherwise, always with (A). For $n_->h$ the outer coefficient allowance $m+R$ may be stricter than needed because the conjecture allows the full cut $\min(h+n_-,m+n_+)$.
