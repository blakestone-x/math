# An entropy test with no bound on the modulus

**27 December 2026 · Proposed direct proof for review**

A small pin sum forces conditional residue entropies close to integer multiples of the underlying log primes, in aggregate. A congruence restriction can violate this even when every individual digit is uniform. The test allows arbitrarily deep powers, unrestricted prime sizes and an arbitrary total modulus. Its quantitative hypothesis is (1). Section 7 gives a family with a growing gain for every bridge, including on graphs with cycles.

## 1. Result

Use the Gaussian square of [Joint information](entropy-depth.md) (JI). Let $P\subseteq [0,m)^2\cap\mathbb Z[i]$, $N=m^2$, $n=|P|$, $L=\log(2n)$, $T=\log(N/n)$, and $\mathcal D=\sum_{x\in P}D_x(P)$ for distinct positive distances. Use natural logarithms. Assume $n,T$ sufficiently large with $T\le c\sqrt{\log N}$ for sufficiently small $c>0$. Fix $\epsilon>0$, $K\ge1$.

Take any finite sequence of observations. An observation at a split prime ideal $\mathfrak p$ above $p$ reveals the **next** $d\ge1$ digits on this side, continuing where we left off, starting from the least significant digit. The two sides are distinct. Each ideal may occur at most $K\log T$ times, but $d$ is arbitrary at each occurrence. Different ideals may be interleaved. For $X$ uniform on a nonempty subset of the square, put
$$
 A_j(X)=\mathsf H(\text{observation }j\mid\text{all earlier observations}),
 \qquad \ell_j=\log p_j,\qquad w_j=\min(1,\log T/\ell_j).
$$
Write $X=P$ for a uniform point in $P$. Define
$$
 \mathcal F(X)=\sum_j w_j\,\operatorname{dist}(A_j(X),\ell_j\mathbb Z).
$$
Our claim is
$$
 \boxed{\quad
   \mathcal F(P)\ge\epsilon T
   \quad\Longrightarrow\quad
   \mathcal D\gg_{\epsilon,K} n^2\sqrt{\frac{T}{L\log T}} .
 \quad}                                                                     \tag{1}
$$
One ordering witnessing the hypothesis suffices. The implicit constant is independent of that ordering, all depths, and all primes. For single digits the distance in the sum is $\min(A_j,\ell_j-A_j)$. For $p_j\le T^a$ the weights are bounded below by $1/\max(1,a)$.

The proof uses JI §§2–3 and its local sieve and cluster inputs in §5. It requires no general distance or pinned-distance theorem from the recent preprints. In particular we do not assume the conditional graph or box reductions elsewhere in this repository.

## 2. Clusters with a fixed error allowance

Fix $0<\eta<1/4$ and put $B=\lambda T/\log T$, $b=C_\eta B$, with $C_\eta$ sufficiently large. For every fixed $0<\lambda\le1$, if
$$
                       \mathcal D\le c_\eta n^2\sqrt{B/L},                   \tag{2}
$$
then all but at most $\eta n$ points lie in a union $P_*$ as in JI (8), with a common reference $Z$. All constants in the bounds $O(b)$ can be taken independent of $\lambda$ once $\eta$ is fixed. The required starting size of $T$ may depend on $\lambda$.

Here are the changes of parameters in JI §5. Keep $\alpha$, $Y_0$, the moment order, tests and caps there. The argument for the first version of [the middle sieve](../pin-scales/sparse-middle.md) §5 applies since $T^{1-\alpha/16}\le B\le T$, $b=o(T)$, and $T^{1-\alpha/2}+\sqrt T\log T=o(b)$. Thus JI (12) holds and $\Omega\gg\sqrt{B/L}$ with $\Omega_h/\Omega\ll T$. Use a small fixed loss budget $\sigma>0$ in units of $\Omega n^2$. The light-order loss at cutoff $b$ is $O(B/b)$ by the score comparison and Markov. Groups of size below five cost $O(c_\eta)$ in these units by (2) and the bounded number of groups per pin and length. Make their combined loss less than $\sigma$ by the choices of $C_\eta,c_\eta$. All other losses in obtaining the two rotations are $o(1)$ in these units. In particular the height iteration starts at $50T$, contracts with an additive $O(b)$ term, and its pair-count errors times the product ratio tend to zero since $b\gg\log T$ and the log list sizes are between a constant times $b$ and $T/2$.

