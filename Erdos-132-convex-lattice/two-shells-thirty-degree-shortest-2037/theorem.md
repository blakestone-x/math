# Two arbitrary concentric shells: the thirty-degree short regime

Let $A$ be a nonempty finite set on the unit circle, $B$ a nonempty finite set on the concentric circle of radius $0<t<1$. Optionally add the center. Write $a=|A|,\ b=|B|,\ n=a+b+\epsilon$ with $\epsilon\in\{0,1\}$, and call a positive realized distance **rare** when at most $n$ unordered pairs attain it. Let $m,D$ be the shortest and longest distances.

**Theorem.** If $n\ge12$ and
$$
                        m/t<2\sin(15^\circ),
$$
there is a rare length in $[m,2m)$, and $D>2m$ is rare as well.

**Consequences.**
1. If $a\ge19$ or $b\ge13$, there are two distinct rare lengths. In particular this holds for every $n\ge32$ in this family.
2. For $n\ge19$ this holds whenever $t>1/\sqrt2$. More precisely, a failure for $n\ge19$ would require $t\le1/\sqrt2$ and $m\ge1/3$. Unless the center is present and $m=t$, a failure would require $m>.34$.

These are sufficient conditions toward [Erdős #132](https://www.erdosproblems.com/132). We extend the method of [the shorter regime](../two-concentric-shells-shortest-ranks-2033/theorem.md), including a resonance at a six-degree mixed step. The proof here is self-contained; no regularity or population ordering is assumed.

## 1. The interval below both second steps

The diameter is rare: rotating a directed axis once gives at most $n$ changes each in the maximizing and minimizing hull vertices, and each ordered diameter pair attains these extrema uniquely in its direction, hence on an open interval. Also $D>2m$ when $n\ge12$: disjoint open radius-$m/2$ disks around the sites fit in a square of side $D+m$, so $D\le2m$ would give $n\le36/\pi<12$.

Write
$$
  C(s)=2\sin(s/2),\quad T(s)=tC(s),\quad
  L(s)=\sqrt{(1-t)^2+t C(s)^2}.
$$
These are the strictly increasing outer, inner and mixed lengths at minor angular separation $s\in[0,\pi]$. For the theorem let $C(\alpha)=T(\eta)=m$, so
$$
       0<\alpha<\eta<30^\circ,\quad
       d_*=T(2\eta)=2m\cos(\eta/2)<\min(t,C(2\alpha),2m).
$$
Within either shell the required minimum steps are $\alpha,\eta$, respectively. Each within-shell pair in $[m,d_*)$ uses a single consecutive gap in that shell: an intermediate site on the minor arc would force at least twice the required step. Thus **all** such pairs together number at most $a+b$, and there is no center contribution. For a singleton take its one gap to be a full turn; for two sites count the gap actually used by the minor arc.

Suppose $m$ is nonrare. Then some mixed pair has length $m$, say $L(\gamma)=m$ with $0\le\gamma<\eta$ (as $L(\eta)>m$). All mixed separations are at least $\gamma$. We have
$$
          1-t\le m<2t\sin(15^\circ),\qquad t>.65,\qquad
          \alpha>\eta/2.                                    \tag{1}
$$
Indeed $2\sin(15^\circ)=\sqrt{2-\sqrt3}<.52$, and in radians $\alpha\ge m=2t\sin(\eta/2)>.65\cdot .98\eta$, by $\sin x\ge x-x^3/6$ at $0<x\le\pi/12$.

Write $g_A,g_B$ for the numbers of cyclic gaps not equal to $\alpha,\eta$ respectively and $Q$ for the mixed count at $m$. Thus
$$
                n<(a-g_A)+(b-g_B)+Q,\qquad Q>g_A+g_B.        \tag{2}
$$
For a given positive angle less than $\pi$ use the signed slots at each site, one clockwise and one counterclockwise. The numbers of missing within-shell slots at $\alpha,\eta$ are $2g_A,2g_B$, since each actual pair uses two slots. For $\gamma>0$, assigning every mixed shortest incidence at a given shell its own sign, or always the opposite sign, is injective into the corresponding slot list: an initial site and signed separation fix the other site.

Here are three counting tests.

* Two distinct positive mixed angles differing by $<\alpha$ and realized at lengths in $[m,d_*)$ give a rare length between them, meaning one of the two is rare. The combined mixed count is at most $2\min(a,b)$ since no signed slot can be used at both angles from either shell. Thus the sum of multiplicities is at most $a+b+2\min(a,b)\le2n$.
* Three distinct positive mixed angles spanning $<\eta$, realized in that interval, likewise give a rare length. At each outer site the three angles together use at most two mixed slots since inner sites are separated by at least $\eta$. The sum of multiplicities is at most $a+b+2a<3n$.
* At one realized length $z\in[m,2m)$ without center contribution, let $E_A,E_B,Q_z$ be its outer, inner and mixed counts. For a positive mixed angle less than $\pi$, suppose each actual mixed incidence at either shell forbids the same-sign within-shell slot at length $z$ (with both within-shell angles in $(0,\pi)$). Then $2E_A+Q_z\le2a$, $2E_B+Q_z\le2b$, so $z$ is rare. In particular it suffices that both within-shell angles differ from the mixed angle by strictly less than $\gamma$.

## 2. Reductions before the two equalities

If $2\gamma>\eta$, all rays are distinct and every shortest pair is consecutive in the merged cyclic order. A site between the endpoints of a mixed shortest pair would give a shorter mixed pair, and an opposite-shell site inside a shortest same-shell arc would split an arc shorter than $2\gamma$ into two arcs each at least $\gamma$. Hence $m$ is rare. Assume now $2\gamma\le\eta$.

For $\gamma=0$, $Q$ is the number of common rays. Some outer site on such a ray has an outer shortest neighbor, or else the number of outer shortest pairs would be at most $a-Q$ by degree counting, impossible. Thus $L(\alpha)>m$ occurs. Its square is $m^2(1+t)<d_*^2$. At a common ray neither sign at the outer site can have an inner contact at angle $\alpha<\eta$. Thus the combined mixed count of $m,L(\alpha)$ is at most $Q+\min(2a-2Q,2b)\le a+b$ by averaging, so at least one is rare.

Now let $\gamma>0$. Whenever $\gamma\le\alpha/2$,
$$
 \begin{aligned}
  \frac{L(\eta+\gamma)^2}{m^2}
    &=1+\frac{\cos\gamma+\cot(\eta/2)\sin\gamma}{t}\\
    &\le 2+1/t<2+\sqrt3< 2+2\cos\eta=\frac{d_*^2}{m^2}.
 \end{aligned}                                               \tag{3}
$$
Here $\sin\gamma\le\sin(\alpha/2)=t\sin(\eta/2)$. For $0<2\gamma<\alpha$, if a mixed separation $\alpha-\gamma$ occurs, apply the two-angle test with $\gamma$ by (3). Otherwise every mixed shortest incidence at an outer site forbids its same-sign outer shortest slot, so $Q\le2g_A$ and $Q>2g_B$ by (2). Among mixed shortest incidences at inner sites there must then be an inner shortest neighbor toward the outer contact in at least one instance, and away from the outer contact in at least one instance: either uniform failure injects all $Q$ incidences into the $2g_B$ missing slots using the same or the opposite sign, respectively. Thus both mixed separations $\eta-\gamma,\eta+\gamma$ occur. Their difference is $2\gamma<\alpha$ and (3) allows the two-angle test.

For $\alpha<2\gamma\le\eta$, the same-sign shortest slot at the outer site is impossible because $|\alpha-\gamma|<\gamma$. Thus again $Q>2g_B$ and both $\eta-\gamma,\eta+\gamma$ occur. If $2\gamma<\eta$, the first differs from $\gamma$ by $\eta-2\gamma\in(0,\alpha)$ by (1). Its length is below $d_*$ since
$$
   L(\eta-\gamma)^2\le L(\eta)^2=(1-t)^2+m^2/t
                 \le m^2(1+1/t)<d_*^2 .
$$
This settles the strict case.

## 3. The inner equality $2\gamma=\eta$

Here $y=L(3\gamma)$ occurs by the preceding argument. We have $m=2t\sin\gamma=L(\gamma)$, so
$$
       1-t\cos\gamma=\sqrt3 t\sin\gamma,\qquad
       t=1/(\cos\gamma+\sqrt3\sin\gamma)>1/\sqrt2.
$$
The last inequality uses $0<\gamma<15^\circ$. These are length identities; no assumption that a specific triple is equilateral is needed. Write $c=\cos\gamma$. Then
$$
       y^2=m^2(1+2c/t),\qquad C(2\gamma)<y<T(4\gamma)=d_* .
$$
The lower inequality follows from $t^2+2tc>1$, and the upper from $t(4c^2-1)>2c$, equivalent after substitution to $\cos(2\gamma)>\sqrt3\sin(2\gamma)$. Both within-shell angles at $y$ therefore lie strictly between $2\gamma$ and $4\gamma$, so the one-length test applies.

## 4. The outer equality $2\gamma=\alpha$

If $\eta-\gamma$ is a mixed angle, apply the two-angle test with $\gamma$ by (1) and (3). Otherwise mixed shortest incidences at the inner shell omit the same-sign inner shortest slots, so $Q\le2g_B$ and $Q>2g_A$. In particular some mixed shortest incidence on the outer shell has an outer shortest neighbor away from its inner contact, giving the actual length $y=L(3\gamma)<d_*$ by (3).

Since inner separation is at least $\eta>2\gamma$, three realized mixed angles $\gamma,\sigma,3\gamma$ with $\gamma<\sigma<3\gamma$ would finish by the three-angle test. We may assume no such $\sigma$ occurs. In this case, with $c=\cos\gamma$,
$$
 y^2=m^2(1+2tc),\qquad C(2\gamma)<y<C(4\gamma),
                     \qquad y<T(6\gamma).                   \tag{4}
$$
Indeed $m=2\sin\gamma$ and $0<\gamma<15^\circ$, so $1+2tc\le3<4c^2$ and $t^2(4c^2-1)^2>.65^2(1+\sqrt3)^2>3$.

The outer angle is within $\gamma$ of $3\gamma$. If the inner angle at $y$ is below $4\gamma$, it too lies within $\gamma$ since it exceeds the outer angle. If it is strictly between $4\gamma$ and $6\gamma$, a mixed incidence at the inner site again forbids the same-sign inner slot: using that slot would give an actual mixed angle strictly between $\gamma$ and $3\gamma$. This proves rarity by the one-length test unless $y=T(4\gamma)$.

### The resonance

Then $4t^2 c^2=1+2tc$, so $tc=(1+\sqrt5)/4$. Also $L(\gamma)=2\sin\gamma$ gives $t=c-\sqrt3\sin\gamma$ (the other root exceeds one). Hence
$$
     \cos(2\gamma+60^\circ)=tc-\tfrac12=(\sqrt5-1)/4=\cos72^\circ,
     \qquad \gamma=6^\circ .
$$
Every outer site has at most one mixed shortest contact since $2\gamma<\eta$. Thus $2g_A<Q\le a$. More than half the outer gaps equal $\alpha$, so two successive gaps have that size, giving a realized outer chord
$$
                     z=C(4\gamma)\in(m,2m).
$$
At this exact angle the following rational enclosures hold:
$$
   L(3.95\gamma)<.415<z<.416<
                \min\{L(4\gamma),\,T(4.95\gamma)\},\qquad t>.8 .
$$
For reproducibility the attached rational checker verifies these using the alternating Taylor bounds through degrees seven and nine for sine and six and eight for cosine. In particular $z$ has no center occurrence. The formal mixed angle $\omega$ of $z$ lies in $(3.95\gamma,4\gamma)$, the outer angle is $4\gamma$, and the inner angle lies in $(4\gamma,4.95\gamma)$. Both within-shell angles differ from $\omega$ by less than $\gamma$. Thus the one-length test gives rarity, even though $z$ need not lie below $d_*$. This completes the theorem.

## 5. Cardinality and ratio consequences

If $b\ge13$, then $m/t\le2\sin(\pi/b)<2\sin(15^\circ)$. If $a\ge19$, then $m\le2\sin(\pi/a)\le2\pi/19<1/3$. With a mixed minimum, $t\ge1-m$ gives $m/t<1/2<2\sin(15^\circ)$. In either event apply the theorem.

For the remaining case $a\ge19$ with no mixed minimum, if $m$ is nonrare the center must be present and $m=t$, since each shell separately contributes at most its population by the degree-two bound. The inner separation is then at least $60^\circ$, so $b\le6$. Unless some outer site has two shortest outer neighbors, the count at $m$ is at most $a/2+2b\le n$. Those two neighbors give a length $2m\sqrt{1-m^2/4}$ strictly between $m$ and $2m<1-t$. This has no mixed or center contribution and hence is rare. This proves consequence 1, as $18+12+1=31$.

Finally suppose $n\ge19$ and there is a failure. If the center is present and $m=t$, then $b\le6$ and $a\ge12$, whence $t=m\le 2\sin(15^\circ)<1/\sqrt2$, whether or not any mixed pair attains $m$. In this case $m<1/3$ is impossible: it excludes mixed minima since $1-t>2m$, and the preceding matching or two-neighbor proof works verbatim for $a\ge12$, $b\le6$.

Otherwise $m$ has no center contribution (the center, if present, is at distance $t$ from the inner sites). Its nonrarity forces a mixed minimum and $m\ge1-t$. The theorem requires $m/t\ge 2\sin(15^\circ)$ in a failure. We have
$$
              m\ge\max(1-t,\,2t\sin(15^\circ))>.34,
$$
using $2\sin(15^\circ)>.516$. We can reduce to $m<t$: if $m\ge t$ then $b\le6$, $a\ge12$, and $m\le2\sin(15^\circ)$. In that event $t\le2\sin(15^\circ)<1/\sqrt2$ already, which is all we need. For the rest assume $m<t$. Define $\eta=2\arcsin(m/(2t))\in[30^\circ,60^\circ)$. Then $0\le\gamma<\eta$, where $L(\gamma)=m$. If $2\gamma>\eta$, every shortest pair would again be consecutive in the merged order by the argument of §2, contradicting nonrarity. Hence
$$
      L(\eta/2)\ge m=2t\sin(\eta/2),\qquad
      1/t\ge \cos(\eta/2)+\sqrt3\sin(\eta/2)\ge\sqrt2 .
$$
The middle inequality follows by squaring and using $1-t\cos(\eta/2)>0$. This proves consequence 2.

**Reproduction.** Run `python3 -IB verify.py` with assertions enabled and compare stdout with `replay.txt`. Only the explicit six-degree enclosures use the checker in the proof.
