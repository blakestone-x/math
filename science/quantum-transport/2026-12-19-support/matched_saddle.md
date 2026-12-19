---
title: "An exact matched-heat saddle and a supporting line for arbitrary time shares"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the model and notation of [the unrestricted saddle](saddle.md). Now constrain heat to the [direct maximum-power heat](high.md) $Q_*=1.520925068455434\ldots$. The same limit will hold with a cap on average heat over complete operating points, varying the network and voltage with zero switching losses.

**Proposed computer-assisted theorem.** The power supremum $P_m$ is uniquely characterized by six scalar equations and satisfies
$$
 \boxed{.43162296413<P_m<.43162296414.}
$$
At exact heat or under the cap, a steady optimizing sequence must approach a unique voltage $v_m$ with $|v_m-2.1398607294|<2\cdot10^{-7}$. Its limiting direct transfer uses one interval. There is a line
$$
 p\le P_m+\lambda_m(q-Q_*),\qquad
 |\lambda_m-.06474287333|<5\cdot10^{-7},                           \tag{1}
$$
valid globally, including outside the heat cap. This proves the same ceiling with time sharing. Establishing (1) requires accounting for the voltage dependence of the heat coefficient.

## 1. Search region

Take $X=(v,t,s,d,e)$, now with $t$ independent. Put
$$
 a=1-t+2s,\quad \beta=1+s+(d-e)/v,\quad b=(t-s)v+d-e,\quad w=b-ay .
$$
In the [previous notation](saddle.md) use $B=w(f_H-f_C)-H_H-H_C$ and $D=2\int[B]_+dy$. Define
$$
 \mathcal E(X;P)=2A(t,d)+A(s,e)+D+a Q_*/2-\beta P .
$$
Then $\beta(p-P)\le\mathcal E+a(q-Q_*)/2$. Seek
$$
 \mathcal E(X;P)=0,\qquad \nabla_X\mathcal E(X;P)=0.              \tag{2}
$$
Use $v\in[2.135,2.145]$ and a closed Euclidean price ball of radius $.00005$ around the prices in
$$
 \begin{aligned}
 v_0&=2.1398607294,\qquad t_0=.215878822833935,\\
 s_0&=-.335384575059728,\quad
 d_0=.175431844626297,\quad e_0=-.275621175947252 .
 \end{aligned}
$$
In this region $a,\beta>0$. The [single-band certificate](single_band.py) checks that $B>0$ exactly on $(l,h)$ with $.32<l<.39$ and $6.8<h<7.2$, both endpoints simple. The method and arithmetic are given in [the previous proof](saddle.md), Section 2.

## 2. Curvature and central estimates

At either endpoint write $y'=-B_v/B_y$, where
$$
 \begin{aligned}
 B_v&=(t-s)(f_H-f_C)+w(-g_H+g_C)-H'_H-H'_C,\\
 B_y&=-a(f_H-f_C)+w(-g_H+2g_C)-H'_H-2H'_C.
 \end{aligned}
$$
Integrating by parts and using $B=0$ at the endpoints gives
$$
 D_v=2(1+s)\int_l^h f_H\,dy-(1+t)\int_l^h f_C\,dy+[w f_C+H_C]_l^h .
