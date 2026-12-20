# Every extra laboratory strictly lowers the two-batch threshold

**Proposed resolution of Stone V.** The threshold decreases strictly at every finite path length. Consequently no finite path gives the threshold for arbitrarily long paths. We prove this for a discrete scheduling game, including a quantitative gap and explicit bounds. Its interpretation as an optimum for unknown quantum laboratories uses the Weyl game equivalence in the earlier [duality paper](../v5/duality.md). The discrete argument below can be checked independently.

## 1. Definitions and statements

A path has $n$ laboratories and $m=n-1$ wires. Each wire independently applies the identity channel with probability $1-p$ and the completely depolarizing channel with probability $p$. The wire dimension is $d\ge2$. Set
$$
 a=d^{-2},\qquad b=1-a,\qquad H=1-bp.
$$
In the random Weyl representation $H$ is the probability of the identity label. It differs from the probability $1-p$ of choosing the identity branch. In the binary representation below $X_i=1$ denotes the identity label. The target law $P_H^{(m)}$ is a product of Bernoulli variables of mean $H$.

In the two-batch game choose a word of length $n$ over $A,B$ before seeing any outcomes. A letter is the batch of that laboratory. Edges $AA$ receive independent Bernoulli labels of mean $a$. Then choose all $AB$ labels freely, possibly using the earlier draws and arbitrary randomization. Finally all $BA$ and $BB$ labels are fresh independent Bernoulli draws of mean $a$. Write $\mathcal Q_n$ for the polytope of obtainable laws, including mixtures of words. This convention is equivalent to the earlier game by interchanging the two bit names. One can lift a binary policy by choosing independent uniform nonidentity labels whenever a freely assigned bit is zero.

Let $h_n$ be the largest $H\in[a,1]$ with $P_H^{(n-1)}\in\mathcal Q_n$. This is a maximum by compactness. All intermediate values between $a$ and $h_n$ are attainable. Independently refresh each output bit with the baseline law with a suitable probability. On early edges this refresh can be used virtually for subsequent decisions, since the original and refreshed bits have the same marginal. More explicitly, start with the actual early bits as the refreshed values and sample the old bits by the reverse conditional law. Use those old values for the policy, refresh the free bits, and use the unchanged late baseline draws.

**Theorem 1.** For every $n\ge2$,
$$
       h_n>h_{n+1}>a.
$$
Writing $H=h_{n+1}$, an explicit lower bound on the gap is
$$
  h_n^{\,n-1}\ \ge\ H^{n-1}
     +a^{n-1}\frac{2(H-a)^n}{(2ab)^{n-1}}.                   \tag{1}
$$
The qubit infinite-length threshold satisfies
$$
                 1/3\ \le\ h_\infty=\inf_{n\ge2}h_n
                 <0.39593 .
$$
The upper bound is a finite integer certificate. The lower bound has an explicit length-independent construction. The precise value of $h_\infty$ is open.

## 2. Why strict decrease is unavoidable

**The uniform law has room in every direction.** Denote the baseline product law by $U=P_a^{(m)}$. Set $T_i=(X_i-a)/b$ and $T_S=\prod_{i\in S}T_i$. For each nonempty subset of edges $S$, both densities $1\pm T_S$ with respect to $U$ belong to $\mathcal Q_n$. Indeed, choose $j=\max S$. Put only vertex $j+1$ in batch $B$. All edges before $j$ have been observed in the first batch. For the free bit $j$ multiply its baseline probabilities by $1\pm T_j\prod_{i\in S\setminus\{j\}}T_i$. This is nonnegative because $|T_i|\le1$ and normalized because $\mathbb E_U T_j=0$. All other bits have the required baseline law. In particular the polytope contains the densities
$$
               1+\sum_{S\ne\varnothing} c_S T_S,
               \qquad\sum_S |c_S|\le1.                         \tag{2}
$$
The centered products are an orthogonal basis of the mean-zero space. Thus $U$ is an interior point relative to the probability simplex, and $h_n>a$ at every finite $n$. This block of the argument uses the ability to condition the free label on the early labels.

**The extra wire forces a uniform component.** Now take a realization on $n+1$ laboratories with product target of mean $H>a$. The joint centered moment on its $n$ wires equals $(H-a)^n>0$. If any of the first $n$ laboratories has letter $B$, its outgoing label is a late independent draw. The conditional moment given that word is zero. The all-$A$ word also has zero moment. Therefore the only contributing word is
$$
                         A^n B .
$$
Let its probability be $w$. Under this word the first $n-1$ labels have law $U$. Their centered product $Y=\prod_{i=1}^{n-1}(X_i-a)$ has mean zero and $\mathbb E|Y|=(2ab)^{n-1}$. For any rule on the last edge,
$$
    \mathbb E[Y(X_n-a)]=\mathbb E[Y X_n]\le
    \mathbb E[Y_+]=\tfrac12(2ab)^{n-1}.
$$
It follows that $w\ge 2(H-a)^n/(2ab)^{n-1}>0$.

On restricting to the first $n$ laboratories the target has the decomposition $P_H^{(n-1)}=wU+(1-w)Q$ with $Q\in\mathcal Q_n$ if $w<1$. Indeed all omitted early draws may be generated privately. The game with only one nonempty batch is allowed. Positive weight on the interior law proves strict feasibility after restriction.

For (1) use the density formula
$$
      \frac{dP_H^{(m)}}{dU}=\prod_{i=1}^m
                    \left(1+\frac{H-a}{a}T_i\right).
