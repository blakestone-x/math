# Moment convergence for the strong-reinforcement mesoscopic range of once-reinforced random walk

Blake Stone — January 1, 2027

## Statement

We use the notation and exact strong-reinforcement coupling of the accompanying edge-growth and occupation theorem [1]: on \(\mathbb Z^d\), \(d\ge2\), the once-reinforced random walk has edge weights \(1\) before first traversal and \(\beta\) afterwards. Write \(R_n,E_n\) for its visited vertex and traversed edge sets, \(s=n/\beta\), \(p=d/(d+1)\). Let \(B\) be the deterministic unit ball of the exponential rate-one FPP norm on \(\mathbb Z^d\), \(V=|B|\), and \(a=((d+1)/(2dV))^{1/(d+1)}\).

The accompanying theorem [1] gives convergence in probability of \(|R_n|/s^p\) to \(Va^d\), and \(|E_n|/s^p\) to \(dVa^d\), assuming \(\beta\to\infty,\ s\to\infty,\ s^{3p}\log(s+2)=o(\beta)\). Its coupling of the continuous Poisson embedding of the walk, after the first edge, with the limiting edge-growth process agrees through \(M\) further discoveries with failure probability at most
\[
 C_d M^3\log(M+1)/\beta.                                  \tag{1}
\]
It uses a pure birth edge process in intrinsic time \(t\), with rate one for each unused oriented incidence from a visited vertex, and physical clock \(S(t)=\int_0^t2k(u)\,du\), where \(k(u)\) is its number of edges at intrinsic time \(u\). The visited vertex process in intrinsic time is exactly exponential FPP with two adjacent initial infected vertices.

**Theorem.** Fix \(q>0\). Under the stronger condition
\[
 \beta\to\infty,\qquad s=n/\beta\to\infty,\qquad
 \frac{s^{(3d+q)/(d+1)}\log(s+2)}{\beta}\to0,              \tag{2}
\]
both normalized counts converge in \(L^q\), in the sense that
\[
 \mathbb E_\beta\left|\frac{|R_n|}{s^p}-Va^d\right|^q\to0,\qquad
 \mathbb E_\beta\left|\frac{|E_n|}{s^p}-dVa^d\right|^q\to0. \tag{3}
\]
In particular, taking \(q=1\),
\[
 \mathbb E_\beta |R_n|\sim
 \left(\frac{d+1}{2d}\right)^{d/(d+1)}
 V^{1/(d+1)} (n/\beta)^{d/(d+1)}.                          \tag{4}
\]

This supplies the exact expected range constant in a quantitative diverging-reinforcement regime. It does not resolve the fixed-\(\beta\) matching upper bound in Bou-Rabee–Peres [2, §9 Problem 1].

## 1. A quantitative upper tail for the limiting edge process

All the estimates in this section are for the ideal edge process of [1]. We prove constants \(C_d,c_d>0\) such that, for all sufficiently large \(s\),
\[
 \mathbb P\{k(t(s))>C_d s^p\}\le C_d\exp\{-c_d s^{1/(d+1)}\},
 \qquad t(s)=S^{-1}(s).                                  \tag{5}
\]
This uses only elementary exponential passage-time tails, not any quantitative FPP shape theorem.

In intrinsic time, the two visited seed vertices are at the origin and one uniformly selected neighbour. The first active orientation of every unused undirected edge has an independent rate-one exponential waiting time \(\xi_e\), assigned in advance; the edge is added at or before its first endpoint infection time plus \(\xi_e\). Thus FPP infection times are dominated by the sums of the independent \(\xi_e\)'s along any fixed simple path from the origin. If the path uses the initial edge, that edge costs zero, which only improves this bound.