Take $\sigma$ sufficiently small in terms of $\eta$. The greedy removal in JI §5 works while the unused mass is at least $\eta/2$, since JI (12) on the corresponding product gives at least $(0.4\eta-o(1))\Omega n^2$ passing weight. It yields at most $e^{O(b)}$ clusters of sizes $\ge ne^{-O(b)}$, each with difference set size $\le ne^{O(b)}$. Pigeonholing a fixed fraction of order $\eta$ changes the log estimates by at most $O_\eta(1)$. For these clusters use the good-pair threshold $n^2e^{-C_3 b}$ of JI with $C_3$ large. Its sum over bad products and all rotation pairs costs $o(1)$ in the same units, by $b=o(T)$ and $\Omega_h/\Omega\ll T$. Thus bad products have passing weight at most $(\sigma+o(1))\Omega n^2$. Summing JI (12) row by row costs $o(1)$ more, since the Hölder factor is $e^{O(b/T)}$. Their ordinary normalized area is at most $(\sigma+o(1))/0.8$. A reference row therefore misses at most $\eta/2$ of the original mass among the clusters. Its good partners have the comparisons in JI (8), proving the assertion. No list of observations was used here.

## 3. Comparing observations on the clusters

First expose all the individual digits within each observation. If $a_i$ is the conditional entropy of a digit at $p$, JI (4) gives $\min(a_i,\log p-a_i)\ll e_i\log p$ where $e_i$ is its mean entropy growth under independent differencing. Distance to the lattice $\ell_j\mathbb Z$ is subadditive. Applying JI (5) to $Z$ therefore gives
$$
 \mathcal F(Z)\ll (\log T)\sum_i e_i(Z)
          \le (\log T)\log(|Z-Z|/|Z|)\ll b\log T .                           \tag{3}
$$
Interleaving causes no problem. At each digit the two earlier input histories specify the incoming borrow for subtraction on that side. After the last digit the full label is a residue modulo a product of prime powers. These are precisely the two properties needed in JI (5). The same argument for two inputs at the observation level gives
$$
      \sum_j |A_j(Y)-A_j(Z)|\le 2\log\frac{|Y-Z|}{\sqrt{|Y||Z|}}              \tag{4}
$$
for arbitrary nonempty finite Gaussian sets. Indeed, after conditioning on both preceding input histories, the current difference is subtraction modulo $p^d$ up to translation. Its entropy is at least the larger of the two conditional entropies. The residual entropy of the actual difference after all observations dominates the average of the two residual entropies, by conditioning further on either input.

For a nonzero Gaussian integer $r$, the following version of JI (7) allows repeated visits to an ideal:
$$
             \sum_j |A_j(rY)-A_j(Y)|\le 2 K(\log T)\log |r|^2 .               \tag{5}
$$
Given the original earlier observations, multiplication on the next $d$ digits is an affine map modulo $p^d$ with fibers of size at most $p^{v_{\mathfrak p}(r)}$. The scaled earlier observations are functions of the originals. Thus the positive decrease in an increment is at most $v_{\mathfrak p}(r)\log p$. Sum over visits to each ideal and then over ideals. The sum of increases cannot exceed the sum of decreases since the complete scaled record is a function of the original record. This proves (5). In particular when a very deep power is revealed all at once its full depth never enters this cost.

Apply (4) to $r_s Y_s,t_s Z$ in JI (8) and (5) to each input. We find
$$
              \sum_j |A_j(Y_s)-A_j(Z)|\ll_K b\log T .
