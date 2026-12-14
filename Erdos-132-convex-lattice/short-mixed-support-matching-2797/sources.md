# Controls, sources and reproduction

## Dependencies

The structural theorem uses the elementary planar Ptolemy inequality and no numerical exclusion theorem. The only inputs for the order-21 application are [2774][frontier] and [2795][seams], as specified in the proof. [2787 B][sibling] is cited for comparison. In particular no conclusion about the lower connected-minimum branch or arbitrary order-21 configurations is drawn.

## Examples

All examples below have $D=11/10$, hence $.113<w<.114$. Noninteger decimals in these bounds are rational. Reflection means reflection in the horizontal axis. All exact equalities are given by the displayed coordinates. The short script [verify.py](verify.py) checks the remaining strict inequalities by rational intervals, enclosing each nonnegative square root outwards on a grid of step $10^{-10}$. For named equalities the script only tests interval overlap; **the equalities rely on the identities below**, not that test. Run with Python 3.10 or later, with assertions enabled:

```sh
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

### The bound for a short fan is attained

Use $f=2$ or $3$, $m=21/200$ and $T=(0,0)$. Set $L=(1/2,D/2)$ and let $R$ be its reflection. Choose acute angles
$$
 \sin\alpha=\frac{m}{2D},\qquad
 \cos\theta=\frac{D^2+1-m^2}{2D}.
$$
Write $e(b)=(\cos b,\sin b)$ and $a=(f-1)\alpha$. Put $X=De(a)$ and $Y=e(a+\theta)$; reflect them to get $U,V$, respectively. For $f=3$ include also $W=(D,0)$.

The $f$ leaves $X,U$ (and $W$ if present) have radius $D$ at $T$, and $LR=D$. The unit pairs are $TY,TV$. The consecutive leaves have chord $2D\sin\alpha=m$, while $XY=UV=m$ by the cosine rule for $\theta$. All other pairs have length strictly between $m$ and one. Thus there are two nontrivial components; $k=f-1$, and $l=2=\lceil2f/3\rceil$. This exhibits both an outward pair of offsets in a two-leaf run and a three-leaf run where one must go unmatched. It does not claim sharpness for every $f$.

### The strict condition on $m$ matters

Keep $T,L,R$ as before and put
$$
  Y=(1,0),\qquad X=(1+\sqrt3 w/2,w/2)
$$
with $U$ its reflection (the reflection of $X$). Then $TX=TU=LR=D$ by $D^2=1+\sqrt3w+w^2$. The unit $TY$ supports the isolate $Y$, and $XY=UY=XU=w$ by direct subtraction. All other distances strictly between $w$ and one are checked by the script. Thus $m=w$ and this one supported isolate has two active minimum neighbors.

### A short connected tree can have an extra unit partner

Use just $T=(0,0)$, $X=(D,0)$,
$$
 V=(v,z)=\left(D-\frac1{2D},\sqrt{1-\frac1{4D^2}}\right),\qquad
 Y=\frac12 V+\frac{\sqrt{1-D^2/4}}{D}(z,-v).
$$
Then $TX=TV=D$, $XV=1$, and $YT=YV=1$ by the perpendicular decomposition. The remaining length $XY=m$ lies strictly between $.110$ and $.111$, below $w$. The only diameter component with edges is a three-vertex path. Here the unit partner $V$ of $Y$ is **not** a diameter mate of $X$. This shows the structural assumption cannot simply be removed; no optimal path threshold is claimed.

[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[sibling]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
