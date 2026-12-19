---
title: "The unique maximum-power branch near thermal equilibrium"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** Use the [arbitrary-temperature reciprocal model](global.md), with one mode per lead, individually balanced floating Fermi probes and unrestricted finite internal resources. There is no heat constraint. For all sufficiently small positive
$$
 \xi=\frac{T_H-T_C}{T_H+T_C}=\frac{1-r}{1+r}
$$
there is a unique positive maximizing voltage in the contact problem. The optimal direct set consists of one open interval. The scaled voltage $v=V/(T_H-T_C)$ and normalized maximum power have expansions
$$
 \boxed{\displaystyle
 v=v_*+O(\xi^2),\qquad
 \frac{P_*(r)}{(1-r)^2}=p_*+C_2\xi^2+O(\xi^4).}                     \tag{1}
$$
Here $P_*(r)$ uses power units $T_H^2$, and the constants obey
$$
 \begin{aligned}
 |v_*-1.865408549537|&<2\cdot10^{-12},\\
 .4503747294069636&<p_*<.4503747294069639,\\
 -.109170211&<C_2<-.109170209.
 \end{aligned}
$$
The normalized power increases strictly as $r$ approaches 1 sufficiently closely. For comparison, escaping voltages give a limiting normalized power $\pi^2/24=.4112335\ldots$, the unrestricted directional value is $\pi^2/12$, and the direct benchmark is $.316346711\ldots$. These results take the power supremum over finite systems at each temperature pair before sending the difference to zero.

## 1. The scaled pressure

For the calculation use $(T_H+T_C)/2$ as energy unit and the chemical midpoint as origin. Then $T_\pm=1\pm\xi$, $\mu_\pm=\mp\xi v$ and the external logits at energy $x$ are
$$
 x_\pm=\frac{x\pm\xi v}{1\pm\xi}=v+\frac{x-v}{1\pm\xi}.
$$
Put $u=x-v$, and $F(x)=1/(1+e^x)$, $g=-F'$. Reparametrize the prices in (1) of [the general theorem](global.md), now in mean-temperature units, by
$$
 \begin{aligned}
 a&=1+\xi A,\qquad d_\pm=\xi(h\pm z),\qquad w=v+z,\\
 U_\pm&=a(x\pm\xi v)+d_\pm,\qquad b=U_+-U_-=2\xi(w+\xi Av).
 \end{aligned}
$$
Here $z$ is an offset parameter, independent of the trial contact logit. The power divided by the squared temperature difference at fixed $v$ is the minimum over $z,A,h$, with $a>0$ and $w+\xi Av>0$, of
$$
 \begin{aligned}
 \mathcal P_\xi(v,z,A,h)&=\frac{v}{w+\xi Av}
   \int_{\mathbb R}\max\{D_\xi,S_\xi\}\,dx,\\
 D_\xi&=\frac{b(F(x_+)-F(x_-))}{4\xi^2},\\
 S_\xi&=\frac{\Psi(F(x_+),U_+)+\Psi(F(x_-),U_-)}{4\xi^2}.
 \end{aligned}                                                       \tag{2}
$$
The limiting expression for $w>0$ is
$$
 \mathcal P_0(v,z,A,h)=\frac{v}{w}
 \int_{\mathbb R}g(x)\max\left\{wu,\frac{(x+z)^2+(Ax+h)^2}{8}\right\}dx .
$$
Indeed $U_\pm-x_\pm=\xi[Ax+h\pm(x+z)]+O(\xi^2)$, and the single-contact support begins with $g(x_\pm)(U_\pm-x_\pm)^2/4$.

The convergence is uniform on compact parameter sets with $w>0$. Here are useful derivative details. At external logit $X$, write the optimal logit as $X+\ell$ and the price as $X+W$. The displacement satisfies
$$
 \ell+(1-F(X))(e^\ell-1)+F(X)(1-e^{-\ell})-W=0.