$$
The increments on $P_*$ equal their weighted averages on the disjoint clusters plus nonnegative conditional mutual informations with the cluster index, summing to at most its entropy $O(b)$. Since distance to a fixed lattice is 1-Lipschitz and each $w_j\le1$, (3) now yields
$$
                             \mathcal F(P_*)\ll_K b\log T.                   \tag{6}
$$

## 4. Restoring points without paying for the modulus

The following estimate applies even to sequences with more visits per ideal. If $|P_*|=(1-\zeta)n$, $0\le\zeta\le1/2$, then
$$
                      \sum_j |A_j(P)-A_j(P_*)|\ll \zeta T+1.                 \tag{7}
$$
Suppose $\zeta>0$ and let $E=P\setminus P_*$. Refine to individual digits, which can only increase the left side by the triangle inequality. At each digit,
$$
 a_i(P)=(1-\zeta)a_i(P_*)+\zeta a_i(E)+u_i,\qquad
                       u_i\ge0,\quad \sum_i u_i\le\log 2,
$$
by the chain rule for information about membership.

Take the longest prefix of ideal norm $D\le N$. Every fiber of a projection of norm $D$ is a translated square lattice of spacing $\sqrt D$, since Gaussian ideals are principal. It contains $O(1+N/D)$ sites. Thus for $X=P_*,E$, on this prefix,
$$
           \sum_i(\log p_i-a_i(X))=\log D-\mathsf H(X\bmod\mathfrak q)
                     \le T+\log(n/|X|)+O(1)
$$
where $\mathfrak q$ is the prefix ideal. Compare the two increment sequences by subtracting their deficits from the same $\log p_i$. The mixture formula bounds the absolute difference sum for $P,P_*$ on the prefix by $2\zeta T+O(1)$, using $\zeta\log(1/\zeta)=O(1)$.

If there is another digit, the prefix **through** it has fibers of size $O(1)$. Cumulative entropies of $P,P_*$ through that digit differ by $O(1)$ because they are $\log n+O(1)$ and $\log |P_*|+O(1)$. Subtract the previous prefixes to bound the difference at the crossing digit by $2\zeta T+O(1)$. Every later increment together contributes only $O(1)$ for either input. This proves (7), including when the first digit already crosses.

## 5. Conclusion

Assume (2). Equations (6)–(7) give
$$
             \mathcal F(P)\le C_0(\eta T+1)+C_{K,\eta}\lambda T .
$$
First fix $\eta$ small in terms of $\epsilon$, then fix $\lambda$ small in terms of $K,\eta,\epsilon$. This contradicts $\mathcal F(P)\ge\epsilon T$ for sufficiently large $T$. Substituting $B=\lambda T/\log T$ in (2) proves (1).

The same $P_*$ works simultaneously for all eligible sequences. No union bound over orderings is needed. The argument does not imply that the hypothesis survives restriction to every fixed fraction of a general $P$. That additional property is verified separately in the example below.

## 6. Inert and ramified primes

The test (1) also permits observations at **all Gaussian prime ideals**, with exactly the same weights and distance to $\ell_j\mathbb Z$, $\ell_j=\log p_j$. At an inert prime each visit reveals the next $d$ full layers modulo powers of $p$, with both real and imaginary coordinates. At the ramified prime use powers of $1+i$ with binary residue digits. The bound on visits is still per prime ideal.

Here are the details. In (3) refine each inert layer into two $\mathbb F_p$ digits in real then imaginary order. The incoming borrows for the two components are determined separately, so JI (4)–(5) apply digit by digit. At $1+i$ choose representatives $0,1$. Subtraction on the next digit is subtraction in $\mathbb F_2$ up to a translation determined by the lower digits. For (4) use the additive quotient $\mathbb Z[i]/\mathfrak p^d$ on each visit. For (5) write the input locally as $y_0+\pi^h z$ with $h$ previously observed layers and $\pi$ a generator of $\mathfrak p$. Given the original history, the next scaled observation is $rz+c'$ modulo $\mathfrak p^d$ for a known $c'$. Its fiber size on $z$ is
$$
                 (\mathrm N\mathfrak p)^{\min(d,v_{\mathfrak p}(r))}.
