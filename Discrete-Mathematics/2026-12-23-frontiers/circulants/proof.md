# Passing three eighths for undirected circulants of diameter two

**INFORMAL PROOF** · 23 December 2026. [Internal review](audit.md) completed.

Write $CC(d,2)$ for the largest order of a cyclic Cayley graph of exact degree $d$ and diameter two with an inverse-closed, nonzero connection set. Then

$$\liminf_{d\to\infty} \frac{CC(d,2)}{d^2}\ \ge\ \frac{130}{18^2}=\frac{65}{162}>\frac38.$$

This refutes the proposed general asymptotic coefficient in [Lewis, concluding discussion, p. 15](https://arxiv.org/pdf/1506.02844#page=15). His theorems bound particular constructions, and those theorems are unaffected. The finite seed is due to Erskine and Lewis. The construction below uses the digit positions and delayed prime coordinates of [Jia and Shen, §4.2](https://arxiv.org/abs/2612.35261), based on Davis's work. Here we use a single exponential component instead of two. Its self-difference handles the class zero, while every other pair must work with either sign. The last step is a diameter-two specialization of the repair principle in [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892).

## 1. The finite test

Use these representatives of opposite pairs in $\mathbb Z/130$.

$$0,\ 65,\ 1,\ 7,\ 26,\ 37,\ 47,\ 49,\ 52,\ 61.$$

They come from [Lewis, Table 5, degree 17](https://arxiv.org/pdf/1506.02844#page=14), after adjoining zero. Every **nonzero** residue is a signed sum of two representatives with different indices. Giving each of $0,65$ just one sign and every other entry both signs, there are 113 nonzero residues of multiplicity one and 16 of multiplicity two. The obstruction at zero is real. No signs on two distinct indices give zero. Ordinary two-basis constructions can give opposite labels unrelated sets. In the undirected problem the fibers must be exact negatives, so using a single progression and its negative fails to fill the central fiber.

## 2. One self-difference and all the cross-pairs

Fix $s$ ordinary indices. There are arbitrarily large $M$ and sets $B,Y_1,\ldots,Y_s\subseteq \mathbb Z/M$ of size $(1+o(1))\sqrt M$ satisfying the following conditions.

- $|B-B|=(1-o(1))M$.
- $|B\pm Y_i|=(1-o(1))M$ and $|Y_i\pm Y_k|=(1-o(1))M$ for $i\ne k$.
- For any prescribed $\epsilon_i\in\{0,1\}$ we may require $Y_i=-\epsilon_i-Y_i$.

Choose $s$ distinct integer nodes, including zero, such that the difference between any two divides both. Start with zero. To extend the list, translate the old nodes by a positive multiple of all old nonzero differences and adjoin a fresh zero. Old differences still divide both entries and the new differences satisfy this automatically.

Put $D=2s+1$. At position $j$ assign the nodes bijectively to the ordinary indices, writing $b_{ij}$ for the node assigned to $i$. At positions $2i-1,2i$ assign zero to index $i$. Use any bijection at position $D$. For distinct $i,k$, $b_{ij}-b_{kj}$ is nonzero and divides $b_{kj}$. Let $j^+$ be the cyclic successor among these positions. Take $D$ distinct odd primes $p_j$ in an interval of length $\sqrt X$ in $[X,2X]$ for arbitrarily large $X$. The prime number theorem and subdivision into intervals suffice. Put

$$r_j=p_j-1,\qquad R=\prod_j r_j,\qquad M=R\prod_j p_j.$$

All the displayed prime factors are coprime to $R$, since a positive even multiple of $p_j$ is too large to equal any $r_k$. Thus our group is cyclic, with coordinates modulo $R,p_1,\ldots,p_D$. Write $H(x)=\sum_{j=1}^D x_j\prod_{\ell<j}r_\ell\bmod R$. The carry order here is linear, even though the assignments to the prime coordinates use cyclic successors.

For $0\le x_j<r_j$, an element of $B$ has horizontal coordinate $H(x)$ and coordinate $\omega_j^{x_j}$ modulo $p_j$, with $\omega_j$ a primitive root. If $x_j\ne x'_j$ for every $j$, the difference of two elements recovers both inputs. Indeed, knowing earlier digits permits us to read $x_j-x'_j\bmod r_j$ from the horizontal coordinate. Then $\omega_j^{x'_j}(\omega_j^{x_j-x'_j}-1)$ determines $x'_j$ and hence $x_j$. This covers at least $\prod_j r_j(r_j-1)=(1-o(1))M$ residues.

For an ordinary index $i$, put $m=\lceil X^{3/4}\rceil$. Take each $y_j$ from the closed integer interval $[-r_j/2+m,\ r_j/2-m-e_{ij}]$, where $e_{i1}=\epsilon_i$ and $e_{ij}=0$ for $j>1$. This interval is invariant under $y_j\mapsto -e_{ij}-y_j$. The point of $Y_i$ has horizontal coordinate $H(y)$ and coordinate

$$b_{ij}y_j + \big(b_{ij}e_{ij}-\epsilon_i\big)/2 \pmod {p_{j^+}}$$

at the successor of $j$. Division by two is in the odd prime field. The digit involution sends every coordinate to $-\epsilon_i$ minus itself. Thus $Y_i=-\epsilon_i-Y_i$. The horizontal coordinate is injective on each such box, so the size is as required. We only have to check sums with plus signs because $-Y_i$ is a translate of $Y_i$.

For $Y_i+Y_k$, suppose two input pairs give the same output. Induct on $j$, assuming equality of all earlier input digits. The differences $u,v$ of their two current digits satisfy

$$u+v=b r_j,\qquad b_{ij}u+b_{kj}v=\ell p_{j^+}.$$

Here $|u|,|v|\le r_j-2m$, $|b|\le1$, and $\ell$ is bounded independently of $X$. Put $\delta=b_{ij}-b_{kj}$ and $\theta=b_{kj}/\delta\in\mathbb Z$. Subtract $b_{kj}$ times the first equation from the second. Because $p_{j^+}$ is coprime to $\delta$, the result implies $\delta\mid\ell$. Thus

$$u=(\ell/\delta-\theta b)r_j+(\ell/\delta)(p_{j^+}-r_j).$$

The final term is $O(\sqrt X)$, so the integer coefficient of $r_j$ must vanish. Now $u=O(\sqrt X)$ and the bound on $v$ forces $b=0$. Consequently $\ell=u=v=0$. This establishes the induction.

For $B+Y_i$, write $u_j$ for the differences of the special digits and $v_j$ for the differences of the ordinary digits of two coincident input pairs. Equality of horizontal coordinates supplies integers $h_1=0,h_2,\ldots,h_{D+1}$ with

$$u_j+v_j+h_j=r_jh_{j+1}.$$

These follow by successive division, with no requirement that $h_{D+1}=0$. Each $|h_j|\le2$ by induction. At positions $j=2i-1,2i$ we have $b_{ij}=0$, so the prime coordinates at $2i,2i+1$ give $u_{2i}=u_{2i+1}=0$. At $2i$ the bound $|v_{2i}|\le r_{2i}-2m$ forces $h_{2i+1}=0$. Now $u_j=h_j=0$ at $j=2i+1$. Whenever these hold, $v_j=h_{j+1}=0$, and the prime coordinate at $j^+$ forces $u_{j^+}=0$. At $j=D$ we use $h_1=0$ to resume the induction. All inputs therefore coincide.

Every indicated cross-sum is thus injective on a product of size $(1-o(1))M$. This proves the asserted properties.

## 3. Assembly

Work in $\mathbb Z/(130M)$. Put $1+130B$ above label $1$ and use its exact negative above $-1$. For the other nine representatives $a$ take $a+130Y_i$, one ordinary index per representative, adjoining negatives above the opposite labels. Take $\epsilon_i=1$ for $65$ and zero elsewhere. Above $65$ negation is exactly $y\mapsto-1-y$, and above $0$ it is $y\mapsto-y$, so these two sets cost one ordinary fiber each. Altogether the symmetric set has size $(18+o(1))\sqrt M$. Its two-fold sum misses $o(M)$ targets. Indeed a chosen signed cross-pair for each nonzero residue gives a translate of a nearly complete set in that fiber, and the fiber at zero uses $B-B$.

For comparison, the simpler choice $1,7,22,33,37,38,40,47$ modulo 97 also covers all nonzero residues on distinct indices. It needs no exceptional fibers and already gives $97/256>3/8$ by this argument.

## 4. From approximate covers to every large degree

Here is an elementary two-step version of the dilation and repair argument. Suppose $S=-S\subseteq\mathbb Z/n$ has size $d$ with $n\asymp d^2$, missing $o(d^2)$ targets from $S+S$ along a sequence with $d\to\infty$. Delete zero and the possible involution, and ignore sums using the same opposite pair twice. This loses $O(d)$ more targets. Write $K=o(d^2)$ for the remaining number of holes. Retain one label $a_i$ per opposite pair. Fix this finite example while the dilation parameter tends to infinity.

Choose a positive even common multiple $L$ of the nonzero differences of indices. Let $q=Lt+1$ and $g_i=L+iq$. For any distinct $i,j$ and any signs, a pair of intervals of $q+O(1)$ consecutive integers, starting at arbitrary locations, suffices to make $xg_i+yg_j$ cover $\mathbb Z/q^2$. To see this, represent a target modulo $q^2$ as $L^2(A+qB)$, with digits $0\le A,B<q$. Taking

$$u=L(jA-LB)/(j-i),\qquad v=L(LB-iA)/(j-i)$$

gives $ug_i+vg_j=L^2(A+qB)$. Both coefficients are integral and $O(q)$. Replace them by their remainders modulo $q$, adding $C=L(\lfloor u/q\rfloor+\lfloor v/q\rfloor)/(i-j)$ to the first and subtracting $C$ from the second. This compensates the removed term modulo $q^2$ because $g_i-g_j=(i-j)q$. Since $C=O(1)$, intervals of a common length $q+O(1)$ work. Translating the intervals only translates the image, and negating an interval produces another interval of the same length.

Above $a_i$ in $\mathbb Z/(nq^2)$ take the steps $a_i+nxg_i$ from such an interval, and include their negatives. None is zero or an involution since reduction modulo $n$ would have this property as well. These steps fill the entire preimage of every non-hole by two sums.

If $K>0$, put $r=\lceil\sqrt K\rceil$. For each hole $a$, include all $a+nqrj$ for $0\le j<\lceil q/r\rceil$, together with the shared list $n\ell$ for $0\le\ell<qr$. Their sums fill the missing fibers by division with remainder. Translate the first lists by one common group element and the shared list by its negative to avoid zero and the possible involution. Such a translate exists since only $O(q)$ choices are forbidden out of $nq^2$, with the original example fixed. Adjoin negatives.

The resulting set has even size at most $(d+4\lceil\sqrt K\rceil)q+O(1)$, including when $K=0$. For the conclusion through **all** degrees, use even $n$ as in the order-130 example. For a requested degree $D'$ choose the largest $q\equiv1\bmod L$ for which this upper estimate leaves one spare step. Thus $q=D'/(d+4\lceil\sqrt K\rceil)+O(1)$. Add the involution when $D'$ is odd and use unused opposite pairs to reach exactly $D'$. The order grows quadratically, so eventually there is room and diameter one is impossible. This gives

$$\liminf_{D'\to\infty} CC(D',2)/(D')^2\ \ge\ n/(d+4\lceil\sqrt K\rceil)^2.$$

Letting the initial examples grow gives $130/324$. The 97 example also has even $n$ because its dilation factor $M$ is even.

## Scope

The optimum remains open. The coefficient $65/162$ already occurs for ordinary two-bases over the same seed, including [the sharp cost result](https://github.com/vincentkoc/solved-conjectures/pull/797) for that support. The issue here is simultaneous inverse symmetry and cyclicity.
