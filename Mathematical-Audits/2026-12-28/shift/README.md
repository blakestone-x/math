# How much can dependence change conformal risk?

**28 December 2026 · Mathematical audit and proposed sharp extension.** A calibration sample can have exactly the right marginal distribution while its entries repeat the same observation. The risk of a nominal 10% rule then reaches 50% even on a fresh, independent test draw. We derive the exact worst case for general bounded monotone losses when the calibration sample has arbitrary internal dependence, the test draw is independent, and a total variation budget limits marginal shift.

## Which statement needs care?

Angelopoulos, Bates, Fisch, Lei and Schuster, *Conformal Risk Control*, give an upper bound of the form

$$
\mathbb E L_{n+1}(T) \le \alpha+B\sum_{i=1}^n \operatorname{TV}(Z_i,Z_{n+1}).
$$

See [ICLR 2024, §4.1, Proposition 4, p. 8 and (18), p. 20](https://proceedings.iclr.cc/paper_files/paper/2024/file/f3549ef9b5ff520a7e41ff3cc306ab2b-Paper-Conference.pdf) and [arXiv v4, §4.1, Proposition 3, pp. 10–11 and (17), p. 18](https://arxiv.org/pdf/2208.02814v4). The surrounding text mentions independent data. The proposition refers to Theorem 1, whose setup uses exchangeability. The transfer step in the appendix bounds joint total variation by a sum of marginal distances.

**Scope warning.** For independent observations with losses in $[0,B]$, the upper bound follows by coupling each calibration observation to an independent draw from the test law and applying the usual iid guarantee. For jointly exchangeable observations the usual guarantee already applies. The marginal comparison alone fails if one reads the shift statement as allowing arbitrary dependence. We make no claim that the authors intended this unrestricted reading. The lower bound is a separate question.

### Three experiments with identical marginals

Let $n=9$, $B=1$, $\alpha=1/10$ and $L_i(t)=\mathbf 1\{Z_i>t\}$ on $[0,1]$. The rule chooses $T=\max_{i\le9} Z_i$. All ten scores are marginally uniform on $[0,1]$ in every row below. The risk is the probability that the tenth score exceeds $T$.

| Joint law | Exact risk | Reason |
|---|---:|---|
| Exchangeable with no ties, for instance ten iid uniforms | $1/10$ | The last score has uniform rank. |
| Nine copies of $U$ and an independent test score $V$ | $1/2$ | $\Pr(V>U)=1/2$. |
| $Z_i=(U+(i-1)\eta)\bmod 1$ for $0<\eta<1/9$ | $1-9\eta$ | The test score is largest precisely when no wrap occurs, up to null events. |

Here $U,V$ are independent uniforms. The last risk approaches one even with distinct scores. The middle law shows why independence of the test observation alone does not recover the usual upper bound. The next result describes exactly what that weaker independence buys.

## Sharp bound with an independent test observation

Fix $n\ge1$, $B>0$, $0\le\alpha<B$. Let the $n$ calibration curves and one test curve be nonincreasing, right-continuous functions $L_i:[0,1]\to[0,B]$ with $L_i(1)\le\alpha$ almost surely. Use the standard Borel structure on these monotone paths, equivalently their evaluations on the rationals and the endpoint. The calibration vector may have any joint law and the test curve is independent of the entire vector.

Write $P_i$ for the law of calibration curve $i$, $Q$ for the test curve law and $\bar P=n^{-1}\sum_iP_i$. Assume

$$
\operatorname{TV}(\bar P,Q)\le\delta,\qquad
\operatorname{TV}(P,Q)=\sup_A |P(A)-Q(A)|,\qquad 0\le\delta\le1.
$$

This holds also when the corresponding budget is imposed on observations that generate the curves through a common measurable map. The extremizers below can take the observations to be the curves themselves.

Use scaled gains $Y_i=1-L_i/B$, target $a=(n+1)(1-\alpha/B)$ and endpoint floor $q=a/(n+1)$. The usual calibration rule is

$$
T=\inf\left\{t\in[0,1]:\sum_{i=1}^n Y_i(t)\ge a\right\},
$$

with $T=1$ if the set is empty. Right continuity ensures attainment when $T<1$. If $a>n$ the rule always defaults to 1 and the largest risk is $\alpha$, attained by constant losses $\alpha$.

**Theorem.** For $0<a\le n$, put $k=\lceil a\rceil$ and $w_j=\min(1,a-j+1)$ for $1\le j\le k$. Set $d=\min(n\delta,k)$. Choose $\theta\in[0,1]$ so that

$$
x_j=(1-\theta/w_j)_+,\qquad \sum_{j=1}^{k}x_j=d.
$$

Here $z_+=\max(z,0)$. The sum is continuous from $k$ down to zero, and the vector $x$ is unique. The exact maximum is

$$
\boxed{\displaystyle
\max \frac{\mathbb E L_{n+1}(T)}{B}
=1-\frac{1}{2n}\sum_{j=1}^k w_j(1-x_j)^2 .}
$$

The same maximum holds under an average or maximum of the individual marginal TV distances bounded by $\delta$. It also holds if one requires $L_i(1)=0$. With zero shift it reduces to $1-a/(2n)$.

### Proof of the upper bound

First permute the calibration coordinates uniformly and independently. The threshold is unchanged, and each resulting marginal is $\bar P$. Couple each permuted curve to a copy with law $Q$ using a maximal coupling. These couplings can be sampled conditionally on the calibration vector using the separate coordinate kernels. The copies may be dependent on each other. Write $\widetilde Y_i$ for their gains and $J$ for the number of mismatched curves. Then $\mathbb E J\le n\delta$.

Write $H=\{T<1\}$, $p=\Pr(T=1)$ and $J_0=J\mathbf1_H$. On $H$, for $t\ge T$, the original gains sum to at least $a$. Each mismatch costs at most one, so the copied gains sum to at least $(a-J)_+$. On $H^c$ at $t=1$ they sum to at least $nq$. Thus with $v(t)=\mathbb E Y_{n+1}(t)$,

$$
n v(t)\ge \mathbb E\left[(a-J_0)_+\mathbf1\{T\le t\}\right]
-(a-nq)p\,\mathbf1\{t=1\}.
$$

Take an independent replica $(T',J_0')$ of $(T,J_0)$. Integrate at $t=T'$. Independence of the actual test curve gives $\mathbb E v(T')=\mathbb E Y_{n+1}(T)$. Put $A_j=\{J_0<j\}$ and define $A_j'$ analogously. Since $(a-J_0)_+=\sum_j w_j\mathbf1_{A_j}$, it suffices to lower bound each ordering probability. By exchanging replicas,

