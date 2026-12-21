# Collective subdivision removes the factor of two in an isolated stage

**Proposed sharp result.** In the [previous subdivision argument](../v8/noise.md), adjacent simultaneous cuts can cost twice the nominal dilation when each original wire is replaced independently. We prove that the optimal leading factor for an *isolated group* of simultaneous cuts is exactly one if the replacement can act jointly on the group. The construction works by moving almost all the random cuts into narrow windows. A common channel can do this and still take the ideal independent input law to the ideal independent output law.

This is a theorem about the binary game of [the earlier reduction](../v6/game.md). It does not yet prove [Stone VI](../v5/CONJECTURES.md). The remaining distinction concerns adaptive use of a block whose inputs can arrive at different times.

## 1. The two input experiments

Let $a=d^{-2}$, $b=1-a$, with $d\ge2$. Write $P_t^m$ for $m$ independent binary faults, each of probability $t$. An original path has $m$ wires. Fix $0<q<b$ and integer $k\ge2$. Let $R(m,k,q)$ be the smallest number of batches for which there is a stochastic channel $K$ from $m$ bits to $mk$ bits satisfying both requirements

- $P_q^m K=P_{q/k}^{mk}$ exactly.
- $P_b^m K$ is the law of the $mk$ wires of a path played in that many batches.

In the second experiment we require only the output law. It may be generated first and the original random input then drawn by its conditional law under $P_b^m K$. The entire input vector is available to a subsequent policy at the end of this stage. In contrast, if all $m$ input bits are freely chosen and known, the conditional output law can be sampled directly, though its execution can require a long forward schedule.

For **every joint sequence** $m,k\to\infty$, $q\to0$,
$$
                       R(m,k,q)/k\longrightarrow1 .                \tag{1}
$$
In fact $R>k$ at every finite size, and the upper bound in (1) uses a nonadaptive schedule with all free labels chosen before any random outcomes.

**Lower bound.** On the input, every atom of $P_b^m$ has likelihood relative to $P_q^m$ at least $(a/(1-q))^m$. Thus in the second experiment
$$
 \Pr(\text{all zero})\ge a^m\left(\frac{(1-q/k)^k}{1-q}\right)^m>a^m .
$$
In $R$ batches each stretch of $R$ consecutive wires contains at least one cut. Every cut emits a fresh independent fault with probability $b$, with the choice made before seeing it. Hence all-zero probability is at most $a^{\lfloor mk/R\rfloor}$ by testing successive cut draws, even for adaptive schedules. This proves the strict inequality.

## 2. Concentrating the two experiments

Take $s$ input bits and $B<s$ output bits. Put $D=s-B$. Suppose
$$
                  a^D B b/a\le 1-a^D-Db a^{D-1}.                 \tag{2}
$$
For every fixed $0<\rho<1$ and sufficiently small $q>0$ there is a single channel $C$ such that
$$
                   P_q^s C=P_{\rho q}^{B},\qquad P_b^s C=P_b^B.    \tag{3}
$$
It suffices that $q\le \rho^B 2^{-s-B}$ and $q\le1/2$.

To prove it first compare fault counts. Let $X\sim\mathrm{Bin}(B,b)$ and $Y\sim\mathrm{Bin}(D,b)$ independently. For $1\le j\le B$,
$$
 \Pr(X+Y\le j)-\Pr(X\le j-1)
 \le a^D\Pr(X=j)-\Pr(Y\ge2)\Pr(X=j-1)\le0,
$$
by the adjacent mass ratio and (2). Thus at parameter $b$ the source test of at least $j+1$ faults is at least as likely as the destination test of at least $j$. For the other input law,
$$
 \Pr(\mathrm{Bin}(s,q)\ge j+1)
 \le 2^s q^{j+1}
 \le (\rho q)^j 2^{-B}
 \le \Pr(\mathrm{Bin}(B,\rho q)\ge j).
$$
The source test therefore attains at least the power of the destination test at no greater false positive probability.

For completeness we justify the channel conclusion. Use the small-parameter law as null, the $b$ law as alternative, and let $U,V$ be the corresponding likelihood ratios of source and destination evaluated under their respective null laws. For any $t\ge0$, the maximum of power minus $t$ times false positive probability is the expectation of $(U-t)_+$ or $(V-t)_+$ respectively. Destination likelihood increases with the count, so an optimal test is a threshold, including the empty or full event. The comparisons just proved give
$\mathbb E (U-t)_+\ge\mathbb E(V-t)_+$. Since both means are one this gives $\mathbb E g(U)\ge\mathbb E g(V)$ for every convex piecewise linear $g$ by decomposition into affine and positive-part terms.

