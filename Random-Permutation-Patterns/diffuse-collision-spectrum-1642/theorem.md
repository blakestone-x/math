# From grid concentration to a spectrum of rare pattern collisions

## 1. What governs a sampled rank pattern?

In dimension $d\ge2$ let $\mu_n$ be **any** law on $[0,1]^d$ whose individual coordinate marginals are uniform. It may depend on $n$ and may be singular. Sample $n$ independent points. The host records the $d$ orders; a mask is a subset of its points. Its pattern records those orders restricted to the subset, up to simultaneous relabeling, equivalently the other $d-1$ relative rank words after sorting by the first coordinate. Empty is allowed. Almost surely there are no coordinate ties within any order.

Take a uniform mask of size $k$ (write $p=k/n$), or include independently with probability $p$, always independently of the host. In statements about convergence $p$ may tend to any fixed $p_0\in(0,1)$; error bounds are uniform on compact subintervals of $(0,1)$. Put $q=1-p$. Let $M$ count all masks realizing the same pattern as the sampled mask, including that mask itself. Let $P_{n,j}$ count different patterns of size $j$, $P_{n,0}=1$. The score is
$$
 L=\mathbb E(1/M\mid\text{host})
   =\frac{P_{n,k}}{\binom nk}
 \quad\text{or}\quad
 L=\sum_{j=0}^n p^j q^{n-j}P_{n,j}
$$
in the respective models. The identity follows by summing reciprocal multiplicities within each pattern class.

Use the regular grid with $n$ cells in each coordinate. For a cell $a$ write
$$
 u_a=n\mu_n(a),\qquad Q=\sum_a u_a^2,\qquad U=\max_a u_a.
$$
Then $n^{2-d}\le Q\le n$, $U\le\min(1,\sqrt Q)$, since each coordinate slice has total weight one. For points $z,z'$ let $B(z,z')$ be the union of the $d$ open coordinate strips strictly between the corresponding coordinates, and set $V(z,z')=\mu_n(B(z,z'))$. The **support** of a host pair consists of both endpoints and all other points in this union. Let $N_s$ count unordered host pairs with support size $s$. Put
$$
 \nu_n=\binom n2 \mu_n\otimes\mu_n,\qquad
 \rho_{s,n}=\mathbb E N_s
  =\int\Pr\{\operatorname{Bin}(n-2,V)=s-2\}\,d\nu_n,\quad s\ge2.
                                                               \tag{1}
$$
In particular $\rho_{s,n}=0$ for $s>n$. The **spectrum** in this paper is this sequence of deterministic intensities. Write
$$
 x_s=pq^{s-1},\qquad
 A_n=\sum_s \rho_{s,n}x_s=pq\int(1-pV)^{n-2}\,d\nu_n,\qquad
 B_n=\sum_s \rho_{s,n}x_s^2.
$$
In arbitrary dimension, especially for singular laws, one point may intervene in several orders. We count such a point once. The support size cannot in general be recovered by adding the rank offsets.

**Theorem 1 (diffuse bounded energy).** Suppose
$$
 Q=O(1),\qquad U\to0.                                         \tag{2}
$$
On any subsequence with $\rho_{s,n}\to\rho_s$ for each $s$ and $p\to p_0$, let $Z_s$ be independent Poisson variables of means $\rho_s$. Then $N_s$ converge jointly on every finite list to these $Z_s$, and
$$
 L\ \Longrightarrow\ \prod_{s\ge2}(1-p_0(1-p_0)^{s-1})^{Z_s},
 \qquad
 M\ \Longrightarrow\ 2^{\operatorname{Pois}(2\sum_s \rho_s p_0(1-p_0)^{s-1})}.
                                                               \tag{3}
$$
The score convergences hold jointly for finite lists in either model with the **same** $Z_s$ and with convergence of all real joint moments. All fixed real moments of $M$ converge too. The subsequences needed here exist by the bounds below. Without taking subsequences,
$$
 \mathbb E L=e^{-A_n}+o(1),\qquad
 \operatorname{Var} L=e^{-2A_n}(e^{B_n}-1)+o(1),\qquad
 \|\mathcal L(M)-\mathcal Q_{2A_n}\|_{[r]}=o(1)                \tag{4}
