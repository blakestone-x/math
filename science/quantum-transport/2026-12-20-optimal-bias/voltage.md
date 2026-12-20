# A temperature threshold for the voltage at maximum power

## 1. A sharp change for fixed spectra

Consider steady two-terminal elastic transport without probes. Fix the hot and cold temperatures $T_H>T_C>0$ and a nonnegative transmission spectrum independent of both chemical potentials. Vary the two potentials independently to maximize electrical power, with no heat constraint. Write
$$
 r=T_C/T_H,\qquad w=\frac{|\mu_C-\mu_H|}{T_H-T_C}.
$$
The question is whether the normalized voltage $w$ can exceed the voltage at maximum power for a single infinitely narrow line, with its potential offset and voltage both optimized.

**Theorem.** Let $w_0(r)$ be that single-line value, defined explicitly below. There is a threshold
$$
             .8600055100<r_c<.8600055102 .
$$

* If $0<r\le r_c$, every positive-power stationary point for every fixed spectrum has $w\le w_0(r)$. Equality requires a single line. The bound is sharp even as a supremum over finite-width reciprocal one-channel filters at global maximum power.
* If $r_c<r<1$, two disjoint full-transmission intervals in a single channel suffice to produce a **unique global maximum over both polarities** with $w>w_0(r)$.

For example, at $r=1/2$ the sharp bound is $1.2047266<w_0<1.2047268$. The theorem compares voltages at the power maxima of different fixed devices. It makes no claim that the two-interval construction maximizes absolute power over designs. A weaker bound valid at every temperature ratio is given in Section 6.

The proof works for bounded measurable transmissions on the full energy line and for finite positive measures, including point masses. A line means a positive point mass. More generally the upper bounds apply whenever the indicated power integral and its first derivatives can be obtained by absolutely convergent integration. A common positive prefactor in all powers is immaterial.

## 2. The one-line reference

Use $T_H$ as energy unit. By reflecting energies and both potentials we may take the cold potential $v$ larger than the hot potential $h$. For the reflected problem use the reflected spectrum. Define
$$
 V=v-h=(1-r)w,\quad x=E-h,\quad y=\frac{E-v}{r}=\frac{x-(1-r)w}{r},
$$
$$
 F(x)=\frac1{1+e^x},\quad g(x)=F(x)(1-F(x)),\quad
 A(x)=\tanh(x/2),\quad \phi=F(x)-F(y).
$$
Thus $g'=-Ag$, and the power under a fixed spectrum $\sigma$ is $P=V\int\phi\,d\sigma(E)$. At a stationary point,
$$
   I=\int\phi\,d\sigma=(1-r)w\int g(x)\,d\sigma,\qquad
                    \int g(y)\,d\sigma=r\int g(x)\,d\sigma .              \tag{1}
$$
These follow by differentiating in $h,v$ separately.

For one line take unit mass. Positive power at positive voltage requires $y>x>w>0$. A maximum exists in this interior since $P\le x F(x)$ and the positive region has $x<y<x/r$. At stationarity set $a=A(x_*)$, $b=A(y_*)$ at the line. Then (1) gives
$$
 \begin{aligned}
 b&=\sqrt{1-r(1-a^2)},& x_*&=2\operatorname{atanh}a,& y_*&=2\operatorname{atanh}b,\\
 w_0&=\frac{x_*-r y_*}{1-r}=\frac2{a+b}. &&
 \end{aligned}                                                        \tag{2}
$$
The middle expression for $w_0$ increases strictly with $a\in(0,1)$, since $dy_*/dx_*=a/b$, while the last decreases strictly. Thus the solution is unique and analytic in $r$. We have $a>1/2$, since otherwise $x_*\le\log 3$ but $w_0>4/3$.

The maximum is nondegenerate. In independent coordinates $(x,y)$ the Hessian of $(x-ry)\phi$ there divided by $g(x_*)$ is
$$
 \begin{pmatrix}
 V_0 a-2 & 2r\\
 2r & -r(2r+V_0 b)
 \end{pmatrix},\qquad V_0=(1-r)w_0 .
$$
The determinant $r V_0[2b-2ra-V_0ab]$ is positive since $V_0ab<2(1-r)b$. This and the negative diagonal give negative definiteness. The sole other global maximum for a single line is obtained by reflecting about its energy.


## 3. An inequality for every energy

Set
$$
 c=\frac{2b}{1+ab},\qquad d=\frac{2a}{1+ab}.
$$
Then $0<d<1$, $d<c$, $ca=db<1$ and $c-rd=(1-r)w_0$. The key distinction is whether $c\ge1$.

**Lemma.** Suppose $c\ge1$. For $w\ge w_0$ and all $x\in\mathbb R$,
$$
    D_w(x):= c g(x)-d g(y)-F(x)+F(y)\ \ge0,                        \tag{3}
$$
where $y=(x-(1-r)w)/r$. Equality holds only for $w=w_0,\ x=x_*$.

