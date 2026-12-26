# Sharp intrinsic-clock concentration for Poisson multiwalker cover, Poisson limit at high degree, and necessity of a clock condition

**Verification update (26 December 2026):** two independent internal mathematical audits passed. Original audited source SHA256 `1a0cd57eb7adf35b29cca6056d27d26354f163a94c86dd1020786337594b21e3`; editorial status/credit only, proof unchanged. External validation and comprehensive priority provisional.

Status: independently derived candidate, not externally reviewed, not claimed to answer calendar-time Conjecture 8.5 on **all unweighted** vertex-transitive graphs.

Primary source: I. Benjamini and J. Hermon, Rapid social connectivity, Electron. J. Probab. 24 (2019), no. 32, DOI 10.1214/19-EJP294. Published p29 and arXiv:1608.07621v5, p31, Open Problem 8.4 defines $\tau_2$ as the first time all vertices have been visited by independent initially stationary Poisson walkers, and asks comparability with other times; Conjecture 8.5 asks $\tau_2/E\tau_2\to1$ along all vertex-transitive graphs. Their model is unweighted lazy simple random walk; we prove a sharp universal result in the deterministic intrinsic clock given by expected range, a calendar-time result in the high-degree regime, and an obstruction on the broader class of transitive weighted kernels. Their exact other Open8.9 giant result is already in the repository and is not claimed here. The Poisson model has probability $e^{-n}$ of no walkers, making literal unconditional $E\tau_2$ infinite. All expectation or calendar-time normalizations below use the natural conditioning on at least one walker (equivalently any harmless finite value assigned on that asymptotically negligible event); all distributional assertions can be interpreted on the extended line with $\tau_2=\infty$ there.

Prior screening December 26 2026: direct original PDF https://arxiv.org/pdf/1608.07621v5 p31; published p29 https://projecteuclid.org/journals/electronic-journal-of-probability/volume-24/issue-none/Rapid-social-connectivity/10.1214/19-EJP294.pdf#page=29. Exact source-ID repo search gives continuous giant Open8.9 only. Conventional exact-author/8.4/8.5/Poisson stationary multiple walkers/cover concentration searches found related Aldous--Fill §6.4.1, multiple-walk cover-time bounds (arXiv2104.00665), and single-walk transitive-cover concentration, not the intrinsic theorem below. Source's Proposition5.4 uses Poisson path overlap for isolated walkers; credit that standard mechanism, not a novelty claim for Poisson thinning. Specialist coverage remains incomplete; priority provisional.

## 1. General transitive chain theorem

Let $V$ be finite, $|V|=n$, and $P$ an irreducible transition kernel invariant under a transitive permutation group. No reversibility, laziness or graph restriction is required. The uniform probability $\pi$ is stationary by transitivity (column sums equal, and their sum is $n$). Put independent Pois$(\lambda)$ walkers at every vertex, with a fixed $\lambda>0$. Let each independently follow $P$. Write $R_t=E_\pi |S_t|$, where $S_t=\{X_0,\ldots,X_t\}$ is a single walk range. Its mean is the same from every vertex. Let $U_t$ be the number of unvisited vertices by the walkers, and $\tau=\inf\{t:U_t=0\}$.

For each $x$, the intensity of trajectories visiting $x$ is $\lambda R_t$ by transitivity and total range counting; hence
\[
 E U_t=n e^{-\lambda R_t}.
\]
For any $x,y$ define
\[
 I_{xy}=\sum_z P_z(x,y\in S_t).
\]
It satisfies $0\le I_{xy}\le R_t$ and, for fixed $x$,
\[
 \sum_y I_{xy}=E_\pi |S_t|^2.
\]
The latter holds because the sum on the left is independent of $x$ and summing over both $x,y$ gives $n E_\pi |S_t|^2$. The exact Poisson void identity gives, for distinct $x,y$,
\[
 \Pr(x,y\text{ unvisited})=e^{-2\lambda R_t+\lambda I_{xy}}.
\]

## 2. Uniform range second moment

