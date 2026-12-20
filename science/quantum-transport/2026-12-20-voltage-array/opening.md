# How much power does a second band buy?

## 1. A sharp gain at every fixed ratio above the threshold

Fix $r_c<r<1$ in the [minimum-voltage design problem](../2026-12-20-optimal-bias/frontier.md). Let $P_*(W)$ be the supremum of positive power at a device's global maximum over both lead potentials, when at least one such maximum must satisfy
$$
          w=\frac{|\mu_C-\mu_H|}{T_H-T_C}\ge W .
$$
The device is one fixed measurable transmission $0\le f\le1$. There is no heat restriction. For $w_d<W<w_0$ denote by $P_I(W)$ the best power under the same rules with just one full interval. By [the interval test](band-test.md), it occurs on the unique width with maximizing voltage $W$.

Let $w_\dagger,\ell_\dagger$ denote the [transition](transition.md), where the single interval ceases to be optimal as $W$ increases. We find the exact first gain beyond this point. The gain has an exponent greater than seven, despite the transverse crossing of the endpoint condition.

Use hot-temperature energy units and a unit Landauer prefactor. Orient positive voltage and denote $V_w=(1-r)w$. Use the hot offset $x$, cold offset $y=(x-V_w)/r$, current density $\phi_w(x)=F(x)-F(y)$ and $F(x)=(1+e^x)^{-1}$, $g(x)=F(x)(1-F(x))$. Set $t=1/r-1$.

Use $I_W=[x_1,x_2]$ for the optimal interval in these coordinates. Write $p_i=F(x_i)$, $q_i=F((x_i-V_W)/r)$ and $\eta=p_i-q_i$ at either endpoint. Recall the coefficients
$$
 U=1-p_1-p_2,\quad N=U(1+\eta)+2p_1p_2,\qquad
 C=\frac{U+2\eta}N,\quad D=\frac U N,\quad k=C-rD.
$$
A dagger subscript on these quantities denotes evaluation at $W=w_\dagger$.


For $W>w_\dagger$ put
$$
 \begin{aligned}
   c&=\frac{1-e^{-\ell_\dagger}}{1-e^{-\ell_\dagger/r}},
       & G(z)&=e^{-z}-c e^{-z/r},\\
   \delta&=1-C,\qquad
       L=\frac1t\log\frac{(1-D)e^{tW}}{c\delta},
       &\tau&=e^{-L}.
 \end{aligned}
$$

**Theorem.** As $W\downarrow w_\dagger$,
$$
 \boxed{\displaystyle
     P_*(W)-P_I(W)\ \sim\
       \delta\tau\,
       \frac{V_\dagger^2}{V_\dagger-k_\dagger}
                       (1-r)(1-e^{-\ell_\dagger}) .}                \tag{1}
$$
Here $V_\dagger=V_{w_\dagger}$ and $V_\dagger>k_\dagger>1-r$. Since $C_\dagger=1$ and $C'(w_\dagger)<0$ by the transition proof, $\delta\tau$ is asymptotic to a strictly positive constant times $(W-w_\dagger)^{1/(1-r)}$. A simple two-interval construction with unique global maxima at $W$ achieves the leading coefficient.

There is also rigidity. For devices achieving the leading gain in (1), choose their qualifying maxima, orient and translate to hot offset $x$ and denote the resulting transmissions by $f_W(x)$. Then
$$
    w-W=o(\delta\tau),\quad
    f_W(\cdot)\to{\bf1}_{I_\dagger},\qquad
    f_W(L+\cdot)\to{\bf1}_{[0,\ell_\dagger]}
$$
where $I_\dagger=I_{w_\dagger}$ and both limits are in local $L^1$. Thus the second band is a leading-order copy of the first, separated by a distance growing logarithmically. The theorem does not exclude extra structure farther away.


## 2. A translated Fermi inequality for a whole interval

Throughout this section use the critical interval data, omitting daggers. Put
$$
       \Phi(z)=\phi_{w_\dagger}(x_1+z),\qquad
       \lambda=(1-c)/\eta .
$$
We claim
$$
       G(z)-\lambda\Phi(z)
       \begin{cases}
           >0 & 0<z<\ell,\\
           =0 & z=0,\ell,\\
           <0 & z<0\ \text{or}\ z>\ell .
       \end{cases}                                                 \tag{2}
$$
Here $\ell=\ell_\dagger$. The choice of $c$ gives $G(0)=G(\ell)=1-c$, so both endpoint equalities hold. The argument extends the [single-line exponential comparison](../2026-12-20-optimal-bias/onset.md).

Set $a=e^{-x_1}$, $b=e^{-y_1}$, $q=b/a$, $n=1/t>6$, and $s=e^{-tz}$. Factoring $a e^{-z}$ from $\Phi$ gives
$$
  \Phi(z)=a e^{-z}\frac{1-q s}{(1+a s^n)(1+b s^{n+1})}.
