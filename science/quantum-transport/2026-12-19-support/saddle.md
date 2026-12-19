---
title: "A unique voltage and an exact stationary characterization of unrestricted reciprocal power"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the [unrestricted heat problem](high.md), at temperatures 2 and 1, with one mode on each lead. All energies, arbitrary voltages, arbitrarily many finite Fermi probes, arbitrary finite mode counts, reciprocal scattering, and separate integrated particle and energy balance at every probe are allowed. Set $k_B=h=1$, $\mu_H=0$, $\mu_C=v>0$.

**Proposed computer-assisted theorem.** The unrestricted reciprocal power supremum $P_*$ satisfies
$$
 \boxed{.43854182825<P_*<.43854182826.}
$$
There is a unique limiting optimal voltage $v_*$ with $|v_*-1.81306497|<10^{-5}$. The limiting contact solution and the heat drawn by any approaching sequence are uniquely determined. The direct transfer in the limiting solution uses **one interval**, with separate contacts elsewhere. No finite collection of Fermi probes can reach the limit, even with arbitrary finite mode counts. The power ceiling also applies to averages of operating points.

We give a system of five scalar equations identifying $P_*$ exactly. The calculation does not assume connectedness of the direct interval or local optimality of any numerical witness.

## 1. A contact support with three prices

Use the single-contact support $H(x,w)$ and integral $A(t,d)$ of [the support proof](mixed.md). Here $F(x)=(1+e^x)^{-1}$, $g=-F'$ and
$$
 H(x,w)=\max_\ell (w-\ell)(F(x)-F(x+\ell)).
$$
With $X=(v,\theta)$ and $\theta=(s,d,e)$, put
$$
 t=1+2s,\qquad \beta=1+s+(d-e)/v,\qquad b=\beta v .
$$
Use $x_H=v+y$, $x_C=v+2y$, $dE=2\,dy$, and write
$$
 H_H=H(x_H,tx_H+d),\quad H_C=H(x_C,sx_C+e),\qquad
 B=b(F(x_H)-F(x_C))-H_H-H_C.
$$
Define the residual at proposed power $P$ by
$$
 \mathcal E(X;P)=2A(t,d)+A(s,e)+D-\beta P,\qquad
 D=2\int_{\mathbb R}[B]_+\,dy .                                  \tag{1}
$$
The contact inequality gives $\beta(p-P)\le\mathcal E(X;P)$ for actual power $p$ at that voltage, since $1-t+2s=0$.

The search region consists of the voltage interval $J=[1.811,1.815]$, the closed Euclidean ball $K$ of radius $.00005$ in the three prices, and the power interval between the two displayed bounds. Its voltage and price reference is
$$
 X_0=(1.81306497,-.375397435963593,.208742870407190,-.327127784669335).
$$
The ball is centered at the three price entries of $X_0$. Throughout this region $\beta>.91$. We claim that there is exactly one solution there of
$$
 \mathcal E(X;P)=0,\qquad \nabla_X\mathcal E(X;P)=0.              \tag{2}
$$
The power coordinate is $P_*$. For orientation, an independent [floating-point computation](float_check.py) gives approximately $v_*=1.8130649718$, $P_*=.43854182825451$ and heat $1.7324216599$. Only the explicit enclosures proved here are certified.

For $v\notin J$ we use [the previous global support calculation](high.md) with the lower target $.438541827$. The [checker](saddle.py) repeats its large-voltage comparison and all compact panels except those contained in $J$. The covered voltages thus have $p<.438541827$, strictly below the range in (2).

## 2. A certified single interval

On $J\times K$ there are exactly two simple roots $l<h$ of $B$ and $B>0$ exactly between them, with
$$
 .34<l<.40,\qquad 11.2<h<11.6 .                                  \tag{3}
$$
Here are the details of the [interval computation](single_band.py), which also checks the shapes at the matched and mixing witnesses. It allows independent prices in the larger free box
$$
 \begin{aligned}
 1.811\le v\le1.815,\qquad &-.3755\le s\le-.3753,\\
 .2490\le t\le.2494,\qquad &.208\le d\le.209,\qquad -.328\le e\le-.326.
 \end{aligned}
$$
In these shape checks use $a=1-t+2s$, $b=(t-s)v+d-e$ and the factor $b-ay$ in place of $b$ in $B$. This includes slight discrepancies in the last digits of the trial prices.

For $y\ge Y=12$ take the hot trial displacement $L=1.25$. The hot support divided by $F(x_H)-F(x_C)$ is at least $(t(v+y)+d-L)(1-e^{-L})$. Indeed the remaining factor is
$$
 \frac{1+e^{-x_C}}{(1-e^{-y})(1+e^{-x_H-L})}>1 .