The first-visit count $T_x=\inf\{j:X_j=x\}$. For each path, ordering the two distinct first visits yields
\[
 |S_t|(|S_t|-1)
 \le 2\sum_{x:T_x\le t}|\,\{X_{T_x+1},\ldots,X_t\}\setminus\{x\}\,|.
\]
By the strong Markov property and transitivity, each term's conditional expected value given $\mathcal F_{T_x}$ on $T_x\le t$ is at most $R_t-1$. Thus
\[
 E|S_t|^2\le (2R_t-1)R_t.
\]
No independence of distinct ranges is asserted.

Convexity gives $e^{\lambda u}-1\le u(e^{\lambda R_t}-1)/R_t$ for $0\le u\le R_t$. Including diagonal terms $I_{xx}=R_t$, the exact variance identity, valid also diagonally, implies
\[
 \frac{\operatorname{Var} U_t}{(EU_t)^2}
 =\frac1{n^2}\sum_{x,y}(e^{\lambda I_{xy}}-1)
 \le \frac{(2R_t-1)(e^{\lambda R_t}-1)}n.
\]
Consequently, for every integer $t\ge0$,
\[
 \Pr(\tau>t)\le n e^{-\lambda R_t},\qquad
 \Pr(\tau\le t)\le \frac{(2R_t-1)(e^{\lambda R_t}-1)}n.
\tag{1}
\]
The bounds are unconditional, so the first includes the no-walker event. Conditioning on nonempty population divides upper bounds by $1-e^{-\lambda n}$.

Since $R_0=1$, $R_t\uparrow n$ (finite irreducibility) and $0\le R_{t+1}-R_t\le1$, deterministic inverse-clock times are well-defined for levels between 1 and $n$. On nonempty population $\tau<\infty$ a.s. By choosing the last integer with $\lambda R_t\le b$ for a lower tail and the first integer with $\lambda R_t\ge b$ for an upper tail, and accounting for a possible jump of size at most $\lambda$, (1) proves:
\[
 \lambda R_\tau=\log n+O_P(\log\log n)
\]
uniformly over all transitive finite chains. More precisely, for fixed $\lambda>0$ and $s\ge0$ (levels within range),
\[
 \Pr(\lambda R_\tau<\log n-\log\log n-s\mid N>0)\le C_\lambda e^{-s},
\]
\[
 \Pr(\lambda R_\tau>\log n+s+\lambda\mid N>0)\le C_\lambda e^{-s}.
\]
Indeed the first follows at the last admissible integer with level at most the lower endpoint, using $R_t\le (\log n)/\lambda$; the second at first level $\ge\log n+s$, at most $\log n+s+\lambda$. Thus $\lambda R_\tau/\log n\to1$ in probability, with logarithmic correction only on lower side. Integration of these bounds, splitting larger $s$ beyond available levels trivially, also yields
\[
 E[|\lambda R_\tau-\log n|\mid N>0]=O_\lambda(\log\log n).
\]
This is an all-kernel sharp intrinsic-time analogue of the $\tau_2$ part of source Conj8.5, not its full calendar-time statement.

## 3. General Poisson uncovered-site criterion

Suppose a sequence of such kernels and integers $t_n$ has $\lambda R_{t_n}-\log n\to w\in\mathbb R$ and
\[
 M_n:=\max_{x\ne y}I_{xy}=o(\log n).
\tag{2}
\]
Then $U_{t_n}\Rightarrow\operatorname{Pois}(e^{-w})$ and
\[
 \Pr(\tau\le t_n)\to\exp(-e^{-w}).
\tag{3}
\]

