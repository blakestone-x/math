# The exact number of distances forced by a run of equal diameter seams

**2824.** Let a finite set of distinct planar points have largest and second largest distances $D>1$ and $1$, with the graph of pairs at distance $D$ a forest. A selected seam at a pivot $X$ consists of a diameter-isolate $Y$ at unit distance from two distinct diameter mates of $X$; its displacement is $XY$. Suppose $X_1,\ldots,X_s$, $s\ge2$, are consecutive distinct pivots on a diameter path with selected seams of one common displacement $q$.

**Theorem.** The least possible number of distinct positive distances is
$$
 \boxed{\quad
 \begin{cases}
 4,&s=2,\\
 8,&s=3,\\
 3\big(\lfloor(s+1)/2\rfloor+1\big),&s\ge4 .
 \end{cases}\quad}                                                \tag{1}
$$
The lower bound holds on the extended path and its selected isolates alone. There is no further cap on $D$ and $q$ need not be the minimum distance.

**In particular five consecutive pivots force at least twelve distinct lengths**, sharply. A ten-length palette permits at most four consecutive pivots of one displacement. This does not exclude separated shorter runs, unequal displacements, or all counterexample charts at a given order. The constructions below address the number of labels, not their global multiplicities.

## 1. Chords and angular range

Use the extreme-mate extension and common signed turn of [2810][turn] and concentric formula of [2816][concentric], under precisely the forest and equal-displacement assumptions above. The original path extends to distinct $X_0,\ldots,X_{s+1}$ by actual diameter edges. Its points lie on a circle of radius $\rho$, with common signed turn of magnitude $\pi-2\theta$, where $\theta=\arcsin(\ell/(2D))$ and $\ell$ is the common span of the two supporting mates. Here $0<\ell\le1<D$, so $0<\theta<\pi/6$. The selected isolates $Y_i$ are obtained from $X_i$, $1\le i\le s$, by concentric scaling of ratio $u=(1-q^2)/D^2\in(0,1)$.

Use **squared lengths divided by $\rho^2$**. Write $x=4\sin^2\theta=\ell^2/D^2$. The original chords of lag $j$, isolate chords, and mixed chords, respectively, are
$$
 A_j=\begin{cases}4\sin^2(j\theta)&j\text{ even},\\
                   4\cos^2(j\theta)&j\text{ odd},\end{cases}
 \qquad I_j=u^2 A_j,\qquad M_j=(1-u)^2+u A_j .
$$
Their positive-distance ranges of indices are $1\le j\le s+1$, $1\le j\le s-1$, and $0\le j\le s$, respectively. In particular $A_1=4-x$, $M_1$ is the unit label and $M_0$ the displacement label. An original chord of lag at least two cannot be a diameter, as it would close a cycle. Thus
$$
 A_j\le M_1<A_1\quad(2\le j\le s+1),\qquad
 \frac{M_1}{A_1}=f(u),\quad f(v)=v+\frac{(1-v)^2}{4-x}.            \tag{2}
$$
The function $f$ is strictly increasing on $[0,1]$ since $0<x<1$.

Assume for now $s\ge3$, and put $m=\lfloor(s+1)/2\rfloor\ge2$. There is no wrap in the following range:
$$
                 (2m+1)\theta<\pi/2 .                           \tag{3}
$$
Indeed, if $(2k-1)\theta<\pi/2$ then $0<2k\theta<\pi/2+\theta$, while $A_{2k}<A_1$ implies $\sin(2k\theta)<\cos\theta$. Thus $2k\theta<\pi/2-\theta$. Induct from $k=1$ to $m$. Also $A_4/A_1=x(2-x)^2<1$, so $(x-1)(1-3x+x^2)<0$. This gives $x<(3-\sqrt5)/2<2/5$.

## 2. A separation inequality for every run length

Define $a=\pi/2-(2m+1)\theta>0$. We prove
$$
 u>\max\left\{\frac{\cos5\theta}{\cos3\theta},
                 \frac{\cos(3\theta+a)}{\cos3\theta}\right\}.        \tag{4}