$$
Indeed the variable factor $w$ contributes $a\int_l^h(2f_H-f_C)\,dy$ to the result before collecting terms. Differentiating gives
$$
 D_{vv}=\left[
 2(1+s)(f_H+(f_H-f_C)y')-a f_C/2+(H'_C-wg_C)(1+2y')
 \right]_l^h.
$$
The [local checker](matched_saddle.py) encloses $\mathcal E_{vv}=D_{vv}-2P(d-e)/v^3$ below $-.0203$ on 32 voltage panels, using the entire price cube. For the price Hessian use the same contact lower bound $H_{ww}>.04$ on $|x|\le1$ as before. A variation $(T,S,D_1,E_1)$ in the four prices gives second variation at least
$$
 .04\int_{-1}^1[2(Tx+D_1)^2+(Sx+E_1)^2]\,dx
 \ \ge\ .01(T^2+S^2+D_1^2+E_1^2).
$$

Throughout the narrow power bracket, with $P_0=.431622963$ and $.8754<\beta_0<.87541$,
$$
 \begin{aligned}
 |\mathcal E(X_0;P)-9.94105515\cdot10^{-10}+\beta_0(P-P_0)|
    &<2.6\cdot10^{-12},\\
 \|\nabla_X\mathcal E(X_0;P)\|&<2\cdot10^{-9}.
 \end{aligned}                                                     \tag{3}
$$
For the first estimate use the [matched primal transcript](matched_primal.txt) and the $10^{-13}$ per-integral error in [the primal proof](high.md). The printed discrepancies are below $5.51\cdot10^{-13}$. Adding $2\cdot10^{-13}$ for each contact and at most $(1+v_0)10^{-13}$ for the direct target, plus $10^{-15}$ for reference heat, bounds every dimensionless moment error by $1.1\cdot10^{-12}$. Their absolute price sum is $2|t_0|+2|d_0|+|s_0|+|e_0|<1.4$. The reserve error is at most $7.1\cdot10^{-13}$. The [local checker](matched_saddle.py) locates the central endpoints in $[.35360177576,.35360177577]$ and $[6.97351979934,6.97351979938]$. Moving the trial endpoints costs below $10^{-18}$ by $|B_y|<20$ and endpoint vanishing. There is no contact-price discrepancy in this case.

For the derivatives put $i=2\int_l^h(f_H-f_C)dy$, $q_D=4\int_l^h x_H(f_H-f_C)dy$. Use the dimensionless charge and heat moments $n_i,u_i$ outside the direct interval. Then
$$
 \begin{aligned}
 \mathcal E_t&=2u_H+(q_D-Q_*)/2,&
 \mathcal E_s&=u_C-q_D+vi-P+Q_*,\\
 \mathcal E_d&=2n_H+i-P/v,&
 \mathcal E_e&=n_C-i+P/v.
 \end{aligned}                                                     \tag{4}
$$
At $P=P_0$ these are just the moment errors with weights at most two, up to the endpoint changes. Those changes are below $2\cdot10^{-11}$ in each derivative. For example the endpoint terms are the partial derivatives of $2B$ in the four prices. Their magnitudes are at most $2|x_i||f_{\rm other}-F(x_i+\ell_i)|$ in the slopes, with $|x_i|$ replaced by 1 in the intercepts. At the lower endpoint $x_i<3$ and all lead occupations are below $.1$, with both contacted occupations below $.2$ by the stationarity equation or the bound $x_C+\ell_C\ge (1+s)x_C+e>1.6$. The lower endpoint changes by less than $7\cdot10^{-12}$. At the upper endpoint all relevant logits exceed 9 and its change is less than $3\cdot10^{-11}$. Passing to $P$ adds at most $1.14\cdot10^{-9}$ to the $s$ derivative and at most $1.14\cdot10^{-9}/v_0$ to either intercept derivative. For the voltage derivative the endpoint formula and the alternating series for the Fermi integrals give $|\mathcal E_v|<5\cdot10^{-10}$ by the local checker. These estimates prove the norm bound.

Apply the [strict saddle argument](saddle.md), Section 5, with curvature constant $.01$. The distance to the center is at most $2\cdot10^{-7}$, and the saddle value differs from $\mathcal E(X_0;P)$ by at most $2\cdot10^{-16}$. The two endpoint signs follow from (3), so (2) has exactly one solution in the search region. Denote it by $(X_m,P_m)$.

## 3. Attaining the limiting heat and power

The interval and separate contacts at this solution have the prescribed four moments by (4). Their entropy equals $Q_*/2-P_m$ by (2). For any sufficiently small $\epsilon>0$, reduce power to $P_m-\epsilon$ **keeping heat exactly fixed**. Hold voltage and direct interval fixed. Adjust both contacted occupations by constants on the two unit intervals centered at $-1,1$ in each lead coordinate. The two moments there have independent columns. Thus adjustments of order $\epsilon$ suffice exactly, remaining strictly interior. Since the original occupations optimize the support pointwise and stay away from zero and one there, the loss in total score is $O(\epsilon^2)$. The entropy reserve for the new moments is consequently $\beta_m\epsilon-O(\epsilon^2)>0$. The [finite completion](../2026-12-19-jeffreys/transition.md), Section 2, applies. This proves the lower bound with exact heat.

## 4. A line with fixed heat coefficient

Set $\lambda_m=a_m/(2\beta_m)$. Its stated enclosure follows by evaluating on the $2\cdot10^{-7}$ cube around the center. For $2.105\le v\le2.175$ keep $t,d,e$ at the solution and use
$$
 s(v)=s_m+\frac{\lambda_m(d_m-e_m)}{1-\lambda_m}
                      (1/v-1/v_m).
$$
This keeps $a/(2\beta)=\lambda_m$ exactly. Write $\overline{\mathcal E}(v)$ for the residual on this path at $P_m$. Its value and derivative vanish at $v_m$. We verify strict concavity on the whole interval.

For fixed independent prices, $j_C=f_C-F(x_C+\ell_C)$. Differentiating (4) gives
$$
 \mathcal E_{vs}
 =2\int_l^h f_H\,dy+
 \left[-x_C\{2f_H-f_C+2(f_H-f_C)y'+(1+2y')j_C\}\right]_l^h .
