# Exponential mixing does not imply any logarithmic degree-tail rate in directed horizontal visibility graphs

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `c9094338a02457b9cfcace54b3ce3fb0f16b2ff00595e51eba1ba24d7595620c`. The variable-continuation result refutes even a logarithmic rate for the uniformly mixing scalar chain, not for the separate smooth-kernel model. No external review or settled priority.
Independently internally audited companion, same Lucas Lacasa arXiv:1402.5368v1 Nonlinearity 27 (2014) §VII.B program; no separate named solve count. Main exact source 16514B SHA372c76e22b715697a47f8bcef7a01886e59bc95392ad5e3cb97d05d54ac1cb05, *Lacasa-Directed-Horizontal-Visibility-Graph-MaxEnt-Exact-No-Finite-Prefix-Exponential-Tail-Uniformly-Mixing-Markov-Counterexamples-Review-20261226.md*. Main exact example has oscillating successive degree-probability ratios but does admit a logarithmic rate, and smooth positive transition variant refutes exact fixed-prefix maximum entropy only. Here modify the main countable-band process to rule out even the weaker exponential logarithmic-tail interpretation, with uniform marginal and uniform geometric ergodicity intact. Not a claim about source individual OU/logistic approximations, smooth positive-density no-rate example, or external acceptance. Priority provisional; main direct source and exact-ID gates retained.

## 1. Precise theorem
For arbitrary constants \(1/4<a<b<1\), there exists a stationary scalar Markov chain on [0,1] with exact uniform marginal and a Lebesgue transition density (not necessarily bounded or smooth), uniformly geometrically ergodic in total variation, with outgoing degree D of its directed horizontal visibility graph satisfying ED=2 and probabilities p_k>0 for all k≥5 but
\[
 \liminf_{k\to\infty}\frac{\log p_k}{k}
 =\frac12\log a,\qquad
 \limsup_{k\to\infty}\frac{\log p_k}{k}
 =\frac12\log b .
\]
The same liminf/limsup hold for \(\frac1k\log P(D\ge k)\); hence neither probability mass nor survival tail admits a single exponential logarithmic rate. This addresses both weak interpretations of exponential tail, in addition to exact maximum-entropy law. All log natural.

## 2. Construction and invariant law

Choose an infinite deterministic sequence \(\alpha_j\in\{a,b\}\), j≥0, constant on consecutive very long alternating blocks. Let \(N_0=0\), \(N_m=2^{2^m}\) for integer m≥1, and set \(\alpha_j=a\) for \(N_{m-1}\le j<N_m\) when m odd, b when m even. As \(N_{m-1}/N_m\to0\),
\[
 \liminf_{n\to\infty}\frac1n\sum_{j<n}\log\alpha_j=\log a,\qquad
 \limsup_{n\to\infty}\frac1n\sum_{j<n}\log\alpha_j=\log b .
\]
Bounds all averages between log a and log b; alternating endpoint averages asymptotic to current block value. Define \(P_0=1,\ P_j=\prod_{h<j}\alpha_h\), and J with mass \(P(J=j)=(1-\alpha_j)P_j\), equivalently P(J≥j)=P_j. This is probability law because P_j≤b^j→0 and masses telescope. Put K=4+2J. Then \(E K=4+2\sum_{j\ge1}P_j<\infty\), indeed all moments finite. Category Markov chain H→L1, L_i→L_{i+1} deterministically for i<4 or i odd, and at L_{4+2j} choose continue probability α_j to L_{5+2j} or reset H with probability 1−α_j. Thus successive independent high return cycles have K low steps and length K+1 exactly, with probabilities \(P(J=j)\). They are finite a.s. Define stationary weights \(\pi_H=1/(1+EK),\ \pi_i=\pi_HP(K\ge i)\). Balance follows as main: all low states visited at most once per cycle, transition to next low matches ratio of survival weights, incoming H flux is π_H times sum of reset masses=π_H. Total mass1 because 1+∑_{i≥1}P(K≥i)=1+EK. All π_i>0 since a>0.

Partition [0,1−π_H) into ordered contiguous low intervals of lengths π_i, H top interval length π_H, each step selecting fresh uniform inside next category. Exact uniform scalar invariant law follows directly. The real process is one-step Markov because category uniquely readable from current real value, with absolutely continuous transition. Boundary values assigned arbitrarily consistent with a band (e.g. half-open intervals, endpoint1 high) define everywhere kernel.