$$
The lower bound exceeds $b-ay$ at $Y$ and has strictly greater slope, by the checked inequalities. For $-20\le y\le0$, $b-ay>0$ and the Fermi difference is nonpositive. For $z=-y\ge20$ reflect and take the hot trial displacement $-L$. The hot support divided by $F(x_C)-F(x_H)$ is at least $(t(z-v)-d-L)(1-e^{-L})/2$ by the same formula with reflected logits, using $1+e^{v-z-L}<2$. It exceeds $-b-az$ at 20 and grows faster.

On $[0,Y]$ enclose $e^{x_H}B$ or its derivative on each cell. The sign of the function is negative, positive, negative on the three closed gaps left after removing the two transition intervals of (3). In those transition intervals its derivative has strict signs positive, negative respectively. The verifier recursively subdivides until the required sign holds. This gives (3) without assuming the number of lobes. For a contact at coordinate $x=v+my$ and price $rx+f$, the optimizer satisfies
$$
 \ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell})=rx+f.
$$
The left side increases strictly with $\ell$ and is nondecreasing in $x$ at fixed $\ell$. Use endpoint residual tests to enclose $\ell$. Write $Z=e^{-x}$, $U=e^{-(m-1)y}$ and $j=F(x)-F(x+\ell)$. The formulas used by the checker are
$$
 e^{x_H}j=\frac{U(1-e^{-\ell})}{(1+Z)(1+Ze^{-\ell})},
 \quad e^{x_H}g(x)=\frac{U}{(1+Z)^2},
 \quad H'=(1+r)j-(rx+f-\ell)g(x),
$$
where the prime differentiates in $x$ with that price rule. Thus one can differentiate the excess using the product rule and stationarity, without differentiating a numerically computed root.

All interval operations are rounded outwards with integers at scale $10^{22}$. For nonnegative arguments at most 32, the scale-reduced exponential uses the positive Taylor series of $e^{x/64}$ through degree 20, with tail bounded by $2/(21!\,2^{21})<10^{-22}$, followed by six squarings. Negative arguments use reciprocals. Floating point only proposes root brackets and formats diagnostics. The brackets are tested by interval residuals.

## 3. Strict curvature of the support

The function $\mathcal E$ is twice continuously differentiable on the search region by the smooth scalar contact optimizer, exponential tails and the two simple endpoints. We prove
$$
 \mathcal E_{vv}<-.01,\qquad
 \nabla_\theta^2\mathcal E\succeq .01\,\mathbf 1 .                \tag{4}
$$
Here $\mathbf 1$ is the identity matrix. For the price bound write the support integrand as the maximum of the sum of two convex contact supports and an affine direct reward. At $|x_i|\le1$ on either lead one has $y<0$, so the contact option is selected. On these coordinates $|w|<.71$, $|\ell|\le|w|$ and
$$
 H_{ww}=\frac{g(x+\ell)}
 {1+(1-F(x))e^\ell+F(x)e^{-\ell}}>.04
$$
by $|x+\ell|\le1.71$. A price variation $(u,z,r)$ thus has second variation at least
$$
 .04\int_{-1}^1[2(2xu+z)^2+(xu+r)^2]\,dx
   =.04(6u^2+4z^2+2r^2).
$$
The two integrals use their respective lead coordinates. All remaining contributions to the price Hessian are nonnegative by convexity.

The voltage bound can be checked **using the endpoints only**. Hold all three prices fixed. Use $f_i=F(x_i)$ and $g_i=g(x_i)$, and put $i=2\int_l^h(f_H-f_C)\,dy$. Integration by parts gives
$$
 D_v=(1+s)i+[b f_C+H_C]_l^h .
$$
Indeed both endpoint values of $B$ vanish, and the boundary expression before using that equality is $2bf_H-bf_C-2H_H-H_C$. At either endpoint $y$, its voltage derivative is
$$
 y'=-\frac{(1+s)(f_H-f_C)+b(-g_H+g_C)-H'_H-H'_C}
                {b(-g_H+2g_C)-H'_H-2H'_C}.
