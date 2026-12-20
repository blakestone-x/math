# A quadratic equivalence between exchange and worst-case waiting

**Supplement to relativity.md.** We strengthen the stability bounds for concave clocks. All constants below depend only on dimension unless indicated. We use the definitions and proofs of the companion note.

Let $D\ge2$, $d=D-1$. Take any proper cone $K$ and let
$$
\Delta=\sup_{x\in\operatorname{int}K} P_2(x)/P_2^L(D)-1,\qquad
E(T)=\sup_{T(a)=T(b)=1}
\left|\log\frac{T(2a+b)}{T(a+2b)}\right|.
$$
Here $P_k$ is the probability of total order for $k$ independent uniform sites in an interval, and $T_V(x)=V(x)^{1/D}$ for the interval volume $V$.

**Theorem.** There are dimensional constants $0<c_D\le C_D<\infty$ such that
$$
c_D E(T_V)^2\le\Delta\le C_D E(T_V)^2 . \tag{1}
$$
For any continuous concave degree-one homogeneous clock positive precisely on the interior and zero on the boundary, and each fixed integer $k\ge2$,
$$
\sup_x |P_k(x)/P_k^L(D)-1|\le C_{D,k} E(T)^2. \tag{2}
$$
In particular (1) holds up to a change of constants if $E(T_V)$ is replaced by the infimum of $E(T)$ over all these concave clocks. No uniformity in unbounded $k$ is asserted. A concave homogeneous positive clock is superadditive, hence monotone. The volume clock is concave by interval inclusion under addition and Brunn–Minkowski.

## 1. Removing a logarithmic loss

Put $\epsilon=E(T)>0$ and assume it is sufficiently small. The case $\epsilon=0$ follows from Theorem 1 of the companion, and large $\epsilon$ needs only $P_k\le1$. Choose any two boundary vectors $p,q$ spanning a plane through the interior as in that note. Define
$$
G(s)=\log T(e^s p+q)-s/2,\qquad
\delta_n=2\log\frac{1+3^{-n}}{1-3^{-n}},\quad n\ge1 .
$$
Steps 1–2 of Theorem 2 there give, uniformly over all such sections and $s$,
$$
|G(s+\delta_n)-G(s)|\le10\epsilon,\qquad
|G(s+u)-G(s)|\le C\eta\quad(|u|\le6),\quad
\eta=\epsilon\log(e/\epsilon).
$$
We first show that the local Lipschitz constant of $G$ is $O(\sqrt\eta)$. The function
$$
f(t)=T(e^s t p+q)/T(e^s p+q)
$$
is concave and differs from $\sqrt t$ by $O(\eta)$ for $1/2\le t\le2$, by the oscillation bound. At $t=1$ the two difference quotients at distance $\sqrt\eta$ thus bound its one-sided derivatives between $1/2\pm C\sqrt\eta$. It follows that $|G'(s)|\le C\sqrt\eta$ wherever it exists. The original $1/2$-Lipschitz bound gives absolute continuity, proving the assertion.

Use actual calibrated ticks now, rather than their boundary limits. Set $y(s)=e^{s/2}p+e^{-s/2}q$ with reading $e^{G(s)}$. In the exchange test use $a=e^{-G(s)}y(s)$ and $b=e^{-G(s+h)}y(s+h)$ for $1\le h\le2$. Put $z=G(s+h)-G(s)$. For a combination $A a+B b$ with positive coefficients the log reading is
$$
-G(s)+\tfrac12\log[(A+B e^{h/2-z})(A+B e^{-h/2-z})]
+G\left(s+\log\frac{A+B e^{h/2-z}}{A+B e^{-h/2-z}}\right).
$$
Subtract the expressions for $(A,B)=(2,1),(1,2)$. At $z=0$ the logarithms before the final $G$ cancel. Their difference has derivative $\beta(h)=3/(5+4\cosh(h/2))$ in $z$ there. Taylor's remainder is $O(\eta^2)$. Replacing $z$ by zero inside the arguments of $G$ costs $O(\eta^{3/2})$ by the improved Lipschitz bound. Both errors are $O(\epsilon)$. Thus
$$
\beta(h)(G(s+h)-G(s))+G(s+u(h))-G(s+v(h))=O(\epsilon),
$$
where $u(h)=\log((2+e^{h/2})/(2+e^{-h/2}))$ and $v(h)=h-u(h)$. The derivatives of $u,v$ are strictly positive on $[1,2]$, as is immediate from the original log-ratio formula for either ordered pair.