$$
for fixed $r\ge0$, where $\mathcal Q_\lambda$ is the law of $2^{\operatorname{Pois}(\lambda)}$ and $\|\xi\|_{[r]}=\sum_{b\ge1} b^r|\xi_b|$ for signed measures on positive integers.

**Theorem 2 (small energy).** Suppose $Q\to0$. Write $E_n=Q(U+Q+1/n)$. For every fixed $r\ge0$,
$$
 \left\|\mathcal L(M)-\delta_1-2A_n(\delta_2-\delta_1)\right\|_{[r]}
       =O_r(E_n).                                             \tag{5}
$$
For any Lipschitz function $\Phi$ on $[0,1]$ with $\Phi(0)=0$,
$$
 \mathbb E\Phi(1-L)=\sum_{s\ge2}\rho_{s,n}\Phi(x_s)+O_\Phi(E_n). \tag{6}
$$
This also holds for $\Phi(t)=(1-t)^a-1$ on $[0,1)$ for every fixed real $a$. In particular
$$
 1-\mathbb E L=A_n+O(E_n),\qquad \operatorname{Var}L=B_n+O(E_n).
$$
Both $A_n$ and $B_n$ are comparable to $Q$. The error is little-oh of the main scale, even for singular or varying laws.

**Corollary (exact high-dimensional constants).** For $d\ge3$ and a fixed density $f\in L^2([0,1]^d)$ with uniform marginals, put $I=\int f^2$. In either mask model with $p\to p_0\in(0,1)$, for the functions in (6),
$$
 n^{d-2}\mathbb E\Phi(1-L)
 \longrightarrow 2^{d-1}I
    \sum_{j\ge0}\binom{j+d-1}{d-1}\Phi\!\big(p_0(1-p_0)^{j+1}\big).  \tag{7}
$$
Writing $q_0=1-p_0$,
$$
 \begin{aligned}
 n^{d-2}(1-\mathbb E L)&\longrightarrow 2^{d-1}I\,q_0 p_0^{1-d},\\
 n^{d-2}\operatorname{Var} L
   &\longrightarrow 2^{d-1}I\,p_0^2 q_0^2/(1-q_0^2)^d,\\
 n^{d-2}\Pr(M=2)&\longrightarrow 2^d I\,q_0 p_0^{1-d}.
 \end{aligned}                                                \tag{8}
$$
Thus for three coordinate orders and fair bits, if $D_n$ counts all distinct patterns, then $\mathbb E D_n/2^n=1-8I/n+o(1/n)$ and $\operatorname{Var}(D_n)/4^n=16I/(27n)+o(1/n)$.

The sole specialized proof input is the grid bound on order-preserving tuples from the companion **A finite-grid law for the number of occurrences of random rank patterns** (*Grid* below). We give the remaining arguments, including the contribution of overlapping rank strips of different pairs. We also give a counterexample to dropping the diffuseness condition in (2).

## 2. Three elementary grid estimates

Write $T=n\|z-z'\|_\infty$. The uniform marginals imply $T/n\le V\le dT/n$. We suppress constants depending on fixed dimension, fixed moment or cutoff, and the compact mask-parameter range.

**Pair mass.** For $R\ge0$,
$$
 \nu_n\{T\le R\}\le C(1+R)^d Q .                              \tag{9}
$$
Indeed the two cell indices differ by at most $R+1$ in each coordinate. For each possible displacement vector, sum $u_a u_b$ using $2u_a u_b\le u_a^2+u_b^2$. Moreover, if either endpoint is required to lie in a specified one-coordinate interval of length at most $C_0(1+R)/n$, the bound is instead
$$
 C_{C_0}(1+R)^{d+1} U.                                        \tag{10}
$$
For each displacement the restricted cells on both sides are in $O_{C_0}(1+R)$ coordinate slices, and $\sum u_a^2\le U$ per slice. This bound also controls the mass of close pairs whose strip union contains a specified point, by summing over $d$ coordinate intervals.

**Several edges.** Consider a fixed graph of distinct pairs on $m$ specified endpoint vertices, with $c$ components and no isolated vertex. Including all choices of labels, the expected number with $T\le R$ on all edges is at most
$$
 C(1+R)^{d(m-c)} Q^c U^{m-2c}.                               \tag{11}
