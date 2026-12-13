# The exact heavy-prefix multiplicities for regular odd diameter polygons

Let $n$ distinct points in the plane have as **all** their diameter endpoints the vertices $A$ of a regular odd $k$-gon, $k\ge5$. Write $d_1>d_2>\cdots$ for the distinct positive distances, $\mu_i$ for the number of unordered pairs at $d_i$, and call a rank heavy if $\mu_i>n$. The diameter occurs $k$ times.

**Theorem.** At least one of the next three ranks exists and is not heavy. Four ranks including the diameter are best possible. More precisely:

* Ranks two and three can both be heavy **if and only if** $k\ge7$ and $2k+1\le n\le3k-1$.
* Under those two strict inequalities on multiplicities, rank four exists. Its maximum possible multiplicity at the specified $k,n$ is
$$
 \boxed{\quad n-k-1-\mathbf 1_{\{k=7,\ n\ {\rm even}\}}.\quad}          \tag{1}
$$
Thus $\mu_4<2n/3$, with supremum of $\mu_4/n$ equal to $2/3$.
* The complete set of possible triples $(\mu_2,\mu_3,\mu_4)$ in this regime is given in §3. The maximizing configurations are classified in §4.

This is a restricted [Erdős–Pach rare-distance](https://www.erdosproblems.com/latex/132) result, not a claim about arbitrary diameter graphs. The [regular odd endpoint theorem 1887](https://github.com/blakestone-x/math/blob/c4c02327bc80b00765d860fc6a2a4eb69069d6ab/Erdos-132-convex-lattice/regular-odd-diameter-endpoints-rare-distance-1887/theorem.md) is the sole mathematical input. The short top-four argument in §1 needs none of the finer comparisons in §2.

## 1. Where the fourth rank lies

We assume $\mu_2,\mu_3>n$ and normalize $d_2=1$. If rank two is heavy, 1887 gives a third rank, so no shorter list is missed. Recall the following notation and conclusions of that proof. With $\theta=\pi/k$ and $c=\cos\theta$, the circumradius of $A$ is $R=1/(2\cos(3\theta/2))$. Write
$$
 K_\lambda=\bigcap_{P\in A}\overline B(P,\lambda),\qquad
 r_\lambda=\sqrt{\lambda^2-R^2\sin^2\theta}-Rc\quad(\lambda>R).
$$
A junction of $K_\lambda$ is a boundary point at distance $\lambda$ from two members of $A$. There are $k$ of them, on the rays opposite the side midpoints, each at radius $r_\lambda>0$. Indeed the farthest active vertices are tied exactly on those rays for noncentral points, and the farthest distance strictly increases outwards on each ray. For a tied pair the separation of the two circle centers is $2R\sin\theta<2\lambda$, positive, so the junction is transverse. All boundary points off these rays have just one farthest contact. If $\lambda'<\lambda$, then $K_{\lambda'}$ is strictly inside $K_\lambda$ whenever both are nonempty.

By 1887 §§3–4 under our two heavy ranks, $k\ge7$, and the sites outside $A$ are exactly:

* $j$ selected junctions of $K_1$, and
* $t$ sites strictly inside $K_1$,

with $k\ge j>t$ and $j+t>k$. In particular $n=k+j+t$. Put
$$
 r=r_1,\quad y=2r\cos(\theta/2),\quad z=\sqrt{R^2+r^2+2Rr\cos(3\theta)}.
$$
The diameter of $K_1$ is $y$, attained only on the longest-chord cycle of the junctions. Since $j>k/2$, at least one such pair is present. By the strict comparisons of 1887 §§1–2, $1>z>y>R$, all active chords below one are below $y$, and the distances from any junction of $K_1$ to $A$ are one twice, $z$ twice, then strictly below $y$.

Consequently $d_3=z$: anything strictly between $z$ and one would have to be between $A$ and the $t$ interior sites and could occur at most $2t<n$ times by circle intersection, since a length greater than $R$ cannot use the origin. Thus the $t$ sites all belong to $K_z$. We have $y\le d_4<z$. If $d_4>y$, only active-to-interior pairs contribute and $\mu_4\le2t<n$. If $d_4=y$, at most $j$ additional pairs lie on the junction cycle, so $\mu_4\le j+2t<n$. This proves the top-four assertion.

Already $j=k$, $t=1$ with one junction of $K_z$ gives $\mu_2=3k$, $\mu_3=2k+2$ and $n=2k+1$. Indeed the new site is strictly inside $K_1$, has exactly two contacts at $z$ to $A$ and no longer one to $A$, and is at distance at most $y<z$ from every other extra site. Hence the first three ranks need not contain a second rare length.

## 2. A second layer of exact comparisons

The next smaller active distance at a junction of $K_z$ is
$$
 z_*=\sqrt{R^2+r_z^2+2Rr_z\cos(3\theta)}.
$$
For a singly supported boundary point of $K_z$, write $0\le\psi<\theta$ for the absolute angle from the ray opposite its unique support. Its next smaller active distance $d(\psi)$ runs strictly increasingly from $d_*$ to $z$ (the latter excluded), where
$$
 d_*^2=z^2-4R(z-R)\sin^2\theta .