$$
The derivative in $\ell$ is at least 1, and all partial derivatives of positive order of the left side are bounded by constants depending only on the order times that derivative. This follows by bounding positive-order derivatives of $F$ by constants times $g$. Implicit differentiation therefore bounds each derivative of $\ell$ in $X,W$ of positive order. Upon substitution the derivatives of the logits grow at most polynomially in $|x|$. The optimizing logit lies between $X$ and $X+W$. Both have the same sign and magnitude at least $|x|/2$ on the tails for small $|\xi|$. Thus the supports and their derivatives have integrable exponential tails. Taylor's integral remainder removes the two vanishing powers of $\xi$ in each numerator in (2) with the same kind of bounds. Uniform convergence under the maximum follows.

## 2. The limiting saddle

For each $v,w>0$, the unique minimizing choice in $A,h$ is zero, by strict loss on $x<v$ for any nonzero affine function. Write
$$
 L(v,z)=\mathcal P_0(v,z,0,0)
 =v\int_{\mathbb R}g(x)\max\left\{u,\frac{(x+z)^2}{8w}\right\}dx .
$$
For each $v>0$ this is strictly convex in $z>-v$, since $(u+w)^2/w$ is strictly convex in $w>0$ at $u\ne0$ and always used at $u<0$. It diverges as $w$ tends to zero or infinity. The direct set is precisely
$$
 \mathcal I=(v+l w,v+k w),\qquad l=3-\sqrt8,\quad k=3+\sqrt8.
$$
Define $m_j=\int_{\mathcal I} u^j g(x)\,dx$, $M=\int_{\mathbb R} x^2g(x)\,dx=\pi^2/3$. For $\Phi=L/v$, using $v,w$ as independent arguments, direct integration and differentiation give
$$
 \begin{aligned}
 \Phi&=\frac{M+z^2+6w m_1-w^2m_0-m_2}{8w},\\
 \Phi_v&=(m_1-z)/(4w)-3m_0/4,\qquad
 \Phi_w=[1-m_0-(M+v^2-m_2)/w^2]/8.
 \end{aligned}                                                       \tag{3}
$$
Thus the partial derivatives of $L$ in $v,z$ are $\Phi+v(\Phi_v+\Phi_w)$ and $v\Phi_w$.

On the rectangle
$$
 1.6\le v\le2.1,\qquad .79\le z\le .81
$$
we claim $L_{zz}>.02$ and $L_{vv}<-.005$. The negative half-line gives $L_{zz}\ge v M/(8w^3)>.02$, since the moving-boundary terms are nonnegative. For the voltage derivative write $g_j=g(v+jw)$, $F_j=F(v+jw)$ for $j=l,k$. Then
$$
 L_{vv}=-2m_0-\frac{z}{4w^3}\int_{\mathbb R\setminus\mathcal I}(x+z)^2g(x)\,dx
       +4\sqrt2\,v(l g_l+k g_k).
$$
Indeed at $u=jw$ the difference $u-(x+z)^2/(8w)$ has energy derivative of magnitude $1/\sqrt2$ and voltage derivative $j-1$ at fixed $z$, with $(j-1)^2=4j$. The boundary contribution is the squared voltage derivative divided by the absolute energy derivative, weighted by $vg$. Now $F_l>.068$ and $F_k/F_l\le2e^{-2\sqrt8 w}<.0000028$. Use $m_0=F_l-F_k$ and $g_l\le.932F_l$ to obtain the upper bound.

The [integer check](linear.py) applied to (3) gives both gradient components below $4\cdot10^{-15}$ in magnitude at
$$
 (v_b,z_b)=(1.865408549537,\ .8007595967752)
$$
with value between $.45037472940696370$ and $.45037472940696376$. By concavity and convexity there is a saddle on the closed rectangle. The map $(-L_v,L_z)$ is strongly monotone with constant $.005$, since its mixed derivatives cancel in the quadratic form. Its norm at the center divided by $.005$ bounds the distance from that center to any saddle by the variational inequality. Hence the saddle $(v_*,z_*)$ is interior, unique and within $2\cdot10^{-12}$ of $(v_b,z_b)$. The gradient bound and the tangent inequalities in each variable sandwich its value $p_*=L(v_*,z_*)$ within the asserted enclosure. Strict convexity in $z$ ensures global price minimization there.

