# The exact crossover scale for weak depolarization on a path

**Supplement to Three regimes for the depth of a noisy quantum process.** We close the logarithmic gap in the small-noise dependence of the exact simulation. The useful modification is to reserve a short **sequence** of final outputs in each selected run. A correction need only vanish when this entire sequence is discarded. It can then be supplied sequentially. This avoids concentrating a rare noise event at one predetermined wire.

## 1. Bounds uniform in path length and noise

Use the open-laboratory model of quantum.md with $n\ge1$ laboratories in a directed path. Each link is an independent use of the $d$-dimensional depolarizing channel
$$
   \mathcal N_p=(1-p)\operatorname{id}+p\mathcal D,\qquad
   \mathcal D(X)=(\operatorname{Tr}X)I_d/d,\qquad d\ge2 .
$$
Let $R_n(p,\epsilon)$ be the fewest sequential batches at worst-case trace distance at most $\epsilon$. This measures the sequential cost of invoking each unknown lab once. All other simulation resources are unrestricted. The bounds hold for classical adaptive schedules and the specified coherent schedules of quantum.md.

**Theorem.** For any fixed $d$ and $0\le\epsilon<1$, uniformly over $n$ and $0<p\le1$,
$$
           R_n(p,\epsilon)=\Theta_{d,\epsilon}\!\left(\min\{n,1/p\}\right).   \tag{1}
$$
The upper bound is exact, with no simulation error. The convention $1/0=\infty$ extends the estimate to $p=0$. For $0<p<1$ write
$$
 a=d^{-2},\quad H=1-(1-a)p,\quad
 \rho=\frac{1-p}{H},\qquad \theta=3-2\sqrt2,
$$
$$
 s=\left\lceil\frac{\log(1+1/\theta)}{-\log\rho}\right\rceil,\qquad
 u=\left\lceil\frac{\log 2}{-\log(1-p)}\right\rceil.
$$
In particular
$$
 \min\left\{n,\left\lceil\frac{2\log d}{-\log H}\right\rceil\right\}
 \ \le\ R_n(p,0)\ \le\ \min\{n,5(s+u)\}.                       \tag{2}
$$
The constants in (2) do not match. In the weak-noise limit the lower and upper expressions proportional to $1/p$ have leading coefficients $2\log d/(1-a)$ and $5[d^2\log(1+1/\theta)+\log 2]$ respectively. The conclusion is sharp in scaling at fixed dimension.

**Lower bound.** Use the fresh maximally entangled pair test of Section 4 of quantum.md. Test each of $m$ successive links by projection onto its ideal *identity-channel* Bell vector. The ideal probability of all successes is $H^m$. Each cut of a measured link suppresses simulated success by a factor $a$, by the same set-dependent projection argument, using identity projections on all unmeasured links. In particular any schedule in $r$ batches has at least $\lfloor m/r\rfloor$ cuts among those links. Thus
$$
           \epsilon\ge H^m-a^{\lfloor m/r\rfloor}
                    \qquad (1\le m\le n-1).                        \tag{3}
$$
For zero error take $m=r$ whenever $r<n$. For general fixed $\epsilon<1$ choose an integer $j\ge1$ with $\epsilon+a^j<1$. If $jr\ge n$ then $r\ge n/j$. Otherwise (3) with $m=jr$ gives
$$
          r\ge \frac{-\log(\epsilon+a^j)}{j(-\log H)}.
$$
Since $-\log H\le p(-\log a)$ by convexity, these bounds prove the lower half of (1). At $p=0$ the possibility $jr<n$ is excluded. At $p=1$ the single-batch implementation is immediate.

## 2. Baseline with a guaranteed break

Use unnormalized Choi matrices, writing $J$ for $\mathcal N_p$ and $D$ for $\mathcal D$. The proof works more generally whenever $D$ is completely depolarizing on the output space, $F=J-pD\ge0$, and $F\le\rho J$ for $0<p,\rho<1$. For the stated channel, $D$ is the scalar matrix $I/d$, $F$ is $(1-p)$ times the Choi matrix of the identity, and the displayed $\rho$ is its largest eigenvalue relative to $J$. The matrices commute. The zero eigenvalues of $F$ cause no problem.

Use $s$ head wires and $u$ tail wires per block, and put
$$
 T=F^{\otimes s},\quad C=J^{\otimes s}-T,\quad
 A=J^{\otimes u},\qquad
 B_{\rm tail}=\frac{J^{\otimes u}-F^{\otimes u}}{1-(1-p)^u}.
$$
The tail matrix $B_{\rm tail}$ is a normalized mixture of product channels. Expand $J=F+pD$ and condition on at least one depolarizing factor. Since $1-(1-p)^u\ge1/2$, one has $0\le B_{\rm tail}\le2A$, so
$$
                  -A\le A-B_{\rm tail}\le A.                          \tag{4}
$$
This uniform relative bound is the improvement over a single terminal wire. Define
$$
 B=C\otimes A+T\otimes B_{\rm tail},\qquad
 L=T\otimes(A-B_{\rm tail}).
$$
Then $B+L=J^{\otimes(s+u)}$. Every product pattern of $B$ contains at least one depolarizing factor. In its first term a head wire has that property, and in its second term a tail wire does.

Write $C=\sum_z C_z$ over all nonempty head replacement patterns in the expansion of $J^{\otimes s}$. For these indices take
$$
 B_z=C_z\otimes A,\qquad
 L_z=C_z C^{-1}T\otimes(A-B_{\rm tail}).
