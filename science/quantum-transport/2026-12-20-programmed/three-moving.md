# A moving three-probe engine beats the first steady correction

Use the [moving-probe model](../2026-12-20-moving-cut/cut.md). The two leads and three floating probes each have one mode. All three probes have unit density. The scattering rule may vary with time, as in that model.

**Proposed theorem.** Fix any $T_H>T_C>0$. At every sufficiently small relative Carnot deficit $\delta>0$, there is a periodic schedule of reciprocal elastic swaps with a periodic physical probe trajectory, with
$$
      \frac{P}{K_*\delta^2}=6+O(\delta^{6/13}).
$$
It can attain the prescribed efficiency exactly. Consequently the supremum over such moving operation exceeds the supremum over **all steady devices** with the same resources by
$$
          (38.55653937526\ldots+o(1)) K_* \delta^{2+2/9}.
$$
Indeed the moving supremum is at most $6D(\delta)$ by [the folded bound](../2026-12-20-moving-cut/folded.md), with $D(\delta)=K_*\delta^2(1+O(\delta))$, and the [steady three-probe theorem](../2026-12-19-approach/three.md) gives the stated coefficient and exponent.

Only one probe actually moves. Its two operating arcs use opposite intercept offsets relative to the hot lead at the lead crossing, allowing its inventory to return over one period. Intervals involving the two other probes are tuned to keep those probes in exact balance at each instant. The switches between arcs are deliberately faster than the operating arcs.

The performance comparison assumes the instantaneous elastic scheduling convention, with no work charge or energy sidebands for changing the scatterer. No autonomous orbit of a fixed scatterer, stability, or optimal exponent for the moving class is claimed.

## 1. Variables and balance equations

Write $\Delta=T_H-T_C$, $h=T_C/\Delta$, $g=1/T_C-1/T_H$, $F(x)=1/(1+\exp x)$ and $w=-F'$. Take the maximizer $v>0$ of $v^3w(v)$. Set $\mu_H=0$, $\mu_C=\Delta v$ and $E_0=T_H v$. In the energy coordinate $z=g(E-E_0)$ the lead logits are
$$
          x_H=v+hz,\qquad x_C=v+(h+1)z.
$$
Use the small positive parameter $e$ and put $t=e^{13}$, $j_*=w(v)/2$. The expansions below are smooth in $\sqrt e$ after the indicated divisions. Assign probe logits
$$
 \begin{aligned}
          x_A &= x_H+t a+e^{12} s z,\\
          x_1 &= x_C+t(3-3z),\\
          x_2 &= x_C+t(-3-z).
 \end{aligned}
$$
We use $|a|\le 10$ and $1/2\le s\le 5/2$. All slopes are positive for small $e$. Every displayed logit thus describes a physical probe.

All currents and moments in the construction are in $dz$, using weights $1,z$. For a swap $i\to j$ the signed pair consists of the two integrals of $F(x_i)-F(x_j)$ on the indicated interval. It counts positively in net outflow at $i$. A zero pair of net outflows is equivalent to both physical balance conditions. If $A$ has net outflows $(P_A,Q_A)$ in these coordinates then
$$
  G\binom{t\dot a}{e^{12}\dot s}=\binom{P_A}{Q_A},
  \qquad
  G=\int_{\mathbb R} w(x_A)
                 \begin{pmatrix}1&z\\z&z^2\end{pmatrix}dz .       \tag{1}
$$
Indeed differentiate the subtracted particle and $z$-moment inventories and use conservation. The factor $1/g$ in physical integrals cancels. The matrix $G$ is uniformly positive definite on this compact parameter range, with a constant positive definite limit $G^0$.

Let $Z_{ij}$ be the zero of $x_j-x_i$. Intervals will abut these zeros. A useful rule is the following. If $x_j-x_i=d(z-Z_{ij})$ then
$$
 F(x_i)-F(x_j)=d(z-Z_{ij})\int_0^1 w(x_i+r(x_j-x_i))\,dr .
$$
On the interval of width $b$ to side $\sigma=\pm1$ of this zero, the current divided by $db^2$ tends to $\sigma w(X)/2$ as $b\to0$ if the crossing logit tends to $X$ and slopes remain bounded. The moment has the additional limiting factor of the center for bounded converging centers. The entropy integral, obtained by multiplying the integrand by $x_j-x_i$, divided by $d^2 b^3$ tends to $w(X)/3$. These statements and smooth extensions after division follow by setting $z=Z_{ij}+\sigma b u$ on $0\le u\le1$.

## 2. Exact control on the operating arcs

Hold $a$ fixed at $10$ or $-10$. Use all six swaps from $H,A$ to $C,1,2$, each immediately to the right of its crossing with width $t$. Allow one adjustable factor $b_0$ on the width of $H\to1$, initially one. The six crossing positions divided by $t$ tend to
$$
                 0,-3,3,\qquad a,a-3,a+3 .
$$
Each slope gap is $1+O(e^{12})$, so at the initial widths the currents divided by $t^2$ are $j_*+O(e^{12})$, and the moments divided by $t^2$ are $O(t)$.

To balance the two cold probes, add the following intervals of width $\sqrt t\,b_i$ with variable positive factors. The last column gives the desired limiting current divided by $t^2$.

| $i$ | Pair | Crossing | Slope gap | Side | Limit |
|---|---|---:|---:|---|---:|
| 1 | $1\to C$ | $1$ | $3t$ | right | $3j_*$ |
| 2 | $2\to C$ | $-3$ | $t$ | right | $j_*$ |
| 3 | $2\to1$ | $3$ | $-2t$ | left | $j_*$ |