$$
Thus each decrease costs at most $v_{\mathfrak p}(r)\log\mathrm N\mathfrak p$, exactly the norm charge needed in (5). In (7) take prefixes of whole observations, without refining to individual digits. Each prefix is still a projection modulo an ideal and each increment has capacity $d\log\mathrm N\mathfrak p$. Use this capacity in the deficit calculation, and handle the single crossing observation by subtraction as before. This proves the extension.

## 7. Restrictions invisible on every proper subset of the local digits

Take the product $Q=\prod_{p\in\mathcal P}p^{k_p}$ over all odd primes in $[R,2R]$, or just the split ones or just the inert ones. Use arbitrary positive exponents and put $M=\sum_{p\in\mathcal P}\log p\asymp R$ by the prime number theorem in fixed progressions. The sum defining $M$ omits multiplicities. Take $m$ a multiple of $Q$ with $M\le(c/4)\sqrt{\log N}$, for instance $m=Q\lceil e^{R^3}\rceil$ for large $R$. Fix $\beta,\rho>0$ with $\rho<1-\beta<1$. For each $p$ choose **any** set $S_p$ of at most $p^{2k_p-\beta}$ local labels modulo $p^{k_p}$ in $\mathbb Z[i]$. Require only
$$
        P\bmod p^{k_p}\subseteq S_p\quad(p\in\mathcal P),\qquad
        T\le (1-\rho) M.                                                     \tag{8}
$$
There is no independence or comparable-fiber condition on $P$. It may even be exponentially sparse among the allowed sites. Under (8), for every fixed positive fraction $P'$ of $P$ or larger,
$$
 \sum_{x\in P'}D_x(P')\gg n^2\sqrt{\frac{M}{L\log M}} .                        \tag{9}
$$

Indeed $T'=\log(N/|P'|)$ lies between $\beta M$ and $(1-\rho)M+O(1)$ by exact residue counting and (8). Reveal each entire prime power in one observation if inert or two consecutive observations, one per side, if split. Let $H_p$ be the total conditional entropy of these observations. Writing $\ell=\log p$ locally,
$$
 H_p\le (2k_p-\beta)\ell,\qquad \sum_p H_p\ge 2\log Q-T'.
$$
The second estimate uses the fiber bound $N/Q^2$ for the complete record. Hence with $x_p=(H_p-(2k_p-1)\ell)_+$ we have $\sum x_p\ge\rho M-O(1)$. The sum of distances to $\ell\mathbb Z$ at this prime is at least $\operatorname{dist}(H_p,\ell\mathbb Z)\ge\min(1,\beta/(1-\beta))x_p$. Since $\log T'/\log p\to1$ uniformly, this proves the score hypothesis. Apply (1).

A concrete example takes $s_p=\lfloor p^{2/3}\rfloor$, $k_p=\lfloor p^{1/3}\rfloor$ and requires that the **sum of all $2k_p$ ordinary base-$p$ digits of the two integer coordinates modulo $p^{k_p}$**, reduced modulo $p$, belong to $\{0,\ldots,s_p-1\}$. With $P$ all allowed sites, every proper subset of these digits at a given prime has uniform joint law. Whatever the values of all other digits, the last missing digit has exactly $s_p$ choices. The local count is $p^{2k_p-1}s_p$, giving $T=(1/3+o(1))M$. Thus (8) holds, for example with $\beta=1/4,\rho=1/2$. The depths grow faster than $\log T$. At split primes the ordinary coordinate digits used to **describe** the sets need not be the split digits used in the proof. Only the size of the complete local set matters.