Outside the rectangle's voltage range, the fixed choice $z=.8$ gives $L<.45$ on $[0,1.6]\cup[2.1,5.2]$ by the integer check. It evaluates the endpoints of intervals of length $.02$ and adds $.0002$ for interpolation, using
$$
 L_{vv}\ge-2-\frac{z(M+z^2)}{4w^3}>-4\qquad(z=.8,\ v\ge0).
$$
For $v\ge5.2$, the choice $z=0$ gives at most $M/8+v e^{-v}<.45$. Inside the voltage range the fixed price $z_*$ gives a strict upper gap away from $v_*$ by concavity. This proves global uniqueness of the limiting maximizing voltage.

## 3. Transfer to positive temperature difference

Near the limiting saddle (2) is smooth in all four parameters and in $\xi$. To check this after the maximum, note first that direct operation is impossible below $v$. For small $\xi>0$, on the large positive tail the hot price displacement is at least $\xi x/4$, uniformly near the saddle. Testing the hot shift $\xi x/8$ gives unscaled separate reward at least a fixed positive constant times
$$
 \xi x\min(1,\xi x)F(x_+).
$$
The unscaled direct reward is bounded above by a constant times $\xi\min(1,\xi x)F(x_+)$ there. Both facts follow from $F(X)-F(X+t)$ being comparable to $\min(1,t)F(X)$ for $X,t\ge0$. Thus the direct set stays in a fixed compact interval. The expressions are invariant under $(\xi,A,h)\mapsto(-\xi,-A,-h)$ by exchanging the leads, so this argument works also for the formal negative continuation. At the limiting prices the direct excess has exactly two simple roots on the compact interval. Smoothness of their continuation and the derivative bounds in Section 1 give the assertion and one direct band throughout a neighborhood.

At $\xi=0$ the Hessian in $A,h$ at zero is positive definite already from $x<v$. Its mixed terms with $v,z$ vanish by symmetry. The saddle in Section 2 is therefore nondegenerate in all four variables and strictly minimizing in the three prices. The implicit function theorem gives the stationary branch and also the local price minimizers for neighboring voltages. Each such stationary price choice is globally minimizing, since the numerator minus the stationary value times the positive affine denominator is convex in the prices. The resulting voltage profile has strictly negative second derivative locally, by eliminating the positive definite price block.

The exterior upper gaps of Section 2 persist by uniform convergence in (2) on the compact sets used there. For $v\ge5.2$ choose $z=A=h=0$. The separate term integrates to
$$
 \frac{(1+\xi)A_{\rm c}(\xi,0)+(1-\xi)A_{\rm c}(-\xi,0)}{4\xi^2}
 \longrightarrow M/8,
$$
where $A_{\rm c}$ denotes the integrated contact function $A(t,d)$ of [the general theorem](global.md). The extra direct contribution is at most $v\log(1+e^{-v})$. The same limiting value $M/8$ holds for the optimized escaping branch, since its mean-unit slope satisfies $1/(1+\xi)<a<1/(1-\xi)$ and substitution of $a=1+\xi A$ gives the limiting separate cost $(1+A^2)M/8$ uniformly for bounded $A$. This proves global uniqueness at small positive $\xi$. Lead exchange makes the stationary voltage, offset $z$ and value even in $\xi$, while $A,h$ are odd.

## 4. First nonlinear correction

Write $A=\xi a_1$, $h=\xi b_1$. To obtain the value coefficient of $\xi^2$ it suffices to keep $v=v_*$ and $z=z_*$, since their changes are $O(\xi^2)$ and the limiting value is stationary. Define
$$
 T=x+z,\qquad G=a_1 x+b_1-u,\qquad J=a_1 v+u.
$$
Then $U_\pm-x_\pm=\pm\xi T+\xi^2G\pm\xi^3J+O(\xi^4)$. At fixed $X$ the single-contact expansion through degree four is
$$
 \Psi(F(X),X+W)=gW^2/4+g'W^3/16+(g+10g'')W^4/768+O(W^5)
$$
with $g$ evaluated at $X$. This follows by substituting $\ell=W/2+g'W^2/(16g)+O(W^3)$ in the reward and using $g'^2/g=(g+2g'')/3$.

