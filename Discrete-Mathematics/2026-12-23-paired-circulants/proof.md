# How the two symmetric sets work together

**LEAN-VERIFIED** · [Main statement](README.md) · [Transcript](verification.txt) · [Replay](kernel.txt)

Write $\mathbb Z_n$ for the additive group of residues. A useful starting point is the last step of the construction.

## 1. Cover by three jumps

Let $G$ have a homomorphism $\psi:G\to\mathbb Z_2$. Take two groups $I_0,I_1$. For $e=0,1$, let $Y_e\subseteq G\times I_e$ be symmetric, with no element fixed by negation. Require

1. $Y_e+Y_e$ contains $\ker\psi\times I_e$.
2. For each $i\in I_e$, some $(a,i)\in Y_e$ has $\psi(a)=e$.

Place each set in $G\times I_0\times I_1$ by filling the other coordinate with zero. Given $(z,i_0,i_1)$, put $e=\psi(z)$. Use condition 2 to subtract one jump matching $i_e$ and parity. The remaining common coordinate is even, and coordinate $e$ is zero. Condition 1 for $Y_{1-e}$ finishes. See [`Fits` and `join`](lean/Join.lean). Only the prescribed representatives need the indicated parity.

## 2. Build two bases in the same cyclic group

[`Good`](lean/DoubleSeed.lean) requires a homomorphism $\phi:\mathbb Z_w\to\mathbb Z_2$ and, for each $e$, a symmetric set of at most $d$ elements of parity $e$ whose pair sums cover $\ker\phi$. Representing zero in both sets forces surjectivity. The group order $w$ counts **both** parities.

**LEAN-VERIFIED** [`paired`](lean/Spread.lean) gives this property with $w$ even and $a d^2<b w$ for every sufficiently large $d$, whenever $b>0$ and $256a<198b$. The resulting lower coefficient for the size of the kernel is $99/256$.

* [Pattern](lean/Pattern.lean). In $\mathbb Z_{99}$ take the eight representatives $3,6,11,12,22,24,44,48$. In $\mathbb Z_{198}$ use both signs of $2i+99e$ for each representative $i$. Each nonzero even target occurs as the sum of two different orbits for each choice of $e$. Lean checks this by kernel reduction. Zero uses the orbit of $3$ paired with its negative.
* [Blocks](lean/Blocks.lean). Replace each label by a fiber. Use the [earlier digit construction](../2026-12-23-frontiers/circulants/construction.md) with a special exponential graph and axis repairs at the first orbit, and seven ordinary directions at the other orbits. The nineteen distinct primes $p_j$ lie in $(Kx,(K+1)x]$. The horizontal order is $198\prod_j(p_j-1)$, with one additional coordinate of order $p_j$ per digit. The same prime choices work for both parities. The special difference covers the **whole** fiber over zero. Pairs of different orbits cover all required nonzero fibers.
* [DoubleSeed](lean/DoubleSeed.lean). The product is cyclic. Its size is at least $198(Kx)^{38}$ and the set size is at most $16M_0^{19}$ where $M_0=(K+10^{12})x$. Choosing $K$ first absorbs the losses, including a reserve $4M_0^{10}$ in the size estimate.
* [Spread](lean/Spread.lean). For each set discard negation-fixed points. Zero, doubles, the old set and its translate by the half-turn cost at most $3d+1$ exceptional base targets. All other even targets have representations on two different negation orbits. Lift those orbits by different slopes in two new cyclic coordinates of orders $q$ and $q+w!$. The [centered two-slope solver](../2026-12-23-exact-degrees/circulants/lean/Increments.lean) fills their fibers. For at most $r^2$ exceptional targets a shared rectangle costs at most $2(qr+r(q+w!)+r^2)$. Its two base coordinates are $c$ and $z-c$ for a fixed $\phi(c)=e$, so both have parity $e$ when $\phi(z)=0$. Filtering preserves the witnesses. The same progression for $q$ works in both cases. This yields all large size budgets.

The choice of the common order is important. Even when $w$ is divisible by four, the odd set is symmetric in $\mathbb Z_w$. There is no need to translate the even set by a half-turn to obtain it.

## 3. Add the two projection coordinates and a slope index