$$
Indeed $\partial_v u_C=[-(1+2y')x_Cj_C]_l^h$ by using the native cold coordinate. Integration by parts in $q_D'$ leaves $-2\int f_C\,dy$ plus the endpoint contribution $[2x_H(2f_H-f_C+2(f_H-f_C)y')]_l^h$. Combine with the earlier formula for $i'$. Also
$$
 0\le \mathcal E_{ss}
 \le31+2\sum_{y=l,h}
 \frac{x_C^2(f_H-f_C+j_C)^2}{|B_y|}.
$$
Here the whole-contact term is at most $\int x^2 e^{.5-.6|x|}dx<31$. Inside the direct interval the subtracted contact curvature is nonpositive. Simple-root motion contributes the indicated squared partial derivatives, since $B_s=-x_C(f_H-f_C+j_C)$.

The [path checker](bridge.py) verifies the single-interval statement on seven larger voltage boxes. On 128 finer cells it then checks both roots and the curvature bounds, enclosing $2\int_l^h f_H dy$ between zero and $.25$ by $2e^{-v}<.25$. It verifies $|\mathcal E_{vs}|<.8$, $\mathcal E_{ss}<36$ and $|s'|<.0075$. Along this path $\mathcal E_s$ starts at zero and so $|\mathcal E_s|\le(.8+36\cdot.0075)\cdot.036<.04$. The checker uses this last bound and $s''=-2s'/v$ to establish on every cell
$$
 \overline{\mathcal E}''=\mathcal E_{vv}
       +2s'\mathcal E_{vs}+(s')^2\mathcal E_{ss}
       +s''\mathcal E_s<0 .
$$
Hence the contact inequality proves (1) there, strictly away from the unique voltage.

On the remaining voltages the path checker repeats the [global support calculation](high.md) with $\lambda_0=.06474287333$ and the stronger intercept $.3331507$. It omits only panels contained in $[2.105,2.175]$. For $q\ge0$ the hot mode gives $q\le2\int_0^\infty EF(E/2)dE=2\pi^2/3$, hence $|q-Q_*|<5.1$. Thus
$$
 p-\lambda_m(q-Q_*)
 \le .3331507+\lambda_0(1.52092508)+5.1(5\cdot10^{-7})
 <.431622963.
$$
For negative heat use $p\le q/2$. This proves the global line and the time-sharing claim by averaging. It also forces the unique steady voltage since the exterior gap is strict and the interior support is strictly concave.

## Replay

Use the same dependencies as [the free saddle](saddle.md), together with [matched_saddle.py](matched_saddle.py) and [bridge.py](bridge.py). Run with assertions enabled.

~~~sh
export PYTHONPATH=../2026-12-19-corner:../2026-12-19-jeffreys
python3 -B high_primal.py matched
python3 -B matched_saddle.py
python3 -B bridge.py --outer
~~~

See the [local transcript](matched_local.txt) and [supporting-line transcript](bridge_cert.txt). The local checker also contains an optional narrower exterior comparison for steady operating points. Only the path checker's exterior comparison is used in the proof.
