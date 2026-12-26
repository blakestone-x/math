# Uniqueness from the difference of two boundary responses

This lemma includes the logarithmic case $\beta=1$. A divergent term shared by all spectral parameters disappears before we apply an inverse theorem for canonical systems.

## Statement

Suppose $0<\beta\le2$ and $P$ is positive and locally absolutely continuous on $(0,\infty)$ with $P(t)\asymp t^\beta$ with fixed comparison constants on the entire half-line. Write $H=P'/P$ almost everywhere. For every $s>0$ suppose $D(t,s)$ is locally absolutely continuous in $t$ and satisfies

$$
0\le D(t,s)\le s,\qquad D_t=HD+(D^2-s^2)/2 .
$$

Then the following limits exist and determine $P$ and all the $D$ uniquely.

$$
K(s)=\lim_{t\downarrow0}\frac{D(t,s)/s^2-D(t,1)}{P(t)} .
$$

In particular, if $K(s/b)-K(1/b)=b^{1-\beta}K(s)$ for all $s,b>0$, then

$$
P(t)=P(1)t^\beta,\qquad H(t)=\beta/t\ \text{a.e.},\qquad D(t,s)=D(1,st)/t .
$$

The scaling condition holds for $K(s)=c(s^{\beta-1}-1)$ when $\beta\ne1$ and for $K(s)=c\log s$ when $\beta=1$.

## Removing the common term

Write $E_s=D(t,s)/(s^2P(t))$. Then

$$
E_s'=\tfrac12 s^2P E_s^2-\tfrac1{2P}.
$$

Thus $0\le E_s(t)\le E_s(1)+\tfrac12\int_t^1 P^{-1}$ for $0<t<1$. The bound is $O_s(1)$ for $\beta<1$, $O_s(1+|\log t|)$ for $\beta=1$ and $O_s(t^{1-\beta})$ for $\beta>1$. In all cases $PE_s^2$ is integrable at zero. Consequently $E_s(t)-\tfrac12\int_t^1 P^{-1}$ has a finite limit there. Choose the additive constant in $r(t)=\tfrac12\int_t^1 P^{-1}+\mathrm{constant}$ so that $E_1-r\to0$. Hence $F_s=E_s-r$ extends continuously to zero with value $K(s)$, and

$$
F_s'=\tfrac12 s^2P(F_s+r)^2 .
$$

Use the canonical system

$$
JY'=z\mathcal H Y,\quad
J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
\mathcal H=\frac{P}{2}\begin{pmatrix}r^2&r\\r&1\end{pmatrix}.
$$

Its Hamiltonian is nonnegative and locally integrable up to zero by the same bounds. Its total trace is infinite since $\int_1^\infty P=\infty$. On every interval its null spaces have trivial common intersection because $r'=-1/(2P)<0$. For $z=-s^2$ the ratio $Y_2/Y_1$ obeys the equation for $F_s$.

## Why the real data identify the Weyl function

Take a finite endpoint $b\ge1$, impose $Y_2(b)=-r(b)Y_1(b)$, and write $m_b(z)=Y_2(0)/Y_1(0)$. At $z=-s^2$ solve the $E_s$ equation backward with terminal value zero, denoting the solution by $E_{s,b}$. Backward comparison gives $0\le E_{s,b}\le E_s$ on $(0,b]$. Indeed, the backward field points into the positive half-line at zero and uniqueness prevents crossing the upper solution. The same estimates at zero as above give a finite limit of $E_{s,b}-r$. The solution $Y_1(t)=\exp(-s^2\int_0^t P E_{s,b}/2)$, $Y_2=(E_{s,b}-r)Y_1$ shows that no pole occurs at any negative real argument. The difference $E_s-E_{s,b}$ satisfies a linear equation with coefficient $s^2 P(E_s+E_{s,b})/2\ge0$, so

$$
0\le K(s)-m_b(-s^2)\le E_s(b)\le \frac1{sP(b)}\longrightarrow0 .
$$

For nonreal $z$, integration of the Lagrange identity excludes a pole, since a nonzero solution with $Y_1(0)=0$ would have zero $\mathcal H$-norm. A solution of zero norm must be constant and in every null space, which is impossible. With $Y_1(0)=1$ the same identity gives

$$
\operatorname{Im}m_b(z)=\operatorname{Im}z\int_0^bY^*\mathcal H Y\,dt .
$$

In particular nonreal inputs have nonreal outputs. The functions are holomorphic on the disk $|z+1|<1/2$ by the integral equation for the fundamental matrix and the absence of poles. Their real values there are uniformly bounded for $b\ge1$. In fact $K$ is bounded for $-s^2$ in this disk by the preceding comparison at $b=1$ and continuity of $m_1$ on the closed negative segment. By Montel’s theorem, omitting two real numbers outside this bound gives a normal family. For $b\to\infty$ any subsequential limit is holomorphic and takes the values $K(s)$ on the negative real segment, which determine it uniquely by the identity theorem.

For any $z$ in the upper part of the disk, the corresponding solutions with $Y_1(0)=1$ converge on finite intervals by continuity in the initial data. The norm identity bounds the integral of $Y^*\mathcal H Y$ for the limiting solution on each such interval by $\operatorname{Im}m(z)/\operatorname{Im}z$, with $m$ the limit. Hence this solution is square integrable on the half-line. The limit-point condition identifies $m$ as the Weyl function. Its values on the upper part of this disk determine it throughout the upper half-plane.

## Recovering the time coordinate

By the de Branges inverse theorem, two systems with this same Weyl function have the same trace-normalized Hamiltonian almost everywhere. See [Eckhardt, Kostenko and Teschl, §2.1, equations (2.1)–(2.6) and Theorem 2.2](https://arxiv.org/pdf/1412.0277#page=3). In detail, put $T_i(t)=\int_0^t\operatorname{tr}\mathcal H_i$. Changing variables to $T_i$ divides the Hamiltonian by its trace and preserves the initial data and square integrability. Each $T_i$ ranges from zero to infinity and has continuous positive derivative on the open half-line. With $\phi=T_2^{-1}\circ T_1$ one obtains

$$
\mathcal H_1(t)=\phi'(t)\mathcal H_2(\phi(t)).
$$

This equality holds everywhere on the open half-line by continuity. The bottom entry and off-diagonal ratio give $P_1=\phi' (P_2\circ\phi)$ and $r_1=r_2\circ\phi$. Differentiating the latter yields $1/P_1=\phi'/(P_2\circ\phi)$. Thus $(\phi')^2=1$. Since $\phi$ is increasing and starts at zero, $\phi(t)=t$. This proves uniqueness of $P$. For a fixed $P$ the same backward difference estimate between any two admissible $E_s$ bounds their discrepancy at every $t<b$ by $1/(sP(b))$, proving uniqueness of $D$.

Finally replace $P(t)$ by $P(bt)/b^\beta$ and $D(t,s)$ by $bD(bt,s/b)$ for an arbitrary $b>0$. These functions still satisfy the differential equation and bounds. The new response is $b^{\beta-1}\{K(s/b)-K(1/b)\}$, equal to $K(s)$ under the scaling condition. Uniqueness forces the stated scaling.