$$
By the equal occupation drops at the endpoints,
$$
  c=\frac{q_1(1-q_2)}{p_1(1-p_2)},\qquad
  \frac{c}{q}=\frac{(1-q_1)(1-q_2)}{(1-p_1)(1-p_2)}>1,\qquad
  m:=\frac{\eta}{a(1-c)}
       =\frac{(1-p_1)(1-p_2)}{1-p_1-p_2+\eta}.
$$
We have $m<1$ since $\eta=2p_1p_2/(1+p_1+p_2)>p_1p_2$, and $m(1+a)>1$ since $\eta<p_1$. Also $q>1/2$ since $p_i<1/4$ and $q_1>2p_1/3$. Finally $r<c<1$ by strict concavity of $1-e^{-x}$ on $x>0$.


For $1/c\le s\le1/q$ we have $G<\lambda\Phi$ by signs. For $s>1/q$ this still holds since $(qs-1)/(cs-1)<1<m(1+a s^n)(1+b s^{n+1})$. On $0<s<1/c$ consider the ratio
$$
      \frac{\lambda\Phi}{G}
       =\frac{1-q s}{m(1-c s)(1+a s^n)(1+b s^{n+1})}.
$$
Its logarithmic derivative has the sign of $1-H(s)$ with
$$
 H(s)=\frac{(1-cs)(1-qs)}{c-q}
       \left(\frac{n a s^{n-1}}{1+a s^n}
                +\frac{(n+1)b s^n}{1+b s^{n+1}}\right).
$$
We show $H$ is strictly log concave in $s$. Write
$$
     P=\frac{a s^n}{1+a s^n},\qquad Q=\frac{b s^{n+1}}{1+b s^{n+1}}.
$$
Here $Q<P<1/2$ by $q s<1$ and $a s^n<(1/3)r^{-n}<e/3<1$. The two summands in parentheses have log derivatives, multiplied by $s$, equal to
$$
         n-1-nP,\qquad n-(n+1)Q.
$$
Their difference in absolute value is $d=1+nP-(n+1)Q>0$. The negatives of their second log derivatives multiplied by $s^2$ are
$$
      A=n-1-nP+n^2 P(1-P),\qquad
      B=n-(n+1)Q+(n+1)^2 Q(1-Q)>0.
$$


In fact $A>d^2$. For $s\le1$ we have $P\le1/4$, so
$$
      A-(1+nP)^2=n-2+nP[n(1-2P)-3]>0 .
$$
For $s\ge1$ we have $Q>P/2$ since $qs>1/2$. Hence $d\le1+nP/2$ and
$$
      A-(1+nP/2)^2=n-2+nP[n(1-5P/4)-2]>0.
$$
If the first summand has weight $\omega$ in the sum, the negative second log derivative of the sum times $s^2$ is $\omega A+(1-\omega)B-\omega(1-\omega)d^2>0$. The prefactor is also log concave, proving the claim about $H$.

Thus the ratio $\lambda\Phi/G$ starts above one at $s=0$, increases at first, can decrease on only one interval, and increases to infinity at $1/c$. Since it takes the value one at the two distinct interior points $e^{-t\ell}$ and $1$, it is strictly less than one between them and strictly greater outside. This proves (2).


## 3. Upper bound and rigidity

Return to the variable target $W>w_\dagger$ approaching $w_\dagger$. Keep $c,\Phi,\lambda$ fixed at the critical interval data. Use
$$
       B_w(x)=C g(x)-D g(y)-\phi_w(x),
          \qquad A_w=\frac{V_w-k}{V_w^2},
          \qquad y=(x-V_w)/r .
$$
Both $C,D$ are fixed by the interval at $W$. Section 5 of the [interval test](band-test.md) gives $V_W>k$ and $V_\dagger>k_\dagger$. Since $k_\dagger=1-rD_\dagger>1-r$, for sufficiently close targets $A_w$ is positive and increasing with derivative bounded below by a positive constant throughout $W\le w\le2$.

Take any device with global maximum power $P>0$ at $w\ge W$, and translate its spectrum to hot offsets, writing it as $f(x)$. At this point $w<2$ and the stationary equations give
$$
       -A_w P=\int B_w f\,dx\ge\int B_W f\,dx ,
           \qquad -A_W P_I(W)=\int_{I_W} B_W\,dx .                  \tag{3}
$$
The inequality holds because $B_w$ increases in $w$ for fixed $x$. A second test on this same device, now at voltage $V_\dagger$ and potentials translated so the critical left endpoint corresponds to $x=L$, gives
$$
              \int\Phi(x-L)f(x)\,dx\le P/V_\dagger .             \tag{4}
$$


Put $M(x)=B_W(x)+\delta\tau\lambda\Phi(x-L)$. We claim
$$
   \int\min(M,0)\,dx
      =\int_{I_W} B_W\,dx
              -\delta\tau\left[\int_0^{\ell_\dagger}(G-\lambda\Phi)\,dz
                                   +o(1)\right].                    \tag{5}