For each fixed $k\ge2$ distinct $x_1,\ldots,x_k$, the measure (without factor $\lambda$) of paths hitting their union lies between $kR_t-\sum_{i<j}I_{x_ix_j}$ and $kR_t$, by elementary two-term inclusion/exclusion. Let $B=\lambda\sum_{i<j}I_{x_ix_j}$ and $K=\lambda\binom k2 M_n=o(\log n)$. The probability all $k$ are unvisited is between $e^{-k\lambda R_t}$ and $e^{-k\lambda R_t+B}$; $0\le B\le K$. Averaging over uniform ordered distinct $k$-tuples, using the row-sum and range second moment,
\[
 E B\le\lambda\binom k2 \frac{2R_t^2}{n-1}.
\]
The inequality $e^B-1\le B e^{K}$ (mean-value theorem) gives $E(e^B-1)=O_k(n^{-1+o(1)}\log^2 n)=o(1)$. The factorial moment for $k$ is thus $(n)_k e^{-k\lambda R_t}(1+o(1))\to e^{-kw}$. The same holds for $k=1$ exactly. The factorial-moment method proves Poisson convergence: first-moment tightness; bounded higher moments yield uniform integrability at each fixed moment; any subsequential integer-valued law has Poisson moments, which determine it by the finite exponential moment of the Poisson law (or factorial-moment Bonferroni bounds). In particular probability zero converges, proving (3). Conditioning on nonempty population changes all probabilities by at most a vanishing $O(e^{-\lambda n})$.

The dependence criterion is a sufficient one, not an assertion that every transitive graph satisfies it.

## 4. High-degree simple graphs, including physical-time concentration

Now let $G_n$ be connected simple vertex-transitive $d_n$-regular graphs with $d_n/\log n\to\infty$, and use the source lazy kernel $P=(I+Q)/2$. For nonlazy $Q$, every entry of $Q^j$ for $j\ge1$ is at most $1/d_n$: this holds for $j=1$ and is preserved by left multiplication by a stochastic matrix. Consequently for $x\ne y$, $P^j(x,y)\le1/d_n$ and $P_x(T_y\le t)\le t/d_n$. Ordering which of $x,y$ is first visited and applying the Markov property gives
\[
 I_{xy}\le R_t(P_x(T_y\le t)+P_y(T_x\le t))\le2 R_t t/d_n.
\]
For a nonlazy path of length $j$, pair repetition count has expectation at most $\binom{j+1}2/d_n$. Every repeated visit is counted by at least one such pair. The lazy path is a nonlazy path with a Bin$(t,1/2)$ number of moves, independent of that path. Thus
\[
 1+t/2-\frac{t^2+3t}{8d_n}\le R_t\le1+t/2,
\tag{4}
\]
since $E[J(J+1)/2]=(t^2+3t)/8$. For $t=O(\log n)$ it follows that $R_t=1+t/2+o(\log n)$. Any inverse range level $\log n/\lambda+O(\log\log n)$ lies at $t=(2/\lambda+o(1))\log n$, and general intrinsic concentration therefore gives $\tau/\log n\to2/\lambda$ in probability. Further, whenever $\lambda R_{t_n}-\log n$ has a finite limit, (2) holds, so (3) gives the exact lattice-time Gumbel profile in intrinsic centering, without replacing the true range by an unjustified first-order centering. If $d_n/\log^2 n\to\infty$, the error in (4) is $o(1)$ and $\lambda(1+t_n/2)-\log n$ can replace the exact center.

To obtain convergence of the conditional expected physical time, a direct bound suffices. Let $t_*=C_\lambda\log n$. For $t_*\le t\le d_n/4$, (4) gives $R_t\ge t/4$ for all large $n$, so $\sum_{t\ge t_*}^{\lfloor d_n/4\rfloor}n e^{-\lambda R_t}=o(1)$ when $C_\lambda$ large. To handle all larger times uniformly even if $d_n/\log n$ grows slowly, use disjoint groups of walkers and a single-walk universal heat-kernel bound as follows. A simpler complete approach uses the elementary range extension estimate below, valid for every unweighted connected regular graph.

**Universal exit-range estimate.** For every connected $d$-regular simple $n$-vertex graph, any nonempty proper set $A$ of $m<n$ vertices, from any starting vertex in $A$, the mean exit time for lazy walk is at most $C d m^2$. Proof: collapse complement to one absorbing vertex in the network with unit edges (parallel boundary edges retained). Choose a path from start to complement of length at most $m$ using only $A$ before exit. Effective resistance to complement is at most $m$. The expected exit time from start in the collapsed walk is bounded by commute time, $2|E'|R_{\mathrm{eff}}$, for nonlazy walk; internal and boundary edge counts total at most $dm$. The lazy mean is twice this, yielding at most $4dm^2$. This elementary bound alone is insufficient for summing the tail when $d$ grows, so we instead invoke a uniform-in-degree regular-graph return bound below; no tail claim rests on the exit estimate.