$$
The other indices enumerate the product patterns of $T\otimes B_{\rm tail}$ with their mixture weights, and have $L_z=0$. Each $B_z$ is a product channel times a probability $w_z>0$. These probabilities sum to one, $\sum B_z=B$ and $\sum L_z=L$. Since $T\le\rho^s J^{\otimes s}$ and the matrices commute, $C$ is positive definite and
$$
 0\le C^{-1}T\le\frac{\rho^s}{1-\rho^s} I\le\theta I,
 \qquad -\theta B_z\le L_z\le\theta B_z .                           \tag{5}
$$
The last inequalities follow from (4), including on singular pattern supports.

## 3. Random runs and delayed sequential correction

Use complete blocks of $s+u$ wires. Draw the random separated runs of Section 5 of quantum.md with parameter $\theta$. For clarity, any specified pairwise separated intervals of blocks are all maximal selected runs with probability $\theta$ to the power of their total length. Independent of this draw, choose each block's index with probabilities $w_z$. Unselected blocks implement $B_z/w_z$. On a selected run of $l$ blocks use
$$
 W=\frac{\bigotimes_{i=1}^l B_{z_i}+
                   \theta^{-l}\bigotimes_{i=1}^l L_{z_i}}
                {\prod_{i=1}^l w_{z_i}}.                             \tag{6}
$$
This matrix is positive by (5), restricting to the supports of the baseline factors. Averaging the patterns then the runs gives exactly the desired product $J$ on every wire by the run expansion of quantum.md.

**Why the tail can be supplied.** Write the outputs of the final $u$ wires of the run in path order as $Y_1,\ldots,Y_u$, and the corresponding inputs as $X_1,\ldots,X_u$. Here inputs are sender returns and outputs are delivered to receivers. In the last block the tail factors of (6) are linear combinations of products of channels in this path order. In particular both $A$ and $B_{\rm tail}$ obey successive output trace identities, each trace removing one channel and leaving identity on its input times the preceding marginal. Consequently there are positive matrices $W_j$, $0\le j\le u$, with
$$
 W_u=W,\qquad \operatorname{Tr}_{Y_j}W_j=I_{X_j}\otimes W_{j-1}
               \qquad (1\le j\le u),
$$
up to ordering of factors. Positivity descends by partial traces. Removing the entire tail kills the correction because $A-B_{\rm tail}$ traces to zero over its outputs. Thus $W_0$ is the normalized product baseline on all preceding wires in the run. This also proves trace preservation of (6).

Implement $W_0$ by its ordinary product-channel circuit keeping all environments, including the purifications of any depolarizing replacements. Once all those sender systems have been collected, accept $X_1$ and produce $Y_1$ by extending the dilation of $W_0$ to one of $W_1$. This is possible by the Gram-matrix argument in Section 6 of quantum.md applied to the first trace identity. Retain the new environment. The lab receiving $Y_1$ may now produce $X_2$. Continue one wire at a time, using the trace identities and retaining memory. The trace identities are essential here, since an arbitrary positive aggregate correction with vanishing full output trace would not guarantee a sequential extension. The construction is an identity of open circuit tensors and therefore works also for entangled laboratory strategies.

**Schedule.** For each selected run add an edge from every sender in its pre-tail portion to the first tail sender. An edge already present among the unbroken ordinary edges can simply be retained. If an added edge restores an adjacency at a baseline break, it is counted as added, never ordinary. Keep all ordinary edges inside this final tail. On other portions keep ordinary edges except for depolarizing breaks in the baseline. We may reserve the tail even when the correction in (6) is zero. Each complete block still has at least one break in the ordinary edges, except possibly the final block of each selected run if its only baseline break was in the reserved tail. In that exceptional case the last pattern has $L_z=0$, hence the *entire* correction is zero. Use the ordinary product baseline on that entire run, keeping its depolarizing breaks and adding no new edges. In every nonzero correction the final block has a head break.

Put $b_0=s+u$. Every segment using only ordinary edges in the complete blocks has length at most $2b_0-2$ edges. A path cannot use two added edges because consecutive selected runs are separated by an unselected block containing an ordinary break. Thus $4b_0$ batches suffice for the complete blocks, and a shortened final block can be appended with fewer than $b_0$ more. The direct sequential implementation gives the other term of the upper bound (2). Finally $-\log\rho\ge1-\rho=p/(d^2H)\ge p/d^2$ and $-\log(1-p)\ge p$, proving (1).

## 4. Consequence and limitations

For any sequence of link noises $p_n>0$ the result identifies $n p_n$ as the crossover variable for the scaling of the open-call depth at fixed dimension. If $n p_n$ diverges, $R_n/n$ tends to zero. If $n p_n$ stays bounded, $R_n$ stays of order $n$. For sufficiently small $n p_n$ the exact inequality (2) already forces all $n$ calls in sequence. This does not identify an exact limiting crossover function at finite $n p_n$.

The construction also bounds exact depth by $5(s+u)$ for every positive definite $J$ on its effective output, choosing any $p$ with $0<p<1$ and $J\ge pD$, and $\rho=\|J^{-1/2}(J-pD)J^{-1/2}\|_\infty<1$. It assumes independent links, arbitrary classical randomization, arbitrary joint operations on retained environments and no cost between batches. Its depth bound applies to paths. It does not establish the same crossover on branching orders, or physical time savings. The mathematical ingredients and references on network realization and coherent control are given in quantum.md. This is a candidate proof for independent review.
