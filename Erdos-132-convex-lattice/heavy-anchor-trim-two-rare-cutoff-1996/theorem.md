# Trimming heavy anchor shells: two rare distances from $10^{19}$ onward

**Theorem.** Every planar set of $n\ge10^{19}$ distinct sites determines at least two distinct positive distances each realized on at most $n$ unordered pairs.

This improves the sufficient threshold $10^{24}$ of [1995](../all-cyclic-frames-two-rare-cutoff-1995/theorem.md). The argument bounds the **total** occupancy of heavy shells, then omits that population from the anchors of the cyclic-frame count but retains many of those sites as pins. It does not resolve the all-orders question. Terminating decimals are exact rationals.

Assume a counterexample. As in 1995 §1 the number $L$ of positive lengths is at most $n/2$, and upon normalizing the second largest to one, the diameter $D$ is larger than one and the unit count exceeds $n$. The diameter endpoints $A$ and the other unit-bearing sites $B$ are separately in strictly convex position and $|A\cup B|>2n/3$. Choose once and for all witnesses $P_X$ of each such site: a diameter mate when $X\in A$, a unit mate when $X\in B$. Write $H$ for the maximum population on any positive-radius circle.

## 1. Population of the heavy shells

Call a circle heavy if it holds at least $\rho=32n^{3/4}$ sites. All heavy circles have a common center $O$ if there are any. Otherwise two with distinct centers contain disjoint lists of $\lceil\rho\rceil-2$ sites each. The explicit two-circle estimate [1962 §1, (2)](../low-diameter-matching-linear-rarity-1962/theorem.md) gives more than $n/2$ different cross lengths, since
\[
       \frac1{45}\left(\frac{\lceil\rho\rceil-3}{3}\right)^{4/3}
                  \ge\frac{(31/3)^{4/3}}{45}n>n/2 .
\]

Let $P$ be the total population of the heavy circles, or zero if there are none. We claim
\[
                             1.68 P^2\le4Hn .                    \tag{1}
\]
For $P>0$, denote the heavy radii by $r_i$, their populations by $m_i$, and their number by $s$. Count ordered equal-distance comparisons among the $P^2$ ordered pairs of these sites, allowing distance zero. Their number is at least $P^4/(L+1)>1.999P^4/n$. A comparison of two ordered pairs with the same unordered radius multiset is called matched. Fix the first ordered pair, allow either order of these two radii for the other pair, and choose its first point in at most $H$ ways. There are at most two choices of its second point since all used radii are positive. Thus matches cost at most $4HP^2$.

For each ordered quadruple of shell indices $i,j,k,l$ with $\{r_i,r_j\}\ne\{r_k,r_l\}$ as multisets, let
\[
                  v=m_i m_k,\qquad b=m_j m_l .
\]
The number of comparisons on these shells, in this order, is at most
\[
                  32(vb)^{2/3}+32v+34b.                          \tag{2}
\]
To verify the coefficient, write $u,w$ for angles on shells $i,k$ and $-\alpha,-\beta$ for angles on shells $j,l$. Then
\[
 \cos(w+\beta)=\lambda\cos(u+\alpha)+\mu,\quad
 \lambda=r_i r_j/(r_k r_l)>0,\quad
 \mu=(r_k^2+r_l^2-r_i^2-r_j^2)/(2r_k r_l).
\]
As $(\lambda,\mu)\ne(1,0)$, use the intersection and drawing bounds in [1978 §1](../heavy-circle-linear-rarity-1978/theorem.md), not an asymptotic incidence constant. In each of the four subproblems obtained by bisecting the first angular coordinate of the data and independently of the shifts, write $v_0,b_0$ for the two populations. For the simple graph there, $I\le4e+17b_0$ and if $e\ge4v_0>0$ then $e^3\le128 v_0^2 b_0^2$. Thus in either density range
\[
               I\le4\sqrt[3]{128}(v_0 b_0)^{2/3}+16v_0+17b_0.
\]
There are no repeated angle pairs within either list for fixed shell indices. Across the four problems, $\sum v_0=2v,\ \sum b_0=2b,\ \sum v_0 b_0=vb$. Hölder gives (2).