$$
On increasing $H$ to $H'$, the sum of absolute changes in its nonconstant coefficients equals $(H'/a)^m-(H/a)^m$. The reserved fraction $wU$ can pay for any such change of at most $w$ by (2). The proposed $H'$ with $(H')^m=H^m+a^m w$ is at most 1. Indeed the event of two consecutive identity labels has probability at most $a$ for every word on three or more laboratories, because at least one of those links is a cut. Thus $H\le\sqrt a$ and $H^m+a^m w\le\sqrt a+a\le3/4$. Apply this with $m=n-1$ and $H=h_{n+1}$ to conclude.

**Consequence.** For any prescribed test length $n$, a choice $h_{n+1}<H<h_n$ makes every consecutive path of up to $n$ labs exactly realizable in two batches, while $n+1$ labs are impossible. The error on a sufficiently long path at this same $H$ tends to one exponentially by [the amplification argument](../v5/amplification.md). The obstruction can first occur beyond any fixed inspection length, even for independent identical noise. The noise level selected here depends on the requested inspection length.

## 3. A length-independent construction

The [earlier run construction](../v5/quantum.md) used a bound treating positive and negative corrections symmetrically. Here only the largest negative correction matters. This improves the qubit sufficient value from $(1+3-2\sqrt2)/4$ to $1/3$.

Put $q=(H-a)/a$, $r=a/b$, and suppose $0<q\le (1-\sqrt a)/(1+\sqrt a)$. Write $D_i=qT_i$, so $D_i$ takes values $q,-rq$. Choose a random subset of wires such that, for any specified intervals separated by at least one omitted wire, the probability they are all whole maximal runs is the product of their weights
$$
                         w_\ell=r q^\ell
$$
for lengths $\ell$. To prove existence, set the corresponding inclusion probabilities to zero for incompatible distinct intervals. Inclusion-exclusion for an exact collection of compatible intervals gives the product of its weights times a factor $Z_t$ for each available gap of length $t$ after removing all its intervals and nearest neighbors. Here $Z_t$ sums $(-r)^{\#\mathrm{runs}} q^{\#\mathrm{selected}}$ over all subsets of $t$ positions. Separating the last bit gives
$$
 Z_0=1,\quad Z_1=1-rq,\quad
 Z_t=(1+q)Z_{t-1}-(1+r)qZ_{t-2}.
$$
The characteristic roots are real nonnegative by the bound on $q$. The initial ratio $1-rq$ is at least the larger root. Indeed the characteristic polynomial there is $r(1+r)q^2$ and $1-rq\ge(1+q)/2$ since $q\le(1-\sqrt a)/(1+\sqrt a)\le1/(1+2r)$. The recurrence keeps every ratio at least the larger root. Thus inclusion-exclusion gives nonnegative masses summing to one.

For each selected run $I$ of length $\ell$, give its labels the density
$$
               1+w_\ell^{-1}\prod_{i\in I}D_i
$$
relative to the independent baseline labels on that run. Every negative product has at least one factor $-rq$, so its magnitude is at most $r q^\ell$. The density is valid and averaging its last bit leaves the earlier bits independent baseline. Put the receiver of the last wire of every selected run in batch $B$, all others in $A$. Separation ensures earlier labels inside each run are $AA$ draws and the last label is free. Generate the last label by its conditional law and leave all unselected labels at baseline. The conditional density factors over selected runs. In its expanded average, the coefficient of $\prod_{i\in S}D_i$ is exactly one, since each maximal run of $S$ must occur whole and its inclusion probability cancels the denominator. The result is $\prod_i(1+D_i)$ as required. This proves
$$
                         h_\infty\ge\frac{2a}{1+\sqrt a}.
$$

## 4. Exact finite brackets

For qubits the reproducible integer certificates in twobatch_check.py give the strict brackets

$$
\begin{array}{c|cc}
 \text{labs}&\text{lower}&\text{upper}\\ \hline
 4&0.43512&0.43513\\
 5&0.41286&0.41287\\
 6&0.40267&0.40268\\
 7&0.39962&0.39963\\
 8&0.39777&0.39778\\
 9&0.39592&0.39593
\end{array}
$$

The numerical optimizer only proposes witnesses. For the certificates it suffices to consider any set $F$ of nonadjacent free edges, put exactly their heads in the second batch, and take all other vertices in the first batch. This can only increase the available information relative to another word with the same free set. Any extra early draws can be ignored. The late edges are precisely the existing immediate successors of $F$. For a terminal score, the optimal expectation at fixed $F$ is the early average of the maximum over free assignments of the late average. The script enumerates this expression for an integer score and checks the ideal expectation strictly exceeds the greatest game value. This excludes each upper endpoint.

For the lower endpoints the script rounds the proposed conditional policy masses to integers with common denominator $10^{14}$, normalizing each conditional choice exactly. A positive fraction is reserved for the baseline law. The residual signed difference to the target is transformed into coefficients of $T_S$ using orthogonality, multiplying each selected coordinate by $3$ on identity and $-1$ otherwise because $\mathbb E_U T_i^2=1/3$. The sum of absolute coefficients is strictly less than the reserve, giving exact feasibility and interior by (2). These integer checks also resolve the six-versus-seven lab comparison at $H=0.40$.

## 5. Scope

The moment argument uses exactly two batches. For more batches, earlier labels can already be controlled on the prefix where the final batch is absent. The prefix law need not have a uniform component by this reasoning. No assertion about general batch budgets, implementation time, or the physical origin of laboratory order is required for Theorem 1.