$$
Both numerators are positive by (3) and $m\ge2$. Put $H_0=\cos5\theta/\cos3\theta=(1-3x+x^2)/(1-x)$. By (2),
$$
 f(u)\ge\frac{A_3}{A_1}=(1-x)^2,\qquad
 (1-x)^2-f(H_0)=
 \frac{x^2(2-x)(x^2-4x+2)}{(4-x)(1-x)^2}>0 .
$$
This proves $u>H_0$, and suffices also for the second ratio when $a\ge2\theta$.

For $0<a\le2\theta$, use the last even lag $2m$ in (2):
$$
 f(u)\ \ge\ \frac{A_{2m}}{A_1}
       = \left(\frac{\cos(\theta+a)}{\cos\theta}\right)^2 .
$$
Write $t=\tan\theta$, $T=\tan3\theta$, $p=\tan(a/2)$, so $0<p\le t$ and $t^2=x/(4-x)<1/9$. The difference
$$
 \left(\frac{\cos(\theta+a)}{\cos\theta}\right)^2
            - f\left(\frac{\cos(3\theta+a)}{\cos3\theta}\right)
$$
is $2p\,P(p)/(1+p^2)^2$, where
$$
 P(p)=T-2t+\left(2t^2-1-\tfrac12(1+t^2)T^2\right)p
             +(2t-t^2T)p^2+\tfrac12(1-t^2)p^3 .
$$
Indeed the two cosine ratios are $(1-p^2-2pt)/(1+p^2)$ and $(1-p^2-2pT)/(1+p^2)$, and $1/(4-x)=(1+t^2)/4$. Since $T>0$,
$$
 P'(p)\le -1+2t^2+4t^2+\tfrac32 t^2<0.
$$
At $p=t$ the difference is exactly $(1-x)^2-f(H_0)>0$, from the first comparison. Hence $P(p)\ge P(t)>0$, proving (4).

Two small-lag consequences will be useful:
$$
                  1-u<A_2,\qquad (1-u)^2<u^2 A_2.                \tag{5}
$$
For $x\le1/5$, (4) gives $1-u<1-H_0=x(2-x)/(1-x)\le9x/4$. For $1/5\le x<2/5$, the function $x(2-x)^2$ is increasing and
$$
 f(u)\ge A_4/A_1\ge 81/125>11/20+(9/20)^2/(18/5)\ge f(11/20).
$$
Together these give $u>11/20$ and $1-u<(9/4)\min\{x,1/5\}$. Thus $1-u<A_2=x(4-x)$ and
$$
 (1-u)^2<\tfrac{81}{80}x<(11/20)^2(18/5)x<u^2 A_2 .
$$

## 3. Counting the labels

The even lags $2,4,\ldots,2m-2$ have strictly increasing original chords by (3). For $1\le k\le m-2$,
$$
 \sqrt{A_{2k}/A_{2k+2}}
 =\frac{\sin(2k\theta)}{\sin((2k+2)\theta)}
 \le\frac{\cos(5\theta+a)}{\cos(3\theta+a)}
 \le\frac{\cos5\theta}{\cos3\theta}<u .
$$
The first inequality takes the last ratio, since $\sin(z-2\theta)/\sin z=\cos2\theta-\cot z\sin2\theta$ increases in $z$ here. The second follows since $\cos(z+2\theta)/\cos z=\cos2\theta-\tan z\sin2\theta$ decreases in $z$ here. For $m=2$ this range is empty. At the last join, (4) gives
$$
 \sqrt{A_{2m-2}/A_3}=\frac{\cos(3\theta+a)}{\cos3\theta}<u .
$$
Hence each of these even original labels is strictly below the next isolate label, including the join to lag three. For $j=2,4,\ldots,2m-2$ and $j=3$, the formulas and (5) give $I_j<M_j<A_j$: indeed $A_j\ge A_2>1-u$.

If $s=3$, the chord $I_3$ is absent. In all cases the formal number $I_3$ may be used as an intermediate comparison, but it can only be counted when realized. For $s\ge4$ we therefore have the following realized list:
$$
 M_0\ ;\ (I_{2k},M_{2k},A_{2k})_{k=1}^{m-1}\ ;
 I_3,M_3,A_3,M_1,A_1 .
$$
All entries increase strictly except that $A_3\le M_1$ can be an equality. In case of equality $I_3<I_1<M_3$, because $A_3<A_1$ and $M_3-I_1=(1+u)(1-u)^2$. The extra realized $I_1$ then compensates for the tie. So at least $3m+3$ labels occur for $s\ge4$.