For simple regular graphs, the standard Oliveira--Peres return bound for lazy walks supplies a universal $p_j(x,x)\le1/n+C/\sqrt{j+1}$ (the bound holds for regular graphs with a universal constant; a self-contained spectral proof for transitive regular graphs is given next). For transitive $G_n$ we can prove it without external reliance: let $P$ lazy and $E_\eta$ project onto eigenvalues of $I-P$ in $(0,\eta]$, $0<\eta\le1$. By transitivity $\|E_\eta e_x\|^2=h$ independent of $x$, and
\[
 \sum_{y\sim x}\|E_\eta e_x-E_\eta e_y\|^2
 =4d\langle E_\eta e_x,(I-P)E_\eta e_x\rangle\le4d\eta h.
\]
Thus along each edge norm difference $\le2\sqrt{d\eta h}$, yielding correlation at least $h/2$ for vertices in the ball of radius $r=\lfloor1/(2\sqrt{d\eta})\rfloor$ (distance bound $\le\sqrt h$, inner product $h-\frac12\|\cdot\|^2$). If $r\ge1$ and less than diameter, the ball has at least $(d+1)\lfloor(r+1)/3\rfloor$ vertices by disjoint closed neighborhoods along a geodesic; also at least $d+1$. Since $\sum_y|\langle E_\eta e_x,E_\eta e_y\rangle|^2=h$ by projection, this implies $h\le C/(d(r+1))\le C\sqrt{\eta/d}$ when $r\ge1$. If $r\ge\operatorname{diam}$ then correlation all nonnegative and bounded $h/2$, contradicting the projection orthogonal to constants unless $h=0$. For $r=0$ this method yields no degree bound, but for $\eta<1/4$ we can use neighbors with small gradient: at least half of neighbors have squared difference $\le8\eta h$, hence if $\eta\le1/8$, correlation $\ge h/2$ on at least $d/2$ neighbors. Thus $h\le 8/d$. When $r=0$ i.e. $d\eta>1/4$, this yields $h\le16\sqrt{\eta/d}\le16\sqrt\eta$. For $\eta\ge1/8$ trivially $h\le1\le\sqrt8\sqrt\eta$. Therefore uniformly $h\le C\sqrt\eta$, and integrating the finite spectral distribution against $(1-\eta)^j\le e^{-j\eta}$ gives $p_j(x,x)\le1/n+C'/\sqrt{j+1}$ for all $j\ge0$.

Use first-visit decomposition:
\[
 t+1=E_\pi\sum_x\sum_{j=0}^t1_{X_j=x}
 \le R_t G_t,\qquad G_t=\sum_{j=0}^t p_j(o,o).
\]
Indeed after first visiting each $x$ by time $t$, the future expected visits to it within the interval are at most $G_t$ by the Markov property. Hence the preceding bound gives $R_t\ge c\min(\sqrt{t+1},n)$ uniformly. For $(K_\lambda\log n)^2\le t\le n^8$, the union bound tail sums $n e^{-\lambda R_t}$ to $o(1)$ when $K_\lambda$ sufficiently large, by comparison with the integral of $n e^{-c\lambda\sqrt t}$ up to $n^2$, and $n^9 e^{-c\lambda n}$ thereafter. For $t\in[d_n/4,(K_\lambda\log n)^2]$ that interval is empty or monotonicity and (4) imply $R_t\ge c d_n$ (at the integer $\lfloor d_n/4\rfloor$). The entire sum is at most $O(\log^2 n)n e^{-c\lambda d_n}=o(1)$ since $d_n/\log n\to\infty$.

