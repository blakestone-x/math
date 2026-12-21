# Which labels matter in a moving-ball experiment?

**Internal audit and two further proposed results.** I found no fatal flaw in the [horn bijection](../v9/horn.md) or [geometric consequences](../v9/balls.md) after rederiving the steps below. Section 1 gives an independent uniqueness proof that works even for an unknown radial overtone changing arbitrarily with radius. Section 2 applies this to two known angular degrees. Section 3 records checks on the substantially stronger range theorem. Section 4 uses that range theorem to construct a failure of identification when angular labels are lost at a single contact. This audit is neither external peer review nor formal verification.

## 1. One arbitrarily selected radial level per radius

Let $d\ge2$ be an integer and $V$ a real function smooth in distance $x$ down to zero on $[0,R_*)$. Use the Euclidean radial equation
$$
 -u''-(d-1)u'/x+V(x)u=\lambda u,\qquad
 u(0)=1,\quad u'(0)=0,\quad u(R)=0 .
$$
Index the radial levels $\lambda_j(V,R)$ by increasing order starting at one. These indices count only radial eigenfunctions.

**Claim.** Suppose for every radius in a dense subset of $(0,R_*)$ the two lists of the first $M$ radial levels for $V_1,V_2$ have at least one value in common. Then $V_1=V_2$. No fixed index, continuity of the observer's choice, or record of the index is required. The bound $M$ need only be finite on every initial interval $(0,B)$ with $B<R_*$. In particular one may observe a single number selected from these levels at each sampled radius.

