# Two arbitrary concentric shells: short ranks and a population cutoff

Let $A,B$ be nonempty finite sets on concentric circles of radii $1$ and $0<t<1$, respectively. Write $a=|A|$, $b=|B|$. Allow the common center as an optional extra site, so $n=a+b+\epsilon$ with $\epsilon\in\{0,1\}$. Count unordered pairs of distinct sites and call a positive realized length **rare** if its multiplicity is at most $n$. Put $m$ equal to the minimum length and $D$ equal to the diameter.

**Theorem 1 (short regime).** If $n\ge5$ and $m/t\le1/5$, there is a rare length in
$$
                [m,\,2m\sqrt{1-m^2/(4t^2)}) .
$$
This interval is entirely below $D$. In particular there are two distinct rare lengths.

**Theorem 2 (population).** If $a\ge38$ or $b\ge32$, there are two distinct rare lengths. Consequently this holds for **every** $n\ge70$ in this two-shell family.

There is no assumption on regularity, angular arithmetic, relative phase, population ordering, or whether the shortest length is mixed. These are sufficient conditions for [Erdős #132](https://www.erdosproblems.com/132), not an assertion for arbitrary planar sets.

The diameter is always rare: during one turn of an oriented axis, its maximizing and minimizing convex hull vertices each change at most $n$ times, and every ordered diameter pair uniquely realizes these extrema in its direction (and therefore on an open interval). Thus at most $2n$ ordered diameter pairs occur. We seek another rare length.

## 1. The short interval

Assume the hypotheses of Theorem 1. For minor angle $s\in[0,\pi]$ write
$$
       C(s)=2\sin(s/2),\qquad T(s)=tC(s),\qquad
       L(s)=\sqrt{(1-t)^2+tC(s)^2}.
$$
These are the outer, inner and mixed lengths; they are strictly increasing. Define $\alpha,\eta$ by $C(\alpha)=T(\eta)=m$. Then
$$
       0<\alpha<\eta<.21,\qquad
       d_*=T(2\eta)=2m\cos(\eta/2)<t.
$$
Indeed $\sin(.105)\ge .105-.105^3/6>.1$. All outer and inner angular separations are at least $\alpha$ and $\eta$ respectively, even if one of these steps is not realized. We have $C(2\alpha)=2m\cos(\alpha/2)>d_*$.

We have $D\ge d_*$. With the center present this follows from $D\ge1$. Otherwise at least one shell has three sites. Among three cyclic gaps of those sites, if all are at most $\pi$, one is at least $2\pi/3>2\eta$. If one exceeds $\pi$, its complementary arc comprises two gaps each at least that shell's required step. In either case some minor separation is at least twice the required step.

Each same-shell pair in $[m,d_*)$ uses a single consecutive gap: any intermediate site on the minor arc forces at least twice the required step. Consequently, **in total across the interval**, the within-shell pair counts are at most $a$ and $b$. There is no center contribution. For a singleton take the full-turn gap, and for two sites use the gap actually traversed by the minor arc.

Suppose $m$ is not rare. Then there is an actual mixed shortest pair; put $L(\gamma)=m$, $0\le\gamma<\eta$ (since $L(\eta)^2=(1-t)^2+m^2/t>m^2$). Every mixed separation is at least $\gamma$. Also
$$
         1-t\le m\le t/5,\qquad t\ge5/6,\qquad
         \alpha\ge m=2t\sin(\eta/2)>.83\eta.                 \tag{1}
$$
The last strict bound uses $2\sin(\eta/2)\ge\eta(1-.105^2/6)$.

Let $g_A,g_B$ count cyclic gaps not equal to the required steps $\alpha,\eta$ on their respective shells. Let $Q$ be the number of mixed shortest pairs. Our assumption gives
$$
        n<(a-g_A)+(b-g_B)+Q,\qquad Q>g_A+g_B.             \tag{2}
$$
Each same-shell candidate at a fixed positive angle less than $\pi$ uses a directed slot, specified by its initial site and its sign (clockwise or counterclockwise). The numbers of missing slots at the required steps are $2g_A,2g_B$, since each actual pair uses two slots. For $\gamma>0$, assigning every mixed shortest incidence at one shell either the same sign at that site or always the opposite sign is injective: the site and signed angle determine the other site.

Two tests will be useful.

* If two distinct mixed angles in $(0,\pi)$ differ by less than $\alpha$ and both give lengths in $[m,d_*)$, their total mixed count is at most $2\min(a,b)$. Indeed the same signed slot cannot be used by both angles at any pin, on either shell, by separation of the targets. The two total length counts therefore sum to at most $a+b+2\min(a,b)\le2n$. When both are realized at least one is rare.
* Suppose a realized mixed length $z=L(s)$ lies in $[m,d_*)$, $0<s<\pi$, and its same-shell angles $s_A,s_B$ given by $C(s_A)=T(s_B)=z$ both lie strictly within $\gamma$ of $s$. Then $z$ is rare. At each mixed incidence on either shell the same-sign same-shell candidate would give a mixed pair of separation less than $\gamma$, impossible. Thus with $E_A,E_B,Q_z$ the three pair counts at $z$, one has $2E_A+Q_z\le2a$ and $2E_B+Q_z\le2b$. Add and halve.

## 2. Angular estimates

All decimals below denote exact rationals. For $0\le\gamma\le\eta/2$ we have
$$
               L(\eta+\gamma)<T(2\eta).                    \tag{3}
$$
Indeed
$$
     L(\eta+\gamma)^2
       =m^2+2t(\cos\gamma-\cos(\eta+\gamma))
       \le t^2\eta^2+t\eta(\eta+2\gamma),
$$
using $\sin x\le x$ upon integration. Dividing by $t^2\eta^2$ gives at most $1+2/t\le3.4$, while $T(2\eta)/(t\eta)=2\sin\eta/\eta>1.98$.

For $\alpha\le 2\gamma\le\eta$ use $\rho=\alpha$ if $2\gamma=\alpha$, and $\rho=\eta$ otherwise. Then
$$
          C(\rho)<L(\rho+\gamma)<T(\rho+2\gamma)\le d_* .  \tag{4}
$$
For the lower bound, $\gamma/\rho\ge .415$ by (1), so
$$
     L(\rho+\gamma)\ge\sqrt t\, C(\rho+\gamma)
       \ge\sqrt{5/6}\cdot .995\cdot1.415\,\rho>\rho\ge C(\rho).
$$
Here $(\rho+\gamma)/2<.158$ and $1-.158^2/6>.995$. For the upper bound put $w=1+2\gamma/\rho$, so $1.83\le w\le2$. As above,
$$
   \frac{L(\rho+\gamma)^2}{t^2\rho^2}
      \le \frac{m^2}{t^2\rho^2}+\frac wt,
   \qquad
   \frac{T(\rho+2\gamma)^2}{t^2\rho^2}\ge .992^2w^2
$$
since $(\rho+2\gamma)/2\le\eta<.21$ and $1-.21^2/6>.992$. For $\rho=\eta$ the first upper bound is at most $1+1.2w<.992^2 w^2$ (check at $w=1.83$ and compare derivatives). For $\rho=\alpha$ we have $w=2$ and $m\le\alpha$, so it is at most $1.2^2+2.4<4\cdot .992^2$. This proves (4), including $2\gamma=\eta$, without assuming a triangle of three shortest pairs.

## 3. The contact cases

**$2\gamma>\eta$.** All angular rays are distinct. In the combined cyclic order every shortest pair is consecutive: a site between the endpoints of a mixed pair gives a shorter mixed pair, and an opposite-shell site inside a shortest same-shell arc would split an arc shorter than $2\gamma$ into two arcs each at least $\gamma$. A same-shell intermediate is already excluded. Thus $m$ is rare, a contradiction.

**$\gamma=0$.** There are $Q$ common rays. Some outer site on such a ray has a shortest outer neighbor, since otherwise at most $a-Q$ outer shortest pairs occur by degree counting, contradicting (2). Thus $L(\alpha)>m$ occurs and is below $d_*$ by (3). At any common ray neither sign at the outer site can support a mixed pair of separation $\alpha$, since inner separation is at least $\eta>\alpha$. The combined mixed count of $m,L(\alpha)$ is at most
$$
          Q+\min(2a-2Q,2b)\le a+b
$$
by averaging. Their other counts sum to at most $a+b$, hence at least one is rare.

**$0<2\gamma<\alpha$.** If any mixed pair of separation $\alpha-\gamma$ occurs, apply the first test to that angle and $\gamma$: they differ by $\alpha-2\gamma\in(0,\alpha)$ and (3) bounds both lengths. Otherwise every mixed shortest incidence at an outer site prevents the same-sign outer shortest slot, since that candidate would give the absent mixed separation. Hence $Q\le2g_A$, so $Q>2g_B$ by (2). Among mixed shortest incidences at inner sites, at least one has an inner shortest neighbor toward its outer contact, and at least one has an inner shortest neighbor away from its outer contact: either uniform failure would inject all $Q$ incidences into the $2g_B$ missing slots, using the same or the opposite sign respectively. This realizes both mixed separations $\eta-\gamma,\eta+\gamma$, possibly from different incidences. They differ by $2\gamma<\alpha$, and the first test applies by (3).

**$2\gamma=\alpha$.** If a mixed separation $\eta-\gamma$ occurs, pair it with $\gamma$ in the first test: their difference is $\eta-\alpha\in(0,\alpha)$ by (1), and (3) applies. Otherwise each mixed shortest incidence on the inner shell omits the inner shortest slot toward its outer contact, giving $Q\le2g_B$ and $Q>2g_A$. Some outer incidence therefore has an outer shortest neighbor away from the inner contact. This realizes the mixed length $L(\alpha+\gamma)$.

**$\alpha<2\gamma\le\eta$.** Each mixed shortest incidence on the outer shell omits its outer shortest slot toward the inner contact since $|\alpha-\gamma|<\gamma$. Therefore $Q\le2g_A$ and $Q>2g_B$. Some inner incidence has an inner shortest neighbor away from its outer contact, realizing $L(\eta+\gamma)$.

In both final cases where $L(\rho+\gamma)$ was obtained, (4) puts both same-shell angles strictly between $\rho$ and $\rho+2\gamma$, so the second test gives rarity. This proves Theorem 1.

## 4. Lifting to arbitrary radii by population

If $b\ge32$, then $m/t\le2\sin(\pi/b)\le 2\pi/32<1/5$ by cyclic averaging. Suppose $a\ge38$. Then $m\le2\sin(\pi/a)\le2\pi/38<1/6$. If a mixed shortest pair occurs, $t\ge1-m>5/6$ and $m/t<1/5$. Both cases follow from Theorem 1.

In the remaining case $a\ge38$ there is no mixed shortest pair. If $m$ is not rare, each shell contributes at most its population by the degree-two bound, so the center must be present and $m=t$ (as $m<1/6$). Thus $b\le6$ by the inner angular separation $\pi/3$. If outer shortest pairs formed a matching, the total shortest count would be at most $a/2+b+b\le n$. Hence an outer site has two distinct shortest outer neighbors. Their mutual distance is $2m\sqrt{1-m^2/4}$, strictly between $m$ and $2m<1/3$. This distance has no center occurrence and no mixed occurrence, since $1-t>5/6$. It is rare by the two within-shell bounds and below $D\ge1$. In all cases where $m$ itself is rare it is distinct from the diameter, since there are more than three planar sites.

Finally $a\le37$ and $b\le31$ allow at most $37+31+1=69$ sites. This proves Theorem 2.
