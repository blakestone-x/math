# The three-pole threshold and transient offsets

Consider the three-resonance chain of [the existence theorem](index.md) with terminals ordered by increasing occupation at $\tau$. We give an exact finite threshold bracket, then compute the constant offsets after the leading runaway terms. At the threshold itself the temperature also has a universal offset.

## 1. A unique critical width

Keep the two leads and $\tau$ fixed, and vary $h>0$. The function
$$
         \frac{A_h}{h^2}
           =\sum_{j=-,+}\int u\,p_j(u) f_j(\tau+hu)\,du
$$
has derivative $\sum_j\int u^2 p_j(u) f'_j(\tau+hu)\,du<0$ by the integrable second moment. Its limit at zero is positive by [the chain calculation](index.md), and its limit at infinity is $\int_{u<0}u p(u)\,du<0$ by dominated convergence. Thus there is a unique critical width $h_*$ and $A'_{h_*}<0$. By [the inversion theorem](inversion.md), the chain heats with $T$ of order $\sqrt t$ for $h<h_*$ and $t^{1/3}$ at $h=h_*$. For $h>h_*$ there is one globally attracting finite equilibrium. The chain moments used below are
$$
   B=\frac{10\pi h}{7},\qquad D=\frac{32\pi h^3}{7},
$$
using $\int 1/Q=3\pi/56$ in addition to the two residue integrals given there.

For the example $(\mu_-,T_-)=(0,2)$, $(\mu_+,T_+)=(16,1)$, $\tau=8$, the [interval certificate](chain.txt) gives
$$
 \begin{aligned}
 3.4852557526962618778128015592
       &<h_*<3.4852557526962618778128015593,\\
 -9.92649&<A'_{h_*}<-9.92648,\\
 0.108702570984705374547533
       &< A_{1/4}<0.108702570984705374547534 .
 \end{aligned}