Integrate against a fixed nonnegative smooth weight compactly supported in $(1,2)$ normalized to give $\int w\beta=1$. Changing variables separately in the three translated terms gives
$$
G(s)=S(s)+O(\epsilon),\qquad S(s)=\int L(t)G(s+t)\,dt,
$$
with a fixed smooth signed kernel $L$ supported in $[0,2]$ and $\int L=1$. Write $M=\sup_{s,|h|\le1}|G(s+h)-G(s)|$. Then $\|S''\|_\infty\le 2\|L''\|_1 M$ by subtracting $G(s)$ inside the second derivative. Also $|S(s+\delta_n)-S(s)|\le10\|L\|_1\epsilon$. By Taylor's theorem
$$
M\le C\epsilon+\|S'\|_\infty
\le C\epsilon+10\|L\|_1\epsilon/\delta_n+\|L''\|_1 M\delta_n.
$$
Choose one fixed $n$ with the last coefficient at most $1/2$. This proves $M\le C'\epsilon$, and hence $|G(t)-G(0)|\le C'\epsilon(1+|t|)$. Steps 2–4 of Theorem 2 in the companion now apply with $\epsilon$ replacing $\eta$. In particular for every endpoint $x$ there is a section $B$ centered at its centroid $x$ satisfying
$$
(1-C_D\epsilon)E\subset B\subset (1+C_D\epsilon)E \tag{3}
$$
for an ellipsoid $E$, with dilations centered at $x$. In the section's covariance normalization the inner and outer radii about $x$ are bounded away from zero and infinity in terms of dimension.

## 2. Why the probability changes only to second order

Take coordinates $x=(1,0)$ at a section as in (3). A further linear change in its transverse coordinates gives
$$
(1-\tau)U\subset B\subset(1+\tau)U,\qquad |B|=|U|,\qquad \tau=C_D'\epsilon,
$$
where $U$ is the unit ball in $\mathbb R^d$. Indeed the centroids of $E,B$ differ by $O_D(\epsilon)$ by boundedness and the volume of the shell in (3). Send the centered shape of $E$ to $U$ by a bounded linear transformation and rescale by $1+O_D(\epsilon)$ to match volume.

Write $F$ for the indicator of the cone over $U$, and $R$ for the indicator of the cone over $B$ minus $F$. At height $0\le h\le1$, $R$ has zero integral over transverse coordinates, absolute integral at most $C_D\tau h^d$ and support in the shell of radii $h(1\pm\tau)$. We claim at $x=(1,0)$ for each fixed $j\ge2$,
$$
(F+R)^{*j}(x)=F^{*j}(x)+O_{D,j}(\tau^2). \tag{4}
$$
All convolution factors can be cut off at heights above one. For $j\ge3$ each term with two or more $R$ factors has the asserted bound by taking two $L^1$ norms, one supremum norm and the remaining $L^1$ norms. For $j=2$, the two shells of $R(y),R(x-y)$ overlap only for $|h-1/2|\le C\tau$. The same height restriction applies to the single-$R$ term after transverse integration because $F(x-y)$ is constant on each shell outside that range. Both terms cost $O_D(\tau^2)$.

For $j\ge3$ use that $F^{*(j-1)}(x-y)$ for $y=(h,w)$ is a dimensional constant depending also on $j$ times
$$
((1-h)^2-\|w\|^2)_+^{D(j-2)/2}.
$$
This follows from homogeneity and determinant-one Lorentz symmetry of convolution. The function is uniformly Lipschitz in $\|w\|$ on the relevant bounded set since the exponent is at least one. Subtract its value at radius $h$ inside the single-$R$ integral. The cancellation leaves $O_{D,j}(\tau^2)$. This proves (4). The identity $P_k(x)=k! (F+R)^{*(k+1)}(x)/((F+R)^{*2}(x))^k$ proves (2), since the corresponding Lorentz values are fixed positive numbers.

## 3. A uniform upgrade from volume to radial error

For the reverse bound we use (9) of the companion. It gives relative symmetric-difference error at most $\kappa=C_D\sqrt{\Delta}$ from a volume-matched ellipsoid in **every** bounded transverse section, for small positive $\Delta$. It is essential to use more than a single section. If $\Delta=0$, Theorem 3 of the companion already gives the conclusion. We prove that in any one section, after sending its approximating ellipsoid to the unit ball, the error in radial distance is $O_D(\kappa)$.

Write $U$ for the unit ball and $B$ for this normalized body. The elementary missing-cap estimate of the companion gives
$$
\eta=\sup_{\|p\|=1}|\rho_B(p)-1|\le C_D\kappa^{2/(d+1)},
$$
where $\rho_B$ is radial distance from the origin. Suppose $\eta>0$ and choose $p$ achieving it. For $0<t\le1$ put $\beta_t=(1-t^2)/(1+t^2)$ and consider the projective transformation
$$
P_t(rp+w)=\frac{r-\beta_t}{1-\beta_t r}p+
\frac{\sqrt{1-\beta_t^2}}{1-\beta_t r}w,\qquad w\perp p .
$$
It preserves $U$, fixes $p$, and $P_tP_s=P_{ts}$ wherever defined. It is induced by an invertible linear transformation in homogeneous coordinates. Thus $B_t=P_t B$ is an affine realization of another bounded transverse section whenever the denominator is strictly positive on $B$.