The coefficients of $\xi^2$ in $S_\xi$ and $D_\xi$ respectively are, now with derivatives evaluated at $x$,
$$
 \begin{aligned}
 2Q_S={}&g[(G^2+2TJ)/4+T^4/768]\\
        &+g'[-uTG/2+uT^2/4+3T^2G/16]\\
        &+g''[u^2 T^2/8-uT^3/16+5T^4/384],\\
 Q_D={}&g u(w+a_1v)+g' w u^2+g'' w u^3/6.
 \end{aligned}
$$
The boundary changes have no effect at this order, since the integrands coincide there and the endpoints change by $O(\xi^2)$. Expanding the denominator in (2) gives
$$
 C_2=\min_{a_1,b_1}\frac{v_*}{v_*+z_*}
 \left[\int_{\mathbb R\setminus\mathcal I} Q_S\,dx
             +\int_{\mathcal I} Q_D\,dx-a_1p_*\right].              \tag{4}
$$
This quadratic is strictly convex from the $G^2$ term. The derivatives of the optimal $A,h$ at zero realize its minimum, either by differentiating stationarity or comparing all fixed $a_1,b_1$ at the stationary voltage. Smoothness and evenness now prove (1), with the sign of the derivative near zero following from the negative coefficient in (4).

## 5. Heat, efficiency and power from the direct path

Keep mean-temperature units. At the positive maximizing voltage write $Q_+$ for limiting hot heat and $\eta=P/Q_+$ for efficiency. The smooth stationary profiles yield
$$
 \begin{aligned}
 Q_+/(2\xi)&=q_*+\xi p_*+O(\xi^2),\\
 \eta/\eta_{\rm Carnot}&=\alpha+\alpha(1-\alpha)\xi+O(\xi^2),\qquad
 \alpha=p_*/q_* .
 \end{aligned}
$$
Indeed at leading order the hot current density divided by $2\xi$ is $g(x)u$ on the direct band and $g(x)(x+z_*)/4$ outside it. Integration against $x$ gives
$$
 q_*=m_2+v_*m_1+[M-m_2-(v_*+w)m_1-v_*w m_0]/4,
$$
using the moments and $w$ at the saddle. Under the smooth extension of the stationary branch, $Q_+(-\xi)=Q_-(\xi)$ by lead exchange. The heat sum is the power $4\xi^2(p_*+O(\xi^2))$, fixing the first correction. Use $\eta_{\rm Carnot}=2\xi/(1+\xi)$ for the efficiency expansion.

The [same checker](linear.py) gives $1.0315675779<q_*<1.0315675780$ and $.4365925597<\alpha<.4365925598$. The limiting share of the power due to direct current, $v_*m_1/p_*$, lies between $.5562994561$ and $.5562994562$. These predictions concern profiles approached by sequences with power tending to the supremum at each fixed temperature pair.

## 6. Reproduction

Run **python3 -B linear.py** with assertions enabled. The [transcript](linear.txt) reports diagnostic decimals. The proof uses outward-rounded integer intervals from [cold.py](cold.py), at scale $10^{34}$. The [exponential bounds](cold.md) use a positive Taylor series with an explicit remainder. The square root uses integer square root. Machin's formula for $\pi$ uses 30 terms of each alternating arctangent series and its next-term bound.

For $x>0$ the positive-tail moments $J_j(x)=\int_0^\infty t^j g(x+t)\,dt$ obey
$$
 J_0=F(x),\qquad
 J_j=j!\sum_{n=1}^{\infty}\frac{(-1)^{n-1}e^{-nx}}{n^j}\quad(j\ge1).
$$
The checker truncates after an even number of terms and adds the next term for an upper bound. Translation and subtraction give the band moments for (3) and (4). Whole-line even moments of $g$ through degree four are $1,\pi^2/3,7\pi^4/15$ by the same series and reflection. Integrating by parts gives the corresponding moments of $g'$ and $g''$. Evaluating the quadratic in (4) at the origin, four signed unit vectors and $(1,1)$ gives its six coefficients. The checker verifies positive definiteness and evaluates the minimum by the two-by-two inverse formula, allowing the entire enclosed saddle box and power range.