$$
In each component expose a first edge at cost $O((1+R)^d Q)$ by (9). Along a spanning tree each further vertex has at most $O((1+R)^d)$ possible neighboring grid cells of weight at most $U$. These cell sums absorb the label factors because $n\mu_n(a)=u_a$. In the case of disjoint pairs, additionally demanding that one endpoint of one pair lie within $R/n$ in some coordinate of an endpoint of another pair improves the bound from $O_R(Q^c)$ to $O_R(U Q^{c-1})$ by (10), with polynomial dependence on $1+R$.

**Tails.** Conditional on all specified endpoints, the number of other points in a strip union of an edge is binomial with parameter $V$. Let $T_{\max}$ denote the largest $T$ over the specified edges. If all supports must have size at most $s$, the probability is at most
$$
 \min(1,\exp(s-c_0 T_{\max}))
$$
for $n\ge2m$, with $c_0=(1-e^{-1})/2$: apply Markov to the negative exponential of the count for a widest edge, using $V\ge T_{\max}/n$. Likewise any factor $e^{-a\max S_e}$, where $a>0$ is fixed and $S_e$ are the support sizes, has conditional expectation at most $e^{-c_a T_{\max}}$ for a fixed $c_a>0$. Summing (9) over integer shells (using a single ball up to $2s/c_0$ for the first estimate) gives
$$
 \rho_{s,n}\le C(1+s)^d Q,\qquad
 \int e^{-aT}\,d\nu_n\le C_a Q.                              \tag{12}
$$
The analogous shell summation of (11) is valid with any fixed polynomial loss in the shell index if an exponential tail is present. In particular
$$
 \mathbb E\sum_{e\ne e'} e^{-a\max(S_e,S_{e'})}
       \le C_a(Q^2+QU).                                      \tag{13}
$$
Here pairs may share an endpoint. Finally if two points lie in the same grid cell then $V\le d/n$. Testing these pairs in (1) gives $\rho_{2,n}\ge c_d Q$ for large $n$. This and (12) prove $A_n,B_n\asymp Q$.

## 3. The diffuse support process

Assume (2). Consider a mixed falling factorial moment of the finitely many counts $N_s$, total order $\ell$ fixed. Repeated edges are disallowed, including between different sizes. Any incidence graph with a shared endpoint has $m>2c$ and gives $o(1)$ by (11) and the shell estimate. For the disjoint edges we can integrate against $\nu_n^\ell$, up to the factor $(n)_{\underline{2\ell}}/(n(n-1))^\ell=1+O_\ell(1/n)$ for distinct endpoint labels. Restrict first to $T_i\le R$ for each pair; the uniform cost of removing this restriction vanishes as $R\to\infty$ by the same tail bounds.

Let $B_i$ be the strip union for pair $i$, of mass $V_i\le dR/n$. In this restricted integral an endpoint lying in another pair's union has total mass $O_{R,\ell}(U Q^{\ell-1})$ by (10), for $\ell\ge2$. Also, for $i\ne j$,
$$
 \int_{\{T_l\le R\ {\rm all}\ l\}}
 n\mu_n(B_i\cap B_j)\,d\nu_n^\ell
      =O_{R,\ell}(U Q^{\ell-1}).                             \tag{14}
$$
Indeed, with the first pair fixed, integrate over a point in $B_i$. For any such point (10) bounds the $\nu_n$-mass of the second close pairs whose union contains that point by $O_R(U)$. The factor $nV_i$ is bounded, and each other pair including the first costs $O_R(Q)$.

Discarding these errors one may use disjoint strip unions: replace each $B_i$ by its part outside all the others. With integrated probability cost at most the sum of (14), no remaining point is lost from any union. On disjoint sets the counts among the $n-2\ell$ remaining points are multinomial, with individual probabilities at most $dR/n$. For fixed desired counts, their probabilities differ uniformly by $O_{R,\ell,s}(1/n)$ from the product of Poisson probabilities at $n$ times the respective set masses. This follows directly by expanding the falling factorial for the bounded total count and $(1-O(1/n))^{n-O(1)}$ in the multinomial formula, with absolute errors even at zero masses. Restoring the original means $nV_i$ costs at most a constant times (14) in the integral, by the bounded derivatives of the Poisson mass functions on this range. For one pair the analogous approximation replaces its binomial probability in (1) by this same Poisson mass. Hence the truncated mixed moment factorizes up to $o(1)$, and removing the cutoff yields the product of the corresponding $\rho_{s,n}$ up to $o(1)$.