[Frame](lean/Frame.lean) sets $k=16K$, $d=(k+1)x$ and uses the previous step with $a=198K^2$, $b=(k+1)^2$. Obtain

$$w\ge198K^2x^2,\qquad d<p<t\le(k+2)x.$$

Here $p,t$ are distinct primes coprime to $w$. Select a cluster of six primes via [divergence of the sum of reciprocal primes](../2026-12-23-frontiers/circulants/lean/Cluster.lean). Since $w\le 2d^2$, at least one of each triple avoids $w$.

Take $G=\mathbb Z_w\times\mathbb Z_R\times\mathbb Z_H$ with parity read on the first coordinate. The auxiliary groups have orders $qrp$ and $jst$ and split as products of those three factors. Consider the first set. In coordinates of orders $w,q,R,r,pH$, where $R=q+2L$ and $pH=r+M$, put

$$\big(f(i),u,\sigma(f(i))u,v,iv\big)$$

and its negative. Here $i<p$, $\sigma(y)=\min(y\bmod w,(-y)\bmod w)$, and the first $d$ slots of $f$ list the surviving labels of the requested parity, with unused slots filled by a nonfixed label of that parity. The horizontal variable $u$ runs from zero to the centered height and $v$ runs over a symmetric interval. [WingLines](lean/WingLines.lean) proves the following.

* For a regular even target, solve the first slope pair. The sign of each centered solution tells us whether to use the slot of the label or of its negative. The resulting two indices are distinct and below $d$. Solve the second slope pair with those indices. The range is measured with $d$, so the common $M$ need only contain $d!$.
* For a prescribed projection modulo $q,r,p$, the centered horizontal signs select a half of the symmetric set. If the centered residue of $v$ is a unit modulo $p$, division determines the index $i$ modulo $p$. All $p$ indices are available here.

[WingSet](lean/WingSet.lean) repairs the exceptional projections using at most $8qr$ extra points including their negatives. Repair all missing rows over at most $(3d+1)qR$ base triples using the rectangle from `mend` with $b=xR$. Its cost is at most $2(rb+b(r+M)+b^2)$. The proof keeps the repair points free of negation-fixed points. The other set uses $(j,s,t)$ and $R=j+L$. Applying the Chinese remainder theorem to the last coordinate puts both sets in the form needed in Step 1.

## 4. Make the product cyclic and cover every degree

[Frame](lean/Frame.lean) chooses

$$L=2w\,w!\,pt,\quad Q=10(w+1)L,\quad q=kQ+1,\quad j=q+L,\quad R=j+L,\quad M=wR qj\,d!.$$

[Moduli](lean/Moduli.lean) takes $H=M+pt(1+Mn)$, $r=pH-M$ and $s=tH-M$. In particular $r,s$ are coprime to $H$ and $M$. Their common divisors divide $(t-p)H$ and $t-p$ divides $d!$. Reduction modulo $p,t$ uses $H\equiv M\pmod{pt}$ and the fact that neither prime divides the other minus one. Lean verifies all coprimalities in the isomorphism to a cyclic group of order $N=wRH(qrp)(jst)$.

[Costs](lean/Costs.lean) gives, once $H$ is large enough,

$$|Y_0|+|Y_1|\le BH,\qquad N\ge AH^3,$$

$$B=2(k+8)^3 x^2Q,\qquad A=198K^2 k^7 x^6 Q^3.$$

[Cubic](lean/Cubic.lean) chooses $K$ so that $a(B+1)^3<bA$ for any $1024a<99b$. Indeed the leading ratio is $198/(8\cdot16^2)=99/1024$. Choose $n$ by division so that $BH+1<D\le(B+1)H$. The bounded cost of rounding is absorbed for every sufficiently large $D$. Also $(D+1)^2<N$.

[Diameter](lean/Diameter.lean) uses [`Robust.pad`](../2026-12-23-parity/lean/Survival.lean) on the even-order group to reach exactly $D$ jumps. Every difference is a sum of three original jumps. A graph of diameter at most two could reach at most $(D+1)^2$ vertices using two jumps with optional zero padding. This proves exact diameter three. Rational approximation yields the real statement.