By the interval rule each last-column value determines one positive initial $b_i$. These limits give the two necessary outward currents $2j_*,2j_*$ and zero moments. On dividing all four balances by $t^2$, their columns in the factors $b_0,b_1,b_2,b_3$ at zero are nonzero multiples of
$$
          (-1,0,0,0),\quad (1,1,0,0),\quad
          (0,0,1,-3),\quad (-1,-3,1,3),
$$
in the order particle and moment at 1, then particle and moment at 2. These vectors are independent. Thus smooth factors enforcing both balances exactly exist by the implicit function theorem. They differ from the initial ones by $O(\sqrt t)$ since the normalized residual at the initial values has this bound by the interval expansions. All estimates and continuations are uniform over the compact $s$ range by nonsingularity at every limiting parameter.

The remaining interval is $H\to A$, immediately to the right of the crossing
$$
                 Z=-e a/s,\qquad x_A-x_H=e^{12}s(z-Z),
$$
with width $e^7 b$. Denote its particle current divided by $t^2$ by $U$. We have
$$
                  U=s j_* b^2+O(e),\qquad
         \frac{P_A}{t^2}=3j_*-U+O(e^{12}),\qquad
         \frac{Q_A}{t^2}=e(a/s) U+O(e^7).
$$
Here the interval moment divided by $t^2$ is $Z U+O(e^7)$. Choose $b$ by the scalar equation $G_{22}P_A-G_{12}Q_A=0$, divided by $t^2$. At zero the solution $b=\sqrt{3/s}$ has nonzero derivative of the equation in $b$. Again smooth positive factors exist uniformly, with $U=3j_*+O(e)$. All ten intervals are disjoint for small $e$. The six intervals near zero have spacing at least $(3+o(1))t$ between centers, the last interval is at distance of order $e$ from zero and the three internal cold centers are separated from zero and each other.

Thus (1) gives exactly $\dot a=0$ and
$$
          \dot s=e^{15}\left(\frac{3j_*a}{s G^0_{22}}+O(e)\right).
                                                                    \tag{2}
$$
In particular $s$ increases on the positive arc and decreases on the negative one.

## 3. Closing the loop by short switches

During each switch turn off every swap except $H\to A$, now on a width $e^5$ to side $\sigma$ of the current crossing $Z$. Then
$$
       (P_A,Q_A)=-\sigma e^{22}(s j_*+O(e),O(e)).
$$
By (1),
$$
  \dot a=-\sigma e^9\left(s j_*[(G^0)^{-1}]_{11}+O(e)\right),
            \qquad \dot s=O(e^{10}) .
$$
This gives either sign of motion in $a$ and $ds/da=O(e)$ uniformly. In the variable $a$ the switch equation for $s$ is smooth, including the limit $e=0$.

Start at $(a,s)=(10,1)$, run the positive arc to $(10,2)$ and switch with $\sigma=1$ to $a=-10$. This gives $s=2+O(e)$. Determine the end of the negative arc by solving the switch equation for $\sigma=-1$ **backward** from $(10,1)$ to $a=-10$. Its starting $s$ in forward time is $1+O(e)$. The negative arc runs monotonically between those two prescribed values. Following the last switch forward closes the loop. All trajectories used in this construction stay within the stated compact parameter range for small $e$.

The two arcs take times of order $e^{-15}$ by (2), and the two switches times of order $e^{-9}$. Thus the switches occupy a fraction $O(e^6)$ of the period. The schedule can be prescribed in time once the orbit is known. The inventory equations hold off the finitely many switching instants and in integral form everywhere. On the operating arcs choose the ten swaps, on the switches just the one indicated swap and elsewhere reflection, so the rule is a measurable symmetric unitary at every time and energy.

## 4. Output and deficit

Let $J$ be the mean hot particle current in physical units and $\Sigma$ the mean total entropy production. By periodic balance of $A$, $gJ$ is the mean total current across the six productive contacts, independent of the potentially larger instantaneous current through the hot internal interval. Hence
$$
           gJ=6j_*t^2(1+O(e^6)).
$$
On an arc the six cross intervals together have entropy in $dz$ of $6w(v)t^3(1+O(\sqrt t))/3$. The cold internal intervals contribute $O(t^{7/2})$ and the hot internal interval contributes $O(e^{24}e^{21})=O(t^3 e^6)$. During switches the only active interval has entropy $O(e^{24}e^{15})=O(t^3)$, and the time fraction is $O(e^6)$. Thus
$$
           g\Sigma=2w(v)t^3(1+O(e^6)).
$$
The common period gives
$$
    \delta=\frac{\Sigma}{g E_0 J+\Sigma}
              =\frac{2h}{3v}t(1+O(e^6)),\qquad
    P=\Delta v J>0.
$$
The heat is positive by $\Sigma=g(Q-E_0 J)$ and the prescribed voltage. The mean currents and deficit depend continuously on $e>0$ by the smooth controlled arcs and switch equations. Extending the deficit by zero at zero, the intermediate value theorem gives every sufficiently small target, with $e^6=O(\delta^{6/13})$. Substitution gives $P=6K_*\delta^2(1+O(\delta^{6/13}))$, as claimed.

For the direct upper comparison in the introduction, [the finite-gap bound](../2026-12-19-directional-law/law.md) with no probes gives $D(\delta)\le K_*\delta^2(1-(T_H/T_C)\delta)^{-3}$. The reverse estimate to relative order $O(\delta)$ already follows from a single direct interval of width $t$ in $z$ at the maximizing $v$ by the same expansions. Thus the moving result and the exact steady correction give the announced difference of suprema.

This is an AI-assisted mathematical derivation for independent review.
