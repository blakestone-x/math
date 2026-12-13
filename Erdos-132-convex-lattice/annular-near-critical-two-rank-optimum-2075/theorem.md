# A near-critical annulus: the golden ratio and a sharp two-rank multiplicity bound

Let $S$ be a set of $n\ge5$ distinct planar points with minimum distance one. Write $d$ for the second-smallest distinct distance, and $\mu(z)$ for the number of unordered pairs at distance $z$. Fix a point $O$, possibly in $S$, and put $N=|S\setminus\{O\}|$. Assume that all positive radii about $O$ lie in $[r,r+w]$ with
$$
                       r\ge100,\qquad w+2/r\le .955 .             \tag{1}
$$

**Theorem.** If $\mu(1)>n$ and $\mu(d)>n$, then
$$
                d=\varphi=\frac{1+\sqrt5}{2},\qquad
                3\mu(1)+2\mu(d)\le 6N .                         \tag{2}
$$
Consequently $\min\{\mu(1),\mu(d)\}\le 6n/5$ under (1), with no prior multiplicity assumption.

**Sharpness in the limit.** Fix $\sin72^\circ<W<.955$ and either choice of whether the center is included. Among $n$-point sets satisfying (1) with $w=W$, the supremum of
$\min\{\mu(1),\mu(d)\}/n$ tends to $6/5$ as $n\to\infty$. Indeed [2074](../annular-projection-threshold-sharpness-2074/theorem.md) gives the lower bound $6/5-9/n$ with arbitrarily large inner radius. In contrast, strictly below $\sin72^\circ$ at sufficiently large inner radius, [2069](../annular-projection-bound-2069/theorem.md) guarantees a rare first or second distance.

