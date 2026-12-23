# Signed sums and large undirected circulants

**INFORMAL PROOF** · 23 December 2026. The [separate Lean construction](Lift.lean) for diameter three is independent of this argument.

Write $CC(d,h)$ for the largest order of an undirected circulant of **exact** degree $d$ and diameter $h$, following [Bevan, Erskine and Lewis (BEL), pp. 1–2](https://arxiv.org/abs/1506.04962v3). Write $L_h^-,L_h^+$ for the lower and upper limits of $CC(d,h)/d^h$ as $d\to\infty$.

**Claim.** For $h\ge 3$, put $s=\lceil h^2\log h\rceil$, $r=\lceil12h\log h\rceil$, using natural logarithms. Then

$$
\frac{2^{h-1}\binom{s}{h-1}}{[2(s+r)]^h}
\le L_h^- \le L_h^+ \le \frac1{h!}.
$$

In particular $h! L_h^-\gg 1/(h\log h)$ and

$$\lim_{h\to\infty}h(L_h^-)^{1/h}=\lim_{h\to\infty}h(L_h^+)^{1/h}=e.$$

**Prior result.** [Truth Mines #236](https://github.com/tomato414941/truth-mines/pull/236) already proves the value $e$ and gives the factor $4096(h-1)^2$ in its circulant bound. [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892) proves equality of the two fixed-diameter limits. This note gives an explicit signed estimate with a factor of order $h\log h$. The same scale of label counts already occurs for directed bases in [CSLib #15282](https://github.com/cslib-community/cslib-frontier/pull/15282). No priority claim is made. The claim concerns exponential growth in the diameter. It leaves open the sharp coefficient for individual fixed diameters.

### 1. A finite signed cover

Set $w=2^{h-1}\binom{s}{h-1}$, an even integer. Draw $s$ independent uniform labels in $\mathbb Z/w$. Consider all $w$ formal sums of $h-1$ distinct indices with signs, retaining both a pattern and its negative. A collision between two different patterns imposes a linear congruence on the random labels. If their supports differ, conditioning on all labels except one with coefficient $\pm1$ gives probability $1/w$. Otherwise there is a coefficient $\pm2$, giving probability at most $2/w$ even for opposite patterns.

The expected number of ordered collisions including the diagonal is at most $w+2w(w-1)/w<3w$. Fix labels attaining less than $3w$. By Cauchy–Schwarz on the multiplicities, the set $S$ of attained sums has size greater than $w/3$. This avoids assuming pairwise independence of signed sums.

For any uncovered set $U$, averaging over translates of $S$ gives one covering at least $|U|/3$ points of $U$. Append the translating residue as a fresh label with positive sign. After $r$ such steps fewer than one point remains, since $2s\le h^4$ for $h\ge3$, $w\le(2s)^h$ and $12\log(3/2)>4$. Thus every residue is a signed sum of exactly $h$ **distinct indices** among $s+r$. Equal labels at different indices cause no problem. Both steps can be implemented by finite enumeration.

### 2. Lift any such cover

BEL Theorem 7 lifts signed covers with $h+2$ labels. To allow an arbitrary number of indices we use the box argument in [Jia and Shen, §4.1, Lemma 4 and equations (4)–(5)](https://arxiv.org/abs/2612.35261v1). Let $b_1,\ldots,b_m$ be the labels, $m=s+r$, and $v_j=(1,j,\ldots,j^{h-1})^t$. Each square matrix $V$ with columns $\varepsilon_i v_{j_i}$ for $h$ **pairwise distinct underlying indices** $j_i$ and signs $\varepsilon_i=\pm1$ has nonzero integer determinant. Take $\Delta$ a positive multiple of $w$, $h!$, and all absolute determinants. For large $p\equiv1\pmod\Delta$, put $D=\operatorname{diag}(p+i\Delta)_{i=1}^h$. These entries are coprime to $w$ and pairwise coprime, since a prime dividing two entries divides $(i-j)\Delta$ and hence $\Delta$. Therefore

$$G=\mathbb Z/w \times \mathbb Z^h/D\mathbb Z^h$$

is cyclic of even order $w\prod_i(p+i\Delta)$. For a selected $V$, $V^{-1}DV=pI+J$ with a fixed integral matrix $J$ by the adjugate formula. For an arbitrary integer vector $y$, put $y'=y-Dy$. Its coordinates are divisible by $\Delta$ and it represents the same residue. Thus $u=V^{-1}y'$ is integral. Take coordinatewise floors $z=\lfloor(pI+J)^{-1}u\rfloor$.

Now $x=u-(pI+J)z$ is integral, $Vx\equiv y\bmod D\mathbb Z^h$, and $x=(pI+J)f$ for some $f\in[0,1)^h$. Let $H$ be the maximum over all rows of all $J$ of the sum of absolute values. Then each coordinate lies in $[-H,p+H]$. The box may be translated by **any** integer vector $a$, by first solving for $y-Va$ and adding $a$ to the answer.

Use all generators $\pm(b_j,tv_j)$ for integral $1\le t\le p+2H+1$. First realize the target label by the signed cover. Use the corresponding signed columns in $V$, translating every interval by $H+1$. This realizes the remaining coordinates in the required parameter range. If the first two vector coordinates of a generator vanish, $p+\Delta$ divides $t$ and $p+2\Delta$ divides $jt$. For large $p$ the only possible $t$ is $p+\Delta$. Coprimality would imply $p+2\Delta\mid j$, impossible for $p>m$. All vector moduli are odd, so the same test excludes order two. Thus the connection set has even size at most $2m(p+2H+1)$ and the graph has diameter at most $h$.

### 3. All degrees and the limit

For each sufficiently large $d$ choose the largest $p\equiv1\bmod\Delta$ with $2m(p+2H+1)\le d-1$. Thus $p=d/(2m)+O_h(1)$. Add the unique involution if $d$ is odd, then unused opposite pairs to reach degree $d$. There are enough because the order is asymptotic to $w(d/(2m))^h$. A graph of diameter at most $h-1$ and degree $d$ would have order at most $1+d+\cdots+d^{h-1}$, too small. This proves the lower bound with exact degree and diameter. Counting multisets of $h$ steps from the generators and zero gives the upper bound $\binom{d+h}{h}$ on the order.

Multiplying the lower bound by $h!$ gives

$$\frac{h}{2s}\left(1+\frac rs\right)^{-h}\prod_{j=0}^{h-2}(1-j/s).$$

Here $hr/s\to12$, and the product tends to one since $\sum j/s=O(1/\log h)$. The expression is asymptotic to $e^{-12}/(2h\log h)$. Its $h$-th root tends to one. Stirling's formula proves both limits.

**Provenance.** The two-stage covering strategy is already in [Madrigal, Theorem 6.1](https://airr.science/papers/ARR-2026-2QBTAXJ71M8D2RG4/versions/v1/), with unsigned sums. Section 9(3) explicitly suggests the symmetric problem. Truth Mines #236 already counts collisions for signs at odd moduli. Here an even modulus costs at most a factor two in the off-diagonal estimate and permits direct control of both degree parities. [Jia and Shen, Theorem 2](https://arxiv.org/abs/2612.35261v1) settle the directed coefficient for every fixed diameter, drawing on Davis's work with Codex. Directly adjoining negatives to a directed basis can cost a factor two in degree.
