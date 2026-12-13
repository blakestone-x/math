# Two concentric shells with no rational separation on the more numerous one

**Theorem.** Let $A,B$ be nonempty point sets on concentric circles of distinct positive radii, of sizes $a\ge b$. The common center may also be present. Write $\epsilon=1$ when present and $0$ otherwise, and $n=a+b+\epsilon\ge5$. Suppose no two distinct angles of $A$ differ by a rational multiple of $\pi$. Then at least two distinct positive distances occur on at most $n$ unordered pairs each.

Only $A$ is subject to this condition. Its radius need not be larger. In particular, we make no assumption that the *group generated* by its differences is torsion-free. This is an all-order sufficient condition for [Erdős #132](https://www.erdosproblems.com/132), complementary to the case of a regular shell in [2016](https://github.com/blakestone-x/math/blob/0b042c934cedb4d8a4ade7c34504004defbeae2e/Erdos-132-convex-lattice/one-regular-concentric-shell-2016/theorem.md). It does not cover arbitrary two-shell configurations.

## 1. Rank budget and exact progressions

Take radii $1,t$, respectively, with $t>0$, $t\ne1$. Let $U,V\subset\mathbb T=\mathbb R/(2\pi\mathbb Z)$ be the angles of $A,B$. Write
$$
       D=U-V,\qquad \Omega=D\cup(-D).
$$
Mixed distances (one site on each shell) correspond to orbits under negation in $\Omega$, by the cosine rule. Thus if $L$ counts all distinct positive distances then $|\Omega|\le 2L$, with equality only when $0,\pi$ are absent and every distance is mixed.

Call a distance rare if it occurs on at most $n$ pairs. The diameter is rare: rotating a directed axis once, its maximizing and minimizing vertices each change at most $n$ times, and each ordered diameter pair is the unique pair of extrema at its own direction. Thus at most $2n$ ordered diameter pairs occur. Suppose it is the only rare distance. Then
$$
 (L-1)(n+1)+1\le\binom n2,\qquad L\le\lfloor n/2\rfloor\le a .
$$
At $L=n/2$ there is exactly one diameter pair and every smaller distance has multiplicity $n+1$.

Project the finitely generated group of all the angles modulo its torsion subgroup. The quotient is free abelian of finite rank; use a lexicographic order. Projection is injective on $U$ by hypothesis. For any two finite nonempty lists $P,Q$ individually injective under projection,
$$
                  |P+Q|\ge |P|+|Q|-1.
$$
Indeed, sort both by their projected order. Each path from the lower-left to upper-right index corner by positive coordinate steps gives that many sums, strictly increasing in projection. If equality holds and both sizes exceed one, both original lists are arithmetic progressions of the same step in $\mathbb T$. Compare two paths differing only in the order of steps across an elementary square. Each path lists the entire sumset; their different intermediate entries therefore give the **same original sum**, not just the same projection. Every adjacent stride in either list equals every stride of the other. This proof of the minimal-sumset case needs no inverse theorem.

In particular $|U-U|\ge2a-1$. Each nonzero difference occurs with its distinct negative and the pair gives one chord length. None is a unit chord, since that would require angular separation $\pi/3$. Thus $A$ has at least $a-1$ chord lengths. When it has exactly $a-1$, equality above implies $U$ is an arithmetic progression with step $\theta$ of infinite order.

## 2. The center is present

The additional distance $1$ forces $L=a$ and exactly $a-1$ chord lengths in $A$. Thus $b=a-1$ or $b=a$ and $U$ has the progression form just proved. The radius $t$ is one of the $A$-chords, so
$$
                        t^2=2-2\cos(j\theta),\quad 1\le j<a .
$$
Put $H=\mathbb Z\theta\subset\mathbb T$. Every occupied $H$-coset in $\Omega$ contains at least $a$ elements by containing some $U-v$ or $v-U$. Thus there are at most two.

**One coset.** It is fixed by negation, so $2\omega\in H$ for every mixed angle $\omega$. A mixed distance $1$ would give $2\cos\omega=t$ and hence $\cos(2\omega)=-\cos(j\theta)$, so $2\omega=\pi\pm j\theta$ modulo $2\pi$. But $\pi\notin H$. To see that such a mixed distance must occur:

* For $b=a-1$ we have $n=2a$ and $L=n/2$. The center already realizes $1$ on $a>1$ pairs, so $1$ is not the diameter. Without a mixed pair its count would be at most $a+b$: no $A$-chord or $B$-radius contributes and $B$ supplies at most $b$ chords at a fixed length by circle intersection. This contradicts nonrarity.
* For $b=a$, the set $V$ lies in a translate of $H$; projection is injective on it. Thus $|D|\ge2a-1$ and the mixed pairs already give $a=L$ lengths.

**Two cosets.** Now $|\Omega|=2a$, every distance is mixed, and there are no fixed angles. Two distinct $v,w\in V$ cannot supply translates $U-v,U-w$ inside the same coset, since each fills its entire $a$-element portion of $\Omega$. This would make $v-w$ a nonzero period of $U$, impossible: any period is torsion because $U$ is finite, yet is also a difference in $U$. Hence $b\le2$.

If $b=a-1$ we have $a\ge3$ and so $b=2$. If the cosets interchange under negation, each pin of $B$ supplies all $a$ distances, once each. If individually fixed, each coset receives a translate $U-v$ and each of its lengths occurs twice from that pin. Either way this contradicts uniqueness of the diameter.

The last case is $a=b=2$, $n=5$. The only distances are $1,t$, and each occurs twice on mixed pairs by the same coset argument. The $A$-chord equals $t$. If $t>1$ then the total count at $1$ is at most $2+2+1=5$, impossible. If $t<1$ then nonrarity at $t$ requires the $B$-chord also to equal $t$ (otherwise $2+2+1=5$ again). Thus the two $B$ angles $v,w$ differ by $\pm\pi/3$. In the fixed-coset case both translates $U-v,U-w$ are symmetric two-element sets without fixed angles, forcing $2v=2w$, impossible. In the interchanged case $U-w=-(U-v)$, so $u_1+u_2=v+w$ for $U=\{u_1,u_2\}$: the reflection about this angular sum interchanges the two angles, since distinct fixed angles would be antipodal. With $x=u_1-v,\ y=u_2-v$, the two mixed distances from this pin give $\{\cos x,\cos y\}=\{t/2,1/(2t)\}$. Therefore
$$
 \cos(x-y)=2\cos x\cos y-\cos(x+y)=1/2-\cos(w-v)=0,
$$
contrary to the hypothesis on $U$.

## 3. No center: size and parity

Now $n=a+b$. Since $L\ge a-1$, necessarily $b\ge a-2$, and $b\ge2$ by $n\ge5$. Projection is also injective on $V$. Indeed if $v,w$ are distinct with equal projections, the translates $U-v,U-w$ are disjoint by injectivity on $U$. Their union already exhausts $\Omega$ since it has size $2a$. Thus every further translate has the same projected image as $U-v$ (containment and equal sizes). A finite subset of a torsion-free ordered group has no nonzero translation period. Therefore all $V$ angles have the same projection, all these translates are disjoint, and $ab\le2a$. Then $b=2$, but $2a\le n=a+2$ is impossible for $n\ge5$.

It follows that $|D|\ge a+b-1$.

* If $b=a-2$ then $L=a-1=n/2$. Both $A$ and the mixed list supply every distance (the latter since $|D|\ge2a-3$). This contradicts uniqueness of the diameter.
* If $b=a$ then $L=a=n/2$. If $|D|=2a$ then $D=\Omega$ and every mixed length has at least two representations from opposite angles. This again contradicts unique diameter. Thus $|D|=2a-1$.
* If $b=a-1$ then $L=a-1$ and $|D|=2a-2$, so $D=\Omega$ and every length is mixed.

In both remaining cases equality in the path argument for $U+(-V)$ makes $U,-V$ progressions with a common step $\theta$ of infinite order. Hence $D$ is an interval of $a+b-1$ consecutive multiples of $\theta$, plus a fixed translate. Its intersection with $-D$ is nonempty by $|\Omega|\le2a$, so the two intervals are in one coset of $\mathbb Z\theta$ and their overlap can be read on the integer line.

### Equal sizes

For $a=b$ the multiplicities of the successive directed differences in $D$ are
$$
                   1,2,\ldots,a-1,a,a-1,\ldots,2,1 .
$$
If $D=-D$, negation reverses this interval, fixing only its middle residue, which occurs $a$ times. Every length is mixed and occurs at least twice, impossible. Otherwise $D$ and $-D$ differ by a shift of one step because their union has at most $2a$ elements. Negation reverses the union, which has $2a$ elements, no fixed angle, and $a$ length classes. One mixed multiplicity is $3$: the second site from the protruding end of $D$ has weight two, and its opposite is the other end of $D$, of weight one. This cannot be the unique diameter. Its within-shell count must be $(2a+1)-3=2a-2$. In each progression a chord of index $j$ occurs on exactly $a-j$ pairs, since infinite order precludes other index coincidences. Both shells would therefore have to contribute their index-one chord at that same length, impossible since $t\ne1$.

## 4. The remaining odd case and the three gaps

Let $a=b+1$ and write $m=b\ge2$. The $A$-chord lengths are precisely
$$
           d_j=2|\sin(j\theta/2)|,\qquad 1\le j\le m ,
$$
all distinct and exhausting $L=m$. Hence $t d_j$ for $1\le j<m$ lie in this same set. Sort the $m$ numbers increasingly. The source and image lists each omit exactly one sorted position, so each matched pair differs in rank by at most one. None is fixed. Taking the ratio greater than one (reverse the matching if necessary), all $m-1$ matches are therefore from each position to the next. The sorted list is a geometric progression with ratio $\lambda>1$.

This forces $m\le4$. Indeed sort the minor angles $\phi\in(0,\pi)$ for $j\theta$, $1\le j\le m$. The corresponding lengths $2\sin(\phi/2)$ are in the same order. For all but the last angle the next one is
$$
                   \psi=2\arcsin(\lambda\sin(\phi/2)).
$$
The argument lies strictly below one on the entire interval up to the penultimate angle by the actual matches. There
$\psi'=\lambda\cos(\phi/2)/\sqrt{1-\lambda^2\sin^2(\phi/2)}>1$.
Thus the $m-1$ successive angular gaps are all different. They are genuine gaps of the circle orbit $-m\theta,\ldots,m\theta$: exactly one angle of each pair $\pm j\theta$ lies in $(0,\pi)$, and zero is an endpoint, not an intervening site.

By the classical three-gap theorem (see [van Ravenstein, *The Three Gap Theorem (Steinhaus Conjecture)*](https://doi.org/10.1017/S1446788700031062)), there are at most three different gaps. For completeness, translate a directed consecutive gap of that orbit by $\theta$. It remains a consecutive gap unless one endpoint was $m\theta$ or its translated interior contains the newly reinserted point $-m\theta$. These exceptions account for at most two incident gaps and one other, respectively, since translated interiors are disjoint. Iteration must reach an exception as the two integer indices increase until then. Thus every gap length equals one of at most three exceptional lengths, proving the needed bound.

## 5. Exact small odd cases

The symmetric interval $D=-D$ of length $2m$ consists of angles
$$
                 \eta\pm(r-1/2)\theta,\quad 1\le r\le m,
                         \qquad \eta=0\text{ or }\pi ,
$$
because its end residues are opposite. Put $z=2\cos\theta$ and define
$$
 C_0=2,\quad C_1=z,\quad C_{j+1}=zC_j-C_{j-1},\qquad
 F_j=(2-C_j)/(2-z).
$$
The $F_j$ are polynomials since $C_j(2)=2$, and $d_j^2=(2-z)F_j(z)$. From the first $B$ chord, $t^2=F_\ell(z)$ for some $2\le\ell\le m$ ($\ell=1$ would give $t=1$). The first two mixed squared lengths have the forms
$$
  1+t^2-\chi,\qquad 1+t^2-(z-1)\chi,\qquad
  \chi=2t\cos\eta\cos(\theta/2).
$$
These are distinct, so they equal $(2-z)F_i,(2-z)F_j$ for distinct indices in $1,\ldots,m$. Subtracting yields $\chi=F_j-F_i$. Therefore $z$ must be a common zero of
$$
 \begin{split}
 &(2-z)F_i-1+\chi-F_\ell,\qquad
       \chi^2-(2+z)F_\ell,\\
 &\prod_{k=1}^m(F_\ell F_r-F_k)\qquad(2\le r<m),
 \end{split}
$$
the last row accounting for the remaining $B$ chords.

The attached exact verifier enumerates the $m(m-1)^2$ index choices for each $m=2,3,4$. Every monic gcd over $\mathbb Q$ divides $(z+1)^2(z^2+z-1)$. But $z=-1$ forces $e^{\mathrm i\theta}$ to be a cube root of unity, and $z^2+z-1=0$ forces it to be a fifth root (multiply by $e^{2\mathrm i\theta}$). This contradicts infinite order and finishes the proof.

**Replay.** Use `python3 -B verify.py` with Python 3.10+ and SymPy 1.14.0, with assertions enabled, and compare stdout with `replay.txt`. Only the displayed small odd-order polynomial calculation is computational.