This example also has small additive doubling relative to its density loss. Under addition the digit sum modulo $p$ is the sum of the two original digit sums plus the incoming carries at the noninitial digits. Those carries total at most $2(k_p-1)$. The resulting interval thus has at most $2s_p-1+2(k_p-1)\le3s_p$ residues for large $R$. Count sites in the doubled square using the Chinese remainder theorem. This gives
$$
              |P+P|\le 4\cdot3^{|\mathcal P|}n
                             =n\exp(O(T/\log T)).
$$
In particular $E(P)\ge n^4/|P+P|$ by Cauchy–Schwarz, ruling out an energy saving $E(P)\le n^3e^{-aT}$ for any fixed $a>0$ in this example. This observation concerns that particular sufficient condition only.

For a fixed connected simple graph with $v$ vertices and $h$ bridges the [assembly argument](../pin-scales/graphs.md) applied to (9) gives
$$
             |\mathcal D_G(P)|\gg_G n^{v-1}
                        \left(\frac{M}{L\log M}\right)^{h/2}.                \tag{10}
$$
Here one counts labeled edge-length vectors of injective drawings. Trees use the preceding pinned estimates. For graphs with cycles we supply the rooted bridgeless input directly in [Unequal endpoints §§3–4](unequal-endpoints.md), since here $m=n^{1/2+o(1)}$. No general rooted conjecture is needed. We used (8) to ensure the estimate on every fixed positive fraction. Nothing here settles the unrestricted planar questions.

## 8. Matching order of the energy deficit

For every $P$ satisfying (8) we also have
$
                \log\frac{n^3}{E(P)}\gg_{\beta,\rho}\frac{M}{\log M}.          \tag{11}
$
Consequently the explicit digit-sum example has deficit $\Theta(M/\log M)$. This gives a second route to (9), independent of the comparison of different clusters, by using [the intermediate-prime theorem](../pin-scales/sparse-middle.md) (1). Indeed (11) persists for $P'$ by the same proof with $\rho/2$ for large $R$, and $M/\log M$ eventually dominates every fixed power $T^{1-c_1}$ with $c_1>0$.

To prove (11), write $D=\log(n^3/E(P))\ge0$ and $\delta=e^{-D}/2$. For the difference multiplicities $r(t)$, take the edges $(x,y)$ of $P\times P$ where $r(x-y)\ge\delta n$. The other differences contribute at most $\delta n^3$ to $\sum r(t)^2=E(P)$, so there are at least $\delta n^2$ edges. Their differences range over at most $n/\delta$ values.

Use the degree and common-neighbor argument of [two rotations §4](../pin-fibers/sparse-structure.md) on this graph. Its first part uses just the edge count. It gives sets $U,Y$ of at least $\delta n/8$ vertices each, with $\gg\delta^6 n^2$ walks of length three between each $u\in U,y\in Y$. The alternating sum of the three edge differences (oriented from left to right) equals $u-y$. For fixed endpoints the first and last differences recover the intermediate vertices. Choosing one pair per difference therefore gives $|U-Y|\ll n\delta^{-9}$. The difference triangle inequality gives $|Y-Y|\le |U-Y|^2/|U|$, so
$
               \log(n/|Y|)+\log(|Y-Y|/|Y|)\ll D+1 .
$

If $D\ge c_2 M$ for a fixed small $c_2$ we are done. Otherwise take $c_2$ small enough that $T_Y\le (1-\rho/2)M$ for large $R$. Apply the entropy calculation in §7 directly to $Y$ with $T_Y$ in the weights. It gives $\mathcal F(Y)\gg_{\beta,\rho}M$ using only the support and fiber sizes. But the first inequality of (3), which holds for any set in place of $Z$, gives $\mathcal F(Y)\ll (D+1)\log M$ by the preceding difference-set estimate. This proves (11). For this energy conclusion and its matching example we only need $Q\mid m$ and the local size and density conditions in (8). The large-square condition on $M/\sqrt{\log N}$ is used for the distance estimates.

[Finite checks](check_block_entropy.py) · [Recorded output](block-entropy-results.txt)