For $s=3$, use the same list omitting $I_3$; the comparison $A_2<I_3<M_3$ still holds numerically. In case of equality $A_3=M_1$, the same realized label $I_1$ lies strictly between $A_2$ and $M_3$. This gives eight labels.

## 4. Sharp examples for both parities

Take $s\ge3$, $m=\lfloor(s+1)/2\rfloor$, $b=m+1$ and $N=2b+1$. Use the regular $N$-gon of radius one, with chord lengths $d_j=2\sin(j\pi/N)$, $1\le j\le b$. Take $X_0,\ldots,X_{s+1}$ successively by stepping $b$ vertices at a time. This step generates the whole polygon, and its edges are exactly the diameters. For $s=2m-1$ the path has $N-2$ vertices; for $s=2m$ it has $N-1$. In either case it induces a path in the cyclic diameter graph. Lag three gives the second largest polygon chord $d_{b-1}$ since $3b\equiv b-1\bmod N$.

Choose $0<u<1$ so that
$$
                    (1-u)^2+u d_b^2=d_{b-1}^2 .
$$
Such a value exists since $1<d_{b-1}<d_b$ for $b\ge3$, by comparing the endpoints zero and one and using continuity. About the polygon center put $Y_i=uX_i$ for $1\le i\le s$. Every mixed distance is at most $d_{b-1}$, with equality at the two neighbors of each $X_i$, while every isolate distance is at most $u d_b<d_{b-1}$ by the displayed equation. The points are all distinct. After scaling by $1/d_{b-1}$ these are genuine selected seams of the same displacement with the required original diameter forest.

Original distances have at most $b$ labels, isolate distances at most $b$, mixed distances at most $b+1$ including lag zero. The original and mixed lists both contain $d_{b-1}$ before rescaling. Thus at most $3b$ labels occur, and for $s=3$ the isolate distances have only two available lags, giving at most eight labels. This proves sharpness. At $s=5$ the example consists of seven successive vertices in the diameter order of a regular nonagon and five radially scaled points.

## 5. The adjacent pair $s=2$

We always have $M_0<M_2<M_1<A_1$ since $0<A_2<A_1$ and $u>0$. For attainment, take the root $u$ of $u^3-3u+1=0$ in $(1/3,7/20)$ (opposite endpoint signs and negative derivative) and set $x=u^2+u\in(0,1)$. On the unit circle take four successive points $X_0,\ldots,X_3$ with angular step $\pi-2\theta$, where $4\sin^2\theta=x$ and $0<\theta<\pi/6$. Put $Y_i=uX_i$ for $i=1,2$. As before $A_1=4-x$, $A_2=x A_1$, $A_3=(1-x)^2 A_1$. We have
$$
 (1-u)^2=u^2(4-x),\qquad (1-x)^2=u^2+ux ,
$$
since both left-minus-right differences equal $(u+1)(u^3-3u+1)$. Therefore $M_0=I_1$, $M_1=A_2$ and $M_2=A_3$. These exhaust all original, mixed and isolate lags, and $0<M_0<M_2<M_1<A_1$. In particular the points are distinct, only the three path edges are diameters and the required mixed supports are all at the second length. Rescale by $1/\sqrt{M_1}$. This gives the four-label example and completes (1).

## Reproduction and scope

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The symbolic checks use SymPy for the rational identities and exact endpoint inequalities. The integer checks generate the actual three lag families and the regular-polygon index residues in both parities. They are diagnostics, not an exhaustive search or substitutes for the proof. The argument uses only [2810][turn] and [2816][concentric] as earlier geometric results; the seam definition is from [2808][seam]. There is no ambient order, minimum-displacement or rare-distance hypothesis in (1).

[turn]: https://github.com/blakestone-x/math/blob/6a5dba3534cd384fc9255e304ec32a24a5d3d775/Erdos-132-convex-lattice/one-turn-diameter-seam-runs-2810/theorem.md
[concentric]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/72d77ebe987f4651adff9ae795193c1413c66491/Erdos-132-convex-lattice/adjacent-equal-displacement-seam-homothety-2808/theorem.md