This proves joint convergence along each intensity subsequence: first moments give tightness, bounded moments of higher order permit passage of each moment, and the independent Poisson limit is determined by its exponential moments. For any fixed support-size cutoff, the supports are pairwise disjoint with probability tending to one. Indeed shared endpoints have vanishing expected count; for disjoint endpoints a support intersection needs either an interfering endpoint or a further point in two unions, already excluded by (10), (14) and the tail bound. This argument imposes **no** independence requirement on the $d$ coordinates of a sampled point.

## 4. Controlling nonlocal matches

At fixed size we may prescribe a particular set $X$ of $k$ selected labels by exchangeability. Each occurrence corresponds uniquely to a map from $X$ into the labels that is injective and increasing in every order. A **single replacement** changes just one selected point into an omitted point. It is possible precisely when exactly one endpoint and nothing else on that pair's support is selected.

We use *Grid* §§3–5 for a fixed tuple of $h$ occurrence maps, repetitions allowed. Draw all their arrows, remove common fixed labels and unused outside labels, and write $m$ for the number of remaining vertices and $c$ for the number of connected components of the undirected union of arrows. Each component meets both the domain and its exterior, so $m\ge2c$. Common fixed points separate gaps; every component lies in one gap in each order.

Here is the precise undamped consequence of the grid bound needed below: for fixed $h$, $k\ge\alpha n$, the expected number of successful tuples with given $m,c$ is at most
$$
 \frac{C^m}{c!}\,U^{m-2c} Q^c .                             \tag{15}
$$
Indeed *Grid* (5) bounds the candidate labeled tuples by $C_h^m n^m/c!$. Use as a reference law a uniform grid-cell index vector followed by the actual conditional law in that cell, arbitrary uniform volume on zero cells. The true density relative to this law is bounded by $n^{d-1}U$ and has squared integral $n^{d-2}Q$. Choose two disjoint sets of anchors, each with one point per component. Bound all $m-2c$ other density factors by the supremum and apply Cauchy–Schwarz to the two anchor products with the success indicator in both factors. Prescribing the squared anchors in either integral leaves $m-c$ active vertices at reference law against actual common fixed points. The anchored weak-order estimate *Grid* (6) bounds the success mass there by $C^m n^{-d(m-c)}$, even for arbitrary dependence inside each cell. Integrating the squared anchors gives the per-tuple bound
$$
 C^m(n^{d-1}U)^{m-2c} n^{-d(m-c)}(n^{d-2}Q)^c
       =C^m n^{-m}U^{m-2c} Q^c.
$$
This proves (15). No damping is needed as $U\to0$.

When (2) holds, (15) sums to a constant for each fixed $h$, by geometric summation over $m-2c$ followed by the exponential series in $c$. Therefore all fixed positive moments of $M$ are bounded. For Bernoulli sampling a uniform version follows: choose $\alpha>0$ small depending on the moment. For mask size $k<\alpha n$, use $M\le\binom nk$ and bound that part of the $h$th moment by
$$
 (n+1)\exp\left(n\sup_{0\le y\le\alpha}
 ((h+1)\mathfrak h(y)+y\log p+(1-y)\log q)\right),
$$
where $\mathfrak h(y)=-y\log y-(1-y)\log(1-y)$ with the continuous endpoint convention. The binomial theorem gives the bound and continuity makes the supremum negative for sufficiently small $\alpha$. The other sizes use (15).