$$
Using $i'=[2f_H-f_C+2(f_H-f_C)y']_l^h$ gives
$$
 \begin{aligned}
 D_{vv}&=\left[(1+s)(2f_H+2(f_H-f_C)y')
                 +(H'_C-b g_C)(1+2y')\right]_l^h,\\
 \mathcal E_{vv}&=D_{vv}-2P(d-e)/v^3.
 \end{aligned}
$$
The [interval checker](saddle.py) subdivides $J$ into 16 equal cells. In each it uses the full enclosing price cube and even the wider power range $[.438541827,.43854186]$. For each root it refines the bounds by bisection with interval sign tests and rechecks the final brackets and denominator signs. The largest curvature upper bound is below $-.0445$. This proves (4).

## 4. Central value and first derivatives

Let $P_0=.438541827$ and $\beta_0=\beta(X_0)$. Throughout the **narrow** power bracket of the theorem,
$$
 \begin{aligned}
 \left|\mathcal E(X_0;P)-1.15444678\cdot10^{-9}
                 +\beta_0(P-P_0)\right|&<2.1\cdot10^{-12},\\
 \|\nabla_X\mathcal E(X_0;P)\|&<10^{-7}.
 \end{aligned} \tag{5}
$$

Use the [unrestricted primal transcript](free_primal.txt) and the $10^{-13}$ per-integral allowance in [the witness proof](high.md), Section 4. At heat $1.73242166$ and power $P_0$ its dimensionless contact moment discrepancies are each below $7\cdot10^{-13}$. In detail the printed discrepancies are smaller than $1.5\cdot10^{-13}$, the whole and removed integrals add at most $2\cdot10^{-13}$, and even the cold heat target adds only $(1+v_0)10^{-13}$. The entropy reserve is within $7.1\cdot10^{-13}$ of $1.15444678\cdot10^{-9}$ from one direct and two pairs of contact integrals with weights 2 and 1.

Evaluate the score of that trial at the prices of $X_0$. Its residual equals the reserve plus the four signed moment discrepancies times the respective prices $2t,2d,s,e$, and minus $\beta_0(P-P_0)$. The absolute price sum is below 1.62. Two adjustments relate this to the optimized support.

* The trial hot slope differs from $1+2s_0$ by less than $5\cdot10^{-11}$. Throughout the change $H_{ww}\le e^{.5-.6|x|}$. Hence the gain from optimizing the hot logit at the exact price is bounded by $(5\cdot10^{-11})^2\int x^2 e^{.5-.6|x|}dx<10^{-19}$, including the hot factor 2. This integral without the prefactor is less than 31.
* The checker encloses the actual endpoints at $X_0$ in $[.36775566591,.36775566594]$ and $[11.40732494,11.40732496]$. The trial endpoints differ by at most $3\cdot10^{-11},2\cdot10^{-8}$. Since the optimized excess vanishes at the true endpoints and $|B_y|<20$ there and between the two choices by the displayed contact derivatives, the gain from endpoint changes is below $10^{-14}$.

These estimates give the first line of (5). For the voltage derivative use the endpoint formula of Section 3 with
$$
 i=2[\log(1+e^{-v-l})-\log(1+e^{-v-h})]
     -\log(1+e^{-v-2l})+\log(1+e^{-v-2h}).
$$
The checker brackets the logarithms by the alternating series through orders 21 and 22 with arguments below .2, and verifies $|D_v+P(d-e)/v^2|<10^{-8}$ at $X_0$.

For the three price derivatives let $n_H,n_C,u_H,u_C$ denote the optimizing contact charge and heat moments in lead coordinates outside the direct interval. Differentiating by stationarity gives
$$
 \mathcal E_s=4u_H+u_C+vi-P,\quad
 \mathcal E_d=2n_H+i-P/v,\quad
 \mathcal E_e=n_C-i+P/v.                                        \tag{6}
$$
At the trial these expressions with $P=P_0$ are below $4\cdot10^{-12}$ in magnitude by the moment bounds. The hot slope change costs at most $4\cdot31\cdot5\cdot10^{-11}$ in the first and less in the second by the same susceptibility bound. Endpoint changes add less than $2\cdot10^{-9}$ to each. Indeed the lower endpoint integrands are bounded by 30, and at the upper endpoint the contacting logits exceed 12, so the integrands of (6) in $y$ have magnitude below $.002$ by exponential decay. Changing $P_0$ to $P$ costs below $1.3\cdot10^{-9}$. This proves (5).

## 5. The exact saddle and the ceiling

For each $P$ in the bracket consider
$$
 S(P)=\max_{v\in J}\min_{\theta\in K}\mathcal E(X;P).
$$
By the convex-concave minimax theorem on compact convex sets the reversed order gives the same value and a saddle exists. Strict curvature gives uniqueness. More quantitatively, put $G=(-\mathcal E_v,\nabla_\theta\mathcal E)$. By (4) the symmetric part of its Jacobian is bounded below by $.01\,\mathbf 1$, since the mixed terms cancel. At the saddle $X_P$ the variational inequality $G(X_P)\cdot(X_0-X_P)\ge0$ and (5) imply
$$
 .01\|X_P-X_0\|\le\|G(X_0)\|<10^{-7}.
$$
Thus the saddle is interior and stationary. Further, applying the curvature estimates in each variable group separately at $X_0$ gives
$$
 |S(P)-\mathcal E(X_0;P)|\le (10^{-7})^2/(2\cdot.01)=5\cdot10^{-13}.
$$
For example $\min_\theta\mathcal E(v_0,\theta;P)$ is a lower bound, and $\max_v\mathcal E(v,\theta_0;P)$ is an upper bound. By (5) and $.92016<\beta_0<.92017$, $S$ is strictly positive at $.43854182825$ and strictly negative at $.43854182826$. It is continuous and strictly decreasing since $\beta>.91$. There is exactly one root $P_*$, proving the claim about (2).

Keep the root's prices fixed. On $J$ the contact inequality and strict voltage concavity imply
$$
 \beta(p-P_*)\le\mathcal E(v,\theta_*;P_*)
            \le -.005(v-v_*)^2 .
$$
Outside $J$ there is a fixed strict gap by Section 1. This proves the global bound and forces voltage convergence.

## 6. Sharpness and heat identification

At the root use direct unit swap for $l<y<h$, and the two separate optimizing contact profiles elsewhere. By (6) the hot and cold particle currents are $P_*/v_*$ and $-P_*/v_*$. The heat moments add to $P_*$ since $4u_H+u_C+v_*i=P_*$. The hot heat is
$$
 q_*=4u_H+4\int_l^h(v_*+y)(f_H-f_C)\,dy .
$$
The zero residual means the entropy cost of these actions equals $q_*/2-P_*$. In particular the heat is positive. To obtain strict internal reserve, multiply the direct transmission by $1-\epsilon$, and at both separate contacts replace each contacted occupation $f'$ by $(1-\epsilon)f'+\epsilon F(x)$. The external currents and target power and heat scale by $1-\epsilon$. At each nonzero contact current the logit gap strictly shrinks, giving strict entropy reserve. Occupations stay interior. The [finite completion argument](../2026-12-19-jeffreys/transition.md), Section 2, applies by selecting two separated contact intervals of strict current sign per lead for moment restoration. The direct transmission can stay fixed at its reduced value on its band, with reflection on the unused fraction. Thus finite individually balanced reciprocal systems approach $P_*$.

For uniqueness along approaching sequences, the integrated score shortfall tends to zero at the fixed root prices, as does the internal entropy, by (1). At each energy the direct shortfall is $(1-\tau_D)[B]_++\tau_D[-B]_+$ for direct transmission $\tau_D$. In addition, each lead spends the difference between its optimal and actual contact score for each non-direct unit of capacity, counting reflection as zero actual score. These quantities are nonnegative. Away from the two switch endpoints, strict direct preference or strict contact preference forces convergence of the direct fraction in local mean. For the two contacts, outside the isolated zero-price points, the optimizing occupation is unique. On compact energy sets the loss is bounded below uniformly away from that occupation, by continuity and divergence of the loss as the occupation tends to either zero or one. Thus the contact currents converge in local mean as well, omitting arbitrarily short neighborhoods of the exceptional energies.

The hot heat converges on the full line. Direct tails are exponentially small uniformly for bounded voltages. For the hot contact the favorable heat density $xj>0$ is bounded in magnitude by $|x|F(|x|)$ by unit capacity. For $xj<0$ at sufficiently large $|x|$ the score is at most $-(t/2)|xj|$, paid by the vanishing score shortfall. This proves $q\to q_*$. The contact profiles also force the number of probes to diverge. If it stayed bounded, pass to a subsequence on which every affine probe logit either converges in coefficients or diverges almost everywhere, using subsequential unit directions in the latter case. On a compact interval with strict preference for contacts and nonzero hot price, the optimal hot return logit would have to agree almost everywhere with one of finitely many limiting affine functions at each point. This is impossible for a nonaffine real analytic function. Indeed the hot shift grows unboundedly but sublinearly at positive infinity by its stationarity equation with $t>0$. The full analytic hot return cannot be affine on any open interval.

## Reproduction

Use the sibling modules required by [the global support proof](high.md). The new files are [single_band.py](single_band.py) and [saddle.py](saddle.py). Run the following commands with assertions enabled.

~~~sh
export PYTHONPATH=../2026-12-19-corner:../2026-12-19-jeffreys
python3 -B high_primal.py free
python3 -B single_band.py
python3 -B saddle.py --outer
~~~

The [single-interval transcript](single_band.txt) and [saddle transcript](saddle.txt) use integer and rational acceptance tests. Omitting the optional argument **--outer** repeats only the local checks. The [independent numerical script](float_check.py) uses NumPy and SciPy with no price-table input. It brackets the direct intervals by sampling before integrating on them and is only an illustration. The [numerical output](float.txt) includes the optimum, all four stationarity residuals in maximum norm, and a scan over 93 voltages. The exact certificate is independent of this numerical scan.