For each lattice vertex in the box \(\|x\|_\infty\le\varepsilon t\), fix a coordinate-monotone shortest path from the origin, of length at most \(d\varepsilon t\). For \(\xi\sim{\rm Exp}(1)\), \(\mathbb E e^{\xi/2}=2\). Hence the probability that the passage time along any such path is greater than \(t/4\) is bounded by
\[
 e^{-t/8}2^{d\varepsilon t}.
\]
Choose \(\varepsilon=(32d)^{-1}\), for example, so this bound is \(e^{-c t}\). A union bound over \(O_d(t^d)\) vertices shows that all vertices of this box are infected by time \(t/4\) except on an event of probability at most \(C_de^{-c_dt}\). The probability that any edge of this deterministic box has its \(\xi_e>t/4\) is likewise at most \(C_de^{-c_dt}\). On the complement, all edges with both endpoints in this box have been added by time \(t/2\). There are at least \(c_dt^d\) such edges for all large \(t\). Consequently
\[
 S(t)\ge\int_{t/2}^t2k(u)\,du\ge t\,k(t/2)\ge c_d t^{d+1}
\]
except on an event of probability \(C_de^{-c_dt}\).

For the complementary outer estimate, suppose there is an infected vertex of \(\ell^1\) distance greater than \(C t\) from the origin by time \(t\). A simple path from one of the two seed vertices to that vertex of length at least \(Ct-1\) must have total passage time at most \(t\). Such a path can be chosen without using the initial edge, because the initial edge joins two simultaneous seed sites and any prefix up to the last visit to either seed may be discarded. Every remaining edge has independent rate-one exponential weight. For any fixed simple path of \(m\) edges, by exponential Markov,
\[
 \mathbb P\{\xi_1+\cdots+\xi_m\le t\}
 \le e^{ut}(1+u)^{-m},\qquad u>0 .
\]
There are at most \(2(2d)^m\) candidate paths of length \(m\) from the two seed sites. Choose \(u=4d\), and then \(C\) sufficiently large that summing the resulting geometric upper bound over \(m\ge Ct-1\) is at most \(C_de^{-c_dt}\). The asserted existence of a path follows from the definition of the infection process; alternatively, the same path bound excludes any arbitrarily long path of passage time \(\le t\), so the infimum defining each infection time is attained. Thus \(R(t)\) lies in a deterministic box of radius \(C_dt\) except on the stated exponentially small event, and then \(k(t)\le d|R(t)|\le C'_d t^d\).

Choose \(t=C_0 s^{1/(d+1)}\) with \(C_0\) fixed sufficiently large to ensure the lower clock bound gives \(S(t)\ge s\). With probability at least \(1-C_de^{-c_ds^{1/(d+1)}}\), both the inner clock bound and outer size bound hold. On that event \(t(s)\le t\), so \(k(t(s))\le k(t)\le C_ds^p\). This proves (5), uniformly over the finitely many initial choices of neighbour.

## 2. Coupling and deterministic discrete time

Write \(\widehat K(r)\) for the edge count of the original continuous process with independent rate-\(\beta\) exponential holding times, **including** the initial holding time. Conditioned on its first step and then resetting that first holding time to zero, [1] gives (1) for its comparison with the ideal physical clock process. The initial holding time is nonnegative, so the restored continuous count by time \(2s\) is no larger than the corresponding reset count at time \(2s\). Fix \(M=\lceil C(2s)^p\rceil\), where \(C\) is sufficiently large for (5); enlarge it slightly and add two units to accommodate the initial edge and the convention of subsequent discoveries. With \(C\) fixed, on the event of successful coupling through \(M\) further discoveries and the ideal count at time \(2s\) at most \(M\), the reset count stays at most \(M\), apart from that harmless added constant. Hence
\[
 \mathbb P_\beta\{\widehat K(2s)>M+2\}
 \le C_d M^3\log(M+1)/\beta+C_d e^{-c_ds^{1/(d+1)}} .     \tag{6}
\]

The continuous version arises from the discrete walk by an independent Poisson rate-\(\beta\) jump clock. At time \(2s\) the number of jumps has Poisson mean \(2n\), so the probability it has made fewer than \(n\) jumps is \(O(e^{-c n})\) by the elementary exponential Markov bound. Monotonicity of the edge set now gives, for suitable constants (and \(s\) large),
\[
 \mathbb P_\beta\{|E_n|>C_d s^p\}
 \le C_d\left[\frac{s^{3p}\log(s+2)}{\beta}
              +e^{-c_ds^{1/(d+1)}}+e^{-cn}\right].        \tag{7}
\]
We keep the event threshold a fixed large multiple of the mesoscopic typical size.

## 3. Uniform integrability and moments

After the first traversal, the current vertex always has at least one reinforced incident edge, so the conditional probability of discovering a new edge at any next discrete step is at most \((2d-1)/(\beta+2d-1)\le2d/\beta\). This is the elementary bound used in [2, Proposition 7.1]. Using independent uniforms to represent each conditional new-edge indicator gives stochastic domination by independent Bernoulli indicators of parameter \(2d/\beta\), once \(\beta\ge2d\). Equivalently it follows by conditional exponential-moment iteration; thus
\[
 |E_n|\preceq 1+\operatorname{Bin}(n-1,2d/\beta)=:Z .
\]
For \(t\ge0\), \(\mathbb E e^{tZ}\le\exp(t+2ds(e^t-1))\). For fixed \(q>0\), from \(z^q\le C_q e^z\) for \(z\ge0\), we have
\[
 \mathbb E_\beta[|E_n|^q;\ |E_n|>C_1s]
 \le e^{-C_1s}\mathbb E_\beta[|E_n|^q e^{|E_n|}]
 \le C_q e^{-C_1s}\mathbb E e^{2Z}
 \le C'_q e^{-c_d s}                                      \tag{8}
\]
after choosing the fixed \(C_1>2d(e^2-1)\) large enough. This is valid irrespective of how \(n\) and \(\beta\) vary.

Taking the threshold \(C_d s^p\) from (7), then on the event \(C_d s^p<|E_n|\le C_1s\) its normalized \(q\)-th power is at most \(C_1^q s^{q(1-p)}\). Equations (7)–(8) therefore yield
\[
 \begin{split}
 \mathbb E_\beta\left[(|E_n|/s^p)^q;\ |E_n|>C_ds^p\right]
 &\le C_{d,q}s^{q/(d+1)}
 \left[\frac{s^{3p}\log(s+2)}{\beta}
              +e^{-c_ds^{1/(d+1)}}+e^{-cn}\right]\\
 &\quad + C_{d,q}s^{-pq}e^{-c_ds}
 \longrightarrow0
 \end{split}                                             \tag{9}
\]
by (2). Since a connected edge set has at most one more vertex than edge, \(|R_n|\le|E_n|+1\), the same conclusion holds for the normalized vertex count outside an enlarged fixed threshold. The main theorem [1] gives convergence in probability of both normalized counts to their deterministic limits. On the bounded normalized-count event, convergence in probability and boundedness give \(L^q\) convergence for every \(q>0\); the contribution of its complement to the \(q\)-th power of the centered error vanishes by (9) and the triangle inequality for \(q\ge1\), or \(|x+y|^q\le |x|^q+|y|^q\) for \(0<q<1\). This proves (3) and (4).

The same argument works at finitely many fixed positive time multiples, with the same strengthened condition and each time's own normalization.

## Scope and references

The elementary finite-speed bounds in §1 are standard first-passage arguments; no new FPP theorem or concentration estimate is claimed. The contribution of this note is the moment transfer to the original once-reinforced walk in the explicit joint strong-reinforcement regime, using the microscopic coupling of [1]. The stronger scale (2) is sufficient, not claimed optimal. The matching expected-range exponent for fixed sufficiently large reinforcement remains open here.

[1] B. Stone, *Once-reinforced random walk at diverging reinforcement: quantitative Eden coupling, exact mesoscopic range shape and occupation profile*, January 1, 2027, accompanying manuscript (Theorems 1–2 and §3). https://github.com/blakestone-x/math/blob/e0abdfd7f10b442bfdf2e04a2f0158e74d914467/Probability/BouRabeePeres-OnceReinforcedWalk-StrongReinforcement-ExactEdenCoupling-MesoscopicShapeOccupation-20270101/paper.md

[2] A. Bou-Rabee and Y. Peres, *Once-reinforced random walk on \(\mathbb Z^d\) has range exponent at least \(d/(d+1)\)*, arXiv:2610.00090v1 (2026), Proposition 7.1 and §9 Problem 1. https://arxiv.org/abs/2610.00090v1