$$
Indeed the radial coordinate is $w=\sqrt{z^2-R^2\sin^2\psi}-R\cos\psi$ and
$$
 d(\psi)^2=z^2-4Rw\sin\theta\sin(\theta-\psi).
$$
The logarithmic derivative of $w$ is $R\sin\psi/(w+R\cos\psi)\le\tan\theta<\cot(\theta-\psi)$, as in 1887 §3. The next contact is single for positive $\psi$ and double exactly at zero. In particular any prescribed next distance strictly between $d_*$ and $z$ has two locations per support, one on each side of its ray.

We claim
$$
 z_*<y,\qquad
 d_*>y\quad(k=7),\qquad d_*<y\quad(k\ge9).                         \tag{2}
$$
Here is a rational-margin proof. Put $u=r/R$, $v=r_z/R$, $Z=z/R$, $q=\cos(3\theta)=4c^3-3c$, $B=2c-1$, $P=4c^2-2c-1$. We have
$$
 u^2+2cu=1+2q,\qquad v^2+2cv=Z^2-1=u^2+2qu .
$$
By 1887 §2,
$$
 \begin{aligned}
 W&=\frac{Bu-P}{1-c}
     =\frac{16c(1-c)(2c^2-1)}{B(u+2c)+P},\\
 \frac{z^2-y^2}{4R^2(1-c^2)}&=cW,\qquad
 \frac{z^2-z_*^2}{4R^2(1-c^2)}=2cv,\qquad
 \frac{z^2-d_*^2}{4R^2(1-c^2)}=Z-1 .
 \end{aligned}                                                       \tag{3}
$$
The rationalization uses $(Bu-P)(Bu+P+2cB)=16c(1-c)^2(2c^2-1)$.

Throughout $c>.9$, so $q>.216$ and $u>.59$ by testing $.59$ in $H(x)=x^2+2cx-1-2q$ at $.9$; the value decreases with $c$ since $q'=12c^2-3$. Thus $v^2+2v\ge u^2+2qu>1/16+1/2$ and $v>1/4$. Also $(1-c)(2c^2-1)$ decreases on $[.9,1]$ by differentiation. Hence
$$
       0<W<\frac{16\cdot.062}{.8(.59+1.8)+.44}<1/2 .
$$
This proves $z_*<y$. For $k\ge9$ we have $q\ge1/2$, so $u^2+2u\ge2$, $u>.73$ and $Z^2\ge1+u^2+u>2.25$. Thus $Z-1>1/2>cW$.

For $k=7$, $c<.902$: the increasing polynomial $8c^3-4c^2-4c+1$ on $[.9,1]$ vanishes at $\cos(\pi/7)$ by the factorization of $\cos(7\theta)+1$, and is positive at $.902$. Now $q<.23$, $u<.61$ by the test $H(.61)>0$ at $.902$, and $Z^2<1+.61^2+2(.61)(.23)<1.3^2$. Conversely
$$
    W>\frac{16(.9)(.098)(.62)}{.804(.61+1.804)+.451}>\frac13 ,
$$
so $cW>.3>Z-1$. This proves (2). All terminating decimals denote rationals.

## 3. The complete integer menu

Take nonnegative integers $j,t,a,b,f$ satisfying
$$
 \begin{gathered}
 k\ge7\text{ odd},\qquad n=k+j+t,\qquad k\ge j>t,\qquad
 a+b+f=t,\qquad j+b>k+f .
 \end{gathered}                                                       \tag{4}
$$
Here $a,b,f$ count respectively the singly supported boundary sites, junctions and strict interior sites of $K_z$ among the $t$ sites. The first two multiplicities are
$$
                      \mu_2=k+2j,\qquad \mu_3=2j+a+2b.               \tag{5}
$$
The strict mass conditions on (5) are exactly (4), and imply $j+t>k$. Choose an integer $e$ by
$$
 e=k\ (j=k),\qquad 2j-k\le e\le j-1\ (j<k).
$$
These are exactly the numbers of longest junction chords on the selected $j$ vertices: in the proper subset case split the $j$ selected vertices into any number of positive runs from one to $k-j$, separated by positive runs of the omitted vertices on that cycle.

The possible fourth counts, with inclusive **integer** intervals and reversed intervals empty, are the union of the following applicable rows:

| Fourth length | Condition | $\mu_4$ |
|---|---|---|
| $y$ | $k\ge9$ or $a=0$ | $[e,e+a+2f]$ |
| strictly above $y$ | always | $[1,a+2f]$ |
| strictly above $y$ | $k=7$ and $a>0$ | $[2a,2a+2f]$ |

**Necessity.** Only the $e$ chords can contribute within $K_1$ at $y$, and none above it. Below $z$ and at least $y$, the only other pairs possible join $A$ to the $t$ sites. No site counted by $b$ contributes by (2). Each site counted by $f$ contributes at most twice. Each site counted by $a$ must have its next active length at most $d_4$; it contributes there only for equality, once except when $d_4=d_*$, in which case twice. For $k=7$ and $a>0$, $d_4\ge d_*>y$; at equality **all** $a$ sites are forced to offset zero. This gives exactly the indicated restrictions.