The pairs of output probability vectors attainable by a channel form a compact convex set. If the desired pair were outside, a separating linear functional with coefficients $c_i,d_i$ for each destination atom $i$ would have strictly larger value there than anywhere attainable. Its attainable maximum is $\mathbb E \max_i(c_i+d_i U)$ by choosing the best output per source atom. Its value at the desired pair is at most $\mathbb E\max_i(c_i+d_i V)$, a contradiction. This proves (3) using only finite-dimensional separation.

## 3. Windows and the fine path

Fix $0<\delta<1/4$ and take $B=\lceil s/(1+\delta)\rceil$. Condition (2) holds for all $s$ large enough since $D$ grows linearly. Choose a fixed integer $M$ such that it holds with $B<s$ whenever $s\ge M$. Divide the $m\ge M$ input bits into consecutive groups of sizes $M\le s<2M$, attaching any remainder to one group. Take $\rho=\delta/8$ and choose $q$ sufficiently small for (3) simultaneously on this finite set of sizes, also $q\le1/4$.

Within a group let $w=sk/B$, $\ell=\lfloor\delta k\rfloor$ and $h=q/k$. Take $k\ge2/\delta$. Reserve $B$ windows of $\ell$ wires each, starting at
$$
                 1+\lfloor(i-1/2)w\rfloor,\quad i=1,\ldots,B.
$$
They lie inside the group and are disjoint. Apply (3), then turn each resulting bit into a whole window using the single-wire criterion of [release 8, equations (1)–(2)](../v8/noise.md) with input fault probability $q'=\rho q$, output fault probability $h$, and length $\ell$. In detail, for $T_j=\Pr(\mathrm{Bin}(\ell,h)=j)$ we have
$$
 T_1\ge \ell h(1-\ell h)\ge\delta q/4\ge q',\qquad \ell h\le1/4 .
$$
Use $u_0=T_0+T_1$, $u_j=T_{j+1}$ for $1\le j<\ell$, with $u_{-1}=u_{\ell}=0$. Then $Q_j=a u_j+b u_{j-1}$ lies between $aT_j/(1-q')$ and $bT_j/q'$. At zero use $T_1\ge q'$ and $T_0\ge3/4$, at one use $b T_1\le Q_1\le b$, and at $j\ge2$ use $bT_j\le Q_j\le T_j$ by decreasing binomial masses. Solving the two linear mixture equations gives a stochastic channel on counts, followed by uniform placement. Its $q'$ input produces the independent target. Its $b$ input produces one uniformly marked cut with the other fault count distributed as $u$, placed uniformly among the other wires in advance. Fill all wires outside windows independently with probability $h$, regardless of the input.

The product of the group channels is the required joint channel. At the ideal input all fine wires are independent with probability $h$. At the random input forced cuts occur exactly once per window. Between successive marks the distance is at most $(1+\delta)k+\ell+1$, including across group boundaries since the adjoining half spacings sum to at most $(1+\delta)k$. The initial and terminal runs of vertices satisfy the same bound. Call the vertices of each run in increasing order starting at batch one, in parallel across runs. All marked edges have their receivers in batch one and their senders in that or a later batch. All other edges are free. Thus $R\le(1+2\delta)k+1$. Letting $\delta$ decrease proves (1).

## 4. Scope of the gain

For qubits one explicit finite choice is $s=40$, $B=36$, $\delta=1/8$. The [rational diagnostic](quantum_check.py) checks the threshold tests, mixture inequalities and spacing for a range of parameters. The elementary small-$q$ condition is very conservative.

This result removes the leading factor two for long simultaneous groups **without** requiring one independent substitution per input. It leaves a timing problem for Stone VI. In a general original policy, some labels within the group are chosen adaptively and others are fresh cuts. The channel above need not respect the order in which an arbitrary subset becomes available. Choosing a channel after seeing which positions are cuts can also bias the ideal terminal product. Thus the theorem establishes the isolated experiment only, and makes no improvement claim for the unrestricted weak-noise upper constant.
