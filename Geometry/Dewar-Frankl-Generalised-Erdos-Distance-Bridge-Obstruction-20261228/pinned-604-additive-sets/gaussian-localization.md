# Gaussian localization for comparisons with separate pin columns

**28 December 2026 · Proposed lemma for independent review**

[Plane guide](README.md) · [Recursive rank](recursive-rank.md) · [Finite checks](check_gaussian_localization.py) · [Saved output](gaussian-localization-results.txt)

## 1. A small set carrying many comparisons

Here is the matrix step for [Recursive rank §3](recursive-rank.md). It uses the normalization there and needs no geometry. In particular there is no upper bound on how often two targets are compared.

Let $n,N$ be positive integers, $0<\delta\le1$, and $K\ge1$ fixed. A real matrix $M=[D\ E]$ has $N$ **target** blocks of two columns in $D$ and at most $2n$ **pin** columns, grouped into blocks, in $E$. The column sets are separate even when labels coincide. Each row $i$ compares two distinct targets $y_i,z_i$, with coefficients $b_{iy_i},b_{iz_i}$, and uses at most one pin block $x_i$ with coefficient $e_i$ (set $e_i=0$ for an absent pin). Assume the following.

* Every diagonal block of $D^{\mathsf T}D$ is $I_2$, and $E^{\mathsf T}E=I$. In the latter condition it suffices to normalize within each pin block, since distinct pins have disjoint row supports.
* $\|b_{iy}\|^2\le K/(\delta n)$ at each endpoint. Each pin and target occur together in at most $K$ rows, counting either endpoint position.

For a set $S$ of targets let $m(S)$ count rows with both targets in $S$, with no restriction on the pin. Ordered triples count separately, even for proportional rows. Let $r=\dim\ker M$.

**Lemma.** For constants $C,c>0$ depending only on $K$, if $r\ge C\delta^{-10}$ there is a nonempty target set $S$ with
$$
       |S|\le 2048 N/r\le N/\sqrt r,
       \qquad m(S)\ge c\,\frac{\delta n}{\sqrt{\log r}}|S| .             \tag{1}
$$
In fact it suffices that $r$ is large and $\delta r\ge C\log r$. All logarithms are natural.

We select a set by testing a common Gaussian vector against subspaces of dimension at most two. Conditioning on a large projection in a single row direction selects both endpoints with probability at least one half. The number of other targets likely to be selected under this conditioning is controlled **on average over rows**. This gives the size bound even when some target subspaces occur very often.

## 2. The kernel and its row directions

The mixed Gram block $F=D^{\mathsf T}E$ satisfies
$$
  \|F\|_F^2
   \le K\sum_i \sum_{y\in\{y_i,z_i\}}\|b_{iy}\|^2\|e_i\|^2
   \le \frac{2K^2}{\delta n}\operatorname{tr}(E^{\mathsf T}E)
   \le \frac{4K^2}{\delta} .                                             \tag{2}
$$
The first inequality is Cauchy–Schwarz in each target–pin block. Use the Frobenius norm throughout except for vectors and the indicated operator norm. Write an orthonormal basis of the kernel as the columns of $\binom{A}{B}$ with target blocks $A_y$ and pin blocks in $B$. The pin part of the Gram equations gives $B=-F^{\mathsf T}A$, so
$$
   \|B\|_F^2\le\|F\|_F^2\|A\|_{\rm op}^2\le 4K^2/\delta ,
   \qquad \sum_y\lambda_y=r-\|B\|_F^2,\qquad
   \lambda_y=\|A_y\|_F^2 .
$$
For each row put $v_i=(b_{iy_i}A_{y_i})^{\mathsf T}$ and $w_i=-(b_{iz_i}A_{z_i})^{\mathsf T}$ in $\mathbb R^r$. The diagonal target normalization and $DA=-EB$ give
$$
 \begin{aligned}
     \sum_i(v_iv_i^{\mathsf T}+w_iw_i^{\mathsf T})&=A^{\mathsf T}A\preceq I_r,\\
     \sum_i(\|v_i\|^2+\|w_i\|^2)&=r-\|B\|_F^2,\\
     \sum_i\|v_i-w_i\|^2&=\|EB\|_F^2=\|B\|_F^2 .                         \tag{3}
 \end{aligned}
$$

Set $T=\sqrt{8\log r}\ge2$. Keep rows with both vectors nonzero, their lengths within a factor two and
$$
               \|u_i-h_i\|\le 1/T,\qquad
          u_i=v_i/\|v_i\|,\qquad h_i=w_i/\|w_i\| .
$$
Discarded rows contribute $O(T^2 K^2/\delta)$ to the middle sum in (3). Indeed for lengths $a,b>0$ the squared defect is $(a-b)^2+ab\|u_i-h_i\|^2$, and a zero length is immediate. Choose $C$ large enough that the retained sum is at least $r/2$. This uses just $\delta r\gg_K\log r$, which follows from $r\ge C\delta^{-10}$ since $\delta r\ge C^{1/10}r^{9/10}$.

