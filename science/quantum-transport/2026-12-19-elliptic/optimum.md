# The exact power fraction at every rational switch order

**Proposed theorem.** Let $R_n$ be the optimal mass-to-width ratio of a real rational probability of degrees at most $2n$ in the switch problem, $n\ge2$. Set
$$
 r=\sqrt{n/2},\qquad X=2\pi r=\pi\sqrt{2n},\qquad q=e^{-X},
 \qquad H(q)=1+24\sum_{d\ge1,\ d\ {\rm odd}}\frac{d q^d}{1-q^d}.
$$
Then the exact optimum is
$$
 \boxed{\displaystyle R_n=\frac{H(q)-X q H'(q)}{H(q)^2}.} \tag{1}
$$
In particular, the loss and its prefactor are
$$
 1-R_n=24(1+X)e^{-X}+O((1+X)e^{-2X}).
$$
The exact switch coefficient at determinant pole budget $2n$ or $2n+1$ is $2K_*R_n$ in the preceding switch model. The loss formula refines the leading logarithmic pole law. If $L=\log(1/\varepsilon)$, $b=\log L+\log24$, the least scalar order with $R_n\ge1-\varepsilon$ satisfies
$$
 n_\varepsilon=\frac{(L+b)^2+2(b+1)}{2\pi^2}+O(1).
$$
The bounded error allows for integer rounding. Indeed the corresponding continuous threshold in $X$ is $L+b+(b+1)/L+O(b^2/L^2)$ by taking logarithms, and the leading loss function decreases strictly there. The same expansion bounds the integer threshold by testing the two sides of this continuous threshold with an error of order $b^2/L^2$ in $X$ before rounding.

The proof builds on *An elliptic formula for the optimal alternating height*. A differential with double poles measures the missing power. Its endpoint poles cancel an explicitly known rational term. This produces a second period identity on the very same family of curves, and both periods reduce to derivatives of the first ones.

## Conventions and an equivalent formula

Write $K(m),\mathsf E(m)$ for the complete elliptic integrals with parameter $m$, with
$$
 K(m)=\int_0^{\pi/2}(1-m\sin^2 t)^{-1/2}dt,\qquad
 \mathsf E(m)=\int_0^{\pi/2}(1-m\sin^2 t)^{1/2}dt.
$$
For the unique $m\in(0,1/2]$ with $K(1-m)/K(m)=r$, the answer equivalently reads
$$
 \boxed{\displaystyle
 \frac{R_n}{\pi}=\frac{r}{(2-m)^2}\left[
 2-3m+(2-m)\left(\frac{\mathsf E(1-m)}{K(1-m)}-
                       \frac{\mathsf E(m)}{K(m)}\right)\right].} \tag{2}
$$
For example $m=1/2$ at order two, giving $R_2=2\pi/9$ directly.

Use the height paper's optimizer, normalized to mean zero and $\sqrt3\sigma=1$. Write $W=Q^2/(P^2+Q^2)$, $R=1-2W$, $B=z^2-1$, $\kappa=2\tau_n$ and $w=\kappa^2$. Thus $R(z)$ is a rational function, while $R_n$ is a scalar. We have
$$
 \int_0^\infty B(x)(1-R(x))\,dx=-\tfrac43 R_n. \tag{3}
$$
Indeed the full mass of the even $W$ is $2R_n$ and its second moment is $2R_n/3$.

## A holomorphic combination on the quadrant

Use the curve, differential and marked sections of the height paper,
$$
 y^2=B^2u^2+\frac{\kappa^2}{4}(u^2-1)^2,\qquad
 \omega=\frac{du}{iy},\qquad
 p_0=(1,B),\qquad p=(T,TBR).
$$
Here $T=\lambda\Delta^\#/\Delta$, $\lambda=e^{i(n-1)\pi/2}$, and $TBR$ is regular everywhere in the first quadrant, including at zeros of $T$. Introduce
$$
 \eta=\left(\frac{y^2}{u^2}-B^2\right)\omega
      =\frac{\kappa^2}{4}(u-u^{-1})^2\omega,
 \qquad
 \widetilde\eta=\frac{\kappa^2}2(u^2-1)\omega.
$$
On each fiber $yy_u=B^2u+\kappa^2u(u^2-1)/2$. Consequently
$$
 \widetilde\eta=\eta-d_u(i y/u),\qquad
 \Omega(z):=\int_{p_0}^p \widetilde\eta
 =\int_{p_0}^p\eta+iB(1-R)
$$
whenever $T\ne0$. The first expression for $\Omega$ is regular at all zeros of $T$, including multiple zeros. Use the original path class near infinity, the arc with total angle $(n-1)\pi/2$ followed by a short final segment, on the sheet $y/(Bu)\to1$.

The only poles of $\widetilde\eta$ on a nonsingular fiber are double poles above infinity. Their residues vanish by the even power expansion in $1/u$. Thus the path transport and monodromy argument in the height paper applies. Paths may detour around the poles without any additional period from small loops. The endpoint does not meet infinity since $T$ is holomorphic in the upper half-plane. This gives a single-valued holomorphic function on the open quadrant, with continuation at nonsingular boundary fibers. On the large arc $\widetilde\eta=O(|z|^{-2})$ along the chosen integration path. Thus $\Omega=O(|z|^{-2})$ uniformly.

## The two boundary values

On the imaginary axis $R(iv)$ is real wherever finite. For large $v$ use the involution $(u,y)\mapsto(\lambda^2\bar u,\lambda^2\bar y)$ of the height paper. It pulls $\eta$ back to $-\bar\eta$. The terminal small arc in the fixed locus therefore contributes zero real part. On the initial circular arc $u=e^{it}$ the differential is
$$
 \eta=B\left(\sqrt{1-(w/B^2)\sin^2t}
              -\frac{1}{\sqrt{1-(w/B^2)\sin^2t}}\right)dt.
$$
Consequently
$$
 \operatorname{Re}\Omega(iv)
 =(n-1)(1+v^2)\big[K(w/(1+v^2)^2)-\mathsf E(w/(1+v^2)^2)\big]. \tag{4}
$$
Both sides are real analytic on the whole positive imaginary axis. The left side uses the regularized function at any zero of $T$. Hence agreement near infinity proves (4) everywhere along that axis.

On the positive real axis put $a=\sqrt{1-\kappa}$, $b=\sqrt{1+\kappa}$. For $x>b$ the integral of $\eta$ alone is real, using the same phase $t(x)$ and circular arc as in the height proof. Near $b$ substitute $\sin t=(B/\kappa)\sin s$ with $s(x)=2\arctan(Q/P)$, continuing through the transition region $a<x<b$. This gives
$$
 \int_{p_0}^{p}\eta
 =\kappa\int_0^{s(x)}
 \left(\sqrt{1-M\sin^2s}-\frac{1}{\sqrt{1-M\sin^2s}}\right)ds,
 \qquad M=B^2/w.
$$
This expression is regular through $b$ and through $B=0$ by the same endpoint inequalities as in the height proof. Near $a$, $s(x)>\pi/2$. Split at $\pi/2$ and reflect the final portion. The result is $2\kappa[\mathsf E(M)-K(M)]$ minus a regular integral to $\pi-s(x)$. Reversing the sine substitution on the latter integral gives the circular-arc formula for $\eta$ up to the unwrapped $t(x)$. It stays real and regular all the way down to zero, since $|t(a)|<\pi/2$ and $|B|>\kappa$ inside.

For $x<a$ the parameter $M>1$ is reached from below the real $M$ axis. On that bank,
$$
 \operatorname{Im}[\mathsf E(M-i0)-K(M-i0)]
 =\int_{\sin^2 s>1/M}\frac{M\sin^2s}{\sqrt{M\sin^2s-1}}\,ds
 =\sqrt M\,\mathsf E(1-1/M),
$$
where the interval of integration is inside $[0,\pi/2]$ and $\cos s=\sqrt{1-1/M}\sin v$ in the last step. The only finite singularity needed in this continuation is logarithmic at $a$, allowing the same vanishing indentation. We conclude
$$
 \operatorname{Im}\Omega(x)=B(1-R(x))+
 \mathbf 1_{x<a}\,2(1-x^2)\mathsf E\big(1-w/(1-x^2)^2\big). \tag{5}
$$

Equate imaginary parts of $\int_0^\infty\Omega(x)dx=i\int_0^\infty\Omega(iv)dv$. From (3)–(5),
$$
 \frac43 R_n=2\mathcal C(w)-(n-1)\mathcal D(w),\tag{6}
$$
where
$$
 \begin{aligned}
 \mathcal C(w)&=\int_0^{\sqrt{1-\sqrt w}}
 (1-x^2)\mathsf E\left(1-\frac{w}{(1-x^2)^2}\right)dx,\\
 \mathcal D(w)&=\int_0^\infty
 (1+v^2)\left[K\left(\frac{w}{(1+v^2)^2}\right)
             -\mathsf E\left(\frac{w}{(1+v^2)^2}\right)\right]dv.
 \end{aligned}
$$

## Eliminating the two new periods

Write $\mathcal A,\mathcal B$ for the first-kind integrals in (8) of the height paper, now regarded as functions of $0<w<1$. Differentiating the complete integrals shows
$$
 \mathcal C'=\tfrac12\mathcal A+w\mathcal A',\qquad
 \mathcal D'=\tfrac12\mathcal B+w\mathcal B'. \tag{7}
$$
For example if $k=w/y^2$, differentiation in $w$ of $y(K(k)-\mathsf E(k))$ gives $(K(k)/2+kK'(k))/y$. Differentiation of $y\mathsf E(1-k)$ gives $(K(1-k)/2-kK'(1-k))/y$. These follow from $2k\mathsf E'(k)=\mathsf E(k)-K(k)$ and $2k(1-k)K'(k)=\mathsf E(k)-(1-k)K(k)$. The moving endpoint terms for $\mathcal C'$ and $w\mathcal A'$ agree, since $y=1-x^2=\sqrt w$ there and $\mathsf E(0)=K(0)$. Differentiation on compact parameter intervals is justified by smoothness and integrable $O(v^{-2})$ tails.

Set $\theta=w\,d/dw$. For any solution $Y$ of the height equation
$$
 \theta^3Y=w(\theta+1/4)(\theta+1/2)(\theta+3/4)Y
$$
define
$$
 J[Y]=\theta^2Y-w(\theta^2+\theta/2+3/16)Y,
 \qquad G[Y]=wY+\tfrac{16}3J[Y].
$$
The polynomial identity
$$
 (s+1/4)(s+1/2)(s+3/4)-(s+1)(s^2+s/2+3/16)=-3/32
$$
gives $J[Y]'=-3Y/32$, so $G[Y]'=Y/2+wY'$. There are no integration constants in
$$
 \mathcal C=G[\mathcal A],\qquad \mathcal D=G[\mathcal B].
$$
Indeed at $w\downarrow0$, $\mathcal D\to0$ and $\mathcal C\to2/3$ by dominated convergence, using $\mathsf E(1)=1$. Meanwhile $\mathcal B$ is regular at zero and $\mathcal A=(\log(1/w))^2/16+O(1+\log(1/w))$, by the height paper. Since $J[Y]'=-3Y/32$ is integrable at zero, $J[Y]$ has a finite limit there. Equivalently
$$
 (1-w)\theta^2Y-(w/2)\theta Y=J[Y]+(3w/16)Y .
$$
In the variable $t=\log(1/w)$ the coefficient of the first derivative is integrable at infinity. The integrating factor is bounded above and away from zero, so $dY/dt=O(1+t)$, whence $d^2Y/dt^2\to J[Y]\,(0)$. Its limit is twice the leading quadratic coefficient, namely $1/8$ for $\mathcal A$ and zero for $\mathcal B$. This proves the constants.

Put $f=\sqrt{1-m/2}\,K(m)$ and $h=\sqrt{1-m/2}\,K(1-m)$, using $w=16m^2(1-m)/(2-m)^4$. By the height paper $\mathcal B=f^2$, $\mathcal A=h^2-f^2/2$. Let $Y=2\mathcal A-(n-1)\mathcal B=2h^2-nf^2$. At the selected parameter $Y=0$, so (6) gives $R_n=4J[Y]$. Both $f$ and $h$ obey
$$
 \theta^2 f=\frac{w}{2(1-w)}\theta f+\frac{3w}{64(1-w)} f
$$
and the identical equation for $h$. Substitution cancels the first-derivative term in $J[Y]$, yielding
$$
 R_n=16(1-w)\left[(\theta h)^2-r^2(\theta f)^2\right].\tag{8}
$$
The Wronskian is $f\theta h-h\theta f=-\pi/(8\sqrt{1-w})$. This follows by the second-order equation, with the constant fixed by $f\to\pi/2$ and $h=\log(1/w)/4+O(1)$, or by the classical Legendre relation. Factor the difference of squares and use $h=rf$ at the selected point to obtain
$$
 R_n=\frac{\pi^2}{4 f^2}-4\pi r\sqrt{1-w}\,\theta\log f. \tag{9}
$$
Now $\sqrt{1-w}\,\theta=m(1-m)(2-m)^{-1}d/dm$. Substituting and using
$K(m)\mathsf E(1-m)+K(1-m)\mathsf E(m)-K(m)K(1-m)=\pi/2$
gives (2).

## A series with only exponentially small arguments

In this paragraph let $r=h/f$ vary continuously with $w$. Define $D=\pi^2/(4f^2)$ and $q=e^{-2\pi r}$. The Wronskian gives $\theta\log q=D/\sqrt{1-w}$. Hence (9) is
$$
 R_n=D+X q\,dD/dq,\qquad X=2\pi r.
$$
Use the classical Jacobi parameterization with nome $q_0=\sqrt q$,
$K(m)=(\pi/2)\vartheta_3(0,q_0)^2$ and $1-m=\vartheta_4(0,q_0)^4/\vartheta_3(0,q_0)^4$. It gives
$$
 D^{-1}=\tfrac12\big(\vartheta_3(0,q_0)^4+\vartheta_4(0,q_0)^4\big).
$$
The average retains just the even exponents of the four-square generating series. By Jacobi's four-square theorem the coefficient of $q_0^{2j}=q^j$ for $j\ge1$ equals $8\sum_{d\mid 2j,\,4\nmid d}d=24\sum_{d\mid j,\,d\ {\rm odd}}d$. This proves $D^{-1}=H(q)$ and (1). All series are absolutely convergent, and $H(q)=1+24q+O(q^2)$ gives the stated loss immediately.

## Two finite-order consequences

**Only two possible integers.** Define $U_n=24(1+X_n)e^{-X_n}$, $X_n=\pi\sqrt{2n}$. Then for every $n\ge2$,
$$
 U_{n+1}<\frac{U_n}{(1+25e^{-X_n})^2}\le 1-R_n\le U_n.
$$
In particular, find the least $N\ge2$ with $U_N\le\varepsilon$. The exact required scalar order is either $N$ or $N-1$ if the latter is admissible. A single evaluation of the convergent series at the lower candidate resolves the choice.

To prove the inequalities let $h=H-1$, $g=qH'$. Since the coefficient of $q^j$ in $h$ lies between 0 and $24j^2$ and the first is 24, we have
$$
 24q\le h\le g\le24q\frac{1+4q+q^2}{(1-q)^4}\le24q(1+10q)\le25q
$$
for $q\le1/500$. The penultimate inequality follows by multiplication. Now $1-R_n=h/(1+h)+Xg/(1+h)^2$. The upper bound follows from $h,g\le24q(1+10q)$ and $h\ge24q$, and the lower bound follows by the opposite estimates. Finally $X_{n+1}-X_n=2\pi^2/(X_n+X_{n+1})>4/X_n$ for $n\ge2$. Integrating $x/(1+x)$ therefore gives $\log(U_n/U_{n+1})>3/X_n>50e^{-X_n}$, proving strict separation.

**Diminishing returns.** The extension of (1) to real $n\ge2$ is strictly increasing and strictly concave. In particular every additional pole pair gives a smaller gain than the preceding one. Let $A(X)=H(e^{-X})$, $D(X)=1/A(X)$. Write $M_j=(-1)^j A^{(j)}(X)$ for $j=1,2,3$. These are ordinary positive moments of a discrete measure of total mass $h=A-1\le25q\le1/20$, omitting the constant term. By Cauchy–Schwarz and the nonnegative covariance of the first and second powers,
$$
 M_1^2\le h M_2,\qquad M_1 M_2\le h M_3.
$$
Consequently $D''=(2M_1^2-A M_2)/A^3<0$ and
$D'''=(A^2 M_3-6A M_1 M_2+6M_1^3)/A^4>0$, since $A>6h$. Now $R=D-X D'$ so its first two derivatives in $n$ are $-\pi^2D''$ and $-\pi^4 D'''/X$, respectively. This proves both claims.

## Exact integer checks

The accompanying `series.py` uses only the Python standard library. It verifies that the series values lie in all nineteen intervals independently certified from polynomial equations at orders 2 through 20. It also computes sharp integer budgets for several relative losses, for example 42 determinant poles at $10^{-6}$, 120 at $10^{-12}$ and 288 at $10^{-20}$.

The script encloses $X$ by alternating Machin sums and integer square roots. It bounds the exponential after division of $X$ by a power of two to put the argument in $[0,1]$. It sums 100 positive Taylor terms, bounds the tail by twice the first omitted term, takes reciprocals and squares repeatedly. The coefficients of $H$ and $qH'$ at degree $j\ge1$ are at most $24j^3$. Their tails after degree $J$ are at most $48(J+1)^3 q^{J+1}$ since successive terms in the majorant have ratio at most $8/500$. All rounding is outward at scale $10^{125}$. The reported thresholds verify the inequality on both sides of each integer cutoff. This computes the optimal coefficient and required count. It does not by itself construct the filter polynomials.