For $t>n^8$, condition on at least one walker and select the first walker in an arbitrary order independently of subsequent walk paths. This walker alone suffices for an upper bound on $\tau$. For any vertex, from any start, the expected hitting time is at most $4|E|\operatorname{diam}(G)\le2n^3$ by the commute identity and path resistance (lazy factor two). A union of $n$ successive chosen-target hitting times gives a uniform expected single walker cover time $\le2 n^4$. Markov's inequality and restarting every $4n^4$ steps thus give an exponential tail at these block lengths, summable after $n^8$ with $o(1)$ total. This applies conditional on every initial walker configuration with $N>0$. All preceding union bounds are divided by the conditioning probability. 

Together these estimates prove uniform integrability of $\tau/\log n$: for a fixed sufficiently large $C_\lambda$, the sum of conditional tails over $t\ge C_\lambda\log n$ is $o(1)$. Consequently $E[\tau\mid N>0]/\log n\to2/\lambda$ and
\[
 \frac{\tau}{E[\tau\mid N>0]}\longrightarrow1
\]
in probability in this high-degree subclass of source Conj8.5. This is not the all-degree assertion.

## 5. Sharpness of intrinsic lower correction, and failure of calendar-time concentration for general transitive weighted kernels

For $m\to\infty$ integer let $M=\lfloor e^m\rfloor$, $n=mM$ vertices $(i,j)\in\mathbb Z_M\times\mathbb Z_m$. At each time, with probability $\epsilon_m=e^{-m^2}$ move to a fresh uniform vertex of the whole graph; otherwise stay in the same block and choose a fresh uniform vertex there. This irreducible doubly stochastic kernel is invariant under the product of symmetric groups acting on blocks and within blocks; it is a lazy-like weighted process, but not source unweighted lazy simple walk. Set $\lambda=1$.

The number of initially empty blocks is Bin$(M,e^{-m})$, so it tends to Poi$(1)$ and the probability all blocks are nonempty tends to $e^{-1}$. Conditional on no global refreshes up to time $t_0=m^3$, if every block has a walker, a chosen walker per block has probability at most $m(1-1/m)^{t_0}$ of failing to cover its block (each local step independent uniform). Even after multiplying by $M$ this tends to zero. The chance any walker globally refreshes by $t_0$ is at most $n\epsilon_m t_0=o(1)$. Therefore
\[
 \Pr(\tau\le t_0)\to e^{-1}.
\]
For $t_1=m^6$, global refresh remains absent with probability $1-o(1)$ by the same union bound, and a previously empty block cannot have been visited; hence $\Pr(\tau>t_1)\ge1-e^{-1}-o(1)$. Since $t_1/t_0\to\infty$, no deterministic positive scaling $a_m$ has $\tau/a_m\to1$ in probability: such convergence with the early-mass probability bounded below requires $a_m\le2t_0$ eventually, while the late-mass probability excludes this. This remains true conditioning on $N>0$. Conditional mean is finite because the irreducible finite chain covers in finite mean from every starting state.

For a single walk, on no global refresh by $t_0$, its range contains all $m$ block vertices except expected at most $m(1-1/m)^{t_0}$. Even on refresh, range is bounded by $t_0+1$, and refresh probability at most $t_0\epsilon_m$. Thus $R_{t_0}=m+o(1)$. On the event of early full cover, $R_\tau\le m+o(1)$ by monotonicity. Also $\log n=m+\log m+o(1)$ and $\log\log n=\log m+o(1)$. It follows with asymptotically at least $e^{-1}$ probability that
\[
 R_\tau\le\log n-\log\log n+o(1).
\]
Hence the universal lower correction $\log\log n$ in Section 2 cannot be replaced by $o(\log\log n)$ across all transitive kernels. This is an actual obstruction to upgrading a range-clock theorem to physical time without extra structural conditions. It is not a counterexample within the specific unweighted graph model of Benjamini--Hermon.

## Scope

The all-kernel intrinsic theorem and sharpness, sufficient Poisson criterion, and high-degree unweighted calendar-time concentration are distinct scope-accurate theorems. The general unweighted $\tau_2/E\tau_2$ claim and $\tau_1$ and SC parts of source Conjecture 8.5 remain open in this packet. The weighted counterexample does not falsify that source conjecture. All proofs are analytic and rely on elementary Poisson path counting and finite-dimensional spectral/commute identities; no Lean formalization or external review claimed.