Summing (2), even extending the positive cost expression to all quadruples, costs at most
\[
 32\Big(\sum_i m_i^{2/3}\Big)^4+66s^2P^2
 \le \left(\frac{32}{32^{4/3}}+\frac{66}{32^2\sqrt n}\right)
                      \frac{P^4}{n}
 < .319\,\frac{P^4}{n}
\]
since $s\le P/\rho$ and $m_i\ge\rho$. The difference from the lower count proves (1).

## 2. Two different trimmed lists

We prove $H>n/35$. Assume otherwise. From (1) it follows that $P<.261n$.

* The **anchor set** consists of all sites of $A\cup B$ not on heavy circles. Discard a remaining class if it has fewer than three sites. Its total size $u$ satisfies $u>2n/3-P-4>.405n$.
* The **pin set** consists of all sites of $A\cup B$ except those assigned to $O$ as witness, if there is any heavy circle. Its size $v$ satisfies $v>2n/3-2H>.609n$.

These sets need not contain one another. In each, each witness is assigned at most $2\rho$ sites, since the two possible radii at a given witness are $1,D$. In the anchor set no circle holds as many as $\rho$ sites. We retain the original witnesses for both lists, whether or not they survived in either list.

Take all cyclic triples in each anchor class counterclockwise, $u$ starts in total. For a pin $X$ omit anchor sites $Y$ failing any of the usability tests of [1995 §§1–2](../all-cyclic-frames-two-rare-cutoff-1995/theorem.md), that is, omit if
\[
 X=Y,\quad |XY|\ge1,\quad |P_X P_Y|=D,\quad |P_XY|=D,\quad
                       \text{or } |XP_Y|=D.
\]
Write $f,g$ for the witness counts in the pin and anchor sets respectively. In the outdegree-one orientation of the diameter pseudoforest (outdegree at most one), the third test costs at most $\sum_{T\to W}(f(T)g(W)+g(T)f(W))\le 2\rho(v+u)$. The last two cost at most $(v+2\rho u)+(u+2\rho v)$. The first two together cost at most $6n$. The same angular comparison as in 1995 §2 applies: within each remaining anchor class the target disks contain $X,P_X$ while the pin disk contains the targets, giving two strict monotone sides. Omit triples touching any unusable site or crossing a side end. At most three starts per unusable site plus eight per pin are lost. The fraction of lost incidences is therefore at most
\[
                12\rho(1/u+1/v)+32n/(uv)<.04,
\]
using $n^{1/4}\ge56000$. The total rank span is at most $8L$ per pin.

Give a retained profile of span $s$ weight $(1-s/T)_+$ for $T=16L/(.96u)$. Total weight is at least $.96uv/2$ and the squared weights over distinct profiles sum to at most $LT^2/6$, exactly as in 1995 §3. The sum of profile intersection sizes over ordered pairs of triples is therefore at least
\[
           \eta u^2 v,\qquad \eta=\frac{3(.96)^4 u^2v}{512L^3}.
                                                                    \tag{3}
\]

## 3. Why the heavy sites can be used as pins

Every noncongruent pair of triples contributes at most
\[
                       M=43n^{3/4} .
\]
Indeed, as in [1989 §2](../weighted-frames-fifteen-sixteenths-1989/theorem.md), equality of the ordered profiles determines an invertible affine map $y=Kx+t$ between the two pins by subtracting squared equations, with the source pins on a nonzero quadratic of degree at most two. For nonscalar quadratic matrix the bound from the two pin classes, each split into four quadrants of exposing normals as in 1995 §3, is $72L^{3/4}<M$. A point or line costs at most four. It remains to consider a circle.

Suppose there are more than $M$ common profiles in the circle case. Then $I-K^{\mathsf T}K$ is scalar, so the affine map is a similarity. Both the source and image circles are heavy; they must have common center $O$. In coordinates about $O$ the paired pins are $r e,s Qe$ with $e$ a unit vector, $Q$ orthogonal and $r,s>0$. Write $a,b$ for any two corresponding anchors. Equality
\[
                       |re-a|^2=|sQe-b|^2
\]
holds at more than two distinct directions, and hence identically by comparison of the first harmonics. Thus $ra=sQ^{\mathsf T}b$ and $r^2+|a|^2=s^2+|b|^2$. If $r=s$ the triples are congruent; otherwise $|a|=s,\ |b|=r$. But these anchors were removed, since both shells are heavy. This proves the bound.