For one map, the expected count with $m>2c$ is $O(UQ)$ by (15). If $m=2c$, all components are pairs. We show that, except with vanishing probability, every successful map has its different pairs in distinct common-fixed gaps in each coordinate. First truncate $c$ to any fixed bound; the omitted tail tends uniformly to zero as the bound increases, by (15). For fixed $c\ge2$, select two of its pairs and a coordinate. Condition on the $2c$ endpoints. If these two pairs occupy the same gap, then no common fixed label lies between their first endpoints in this coordinate. Also none lies between either endpoint and its partner in any coordinate. Let $T_*$ be the maximum of the pairwise $T$'s on the matched edges and $n$ times this extra one-coordinate separation. The needed avoidance of a strip of width $T_*/n$ by $k-c$ independent points costs at most $\exp(-\alpha T_*/2)$ for large $n$. Integrate over the endpoints, allowing the $O(n^{2c})$ label assignments. On $T_*\le R$ use the improvement after (11), since one coordinate of the two pairs is close. Summing unit shells yields $O_c(UQ^{c-1})$. This tends to zero and proves the claim. For independent masks condition on their size, using its binomial lower tail.

Consequently with probability tending to one every alternative occurrence is obtained by simultaneous single replacements: in a separated pair map no other selected point can intervene between matched endpoints. If any earlier occurrence in lexicographic position order exists, its first change gives a leftward single replacement. Conversely a leftward replacement is earlier. This identifies the normalized score with the conditional probability of avoiding all leftward replacements up to an error tending to zero in mean over hosts, because each pattern has a unique lexicographically earliest occurrence.

## 5. From the support process to the score

On a pair of support size $s$, the probability of the leftward event (only the right endpoint selected) is
$$
 \omega_s=x_s\quad\text{for independent bits},\qquad
 \omega_s=p\frac{(n-k)_{\underline{s-1}}}{(n-1)_{\underline{s-1}}}
        \quad\text{for fixed size},
$$
with zero for impossible choices. Both orientations together have probability $2\omega_s$. In both models, for some $a>0$ and all sufficiently large $n$,
$$
 \omega_s\le C e^{-as},\qquad
 |\omega_s-x_s|\le C n^{-1}s^2 e^{-as}.                      \tag{16}
$$
For the latter bound telescope the fixed-size product against the $s-1$ factors $q$. The $i$th ratio, starting with $i=0$, is $\max(0,(n-k-i)/(n-1-i))$, bounded away from one; it differs from $q$ by $O((i+1)/n)$, directly for $i\le n/2$ and trivially thereafter. This proves (16).

For bounded $Q$, (12) and (16) make the expected contribution of supports larger than a cutoff uniformly negligible as the cutoff increases. At any fixed cutoff the supports are disjoint with probability tending to one and use a tight number of points. Conditional on such a host, independent bits give avoidance probability $\prod(1-x_s)^{N_s}$ over the retained pairs. For fixed size this statement is valid up to $o(1)$ in probability over hosts, since for bounded $l$ sites a prescribed bit word of $b$ ones has probability $(k)_{\underline b}(n-k)_{\underline{l-b}}/(n)_{\underline l}$, uniformly approximated by $p^b q^{l-b}$. The pair process in §3, then removal of the cutoff, gives the score limit in (3) jointly for any finite list. Its product is positive almost surely: $x_s\le1/4$ and the absolute logarithms have finite expected sum by (12).

Allowing either direction independently thins the limiting counts with probabilities $2p_0(1-p_0)^{s-1}$. Distinct pairs with disjoint supports can be toggled independently since each move preserves all other supports. Section 4 supplies the converse outside the vanishing exceptions, so the number of realizations is two to the number of available moves with probability tending to one. This proves the second limit in (3).

The bounds in §4 imply uniform integrability of every fixed real power of $M$ since $M\ge1$. For $L$, positive powers are bounded, and $L^{-a}\le\mathbb E(M^a\mid\text{host})$ for $a>0$ by conditional Jensen. Higher moments and Hölder give uniform integrability even of products of finitely many powers of scores. Convergence in each weighted norm for unconditional multiplicity laws follows by truncating the positive integers and controlling tails by one higher moment. By (12) the individual intensity sequences are bounded and their weighted tails in $A_n,B_n$ are uniformly small, so every subsequence has a further subsequence with convergent intensities and parameters. On each such subsequence the Poisson product yields mean $\exp(-\lim A_n)$ and second moment $\exp(-2\lim A_n+\lim B_n)$; the Poisson multiplicity law is continuous in the weighted norm for bounded parameters by its factorial series. This proves (4) by subsequences.

## 6. Linearization at small energy