This concerns the first two ranks. It does not give a counterexample to [Erdős #132](https://www.erdosproblems.com/132) or decide the guarantee of a rare first or second length at the limiting width $\sin72^\circ$ itself.

## 1. Projection and length restrictions

Suppose both multiplicities exceed $n$. As in [2069 §1](../annular-projection-bound-2069/theorem.md), a point with three unit neighbors implies $d\le d_0=\sqrt{2+\sqrt3}<2$. Neither length can use the center. The noncentral points have distinct rays, and no pair at either length has opposite rays. Direct all pairs at either length along the counterclockwise minor arc around $O$.

At a noncentral pin $X$ use as first axis the outward radial vector of unit length, or its negative, and as second axis the unit counterclockwise tangent. Thus all outgoing vectors have angles in $(0,180^\circ)$ in the chosen coordinates, whether the frame is right- or left-handed. Their first components together with zero have span at most $.955$: for the outward sign, an edge of length $L$ joining radii $x,y$ has first component
$$
                   y-x-\frac{L^2-(y-x)^2}{2x}
$$
and the correction is between zero and $2/r$. Reversing the first axis negates all components and preserves span.

We use the observation of 2069: if two outgoing vectors of lengths at least $\ell$ differ in direction by at least $\beta\le90^\circ$, the span including zero is at least $\ell\sin\beta$. For first components of the same sign one vector is at least $\beta$ from the tangent, and for opposite signs the two absolute offsets from the tangent have sum at least $\beta$, hence the sum of their sines is at least $\sin\beta$. In particular all outgoing angles span **less than $73^\circ$**, as $\sin73^\circ>.955$.

Some pin has at least two outgoing $d$-pairs. They differ by at least $2\arcsin(1/(2d))$, so the projection bound gives
$$
                  \sqrt{1-1/(4d^2)}\le .955,\qquad d<1.70.
$$
Also some pin has at least three outgoing edges since the total exceeds $2n$. If $d\le1.60$, the cosine between any two outgoing vectors is at most $p=103/128$: maximize $(L^2+M^2-1)/(2LM)$ on $[1,1.60]^2$ by separate convexity and test the corners. Three directions thus have extreme separation at least $2\arccos p<90^\circ$, requiring span at least $2p\sqrt{1-p^2}>.955$. Therefore
$$
                            1.60<d<1.70 .                       \tag{3}
$$

## 2. Every surplus pin has one form

Set
$$
 \gamma=\arccos(d/2),\qquad \beta=2\arcsin(1/(2d)),\qquad
 \lambda=90^\circ-\beta/2 .
$$
In (3), $31^\circ<\gamma<37^\circ$ and $34^\circ<\beta<38^\circ$. The cosine rule gives the following angular restrictions on two outgoing vectors according to the distance between their targets:
$$
\begin{array}{c|cc}
\text{lengths}&1&\ge d\\\hline
 1,1&60^\circ&\ge180^\circ-2\gamma\\
 d,d&\beta&\ge60^\circ\\
 1,d&\gamma&\ge\lambda
\end{array}                                                     \tag{4}
$$
Every gap is above $31^\circ$, so four outgoing edges are impossible. Consider a pin $X$ with three outgoing edges, called a surplus pin. Both successive gaps must be less than $42^\circ$. Hence the middle target is a unit distance from each extreme target; the length word in order cannot have adjacent ones.

* For $1d1$ the extreme angle would be $2\gamma$ between $62^\circ$ and $73^\circ$, impossible in the first row of (4).
* For $d1d$ the same opening would force first-component span at least $d\sin62^\circ>.955$.
* Three $d$ edges likewise have extreme separation greater than $62^\circ$ and the same contradiction.

Thus after choosing the radial sign the order is $1dd$. Name the targets $Y,Z,W$ in this order. Their angular offsets from the first direction are $0,\gamma,\gamma+\beta$; $YZ=ZW=1$. The extreme separation is strictly greater than $\gamma$, so
$$
                    \gamma+\beta\ge\lambda .
$$
The left side decreases and the right increases in $d$. Equality holds at $\varphi$ where $\gamma=\beta=36^\circ$. Hence $d\le\varphi$ and
$$
        36^\circ\le\gamma<37^\circ,\qquad
        72^\circ\le\gamma+\beta<73^\circ .                     \tag{5}
$$

## 3. The unit target of a surplus pin

Let $\theta$ be the direction of $XY$ in the chosen coordinates at $X$. Then
$$
                             17^\circ<\theta<19^\circ.          \tag{6}
$$
Indeed $\cos17^\circ>.955$ gives the lower bound. The last vector has direction $\theta+\gamma+\beta<128^\circ$ by its length $d>1.60$ and $1.60\cos52^\circ>.955$. Thus $\theta<56^\circ$. If $\theta\ge19^\circ$ the difference of the first and last projections is at least
$$
             \cos\theta-1.60\cos(\theta+72^\circ)>.955 .
$$
For example the expression increases on $[19^\circ,56^\circ]$ by differentiation, using $1.60\sin52^\circ>1$, and its value at $19^\circ$ exceeds $.955$. This proves (6).

Move the same signed radial/tangent frame to $Y$ (keep the sign convention, not the original axes). Its rotation relative to the old frame is less than $1^\circ$, since the unit polar angle is at most $2\arcsin(1/(2r))$. For every outgoing vector $YT$ its first component in the new frame is at most
$$
              w-\cos\theta+\frac{1+d^2}{2r}<.010.             \tag{7}
$$
Indeed if $\sigma=\pm1$ is the sign of the chosen radial axis and $x,y,z$ are the radii of $X,Y,T$, respectively, then
$\sigma(y-x)\ge\cos\theta-1/(2r)$ and the new component is at most $\sigma(z-y)+d^2/(2r)$. Use (1), (3), and $\cos19^\circ>.945$. Consequently the direction of any such outgoing vector exceeds $89^\circ$.

In the original frame $YZ$ has direction $\theta+2\gamma$, because $XZ$ has length $2\cos\gamma$ at direction $\theta+\gamma$ while $XY$ is unit at direction $\theta$. Thus in the new frame $YZ$ has direction strictly between $88^\circ$ and $94^\circ$, so it is outgoing. Any further outgoing $YT$ differs from it by more than $31^\circ$ and must lie on the side of **increasing** angle by (7).

We have $ZT=1$. Otherwise if $YT=1$, (4) requires separation at least $180^\circ-2\gamma>106^\circ$, impossible. If $YT=d$, (4) requires separation at least $\lambda>70^\circ$, giving direction greater than $158^\circ$ and absolute first component above $1.60\cos22^\circ>.955$, impossible again.

If $YT=1$, the direction of $YT$ is $60^\circ$ beyond $YZ$. In the original frame the angle from $XY$ to $YT$ is therefore $2\gamma+60^\circ$, giving $XT=2\cos(\gamma+30^\circ)<1$, a contradiction. Here $T\ne X$ since $XY$ was oriented toward $Y$. The only remaining possibility is $YT=d$ at direction $\gamma$ beyond $YZ$. There is at most one such target. Now
$$
            XT^2=1+d^2+2d\cos(3\gamma)=(d^2-1)^2 .
$$
The last identity follows from $2\cos\gamma=d$. For $1.60<d<\varphi$ this puts $XT$ strictly between $1$ and $d$, impossible. We have proved:

* When $d<\varphi$, $Y$ has only the outgoing edge $YZ$.
* When $d=\varphi$, $Y$ has at most one outgoing unit edge and at most one outgoing $d$ edge.

The assignment $X\mapsto Y$ is injective. Indeed by (6) the radii of $X,Y$ differ by more than $.94$. At a fixed $Y$, all assigned predecessors must have radii on the same side of its radius, since the entire width is less than one. Their unit vectors from $Y$ have outward radial components of the same sign, each of magnitude greater than $.93$ by the projection formula. These vectors also all lie in the backward open half-plane at $Y$. Their angular span is less than $\arccos(.93)<60^\circ$, so there is at most one predecessor.

## 4. The two budgets

No receiver $Y$ is itself a surplus pin. If $d<\varphi$, every three-edge pin is paired injectively with a one-edge pin. The total number of edges is then at most $2N$, contradicting both lengths being nonrare. This proves $d=\varphi$.

Finally give a unit edge weight three and a $d$ edge weight two. A surplus pin has outgoing weight seven, but its distinct receiver has weight at most five. All other pins have weight at most six. This proves (2) and hence the asserted upper bound. The limit statement follows by the construction at the beginning.

**Reproduction.** Run `python3 -IB verify.py` with assertions enabled. The supplementary checker uses rational bounds $3.14159<\pi<3.14160$ and alternating sine and cosine series to check the numerical margins. It is not a configuration search.