$$
\Pr(A_j,T\le T')\ge \Pr(A_j,A_j',T\le T')
=\frac{\Pr(A_j)^2+\Pr(A_j,A_j',T=T')}{2}
\ge\frac{\Pr(A_j)^2+p^2}{2}.
$$

The last term retains ties at the endpoint, where $J_0=0$ on both draws. For $z_j=\Pr(J_0\ge j)$ this yields

$$
n\mathbb E Y_{n+1}(T)
\ge \frac12\sum_jw_j(1-z_j)^2+(nq-a/2)p^2.
$$

The endpoint coefficient is $(n-1)q/2\ge0$. Also $0\le z_j\le1$ and $\sum_j z_j=\mathbb E\min(J_0,k)\le d$. The quadratic sum takes its minimum at $x$. Indeed, the derivative of each half-weighted summand there is $-\theta$ when $x_j>0$ and at least $-\theta$ when $x_j=0$. The supporting tangent therefore gives an increase of at least $-\theta\sum_j(z_j-x_j)\ge0$. This proves the bound including possible fallback.

### Attaining the bound

Draw $U$ uniform on $[0,1]$, set $s(u)=1/4+u/2$, and pad the $k$ weights with $n-k$ zeros. Each calibration gain begins at zero, jumps to its assigned weight at $s(U)$, then reaches one at time 1. Assign the weights by uniform random permutation. The threshold equals $s(U)$ because the weights sum to $a$.

Independently draw a uniform $V$ and a uniform index $j$ among the $n$ padded entries. Use that entry with jump time $s(V)$ as the test gain, erasing the early jump if $j\le k$ and $V<x_j$. The final value remains one. Each calibration marginal couples to this test law by using the same index and uniform variable before erasure. The probability of erasure is $d/n\le\delta$, so even the maximum individual marginal budget holds. Conversely, the pooled budget follows from either stronger budget by convexity of TV.

The independent test gain at the selected time has expectation

$$
\frac1n\sum_{j=1}^k w_j\Pr(x_j\le V\le U)
=\frac1{2n}\sum_{j=1}^k w_j(1-x_j)^2.
$$

This gives equality with zero endpoint losses. The argument is distributional and uses no asymptotic approximation.

## Binary corollary and prior results

For losses in $\{0,B\}$, $0<a\le n$, crossing $a$ is equivalent to crossing $k=\lceil a\rceil$. The endpoint losses are necessarily zero. Apply the theorem with the integer threshold $k$. Its attaining construction has only unit and zero weights, so the sharp normalized risk is

$$
1-\frac{(k-n\delta)_+^2}{2nk}.
$$

For $n=k=9$ this is $1/2$ at $\delta=0$ and $7/9$ at $\delta=1/3$. With zero shift and continuous scores, the binary case is a classical extremal order-statistic problem. See [Rychlik (1992)](https://ideas.repec.org/a/eee/stapro/v13y1992i5p337-341.html) and [Caraux and Gascuel (1992)](https://ideas.repec.org/a/eee/stapro/v14y1992i2p103-105.html). We checked bibliographic records and available abstracts for these antecedents. We do not claim priority for the general formula. The bound concerns the specified unweighted rule and an independent test curve. A dependence restriction on calibration, a fixed test law or a specified time-series model may permit a smaller bound.

## Reproduction

Run `python3 check_shift.py` in this directory. The [standard-library checker](check_shift.py) uses exact fractions and independently solves the allocation by reducing it to one quadratic variable. It integrates the attaining law over rank intervals for 7,704 parameter triples. It also enumerates 468,396 finite laws on a three-time grid, including 414 with zero TV and 33,345 with possible fallback. The checks support the calculation. The proof above supplies the universal statement.