**Proof.** The function $F(y)-d g(y)$ decreases strictly, with derivative $-g(y)(1-d A(y))$. Thus $D_w$ increases strictly in $w$ at fixed $x$. Set $w=w_0$. For $x\le w_0$ we have $y\le x$ and $D_{w_0}(x)\ge(c-d)g(x)>0$.

For $x\ge w_0$ use $A=A(x)$ and $B=A(y)$, so $B\ge A\ge t:=\tanh(w_0/2)>0$. At the line optimum, (1) gives $D_{w_0}(x_*)=0$. The derivative in $x$ is
$$
             g(x)(1-cA)-r^{-1}g(y)(1-d B).
$$
For $A\ge1/c$ this is strictly negative. For $t\le A<1/c$ its sign is that of $U-1$, where
$$
 U=\frac{r g(x)(1-c A)}{g(y)(1-d B)} .
$$
We have $U(t)<1$ and $U(a)=1$. Its logarithmic derivative in $x$ equals
$$
 \begin{aligned}
 H(A)&= r^{-1}L_d(B)-L_c(A),\\
 L_j(z)&=z+\frac{j(1-z^2)}{2(1-jz)}
        =\frac{3z+1/j}{2}+\frac{j^2-1}{2j(1-jz)} .
 \end{aligned}
$$
Here $L_c$ is increasing and convex and $L_d$ is concave. Also $B$ is increasing and concave as a function of $A$, since
$$
  \frac{dB}{dA}=\frac{1-B^2}{r(1-A^2)},\qquad
  \frac{d}{dA}\log\frac{dB}{dA}=\frac{2(A-B/r)}{1-A^2}<0 .
$$
Where $L_d$ is increasing, $H$ is concave by composition. On the remaining final interval, if present, $H$ is strictly decreasing. Thus $\{H>0\}$ is an interval. It contains $a$, as
$$
 H(a)=(r^{-1}-1)b-\frac{a(b-a)^2}{1-ab}
    =(b-a)\left[\frac{b(b+a)}{1-b^2}-\frac{a(b-a)}{1-ab}\right]>0 .
$$


Consequently $U<1$ up to $A=a$ from the left. Indeed $U$ can only decrease and then increase there, ending with a strictly increasing portion. After $a$ it increases at first and can only decrease thereafter. Hence $D_{w_0}$ decreases strictly to zero at $x_*$, increases immediately afterward, and may then turn down but cannot turn up again. Since $D_{w_0}(x)\to0$ at infinity, it is strictly positive for every $x>x_*$. This proves the lemma.

Integrating (3) at a stationary point and using (1) yields
$$
   0\le\int D_w\,d\sigma=(1-r)(w_0-w)\int g(x)\,d\sigma.
$$
This excludes $w>w_0$ and proves the equality condition. The lemma uses both balance identities from independent control of the two potentials.

## 4. Two narrow bands when the inequality fails

Assume $c<1$. At $w=w_0$ take $x_2$ large and finite. Then
$$
 \frac{D_{w_0}(x_2)}{g(x_2)}\longrightarrow c-1<0
              \quad\text{as } x_2\to+\infty
$$
since $y-x\to+\infty$. Fix $x_2>x_*$ with $D_{w_0}(x_2)<0$. Use a unit line at $E=0$ and a line of small mass $\epsilon>0$ at $E_2=x_2-x_*>0$. The first positive-voltage optimum has $h=-x_*$ and $v=h+(1-r)w_0$ at $\epsilon=0$.

Nondegeneracy gives a smooth branch of local maxima there. Along it (1) gives the exact identity
$$
       \int \left[D_w(x)+(1-r)(w-w_0)g(x)\right]d\sigma=0 .
$$
At $\epsilon=0$ the derivative of $D_{w_0}(x)$ in $x$ vanishes at $x_*$. Differentiating the identity therefore gives
$$
 w'(0)=
 \frac{-D_{w_0}(x_2)}
      {\left.\partial_w D_w(x_*)\right|_{w=w_0}+(1-r)g(x_*)}>0 .
$$
The denominator is positive by the first observation in the lemma, which uses only $d<1$.


The second line also selects the positive-voltage optimum as the unique global maximum. At the two optima of the unperturbed line the first variations of the optimized powers are precisely the powers per unit mass of the added line. At the positive optimum this is strictly positive because $x_2>w_0$. At the reflected optimum it is strictly negative, since reflection about zero sends $E_2$ to $-E_2$ and the offset there is $2x_*-x_2$. We take $x_2$ large enough that $2x_*-x_2<w_0$.

To exclude distant competitors, all candidate spectra here have common bounded support and bounded total mass. For either polarity a positive power density requires the offset $x$ to have the sign of $V$ and $|x|>|V|/(1-r)$. The density is then bounded by $|x|F(|x|)$. Thus upper power outside compact sets of the two potentials tends uniformly to at most zero. On compact sets the powers converge in $C^2$ to those of the first line, so all global maxima for sufficiently small $\epsilon$ lie in the two neighborhoods of strict negative definiteness. The strict first-variation comparison selects just one.