Assume $Q\to0$. For each fixed $h$, summing (15) over $m,c$ except $(0,0)$ and $(2,1)$ gives $O_h(Q^2+QU)$. In particular, for any fixed $r\ge0$,
$$
 \mathbb E[M^r\mathbf1_{M\ge3}]=O_r(Q^2+QU).                 \tag{17}
$$
Indeed take two distinct nonidentity occurrence maps when they exist and append an arbitrary ordered list of $\lceil r\rceil$ maps. Each tuple so obtained has more than two active vertices, since one pair allows only one nonidentity map. The same estimate for one map bounds the probability of $M=2$ with no single replacement. These arguments remain valid under independent bits by the exponential tail estimate of §4; the discarded part is absorbed by $Q^2\ge n^{4-2d}$.

Let $J$ be the number of single replacements. On $M=1$ it is zero and on $M=2$ it is one except for the nonlocal error above. Always $J\le M$. Therefore
$$
 \Pr(M=2)=\mathbb E J+O(Q^2+QU)
    =2\sum_s\rho_{s,n}\omega_s+O(Q^2+QU)
    =2A_n+O(E_n).
$$
This and (17) prove (5). Furthermore
$$
 \mathbb E\left|1-L-\sum_e\omega_{S_e}\right|
 \le \mathbb E\left|1-1/M-J/2\right|=O(Q^2+QU),                \tag{18}
$$
where $e$ ranges over unordered host pairs and $S_e$ denotes the support size. This uses the exact conditional expectation of $J$ given the host.

Extend $\Phi$ constantly beyond 1. For nonnegative $a,b$,
$$
 |\Phi(a+b)-\Phi(a)-\Phi(b)|\le 2\operatorname{Lip}(\Phi)\min(a,b).
$$
Telescoping and using $\min(\sum_i a_i,b)\le\sum_i\min(a_i,b)$, the error from replacing $\Phi(\sum_e\omega_{S_e})$ by $\sum_e\Phi(\omega_{S_e})$ in expectation is $O_\Phi(Q^2+QU)$ by (13), (16). Replacing $\omega_s$ by $x_s$ costs $O_\Phi(Q/n)$ by (12), (16). Together with (18) this proves (6).

For $\Phi(t)=(1-t)^a-1$ extend the function from $[0,3/4]$ constantly beyond $3/4$ first. This leaves all $\Phi(x_s)$ unchanged. If $1-L>3/4$, then $\Pr(M\ge3\mid\text{host})>1/2$ because otherwise $L\ge1/4$. The probability of this event is therefore $O(Q^2+QU)$. For $a<0$ use conditional Jensen, $L^a\le\mathbb E(M^{-a}\mid\text{host})$; the contribution of $M\le2$ on this event is at most $2^{-a}$ times its probability and the rest is controlled by (17). This proves the power extension. The mean and variance follow by taking $\Phi(t)=t,t^2$ and noting that $(1-\mathbb E L)^2=O(Q^2)$.

## 7. Fixed L² densities and the limiting spectrum

Fix a density $f\in L^2$ of uniform marginals and put $I=\int f^2$. Cauchy–Schwarz on cells gives $Q\le n^{2-d}I$. Further $U\le n^{1-d/2}\sup_a(\int_a f^2)^{1/2}\to0$ by absolute continuity of the integral. For every fixed $s\ge2$,
$$
 n^{d-2}\rho_{s,n}
 \longrightarrow 2^{d-1}I\binom{s+d-3}{d-1}.                 \tag{19}
$$
Extend $f$ by zero off the cube. In (1) change variables to $z'=z+y/n$. The normalized prefactor becomes $(1-1/n)/2$. For fixed $y$ the product $f(z)f(z+y/n)$ converges in $L^1(dz)$ to $f(z)^2$ by continuity of translation in $L^2$. At almost every interior $z$, the individual strips have masses $|y_j|/n$ and each intersection of two distinct-coordinate strips has volume $O_y(n^{-2})$, hence mass $o_y(n^{-1})$ by Cauchy–Schwarz and absolute continuity of the integral of $f^2$. Thus $nV\to\sum_j|y_j|$ and the binomial probability tends to the Poisson mass at $s-2$ with that parameter. The integrated bound $I\min(1,\exp(s-c_0\|y\|_\infty))$ from §2 permits dominated convergence in $y$ after the $z$ integration. On each of the $2^d$ orthants the integral of the limiting Poisson mass is
$$
 \int_0^\infty e^{-t}\frac{t^{s-2}}{(s-2)!}
                        \frac{t^{d-1}}{(d-1)!}\,dt
    =\binom{s+d-3}{d-1},