On retained rows put $a_i=\min(\|v_i\|^2,\|w_i\|^2)$. From now on sums over $i$ use only these rows unless specified. We have
$$
    r/10\le W:=\sum_i a_i\le r,\qquad
    \sum_i a_i u_i u_i^{\mathsf T}\preceq I_r,\qquad
    a_i\le\frac{K}{\delta n}\min(\lambda_{y_i},\lambda_{z_i}).            \tag{4}
$$
The matrix bound uses just the $v_i$ terms of (3). For the last inequality apply the endpoint coefficient bound to each of $v_i,w_i$ separately.

## 3. A Gaussian selection and the conditional size estimate

Let $P_y$ be the orthogonal projection onto the row space of $A_y$. For $g$ standard Gaussian in $\mathbb R^r$ put
$$
           U=\{y:\|P_y g\|\ge T\},\qquad p=\exp(-T^2/2).
$$
A standard Gaussian in two dimensions has radial tail $\exp(-t^2/2)$ by polar integration. Projections of rank at most two have no larger tail, so
$$
                  \mathbb E\sum_{y\in U}\lambda_y\le rp .                \tag{5}
$$

For each retained row take the event
$$
       L_i=\{T+2/T\le u_i\cdot g\le T+3/T\}.
$$
Its probability $q$ is the same for every row and $q\gg p/T$ by the one-dimensional Gaussian density at the upper endpoint. Given $u_i\cdot g=s$ in this interval, $y_i$ belongs to $U$. Also $h_i\cdot g$ has conditional mean
$$
       s\,h_i\cdot u_i\ge (T+2/T)(1-1/(2T^2))\ge T .
$$
By symmetry about the mean, $z_i$ belongs to $U$ with probability at least $1/2$, including the deterministic case.

For **any** target $z$, under the same conditioning, $P_zg$ has mean $sP_z u_i$ and covariance $P_z(I-u_i u_i^{\mathsf T})P_z\preceq P_z$. If $\|P_z u_i\|\le1/4$, the mean has length at most $T/2$. The centered part has norm stochastically bounded by the two-dimensional Gaussian norm, by diagonalizing its covariance. Consequently the conditional probability of selecting $z$ is at most $\exp(-T^2/8)=1/r$. Bounding all other probabilities by one gives
$$
         \mathbb E(|U|\mid L_i)\le N/r+16\sum_z\|P_z u_i\|^2 .
$$
For the exceptional term, (4) gives
$$
     \sum_i a_i\sum_z\|P_z u_i\|^2
       =\sum_z\operatorname{tr}\left(P_z\sum_i a_i u_i u_i^{\mathsf T}\right)
       \le\sum_z\operatorname{tr}P_z\le 2N .                              \tag{6}
$$
No independence between different target projections is required.

Let $G=\{|U|\le 2048 N/r\}$. Markov's inequality and (6) imply
$$
     \sum_i a_i\Pr(G^c\mid L_i)
       \le\frac{r}{2048N}\left(\frac{NW}{r}+32N\right)
       \le \frac{321}{2048}W\le W/4 .
$$
Applying the joint endpoint bound row by row and subtracting this loss yields
$$
      \mathbb E\left[\mathbf1_G
           \sum_{i:\,y_i,z_i\in U} a_i\right]
        \ge q(W/2-W/4)\gg rp/T .                                         \tag{7}
$$

## 4. Removing the weights

Compare (7) with (5). There is a realization in $G$ with positive internal weight and
$$
    \sum_{i:\,y_i,z_i\in U}\min(\lambda_{y_i},\lambda_{z_i})
       \gg_K \frac{\delta n}{T}\sum_{y\in U}\lambda_y ,
$$
by (4). For $t>0$ take $S_t=\{y\in U:\lambda_y\ge t\}$. The left side is the integral over $t$ of the number of retained internal rows of $S_t$, while the sum on the right is $\int_0^\infty |S_t|\,dt$. Thus some nonempty $S_t$ satisfies the required lower bound even before the discarded rows are counted in $m(S_t)$. The size follows from $G$ and $r$ sufficiently large. This proves the lemma.

The loss $\sqrt{\log r}$ comes from using a one-dimensional interval in (7) against a two-dimensional radial tail in (5). For example, if the targets with rank-two $A_y$ have total $\lambda_y$ at most $r/T$, the bound in (5) improves to $O(rp/T)$ and the conclusion improves to $m(S)\gg_K\delta n|S|$. Indeed the other projections have tail at most $2p/(T\sqrt{2\pi})$ by integrating the one-dimensional Gaussian density with the extra factor $t/T\ge1$ on $t\ge T$. A natural question is whether the loss can be removed under the geometric hypotheses of [Recursive rank](recursive-rank.md). The lemma alone gives no lower bound for planar pinned distances.

[The diagnostic](check_gaussian_localization.py) uses rational matrices with pin contributions, endpoint vectors of unequal length, target projections of ranks one and two, and nonconstant $\lambda_y$. It checks the matrix identities, the weighted overlap calculation, the conditional mean comparisons and the final level-set integrals. [The output](gaussian-localization-results.txt) records finite tests only. Neither the Gaussian probability estimates nor the asymptotic assertion follow from those tests.