## 3. Uniform mixing independent of block length
From any category H or L_i, there is a deterministic r∈{0,...,5} giving first arrival at H after r steps with probability≥1−b: if H r=0, otherwise advance to first even index≥4 and force reset. From H a return length5 occurs with probability 1−α_0≥1−b, length7 with probability α_0(1−α_1)≥a(1−b). As in main, each integer 25–30 is nonnegative combination of5 and7, so can pad first H arrival to exact time30 with at most six cycles, each probability≥a(1−b)>0. Thus \(P^{30}(x,\cdot)\ge c\,{\rm Unif}(H)\) for all x, \(c=(1-b)[a(1-b)]^6>0\). The common refresh decomposition gives total variation geometric convergence uniformly in initial state, stationary chain exponentially mixing, all bounded covariance correlations decay exponentially. Uniform minorization uses only lower/upper bounds on continuation probabilities, not a bound on maximum index or length of alternating blocks. No ties because each transition has a density; high visits recur infinitely often both directions by stationary ergodicity. This is genuinely aperiodic stochastic chain.

## 4. Exact convolution and oscillatory logarithmic mass rate

The main degree identity depends only on ordered low bands and independent uniform high shots, not the cycle length law. Low root has outgoing degree1; high root has \(D=K+G\) where G independent geometric with \(P(G=g)=2^{-g}\) for g≥1. Recall proof: first K increasing lows all visible to high root; after first next high all intervening low values blocked, high edges exactly compressed iid-high visibility, whose G law follows multiplicative record residual (or source iid theorem). Thus ED=(1−π_H)·1+π_H(EK+2)=2. Also
\[
 p_1=1-\pi_H,\quad p_2=p_3=p_4=0,\qquad
 p_{4+\ell}=\pi_H 2^{-\ell}
  \sum_{j=0}^{m(\ell)} 4^j(1-\alpha_j)P_j,\quad
  m(\ell)=\lfloor(\ell-1)/2\rfloor,\quad\ell\ge1.
\]
All terms positive, so p_k>0 for k≥5. Because \(P_{j}/P_m\le a^{-(m-j)}\) for j≤m, we have
\[
 (1-b)4^mP_m
 \le\sum_{j=0}^m4^j(1-\alpha_j)P_j
 \le(1-a)4^mP_m\sum_{r=0}^m(4a)^{-r}
 \le \frac{1-a}{1-(4a)^{-1}}4^mP_m .
\]
This is the exact domination: positivity and a>1/4 ensure bounded geometric backward sum regardless of any variation of α_j, including block boundaries. Since \(\ell-2m\) is either1 or2, 2^{-\ell}4^m between1/4 and1/2. Hence for fixed a,b constants c1,c2>0 independent of k and of block endpoints,
\[
 c_1 P_{m(\ell)}\le p_{4+\ell}\le c_2 P_{m(\ell)}.
\]
Therefore \(\log p_{4+\ell}=\sum_{j<m(\ell)}\log\alpha_j+O(1)\), with uniform O(1). Also \(m(\ell)/(4+\ell)\to1/2\). Alternating sufficiently long index-block endpoints yield the asserted two mass logarithmic limits (choose for each N block endpoint \(\ell=2N+1\), so m=N). Both positive-degree subsequences included, exact range of limsup/liminf no hidden rare events.

## 5. Survival tail: same logarithmic obstruction

For k=4+ℓ≥5, the survival tail satisfies \(\sum_{r\ge\ell}p_{4+r}\). Its lower bound is p_{4+\ell}≥c1 P_{m(\ell)}. Since m(r) increases by one every two successive r, and each fixed new index is reached at most twice,
\[
 \sum_{r\ge\ell}p_{4+r}
 \le 2c_2\sum_{j\ge m(\ell)}P_j
 \le \frac{2c_2}{1-b}P_{m(\ell)}
\]
using P_j≤P_m b^{j−m}. Thus survival logarithm differs from same sum of log α by uniformly bounded O(1), giving identical liminf/limsup. This additionally addresses source figures displaying cumulative degree probabilities rather than mass. There is still a two-sided exponential envelope since a,b bounded away from0 and1; the conclusion is absence of a single limiting rate, not a power-law or subexponential lower tail.

## 6. Scope

The source §VII.B motivation invokes sufficiently fast decaying process correlations and approximate exponential tails for some stochastic and chaotic examples. The present explicit family shows exponential mixing alone cannot imply even a universal single logarithmic degree-tail rate; therefore it cannot imply the weaker or stronger universal maximum-entropy continuation. It does not challenge the classical iid theorem, or the actual measured tail of OU/logistic, and it does not claim smooth strictly positive bounded transition kernel for this stronger no-rate result. The earlier smooth positive kernel variant proves fixed-three maximum entropy failure only. Main source and prior literature credits retained; no first-priority or formal proof tooling claim.