$$
giving (19).

For $d\ge3$, $Q\to0$, so apply (6), (12) and (19), using $|\Phi(x_s)|\le C x_s$ and the exponential tail of $x_s$. This proves (7); the series $\sum_{j\ge0}\binom{j+d-1}{d-1}t^j=(1-t)^{-d}$ gives the constants (8). For $d=2$ the same intensity calculation yields $2(s-1)I$ in (3), recovering the fixed finite-energy planar law of the companion permuton theorem, not a separate priority claim.

## 8. Why bounded energy alone is insufficient for the Poisson law

Fix $d\ge3$. Give mass $1/n$ to the uniform diagonal segment from the origin to $(1/n,\ldots,1/n)$, and the remaining mass to independent uniform coordinates on $[1/n,1]^d$. The resulting $\mu_n$ has uniform marginals, $U=1$ and $Q=1+(n-1)^{2-d}\to1$. Let $G$ be the number of points from the segment, and $J$ the number selected there. Then, for $p\to p_0$,
$$
 (G,J)\ \Longrightarrow\
 (G_0,J_0),\qquad G_0\sim\operatorname{Pois}(1),\quad
 J_0\mid G_0\sim\operatorname{Bin}(G_0,p_0).
$$
This follows from the binomial law for $G$ and finite-site mask convergence. We claim
$$
 M\ \Longrightarrow\ \binom{G_0}{J_0}.
$$

Condition on bounded $G$ and on an exterior mask size $l$ proportional to $n$ with ratio bounded away from one, as occurs with probability tending to one after taking the bound on $G$ large. The exterior is a uniform independent-coordinate host. Its sampled pattern is unique with probability tending to one by (5), uniformly in these sizes. A realization taking more than $J$ segment vertices would require the first exterior selected vertex in position order to rank first among the selected exterior vertices in every other order; this has probability $l^{1-d}$. A realization taking fewer than $J$ would, on dropping its extra exterior prefix, give a realization of the exterior pattern; by uniqueness the retained exterior points are exactly the sampled ones. An omitted exterior point would then have to precede **all** those points in every order, with probability at most $(n-G-l)/(l+1)^d$ by the union bound. Both probabilities vanish. When the segment count is unchanged every choice of those $J$ segment vertices works, and no other exterior choice works. This proves the claim.

In particular $\Pr(M=3)\to e^{-1}p_0(1-p_0)/2>0$, which rules out any powers-of-two limit in (3). This example concerns a varying law; it does not contradict the fixed planar permuton dichotomy.

## 9. References and diagnostics

The input *Grid*, **A finite-grid law for the number of occurrences of random rank patterns**, is the companion theorem with source SHA-256 3e8c1fc106afbbf0b3379ec7908a687b2f6fa3ca73a6b94804bbf8e592ebd790. Its weak-order estimate is essential for the uniformity over arbitrary cell-conditional laws. The fixed planar comparison in §7 is with **Distinct patterns of permuton samples: an energy dichotomy**, source SHA-256 ea46be5711f0d87ebbdcb0d0ccea6079c017d3896000d93071308b13c2e4b035. None of these statements prescribes a distribution for a deterministic extremal permutation.

For the model see [Borga and Lin](https://arxiv.org/abs/2412.19730) and [Borga, Féray and Winkler](https://arxiv.org/abs/2611.12104). Related antecedents include the $L^2$ interpoint-distance limit of [Kanagawa, Mochizuki and Tanaka](https://www.ism.ac.jp/editsec/aism/44/9.html), the short-distance law of [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557) for uniform random permutations, and the [uniform-host pattern theorem](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md). The [withdrawn preprint](https://arxiv.org/abs/2601.13194) is not an input. Searches on 2026-12-12 for high-dimensional permutons, repeated and distinct patterns, Poisson collisions and rank supports did not identify a prior version of (2)–(8) in this scope. We do not assert priority.

Run python3 -I -B verify.py and compare replay.txt for finite diagnostics. The asymptotic statements follow from the proofs, not numerical evidence.
