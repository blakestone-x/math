# A single floating probe adds no external currents, even with directional scattering

**Proposed theorem.** Take two external Fermi terminals with the same finite number $q$ of modes and one floating Fermi terminal with any finite number of modes. Fix all three reservoir states. Allow measurable energy-dependent unitary scattering with no time-reversal restriction. Require integrated particle and energy balance at the floating terminal. **The entire attainable set of external particle and energy currents equals that of the direct two-terminal device.** In particular a single probe cannot improve power at any efficiency, even when a magnetic field allows circulators. This is an extension of the reciprocal independent-probe argument. The extra issue is controlling both directed three-cycles.

## Statement for arbitrary mode counts

Let the capacities of $H,C,A$ be $h,c,n$. Use $k_B=h_{\rm Planck}=1$ and $f_i(E)=F(x_i)$, $x_i=(E-\mu_i)/T_i$, $F(x)=1/(1+e^x)$, with $T_i>0$. Let $D_{ij}(E)$ be total transmission **from $j$ to $i$**, including reflections for $i=j$. Unitarity makes each row and corresponding column sum equal to the terminal's mode count. Thus
$$
 j_i=\sum_j D_{ij}(f_i-f_j),\qquad \sum_i j_i=0 .
$$
Assume $\int(1,E)j_A\,dE=0$ over the real line. Write $J=f_H-f_C$ and
$$
 \mathcal K=\left\{\int(1,E)J(E)\tau(E)\,dE:\quad
 \tau\ \text{measurable},\ 0\le\tau\le1\right\}.
$$
Then every feasible external vector lies in
$$
 \left(\int j_H,\int E j_H\right)\in
 B\mathcal K,\qquad B=\min\{\max(h,c),\min(h,c)+n\}.
 \tag{1}
$$
When $h=c=q$, $B=q$ and every vector on the right is attainable simply by reflecting the probe and using $q$ direct two-mode blocks of transmission $\tau$. A symmetric unitary block can have diagonal $\sqrt{1-\tau}$ and off-diagonal $i\sqrt\tau$. The upper proof uses only nonnegative transmissions with the given row and column sums.

## Pricing the three possible terminals

Fix any affine external objective $p(E)$ and put $U=f_H-f_A$, $V=f_A-f_C$, so $J=U+V$. Choose an affine probe price $w(E)$ and let $z=p-w$. By both conservation laws,
$$
 \int p j_H=\int(-w j_A-p j_C).
$$
At each energy the nonnegative transmission flow is a circulation because of equal row and column totals. Subtract directed simple cycles until the flow is exhausted. Every subtraction can remove at least one positive edge, and the argument is pointwise. Self-loops contribute zero. The five other possible cycles have the following rewards per unit of cycle flow.

| Cycle | Reward |
|---|---|
| $H\to C\to H$ | $pJ$ |
| $H\to A\to H$ | $wU$ |
| $C\to A\to C$ | $zV$ |
| $H\to A\to C\to H$ | $wU+pV=pJ-zU$ |
| $H\to C\to A\to H$ | $pU+zV=pJ-wV$ |

Set $G=[pJ]_+$, where $[r]_+=\max(r,0)$. We show that a single affine $w$ gives
$$
 [wU]_+ + [zV]_+\le G,\qquad
 pJ-zU\le G,\qquad pJ-wV\le G. \tag{2}
$$
Cases in which the contacts are forced to be unused can simply discard them.

Let $a=x_A-x_H$ and $b=x_C-x_A$. Then $U,V$ have the signs of $a,b$, respectively. If $a,b$ are linearly independent as affine functions, write $p=k a+l b$ with real constants.

* If $k,l\ge0$, set $w=l b$ and $z=k a$. Then $zU,wV\ge0$, so both directed cycles satisfy (2). For $ab\le0$ the two contact rewards are nonpositive. For $ab>0$ the two differences have the same sign and both weights have that sign or vanish. Their two positive rewards sum to at most $pJ$.
* If $k,l\le0$, set $w=k a$ and $z=l b$. Both contact rewards are nonpositive. For $ab\le0$ also $zU,wV\ge0$. For $ab>0$, $p,w,z$ all oppose the common sign of $U,V$ or vanish, so the directed rewards $wU+pV$ and $pU+zV$ are nonpositive.
* If $k\ge0,l\le0$, set $w=0$. The two directed rewards are $pV$ and $pJ$. A positive $pV$ forces $ab>0$, so $pV\le pJ$. The only possible positive contact reward is $pV$.
* If $k\le0,l\ge0$, set $w=p$. The directed rewards are $pJ$ and $pU$. A positive $pU$ forces $ab>0$, so $pU\le pJ$, as required for both the directed and contact bounds.

If $a,b$ are dependent and $a+b$ is not identically zero, write $a=s(a+b)$, $b=(1-s)(a+b)$. For $0\le s\le1$, $U,V$ have the same weak sign and $w=0$ works. Otherwise
$$
 (a+b)j_A=(a+b)(-D_{AH}U+D_{AC}V)
$$
has a fixed sign, with both terms of that same sign. Its integral vanishes by the two floating conditions. Away from the possible single crossing, both incoming transmissions to $A$ from other terminals vanish almost everywhere. So do the outgoing ones by equality of row and column totals. Finally if $a+b$ vanishes identically, $f_H=f_C$ and $a j_A$ has a fixed sign, again with zero integral. All currents then vanish almost everywhere.

## From pointwise bounds to the full frontier

Let the three swap flows be $d,u,v$ in the order of the table and let the total of the two directed three-cycle flows be $r$. Using (2) the priced current is at most
$$
 G\,[d+r+\max(u,v)].
$$
The capacity constraints are $d+r+u\le h$, $d+r+v\le c$, $u+v+r\le n$. The bracket is at most $\max(h,c)$ and at most $\min(h,c)+n$, proving the pointwise upper bound $B G$. Therefore
$$
 \int p j_H\le B\int [pJ]_+
$$
for every affine $p$. The right side is the support function of $B\mathcal K$. This set is compact convex because the order interval $0\le\tau\le1$ is weak-star compact in $L^\infty$ and both components of $(1,E)J$ are integrable. Separation gives (1).

With equal external capacities there is thus an exact direct substitute at unchanged bias, power and heat. Any efficiency constraint using these moments is preserved. Optimizing bias cannot create an advantage. The proof does not establish the same conclusion with two floating terminals, where four-cycles appear.