Consider $t=1,1/2,1/4,\ldots,t_*$ down to the smallest dyadic $t_*\ge A\sqrt\eta$, for a large fixed $A$. Assume $\kappa$ so small that $A\sqrt\eta<1$. Then $1-\beta_t r\ge c t^2$ on $(1+\eta)U$ and
$$
1-\|P_t z\|^2
=\frac{(1-\beta_t^2)(1-\|z\|^2)}{(1-\beta_t\,p\cdot z)^2}.
$$
The images of boundary points of $B$ therefore have squared radii within $C\eta/t^2$ of one. The image contains zero since $\beta_t p$ is interior to $B$. All the $B_t$ are within a fixed small radial tolerance of $U$ by choosing $A$ large.

Let $E_t$ be an approximating ellipsoid of $B_t$, with $E_1=U$. Its relative volume error is at most $\kappa$. Each $E_t$ is itself close to $U$ by the same missing-cap estimate applied in coordinates sending $E_t$ to a ball. To see that these affine changes have bounded distortion, the estimate sandwiches $B_t$ between two dilations of $E_t$ by $1\pm O_D(\kappa^{2/(d+1)})$ about the center of $E_t$. The widths of $B_t$ are uniformly bounded above and below. Hence so are the axes of $E_t$, and radial closeness follows from support bounds. In particular, these ellipsoids can all be kept inside $1.05U$ and contain $0.95U$ by first choosing $A$ and then decreasing $\kappa$.

For adjacent scales $t,t/2$ the ellipsoids $P_{1/2}E_t$ and $E_{t/2}$ have symmetric-difference volume at most $C_D\kappa$ because $P_{1/2}$ has bounded Jacobian on $1.05U$ and maps $B_t$ to $B_{t/2}$. The image of an ellipsoid is an ellipsoid here, by transforming its quadratic inequality with a denominator of fixed sign and using boundedness. Both ellipsoids contain a fixed central ball and lie in a bounded ball. Their radii on the $p$-axis thus differ by at most $C_D\kappa$. Indeed zeroth, first and second moments differ by this order. Centroid and covariance then differ by the same order. An ellipsoid with centroid $a$ and covariance $\Sigma$ has equation $(z-a)^\top\Sigma^{-1}(z-a)\le d+2$. The axes and central inradii bounds keep its positive intersection with a unit ray Lipschitz in these coefficients.

Set $r_t=\rho_{E_t}(p)$. On the axis, $P_t$ is the scalar fractional linear map $f_t(r)=(r-\beta_t)/(1-\beta_t r)$. We have proved
$$
|r_{t/2}-f_{1/2}(r_t)|\le C_D\kappa .
$$
The inverse $f_t^{-1}(s)=(s+\beta_t)/(1+\beta_t s)$ has derivative bounded by $4t^2$ for $s\ge0$. Pull back the last display by $f_{t/2}^{-1}$ and telescope over the dyadic steps. Since $r_1=1$,
$$
|f_{t_*}^{-1}(r_{t_*})-1|\le C_D\kappa \sum_j 4^{-j}\le C_D'\kappa .
$$
At the final scale the same missing-cap bound and bounded axes give
$|\rho_{B_{t_*}}(p)-r_{t_*}|\le C_D\kappa^{2/(d+1)}$.
The point $\beta_{t_*}p$ is interior to $B$, so the positive-axis endpoint of its image is indeed $f_{t_*}(\rho_B(p))$. Pulling back one final time gives
$$
\eta\le C_D'\kappa + C_D t_*^2\kappa^{2/(d+1)}
\le C_D'\kappa + 4C_D A^2\eta\kappa^{2/(d+1)} .
$$
Absorb the last term for small enough $\kappa$. This proves the linear radial bound.

## 4. Conclusion

Choose the transverse section whose centroid is $a+b$, as in the proof of Theorem 3 of the companion. The upgrade yields radial control $O_D(\sqrt\Delta)$ about the approximating ellipsoid's center in ball coordinates. Moving to the actual centroid costs another $O_D(\sqrt\Delta)$ by the volume bound. The final comparison of $Q_V$ with the standard quadratic clock in that proof now gives $E(T_V)\le C_D\sqrt\Delta$. For other $\Delta$, use $E(T_V)\le\log2$. This proves the lower bound in (1), and (2) gives the upper bound. The infimum assertion follows because (2) bounds $\Delta$ by every $C_{D,2} E(T)^2$ and $T_V$ belongs to the class.

This argument is a candidate proof for independent review. In particular the projective rescaling uses a bound over every budget section, supplied by the supremum over all order windows. No estimate on a single observed window, no matter how accurately measured, was substituted for that bound.