**Realization.** Place the regular polygon at the normalized scale and select the junction subset giving $e$. Choose $b$ distinct junctions of $K_z$. To realize the first row use $\lambda=y$; for the second take any $\max(y,d_*)<\lambda<z$; for the third take $\lambda=d_*$. When $\lambda>d_*$ each of the $a$ sites can independently contribute one by taking its next active distance equal to $\lambda$, or zero by taking it smaller. There are enough distinct support directions since $a<k$. When $\lambda=d_*$ take all offsets zero. The remaining possibility $\lambda<d_*$ arises only with $a=0$ in these constructions.

Each of the $f$ sites can independently contribute two, one or zero by choosing a junction, a nonjunction boundary point or an interior point of $K_\lambda$. There are enough junctions since $f<k$, the single-contact arcs have positive length, and $R<\lambda$ gives an open interior. These choices are all strictly inside $K_z$. No collisions between different layers are possible. Their contributions cover every integer in $[0,2f]$. When $\lambda>y$ the required positive total ensures this length occurs; at $y$ at least one selected longest chord exists. All other pairs obey the upper comparisons of §§1–2, in particular no pairs of extra sites exceed $y$. This realizes every listed triple with the required exact diameter endpoints.

## 4. Sharp envelopes and equality

Write $h=n-2k=j+t-k$. By (4), $1\le h\le k-1$, and
$$
               a+2f=t-b+f\le t-(k-j+1)=h-1 .
$$
For $d_4>y$ the table gives $\mu_4\le2(h-1)<k+h-2$ since $h<k$. At $y$ the bound is $k+h-1$, with the refinement to $k+h-2$ for $k=7$ and even $h$, since then $a=0$ and $2f$ is even. In every equality case $j=k$: otherwise $e\le k-2$.

Here are all maximizing configurations up to the normalization. Take all $k$ junctions of $K_1$, and $t=h$:
* If $k\ge9$, take any $0\le f\le\lfloor(h-1)/2\rfloor$, $b=f+1$ and $a=h-2f-1$. Use $b$ distinct junctions of $K_z$, $a$ distinct single-contact sites of $K_z$ whose next active distance is exactly $y$, and $f$ distinct junctions of $K_y$.
* If $k=7$, take $a=0$, $f=\lfloor(h-1)/2\rfloor$ and $b=h-f$, using the same two junction layers.

Indeed these are exactly the equality conditions on the first row: every available contribution is needed and a double $y$ contact among the $f$ sites requires a junction of $K_y$. The realizations from §3 work for every $h=1,\ldots,k-1$, proving (1) and the claimed range. Since $(n-k-1)/n\le(2k-2)/(3k-1)<2/3$, with the last ratio approached for $h=k-1$ along odd $k\to\infty$, the asymptotic coefficient is also sharp.

**Counting the maximizers.** For each listed triple $(a,b,f)$ set
$
 T=\binom{k}{b}\binom{k}{f}\binom{2k}{a},\qquad
 J=\binom{(k-1)/2}{\lfloor b/2\rfloor}
   \binom{(k-1)/2}{\lfloor f/2\rfloor}\binom{k}{a/2},
$
where a nonintegral lower entry gives zero. The numbers at fixed normalized polygon, up to rotations of that polygon, and up to its full dihedral symmetries, respectively, are
$
                   \sum T,\qquad \sum T/k,\qquad
                         \sum (T+kJ)/(2k).
$
Indeed the layers can be chosen independently, with exactly $2k$ available single-contact locations when that layer is used. Both offsets of one support are allowed. A rotational stabilizer has order dividing $k,b,f$, hence is trivial since $b-f$ is one or two and $k$ is odd. Each reflection fixes one site of each regular junction layer and pairs the others. It fixes no available positive-offset single-contact site because such a ray is strictly between consecutive symmetry-axis directions. Thus it fixes exactly $J$ choices. Orbit counting gives the formulas. Every congruence must carry the diameter-endpoint polygon to itself, so no other identifications occur.

## Scope, credit and reproduction

Regular-polygon layers with two second-distance contacts are classical; see [Clemen–Dumitrescu–Liu, proof of Proposition 1.5](https://arxiv.org/pdf/2505.04283v5#page=6), which credits Vesztergombi. Compare [Vesztergombi, On large distances in planar sets](https://www.sciencedirect.com/science/article/pii/0012365X87900276). The question here is the joint **second, third and fourth** multiplicity profile conditional on the first two of these ranks being heavy, not just maximizing rank two. Searches on 2026-12-13 included largest-distance multiplicities, odd regular diameter endpoints and the Erdős–Pach question; access to some older articles was partial. No historical priority, external-review or formal-verification claim.

Run **python3 -IB verify.py** and compare **replay.txt**. The rational margins and polynomial identities underlie (2); the finite state checks are supplementary, not an extrapolation over polygon sizes.
