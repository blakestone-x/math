# An exact symmetric cover from the order-130 graph

**LEAN-VERIFIED** · [Statement and interpretation](README.md) · [Lean 4 source](lean/) · [Build log](lean-verification.txt)

The useful property of [Erskine and Lewis's graph](https://arxiv.org/pdf/1506.02844#page=14) becomes visible after adjoining 0. The labels

$$0,\ 65,\ \pm1,\ \pm7,\ \pm26,\ \pm37,\ \pm47,\ \pm49,\ \pm52,\ \pm61$$

cover every **nonzero** residue modulo 130 by adding two entries from distinct negation orbits. Exactly 113 residues occur once and 16 occur twice among these 145 unordered sums. Zero is missing. If every label expands to a line and its opposite to the negative line, their differences generally do not fill the fiber of zero. We replace just the pair at $\pm1$ by a set and its negative whose differences cover that fiber.

The method of delayed prime coordinates comes from [Jia and Shen, §4.2](https://arxiv.org/abs/2612.35261), adapting work of Cinna Davis with OpenAI Codex. We need a version with both signs, exact coverage, two self-opposite labels and explicit costs. The following is a guide to the formal proof.

## Group and coordinates

Set $K=10^{20}$. For arbitrarily large $x\ge10^{25}$ choose nineteen distinct primes $Kx<p_j\le(K+1)x$. [Cluster.lean](lean/Cluster.lean) uses divergence of the prime reciprocal sum. A uniform lower growth factor greater than one across a fixed stride of consecutive primes would make that sum finite. Taking the stride large enough also clears the lower threshold and rounding in the choice of $x$.

Write $r_j=p_j-1$, $R=\prod_j r_j$. Our group is

$$G=\mathbb Z/(130R)\times\prod_{j=0}^{18}\mathbb Z/p_j.$$

Each prime is odd, exceeds 130 and is larger than half of every $r_i$. If it divided some $r_i$, the quotient would have to be one, impossible by parity. This proves cyclicity by the Chinese remainder theorem in [Cyclic.lean](lean/Cyclic.lean). Label $a$ uses first coordinate

$$a+130\sum_{j=0}^{18} y_j\prod_{\ell<j}r_\ell.$$

The remaining coordinates are called prime coordinates. Carries in the first coordinate run from 0 to 18 with final overflow ignored. The next position for a prime coordinate is taken cyclically. [Radix.lean](lean/Radix.lean) keeps these two conventions separate.

## The special pair

At label 1 take independent pairs $(y_j,z_j)$ in each position, with $z_j$ the coordinate modulo $p_j$. Start with $(a,g^a)$ for $0\le a<p_j-1$ and a primitive root $g$. For a prescribed nonzero difference $\delta\bmod r_j$ and nonzero $z\bmod p_j$, choose $b$ by $g^b=z/(g^\delta-1)$ and $a=b+\delta\bmod r_j$. This solves the difference equations.

To handle either zero coordinate add the set

$$\{0,\ldots,x-1\}\cup\{-xt:0\le t<x\}$$

on both axes. Its differences include every integer from 0 to $x^2-1$, and $p_j\le x^2$. There is also a point with first digit in $[0,r_j)$ for every prime coordinate, including zero. See [Special.lean](lean/Special.lean). These two properties are exactly what is used later. Take the negative of the resulting product above $-1$. To cover a point above 0 by a difference, solve from the first digit up, subtracting the actual integer difference before dividing by the radix.

## The nine other orbits

In the order $65,0,7,26,37,47,49,52,61$, assign an index $i=0,\ldots,8$. In position $j$ use the coefficient $c_{ij}$ at array index $(i+9-\lfloor j/2\rfloor)\bmod 9$ in

$$[0,93222360,94948700,94917312,94887045,94857840,94802400,94776066,94702080].$$

[Rows.lean](lean/Rows.lean) checks that in any position the difference of two distinct coefficients divides both, and each index has two consecutive zeros. Let $H=50000000050000000000x$. Choose $y_j$ in $[-H,H]$ and contribute $c_{ij} y_j$ to the prime coordinate at the next position. Only at $i=j=0$ extend the interval on the left by one. At label 65 negation now sends $y_0$ to $-1-y_0$ and negates the other digits. The zero coefficient here is essential. Label 0 is symmetric too. For every other ordinary label negation just translates the fiber to the opposite label. See [Fibers.lean](lean/Fibers.lean).

## Why all pairs needed by the seed work

**Two ordinary orbits.** In a position with radix $r$ and next prime $p$, write $i,j$ for the two coefficients. Solve $u+v=s\bmod r$, $iu+jv=z\bmod p$. First center $s$ to $m$ modulo $r$ and choose centered $u$ modulo $p$ satisfying $(i-j)u=z-jm$. We can take $k\in\{-1,0,1\}$ so $m-u-rk$ has absolute value at most $(r+|p-r|)/2$. Use

$$w=\frac{j}{i-j}(r-p)k,\qquad (u+w,\ m-u-rk-w).$$

The first equation holds and the weighted change is $-jpk$. The correction is integral and $|w|\le10^9|p-r|$. The prime interval leaves enough room in $[-H,H]$. Iterate along the horizontal digits. [OrdPair.lean](lean/OrdPair.lean) proves this digit calculation.

**A special and an ordinary orbit.** A known previous ordinary digit determines the required special prime coordinate. Select its corresponding special digit. Subtract that digit from the desired horizontal digit, include the incoming carry, and center modulo the radix to choose the ordinary digit. The new carry has absolute value at most three. The cyclic dependence on the previous position needs one extra step.

Choose a position $b$ for which both the previous and current ordinary coefficient vanish. The special coordinate at $b$ is known immediately. Compute the outgoing carry there with incoming correction provisionally zero. The next prime coordinate ignores the ordinary digit at $b$, so all other positions can now be solved in cyclic order, resetting the incoming carry at position zero. Finally add the actual incoming correction to the ordinary digit at $b$ without changing its outgoing carry. The bound $2H\ge r_b+8$ permits this. This is the central argument of [MixedPair.lean](lean/MixedPair.lean).

[Pairs.lean](lean/Pairs.lean) and [Assemble.lean](lean/Assemble.lean) combine these calculations. Sign changes of ordinary sets are translations. A negative special sign can be treated by negating the target. The seed requires no other pair type.

## Counting

By [Bound.lean](lean/Bound.lean) the inverse-closed cover $S$ has size at most $18((K+10^{12})x)^{19}$, while $|G|\ge130(Kx)^{38}$. [Comparison.lean](lean/Comparison.lean) checks $2|S|^2<5|G|$. Transport to a cyclic group and discard zero. The resulting degree $d$ satisfies $|G|\le(d+1)^2$ by coverage, hence $d\ge x$ using the stronger lower bound on the order. Also $d+1<|G|$, excluding diameter one. [Graph.lean](lean/Graph.lean) and [Main.lean](lean/Main.lean) conclude the proof.

The size thresholds are enormous. This proof is intended to separate asymptotic coefficients. The [all-degrees argument](proof.md) uses a different construction with small missing sets and a repair step.