Now hold such an $\epsilon$ fixed, take full unit transmission on two intervals centered at $0,E_2$ of widths $\ell,\epsilon\ell$ and divide powers by $\ell$. The same compactness and $C^2$ convergence as $\ell\downarrow0$ preserve the unique global maximum near the chosen branch and its strict excess voltage. The common division has no effect on the maximizing potentials. This proves the two-band claim. With the second band omitted the same argument shows that single full intervals of vanishing width attain voltages tending to $w_0$ at their global maxima, proving sharpness in the first regime.

## 5. Computing the unique threshold

The boundary $c=1$ means $b=1/(2-a)$. Let $p=e^{-x_*}=(1-a)/(1+a)\in(0,1/3)$. On this boundary $e^{-y_*}=p/(1+2p)$ and (2) becomes
$$
 \begin{aligned}
   r&=R(p):=\frac{(1+2p)(1+p)^2}{(1+3p)^2},\\
   0&=Z(p):=-\log p-\rho(p)\log(1+2p)-K(p),\\
   \rho(p)&=\frac{R(p)}{1-R(p)},\qquad
   K(p)=\frac{(1+p)(1+3p)}{1+2p-p^2}.
 \end{aligned}                                                       \tag{4}
$$
Conversely a root in this interval gives $c=1$ by uniqueness in (2).


Here $R$ decreases strictly, while $K$ and $p\rho=(1+2p)(1+p)^2/[2(1+2p-p^2)]$ increase strictly, by differentiation. Using $\log(1+2p)<2p$ with $\rho'<0$ gives
$$
   Z'<-\frac1p-2(p\rho)'+\frac{4p\rho}{1+2p}-K'<0 ,
$$
since $4p\rho/(1+2p)=2(1+p)^2/(1+2p-p^2)<3<1/p$. So there can be only one boundary.

As $r\to0$, $b\to1$ and $c>1$ for small enough $r$, while as $r\to1$, $b-a\to0$ and $c<1$ for $r$ sufficiently close to one. For both sign claims it suffices that $a$ is bounded away from one. Indeed
$$
   y_*-x_*=\int_r^1 \frac{ds}{s\sqrt{1-s(1-a^2)}}\le\frac{-\log r}a ,
   \qquad x_*=w_0+\frac{r(y_*-x_*)}{1-r}<4
$$
since $a>1/2$, $w_0<2$ and $-r\log r<1-r$. Continuity now proves the dichotomy with $r_c=R(p_c)$ where $Z(p_c)=0$.

The small [rational checker](voltage.py) encloses logarithms by the series for $2\operatorname{atanh}((x-1)/(x+1))$, using a geometric tail. It brackets the root of (4) and the value of (2) at $r=1/2$. Run with assertions enabled using Python 3.

~~~sh
python3 -B voltage.py
~~~


## 6. A comparison at finite changes of voltage

The following simpler inequality applies at every $r$, also when a fixed direct path is added to a separate probe network. Hold the crossing energy $E_*=h+w=v+rw$ fixed, so $x=w+(E-E_*)$ and $y=w+(E-E_*)/r$. Let $P_D(w)$ denote direct power at these potentials. Put $G(w)=w g(w)$.

For $0<w_1<w_2$ one has
$$
                  \frac{P_D(w_1)}{G(w_1)}\ge
                  \frac{P_D(w_2)}{G(w_2)} .                         \tag{5}
$$
Indeed the derivative in $w$ of the direct power density divided by $G$ is
$$
 \frac{(1-r)\phi}{g(w)}
 \left[A(w)-\frac{A(x)+A(y)}2\right]\le0.
$$
This uses $g(x)-g(y)=\phi[A(x)+A(y)]/2$. Above the crossing energy $\phi$ is positive and the bracket negative. Below it both signs reverse. The integrated inequality is strict unless the spectrum is concentrated at the crossing energy, and the coefficient is sharp since single lines approaching the crossing have a $w$-independent leading term in this normalized density.

In particular every positive-power stationary point has $w\tanh(w/2)<1$ by strict negativity of the derivative of the normalized power. This elementary bound alone would allow $w$ up to about $1.5434$.

For the probe application, let $P_c^0$ be the bare cycle power at $w_2$ and let $P_e^0$ be the power at any bare equilibrium at $w_1$. Suppose the direct path leaves the probe equations unchanged. Denoting the new powers by $P_c,P_e$ gives
$$
        P_e\ge \frac{G(w_1)}{G(w_2)}P_c+
                       P_e^0-\frac{G(w_1)}{G(w_2)}P_c^0 .
$$
The same statement holds under simultaneous reflection for negative voltage. This gives a converse valid simultaneously for arbitrary nonnegative direct spectra. A different pair of steady potentials can give a tighter comparison, as in the [eight-band example](../2026-12-20-one-percent/converse.md).