$$
Indeed for each sufficiently large fixed $R$, on $x\le L-R$ the unmodified $B_W$ is negative just inside $I_W$ and positive off the closed interval. For $x\le W$ use $C>D$, $D<1$ and monotonicity of $F(y)-Dg(y)$. On bounded sets use strict signs and simple endpoint zeros at the critical interval by Section 3 of the [finite frontier proof](../2026-12-20-optimal-bias/frontier.md). Finally, with $q_x=F((x-V_W)/r)$,
$$
  \frac{B_W(x)}{g(x)}
      =-\delta-e^{-x}+\frac{q_x(1-D+D q_x)}{g(x)}
      \ \ge\ -\delta-e^{-x}+(1-D)e^{tW} e^{-t x}
$$
for $x\ge W$. Since $t<1$ and $D_\dagger<1$, the last exponential dominates twice $e^{-x}$ for all sufficiently large $x$, and at $L-R$ equals $c\delta e^{tR}$. This proves the signs. On $x\le L-R$ the change to the negative part integral from the added term is bounded by $O(\delta\tau e^{-R})$, by the left tail of $\Phi$.


On $x=L+z$ with $z\ge-R$, the exact formula above gives
$$
    \frac{B_W(L+z)}{\delta\tau}
       =-e^{-z}+c e^{-z/r}+o(1)e^{-z}=-G(z)+o(1)e^{-z}
$$
uniformly there, since $\tau=o(\delta)$. Thus the rescaled negative part of $M$ on that region converges in $L^1$ to $\min(\lambda\Phi-G,0)$, which by (2) is nonzero precisely on $(0,\ell_\dagger)$. Letting $R$ grow proves (5).


By (3)–(5), since $0\le f\le1$,
$$
 A_w P\le A_W P_I(W)+\delta\tau
     \left[\int_0^{\ell_\dagger}(G-\lambda\Phi)\,dz
                          +\lambda P/V_\dagger+o(1)\right].
$$
Since $A_w\ge A_W>0$ uniformly and power is bounded by the step limit, $P\le P_I(W)+O(\delta\tau)$. Hence $\limsup P\le P_\dagger=V_\dagger\int_0^{\ell_\dagger}\Phi\,dz$. The bracket has upper limit at most
$$
           \int_0^{\ell_\dagger}G(z)\,dz
                        =(1-r)(1-e^{-\ell_\dagger}).
$$
This yields the upper bound in (1).

If the leading gain is attained along a sequence, then $P\to P_\dagger>0$ and the inequalities above must have slack $o(\delta\tau)$. In particular $(A_w-A_W)P=o(\delta\tau)$ and
$$
     \int |M|\,|f-{\bf1}_{M<0}|\,dx=o(\delta\tau).
$$
The derivative bound gives $w-W=o(\delta\tau)$. On compact sets of $x$ the limiting $M$ has strict signs away from the two critical endpoints. On compact sets of $z=x-L$, use instead $M/(\delta\tau)$, which likewise converges uniformly to a function with strict signs away from $0,\ell_\dagger$. Removing arbitrarily small neighborhoods of the endpoints and using $0\le f\le1$ proves both local convergence claims.


## 4. Two full intervals

Fix $0<a<\ell_\dagger$. Add the interval $[L,L+a]$ to the original $I_W$, adjusting the original endpoints to preserve both stationary equations at the original controls. These are the two zero integrals of $\phi_W-V_W g(x)$ and $g(y)-r g(x)$. The added moments are $O(\tau)$ and the endpoint Jacobian is invertible uniformly by Section 5 of the [interval test](band-test.md), since $k_\dagger<V_\dagger$. Hence the changes are $O(\tau)$ by the implicit function theorem. Their contribution to the change of the integral of $B_W$ is $O(\tau^2)=o(\delta\tau)$ since $B_W$ vanishes at both original endpoints. By (3) and the tail expansion, the power at this stationary point exceeds $P_I(W)$ by
$$
               \frac{\delta\tau}{A_W}
                    \left[\int_0^a G(z)\,dz+o(1)\right].
$$

For fixed $a$ this point is the unique global maximum for all sufficiently close targets. On bounded sets of controls the powers converge in $C^2$ to those of the primary critical interval. Escaping controls have limiting upper power at most the optimum of the width-$a$ interval alone, strictly less than $P_\dagger$ by strict width monotonicity of power. Indeed the positive contribution of the primary interval tends to zero by the bounded-support escape bound of the [threshold proof](../2026-12-20-optimal-bias/voltage.md), and the second interval can never exceed its own optimum. Thus only neighborhoods of the two primary optima matter. Both are strictly concave locally by nondegeneracy, so the specified stationary point is the only possible maximum in the positive neighborhood. No point in the negative neighborhood can win. Reflecting both potentials about the midpoint of the adjusted primary interval preserves the primary power exactly and changes the remote contribution from strictly negative to strictly positive, by its location far to the right.


Letting $a\uparrow\ell_\dagger$ after $W\downarrow w_\dagger$ gives (1). A diagonal choice of the widths tending to $\ell_\dagger$ gives two-interval devices attaining the leading coefficient with unique maxima.