For clarity we state the adjusted frame count. For each congruence class of triples choose the direct maps $g_i$ to a common template as in [1995 §4](../all-cyclic-frames-two-rare-cutoff-1995/theorem.md). For a pin $z$ and start $k$, let $N_{zk}$ count the indices $i$ in its class with $g_i z$ in the image of the pin set under $g_k$. From (3) and the noncongruent bound,
\[
            \sum_{z,k}N_{zk}^2\ge(\eta-M/v)^2 u^3 v ,
\]
where $\eta>M/v$ by the bounds below. Equal angles of $g_i,g_j$ cost at most $2u^2v$ in this second moment, since a nonzero translation cannot match three sites within one strictly convex anchor class.

For an unequal-angle pair in a class of size $t$, let $w$ be the center of $g_i g_j^{-1}$ and $f_w$ the largest multiplicity of $g_k^{-1}w$ in the class. We have $f_w\le\rho$: inverse images of any one fixed template anchor different from $w$ are distinct within a fiber, and lie on a positive-radius circle. This uses **only anchor sites**, so the trimming applies. Splitting conjugate domains by the output pin class as in 1995 §4 gives cost at most $2v f_w+2\sqrt{2v}\,t$ per ordered pair. The same fiber-intersection estimate there, with $H$ replaced by $\rho$, gives
\[
        \sum_w f_w E_w\le21t^{5/2}+(100/99)t\rho^2 ,
\]
where $E_w$ counts the unequal-angle ordered pairs with center $w$. Indeed that estimate uses only the fiber cap and intersection at most one between distinct fibers. Summing over classes and dividing by $u^3v$ gives
\[
 \eta\le\frac Mv+
 \sqrt{\frac{200\rho^2}{99u^2}+\frac{42}{\sqrt u}
                         +\frac2u+\frac{2\sqrt2}{\sqrt v}}.       \tag{4}
\]
The lower estimate from (3) exceeds $.0039$, whereas (4) gives less than $.0034$ by $u>.405n,\ v>.609n,\ n^{1/4}\ge56000$. This proves $H>n/35$.

## 4. Final angular grid

Use the proof of [1995 §5](../all-cyclic-frames-two-rare-cutoff-1995/theorem.md) with the following numerical substitutions; we do not invoke its order threshold. Choose the largest shell about the center of a circle proving the last bound, write $x$ for its population divided by $n$. As there, $x\ge.945$ is already impossible by [1957 Theorem A](../sharp-chain-angular-rigidity-1957/theorem.md). Otherwise let $m=xn$, let $r$ be the second largest shell population and target the largest shell alone for $r\le.65m$, both otherwise. Use $t=\lceil c n^{2/3}\rceil$ blocks per target shell.

As $n^{1/3}\ge 2\,150\,000$, one has $4t+8\le4.001t$ and $t/m_i<.001$ on every targeted shell in the table below: $m_i\ge.65xn$ and $(c+.01)/(.65x)<2150$ in each row. Thus the unmatched cost coefficients in 1995 §5, from the [1992 grid](../effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md), are bounded by the displayed $a,b_*$. Specifically they are $16.01(c+.01)/(x^2 n^{1/3})$ and $3.4c^{-3/4}$. The last two columns bound the matched costs as fractions of $n$ times the squared total target population.

| Range of $x$ | $c$ | $a$ | $b_*$ | One shell | Two shells |
|---|---:|---:|---:|---:|---:|
| $(1/35,1/15]$ | 16 | .147 | .425 | 1.347 | 1.279 |
| $(1/15,.2]$ | 32 | .054 | .254 | 1.440 | 1.413 |
| $(.2,.5]$ | 64 | .012 | .151 | 1.650 | 1.713 |
| $(.5,.945)$ | 256 | .008 | .054 | 1.897 | 1.819 |

Indeed for one shell use $2(.65+.35x)$ up to $.8$ then $2(x+(1-x)^2/x)$; for two use $2/1.65+x$ with $x\le1/1.65$. Adding $a+b_*$ to each one-shell bound and $4a/1.65^2+b_*$ to each two-shell bound always gives less than $1.99$, violating the Cauchy–Schwarz lower bound $n_{\rm noncentral}^2/[n(L+1)]>1.99$. This proves the theorem.

Run **python3 -IB verify.py** for exact scalar and finite shell diagnostics; compare **replay.txt**. These checks do not establish the geometric premises. $\square$