$$
Run `python3 -B chain.py` with the adjacent [residue implementation](../2026-12-19-nine-poles/exact.py) and assertions enabled. For $j=-1,+1$ set
$$
 z\in\{-i,\sqrt3-i,-\sqrt3-i\},\qquad
 R_{jz}=\frac{4((z+j)^2+1)}{Q'(z)},\qquad
 y_{jz}=\tfrac12+\frac{i(\tau+hz-\mu_j)}{2\pi T_j}.
$$
The incoming particle fraction $m$ and moment $A_h$ of the inversion theorem obey
$$
 m=\tfrac12+\frac{2h}B\Re\sum_{j,z}R_{jz}\psi(y_{jz}),\qquad
 \frac{A_h}{h^2}=2\Re\sum_{j,z} zR_{jz}\psi(y_{jz}).
$$
Indeed compare each lead to a Fermi occupation centered at $\tau$ and send that comparison temperature to infinity in [the residue identities](../2026-12-19-nine-poles/residues.md). Its limiting occupation is $1/2$ and the total first moment of $p$ is zero. For each $j$, both $\Re\sum_z R_{jz}$ and $\Re\sum_z zR_{jz}$ vanish by the $O(u^{-4})$ decay. Thus real constant terms, logarithms of the temperatures and the polynomial particle term in the first-moment formula all drop out. The checker uses rational rectangles for these formulas, integer square roots to bracket $\sqrt3$, and the trigamma function for the derivative. It verifies the signs of $A_h$ at both bracket endpoints and bounds the derivative on the whole interval.

## 2. Offsets with only two finite moments

Use the notation of [the inversion theorem](inversion.md). Write $A=A_h$ in the chain. The argument in this section also applies to its general single-probe model. Put
$$
 R=\sqrt{2Y/a},\quad v=(\mu-\tau)/R,\quad
 r(v)=\sqrt{(1-v^2)/c},\quad
 g(v)=(1+e^{-v/r(v)})^{-1},\quad
 H(v)=\frac{Dg(v)(1-g(v))}{r(v)}.
$$
Let $g(v_*)=m$, $r=r(v_*)$, $C=Dm(1-m)$ and take $A>0$. Set
$$
 R_0=\sqrt{2At/a},\qquad b=\frac{C}{rA},\qquad
 k=-\frac{A v_*}{B g'(v_*)}.
$$
Then independently of the initial state
$$
 \begin{aligned}
  R&=R_0+b+o(1),\\
  \mu-\tau&=v_*R_0+v_*b+k+o(1),\\
  T&=rR_0+rb+r'(v_*)k+o(1).
 \end{aligned}                                                     \tag{1}
$$
In particular $(Y-At)/\sqrt t\to b\sqrt{2aA}$.

Indeed $v\to v_*$ and $\dot Y=A+I$ with $R I\to H(v_*)$ by the inversion theorem. The expansion of $dt/dR=aR/(A+I)$ gives $t=(a/A)(R^2/2-bR+o(R))$, which proves the first line. The particle estimate improves to
$$
             \int p f=B g(v)+O(R^{-2})
$$
by Taylor expansion, since $\int xp=0$, $\int x^2p<\infty$ and $T\asymp R$. Consequently
$$
 \frac{dv}{dR}=\frac{B(m-g(v))+O(R^{-2})}{A+I}-\frac vR .
$$
For $w=R(v-v_*)$ this yields
$$
   \frac{dw}{dR}
       =-\left(\frac{B g'(v_*)}{A}+o(1)\right)w-v_*+O(R^{-1}).
$$
The coefficient is eventually strictly damping, so variation of constants gives $w\to k$. This proves (1). In fact $w=k+O(R^{-1})$ by substituting $v=v_*+O(R^{-1})$ and $I=O(R^{-1})$ in this coefficient and integrating the resulting $O(R^{-1})$ forcing against an exponentially decaying kernel.

## 3. The tail correction and the critical transient

For the chain use $p_x=p(x/h)$ in energy coordinates $x=E-\tau$. It is even and satisfies $p_x=\lambda x^{-4}+O(x^{-6})$ with $\lambda=8h^4$. Define $F(y)=1/(1+e^y)$ and
$$
   K(\alpha)=\lambda\int_0^\infty
     \frac{F(\alpha-y)-F(\alpha+y)+2F'(\alpha)y}{y^3}\,dy,
       \qquad \alpha_* = \log((1-m)/m).
$$
The integral and its first derivative converge locally uniformly by Taylor expansion at zero and boundedness of all derivatives. Put $K_*=K(\alpha_*)$. For $v$ near $v_*$ and $T\to\infty$ one has
$$
         I=\frac{Dg(v)(1-g(v))}{T}
            +\frac{K(-v/r(v))}{T^2}+O(T^{-3}).                 \tag{2}
$$
In fact pair the positive and negative $x$ contributions to $I$ and separate the linear term at zero. In the remainder replace $p_x$ by $\lambda x^{-4}$ and use $y=x/T$. This gives the integral in (2). The error is bounded by a constant times
$$
         T^{-3}\int_0^\infty x^4 |p_x-\lambda x^{-4}|\,dx
$$
using the uniform cubic remainder bound, and the integral is finite.

If $A>0$, put
$$
          e=\frac{kH'(v_*)+K_*/r^2}{A}.
$$
Then
$$
       Y-At-a b R_0-a(e-b^2)\log R_0
                 \quad\text{has a finite limit}.               \tag{3}
$$
Unlike the offsets in (1), this last constant can depend on the initial state. Indeed $v=v_*+k/R+O(R^{-2})$, hence (2) gives $I/A=b/R+e/R^2+O(R^{-3})$. Expanding $dt/dR$ yields
$$
     \frac{A}{a}\frac{dt}{dR}= R-b+(b^2-e)/R+O(R^{-2}).
$$
The remainder is integrable. Equation (3) follows by integration and (1).

If $A=0$, set $R_c=(3Ct/(ar))^{1/3}$. We get
$$
 \begin{aligned}
     R&=R_c+\frac{K_*}{2Cr}+o(1),\\
     T&=rR_c+\frac{K_*}{2C}+o(1),\\
     \mu-\tau&=v_* R_c+\frac{v_*K_*}{2Cr}+o(1).
 \end{aligned}                                                     \tag{4}
$$
In this case $I\sim C/(rR)$. The equation for $v-v_*$ in the independent variable $R$ has damping coefficient $B(g(v)-m)/((v-v_*)I)\asymp R$, with continuous extension at $v=v_*$. Its forcing is $O(R^{-1})$. Therefore $v-v_*=O(R^{-2})$ by comparison with $\pm C_1/R^2$ for sufficiently large $C_1$, or by variation of constants. Use (2) to get $I=C/(rR)+K_* /(rR)^2+O(R^{-3})$. Integration gives
$$
         t=\frac{ar}{3C}R^3-\frac{a K_*}{2C^2}R^2+O(R).
$$
This proves (4).

## 4. Numerical checks

Run `python3 -B drift.py` with mpmath, NumPy and SciPy. The [diagnostics](drift.txt) compare the digamma formulas to direct quadrature, then integrate the full nonlinear equations in the independent variable $aR$ for the chain at $a=1$, $h=1/4$. The four columns after the radius are $R-R_0$, $R(v-v_*)$, $T-rR_0$ and $\mu-\tau-v_*R_0$. All three initial states approach the same offsets. Only [chain.py](chain.py) uses interval arithmetic.

At the critical width run `python3 -B critical.py` with the same numerical libraries. The [critical transient](critical.txt) gives $K_*/(2C)\simeq-0.824959514$, checked against the full nonlinear dynamics for three initial states. The code compares direct integration of the defining integral against
$$
     K(\alpha)=-\frac{\lambda}{4\pi^2}
               \Re\zeta(3,1/2+i\alpha/(2\pi)),
$$
where $\zeta$ is the Hurwitz zeta function. Indeed an integration by parts replaces the numerator of $K$ by $d(\alpha-y)+d(\alpha+y)-2d(\alpha)$ with $d=-F'$, and the denominator by $2y^2$. The Fourier transform $\int e^{-iky}d(y)dy=\pi k/\sinh(\pi k)$ follows from the beta integral by substituting $e^y$. Fourier inversion and $\int_0^\infty(1-\cos ky)y^{-2}dy=\pi|k|/2$ give
$$
       K(\alpha)=-\frac{\lambda\pi}2\int_0^\infty
                     \frac{k^2\cos(k\alpha)}{\sinh(\pi k)}\,dk .
$$
Absolute convergence permits the exchange of integrals here by the same cosine integral and exponential decay. Expanding the hyperbolic sine reciprocal in odd exponentials gives the stated formula.