This also covers a one-dimensional interval with Dirichlet endpoints by $d=3$ and the substitution $u\mapsto xu$. The proof builds on the single line of zeros and differentiated Wronskian argument of [Lassaut et al., equations (2.8)–(2.18)](https://arxiv.org/pdf/0710.3524#page=8). Their treatment there uses local constancy near zero. Here flatness, a weighted estimate and a finite covering argument deal with smooth potentials and switching indices. We make no priority claim.

**Scaling.** Work on $(0,B]$ with a common finite bound $M$. For each potential and index write $U_j(R,y)=u_j(R,Ry)$ for the normalized profile and $E_j(R)=R^2\lambda_j(V,R)$. These are smooth on the closed rectangle in $R,y$, including $R=0$. Indeed for trial scaled energy $z$ the regular solution satisfies
$$
 U(0)=1,\qquad \partial_y U(y)=y\int_0^1 a^{d-1}
               [R^2 V(Rya)-z]\,U(ya)\,da ,
$$
where the first argument $R$ is suppressed. Integration gives a uniform contraction near $y=0$ for parameters in a compact neighborhood. Differentiate in the parameters there, use the equation to bootstrap in $y$, and extend by ordinary evolution away from zero. At a root $U(1)=0$, Green's identity gives $U'(1)\partial_z U(1)=\int_0^1 y^{d-1} U^2\,dy>0$, with prime in $y$. Hence each root is simple and depends smoothly on $R$. The index is preserved by continuity, also immediate from min-max comparison of the bounded rescaled potentials. At zero radius the rescaled levels are the distinct free radial levels. The two limiting profiles for a given index coincide.

**Initial agreement.** Finite unions of closed equality sets cover the dense subset and thus every radius. Near zero, scaled level separation forces agreement at the same index at each radius. Put $W=V_1-V_2$. If level $j$ agrees, the Wronskian gives
$$
 I_j(R)=\int_0^R W(x)K_j(R,x)\,dx=0,\qquad
 K_j(R,x)=x^{d-1}U_{1j}(R,x/R)U_{2j}(R,x/R).
$$
If $W(x)=c x^p+o(x^p)$ with $c\ne0$, pass along a sequence approaching zero with a common matching index. Divide the integral by $R^{d+p}$. Its limit is $c$ times the integral of the squared free profile against $y^{d-1+p}dy$, contradicting zero. Thus all right derivatives of $W$ at zero vanish.

On any open interval where index $j$ agrees, differentiate $I_j$ three times. Both factors vanish at the endpoint, hence $K_j$ and $\partial_R K_j$ vanish on the diagonal. The result is
$$
  W(R)\partial_R^2 K_j(R,R)=-\int_0^R W(x)\partial_R^3 K_j(R,x)\,dx .
$$
Partial derivatives keep $x$ fixed before evaluating at the endpoint. In particular
$$
 |\partial_R^2 K_j(R,R)|=2R^{d-3}|\partial_y U_{1j}(R,1)\partial_y U_{2j}(R,1)|
 \ge c_B R^{d-3},\qquad
 |\partial_R^3 K_j(R,x)|\le C_B x^{d-1}R^{-3}.
$$
These follow from smoothness on the rectangle, $U_{ij}(R,1)=0$, ordinary uniqueness at the outer endpoint and the finite number of levels. The lower bound includes the scaled limit at zero.

On any open interval where the closed same-index agreement sets cover, the union of their interiors is dense. This follows by removing the finite union of their nowhere dense boundaries. Hence by continuity the estimate
$$
             |W(R)|\le C R^{-d}\int_0^R |W(x)|x^{d-1}\,dx             \tag{1}
$$
holds there even where no one index agrees throughout a neighborhood. This applies on a whole initial interval. Choose an integer $p$ with $d+p>C$. Flatness gives a finite supremum of $|W(R)|/R^p$ on that interval. By (1) this supremum is bounded by itself times $C/(d+p)<1$. Therefore it vanishes.

**Continuation.** If agreement of the potentials stops at a positive radius below $B$, their entire radial spectra coincide at that radius. The levels there are simple, so distinct indices among the first $M$ cannot match in a sufficiently small neighborhood. Apply (1) again and use Gronwall from the last radius of agreement. This extends agreement, a contradiction. Exhausting the radius range proves the claim.

## 2. Joint recovery without overtone indices

Consider the smooth rotationally symmetric metric $dx^2+f(x)^2d\Omega_{n-1}^2$ and smooth radial potential $U$ of [the geometric analysis](../v9/balls.md), with $n\ge2$. Fix any two distinct angular degrees. Within each degree observe one radial level as in Section 1. The two degree labels are known. The radial indices can vary arbitrarily and independently with radius under the same local finite bound.

**Claim.** These records uniquely determine $f,U$. Indeed for degree $\ell$ set $b_\ell=\ell(\ell+n-2)$ and $w=(f/x)^{(n-1)/2}$. Multiplication by $w$ and then division by $x^\ell$ convert the problem to dimension $d=n+2\ell$ and potential
$$
  Q_\ell=U+\frac{w''+(n-1)w'/x}{w}+b_\ell(f^{-2}-x^{-2}).
$$
The mass weight becomes $x^{d-1}$. In the differentiated square the cross term integrates to $-\ell(d-2)$ times the inverse-square integral, canceling $\ell^2+b_\ell$. One can first use tests supported away from zero, then take form closures. These tests are a core by truncation and a point cutoff of vanishing energy, using a logarithmic ramp in dimension two. The expression $f^{-2}-x^{-2}$ is smooth and even at zero. By Section 1 the two records fix both potentials. Subtraction determines $f^{-2}-x^{-2}$, hence $f$ by positivity, and then $U$.

For the particular selection in release 9, degree zero has the ground state and degree one supplies the first repeated level. Higher angular degrees start strictly above it by comparison of the strictly increasing centrifugal terms. Degree zero is simple within its sector and degree one has $n$ independent angular factors, so crossings leave the statement intact. Sections 1–2 thus give an alternative proof of the smooth two-curve uniqueness assertion independent of the horn bijection. They give no range or noise guarantee.

## 3. Audit of the stronger existence argument

The following points concern the numbering and function spaces of the [horn manuscript](../v9/horn.md).

**Natural left condition.** In the weighted coordinate $g=e^{s-t}f$, the backwards integral gives $g=-K_t d$ for trace zero and $g=w_t-K_t d$ for trace one. The growth hypothesis gives $\|K_t\|_{\rm HS}^2\le e^{2C}/(4\delta)$ and $\|w_t\|_2^2\le e^{2C}/(2\delta)$. Every $d\in L^2$ is allowed. Stationarity at trace one gives the explicit relation
$$
 d(a)=-z e^{-2t}\int_{-\infty}^a
          \exp\left(-\int_s^a r\right)e^{2s} f(s)\,ds .
$$
It depends on the physical parameter $z e^{-2t}$, so restriction to earlier endpoints is legitimate even when the potential obtained by a formal conjugation would be singular. Weak local convergence of translated coefficients suffices for convergence of the interval integrals and hence of the kernels. One should not assume strong continuity of translations in uniformly local $L^2$ on the whole line.

**Pole and contraction.** The singular coefficients of $m_t+2z m_z=-2rm-m^2-z$ give $A_1( E'-2E)=-A_1^2$ and $A_1'-2A_1=-2(r+B_1)A_1$. The regular term is $B_1=q(1-S)$. Substitution in the Taylor equations gives the stated tail dynamics. In the difference equation the term $-a_j T_1$ before summation is canceled after summation by the part of the convolution with first index at least $j$. The shift bound uses the nonnegativity of each $a_i$, even though the difference sequence changes sign. Comparing against zero first gives control on each whole trajectory. This avoids assuming a common spectral gap before the input class has been recovered. The coefficient $J=q(1+y_1)/E$ then yields the uniform growth estimate from $J'=1-2(1+r)J$.

**Continuation.** At a cylinder the first variation uses the compact operator, avoiding a moving form domain. The kernel $k(u)=\pi\sin(\pi e^{-u})$ on $u>0$ has $k(0)=0$ and $k'(0+)=\pi^2$. The residual in $(D+a)(D+1)k-\pi^2\delta_0$ has absolute integral strictly below $\pi^2$ for small positive $a$ because at zero the residual is negative almost everywhere on the positive axis and its derivative in $a$ is integrable and positive there. Past convolutions act boundedly by applying Minkowski on each unit interval separately. This proves surjectivity at one input. Along any compact segment in the admissible class the uniform inverse estimate bounds the inverse derivative norms wherever inverses exist. The Neumann series therefore gives relative closedness of the invertible points. Without this step a lower bound for a linear map alone would not imply surjectivity.

**Endpoint regularity.** There is no trace map on general $X$ at a single point. The calculation in the [geometric proof](../v9/balls.md) instead evaluates a Laurent coefficient of an integral operator on the entire past, which is analytic in $X$ by the uniform resolvent contours. For signed potentials the necessity argument on a compact radius range should be read with a constant positive shift of the operator before the compact inverse is taken. The scaled shift adds $C R^2$ to the scaled eigenvalue, preserving the parity and smooth remainder assertions. The same adjustment applies to a general smooth background potential. These details clarify the scope of the earlier argument.

## 4. A single unresolved crossing can hide the geometry

In dimension three suppose that at each radius we observe an **unordered pair** consisting of the second radial level of degree zero and the lowest radial level of degree one. The two entries are given without angular labels or multiplicities.

**Proposed counterexample, conditional on the range theorem and estimates of release 9.** There are two distinct smooth complete rotationally symmetric models with smooth radial potentials producing exactly the same unordered pair at every radius $R>0$. The entries are distinct except at $R=1$. In each model the two branches are smooth, with equal derivatives of all orders at that one contact. They separate on both sides. Thus tracking by smoothness alone is insufficient. The two data values here differ from the selection in release 9, where degree zero is measured at its *first* radial level and ordering alone distinguishes it.

We use the following consequence of the horn estimates. Write $t=\log R$. For dimension five and a scaled curve $E(t)=R^2\Lambda(R)$ let $Q$ be the inferred flat potential. Suppose $E$ is smooth, constant $c_5$ sufficiently far in the past, takes values in a fixed compact subinterval of $(0,\infty)$, and its first three derivatives are bounded by $\eta$ with $\eta$ small. Here $c_5$ is the first Dirichlet eigenvalue of the five-dimensional Euclidean unit ball. Denote by $r_*(e)$ the constant horn input at scaled energy $e$. Uniformly in this class,
$$
             R^2 Q(R)=r_*(E(t))^2-\tfrac94+O(\eta).                 \tag{2}
$$

To prove the estimate, let $q=2-E'/E$ as in the horn manuscript, so $q=2+O(\eta)$ and $q',q''=O(\eta)$. The data have common output bounds for the inverse, including the two positive lower bounds. Compare at time $t$ the tail trajectory to the constant one with energy $E(t)$. In the original time coordinate the right side is $q\mathcal F(Y,E/q^2)$. The constant comparison has zero field at its own energy, hence for $s\le t$ the norm of the forcing in the difference is at most
$$
 q(s)|E(s)/q(s)^2-E(t)/4|\le C\eta(1+t-s).
$$
Contraction at rate at least $\inf q/2$ and integration give an $O(\eta)$ error for $S(t)$. Therefore $r(t)=r_*(E(t))+O(\eta)$ by the recovery formula (6) there. The bound $r'=O(\eta)$ follows by comparing time translates. Indeed shifts by $h$ change $E$ in uniformly local $H^2$ by at most $C\eta|h|$. The same bound for $S$ in supremum norm follows by the two-output estimate in the proof of (8) there. Formula (6) gives a Lipschitz bound $C\eta$ for $r$, which is smooth by the endpoint argument on each finite range. Finally the positive-factor substitution in dimension five is $w'/w=(r(\log R)-3/2)/R$ with $w$ differentiated in radius. Thus $R^2 Q=r'(t)+r(t)^2-9/4$, proving (2). The map $r_*$ increases with its argument since increasing a constant input strictly decreases the positive integral kernel and hence its norm, by testing on the positive maximizing singular vectors.

**Construction.** Put $L=4\pi^2$. We have $c_5<L$ since the first positive root of $\tan z=z$ is in $(\pi,3\pi/2)$. Choose a smooth increasing transition $G(t)$ from $c_5$ to $L$, constant before $-T$, strictly increasing on $(-T,0)$ and constant after $0$. Dilate a fixed transition so its first three derivatives are as small as desired. In particular $G(t)<L$ for $t<0$.

Take a smooth nonnegative bump $P$ supported on $[1,2]$, positive on the interior. Define
$$
          L_\epsilon(t)=R^2\lambda_2(\epsilon P,R)
$$
using the one-dimensional Dirichlet interval, equivalently the three-dimensional radial problem. For $\epsilon>0$ we have $L_\epsilon=L$ on $t\le0$ and $L_\epsilon>L$ for $t>0$. Indeed the eigenvalue derivative in $\epsilon$ is the normalized integral of $P$ against the squared eigenfunction, strictly positive whenever $R>1$.

The difference $L_\epsilon-L$ is $O(\epsilon)$ in the uniform norm through three $t$ derivatives on the **whole line**. On $1\le R\le2$ this follows by smooth dependence on the compact set. For $R\ge2$ solve the interval equation at physical energy $k^2$ from value zero and slope one. Beyond the support the solution is
$$
        C(k,\epsilon)\frac{\sin(kx)}{k}+D(k,\epsilon)\cos(kx).
$$
The coefficients are smooth up to $k=0$ on every bounded range, by transfer at $x=2$ with a unit-determinant fundamental matrix. At $\epsilon=0$ they are $1,0$. Putting $z=kR$ and $u=1/R$, the boundary equation is
$$
        C(zu,\epsilon)\sin z+zuD(zu,\epsilon)\cos z=0.
$$
The root at $2\pi$ is simple uniformly on $0\le u\le1/2$. Its continuation is the second level by simplicity and continuity in $\epsilon$ for each finite $R$. Smooth dependence on this compact set, with $\partial_t=-u\partial_u$, proves the bound after squaring the root.

Use the following flat effective potentials in degrees zero and one, in the notation of Section 2.

| Model | $Q_0$ | Scaled ground curve prescribed for $Q_1$ in dimension five |
|---|---|---|
| A | $0$ | $G+L_\epsilon-L$ |
| B | $\epsilon P$ | $G$ |

Both prescribed curves are at least $c_5$ and have arbitrarily small derivatives through order three by choosing $T$ large and then $\epsilon$ small. Their physical curves are positive and strictly decreasing, with the exact Euclidean form near zero. The range theorem gives the two smooth $Q_1$ profiles, using zero shift in the positive-factor substitution since both prescribed curves are positive. Since $r_*(c_5)=3/2$, equation (2) gives $R^2Q_1\ge -C\eta$. Also $R^2Q_0=O(\epsilon)$ since $P$ has compact support. Thus in both cases
$$
          1+R^2(Q_1-Q_0)/2>0.
$$
The inverse formulas in [Section 5 of the geometric analysis](../v9/balls.md) realize these data by smooth complete models with potentials. Both models have the same scaled branches $L,G$ below radius one. Above it the branches are $L,L_\epsilon$ in model A and $L_\epsilon,L$ in model B, as claimed. They are distinct pairs since the degree-zero effective potentials differ.

In fact their metrics differ. Otherwise the difference $Q_{1,B}-Q_{1,A}$ would equal $Q_{0,B}-Q_{0,A}=\epsilon P$. This would increase the degree-one ground curve on $R>1$, whereas the table strictly decreases it. This counterexample uses the full existence argument. The independent uniqueness proof in Sections 1–2 only uses ordinary radial equations.
