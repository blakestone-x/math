# Medium-time spectral connectivity inference for imperfectly observed networks: two-sided giant-core transfer at sharp logarithmic observation scale

January 2, 2027. Mathematical proof independently cold-audited by three readers on January 2, 2027.

## 1. Source, model and exact scope

David Aldous and Xiang Li, *A framework for imperfectly observed networks*, J. Stat. Phys. (2018), DOI [10.1007/s10955-017-1838-3](https://doi.org/10.1007/s10955-017-1838-3), [author PDF](https://www.stat.berkeley.edu/~aldous/Papers/aldous_li.pdf), introduce a fixed unknown undirected weighted graph on \(n\) labeled vertices. Independently on each unordered distinct pair \(e\), one observes a Poisson process \(N_e(t)\) of rate \(w_e\ge0\). The observed weighted graph has weights \(\widehat w_e(t)=N_e(t)/t\). Zero rates are allowed. Their §1.2 explicitly envisages a bounded maximum interaction rate \(D=\max_v\sum_{u\ne v}w_{uv}=\Theta(1)\) and, in typical cases, also a positive minimum interaction rate. The medium-time regime is \(t=\Theta(1)\), as opposed to \(t\) of logarithmic order required to observe connectivity of every vertex.

The problem stated in their §1.2, printed pp. 4–5, and again at the beginning of §4.1, printed p. 15, is to infer a quantitatively connected induced subgraph on a large fraction of true vertices when a large quantitatively connected subgraph is observed. They explicitly identify the restricted Laplacian spectral gap as the desired connectivity statistic, but obtain only a weaker multicommodity-flow inference (26), pp. 15–16. The corresponding Aldous 2016 Newton Institute [slides](https://www.stat.berkeley.edu/~aldous/Talks/newton_2016.pdf), p. 11, ask for an implication from observed size \((1-\delta)n\) to true size \((1-\beta(\delta))n\). Their §4.2 is careful that this is a frequentist implication with controlled probability of a false assertion, not a conditional posterior probability.

We prove the spectral formulation in the natural bounded-maximum-rate normalization, with an exponential false-positive bound uniform in all unknown edge weights. Indeed the reverse direction first gives a stronger edge-expansion statement without any degree restriction, at **every** positive observation time. A forward direction shows that a true induced giant with positive spectral gap also produces an observed induced giant with positive spectral gap when \(t\gamma\) is of order \(\log(1/\varepsilon)\), where \(\gamma\) is the true gap and \(\varepsilon\) the additional fraction of vertices one is prepared to discard. This order is necessary even among diffuse complete weighted graphs. In fact Theorem 3 proves the sharp leading coefficient one for the forward observation threshold as the additional deletion fraction tends to zero. All statements use ordinary unnormalized Laplacians and *induced* subgraphs, not Schur complements or externally routed paths.

Let \(G[U]\) denote the induced weighted graph on \(U\). When \(|U|\ge2\), define its spectral gap and cardinality edge-expansion constant by
\[
 \lambda(U)=\min_{\substack{f:U\to\mathbb R\\\sum_{v\in U} f(v)=0,\ f\ne0}}
 \frac{\sum_{\{u,v\}\subset U}w_{uv}(f(u)-f(v))^2}{\sum_{v\in U}f(v)^2},
 \qquad
 h(U)=\min_{0<|A|\le |U|/2}\frac{w(A,U\setminus A)}{|A|}.
\]
The convention gives gap zero on disconnected graphs. A hat on \(\lambda,h,w\) indicates the observed weights \(N_e(t)/t\). The rates are fixed arbitrary deterministic numbers; probabilities are solely over the Poisson observations at a specified \(t>0\).

We will repeatedly use the elementary inequalities, for an induced graph of maximum weighted degree at most \(D\),
\[
              \frac{h(U)^2}{2D}\le\lambda(U)\le 2h(U),
              \qquad \lambda(U)\le 2D.                       \tag{1}
\]
The first inequality is the standard cardinality form of Cheeger for unnormalized weighted graph Laplacians. A short proof is included in §2. Thus the normalization in our spectral transfer is the source's maximum rate, not a lower bound on vertex degrees, nor an unknown minimum positive edge weight.

**Theorem 1 (reverse inference from an observed giant).**
Let \(n\ge3\) and integers \(s,R\) satisfy \(0\le s<R\le n/3\) and \(2s\le R\). Fix \(\gamma,t>0\). Uniformly in every underlying weighted network, with probability at least
\[
                      1-\exp(-t\gamma R/16),                 \tag{2}
\]
the following implication holds:
\[
\begin{split}
 &\exists U\subseteq V,\quad |U|\ge n-s,\quad
                  \widehat\lambda(U)\ge\gamma\\
 &\qquad\Longrightarrow\quad
 \exists W\subseteq V,\quad |W|\ge n-R+1,\quad h(W)\ge\gamma/32.
\end{split}                                                   \tag{3}
\]
In particular, if \(D=\max_v\sum_u w_{uv}>0\), on the same event the conclusion may be replaced by
\[
 \exists W,\quad |W|\ge n-R+1,\quad
                     \lambda(W)\ge\gamma^2/(2048D).           \tag{4}
\]
The conclusion concerning edge expansion in (3) has **no degree bound**. The hypothesis can alternatively be stated as \(\widehat h(U)\ge\gamma/2\), which is weaker than the displayed spectral hypothesis. The exceptional probability concerns the event that the observed hypothesis holds while the true conclusion fails, not the probability of the conclusion conditional on a rare observed event.

For instance, for \(0<\delta<1/6\) fixed and \(n\) sufficiently large, put \(s=\lfloor\delta n\rfloor\), \(R=2s+1\). Then with probability \(1-\exp(-c t\gamma\delta n)\), the observed gap condition on at least \((1-\delta)n\) vertices certifies a true induced subgraph on at least \((1-2\delta)n\) vertices with spectral gap at least \(\gamma^2/(2048D)\). In particular under the source normalization \(D=O(1)\), every fixed positive observation time and positive observed gap suffice asymptotically. This supplies an explicit \(\beta(\delta)=2\delta\) for the natural spectral version of the stated question.

**Theorem 2 (forward transfer, sharp logarithmic observation scale).**
Suppose a specified true induced graph \(G[U]\), of order \(m\ge4\), has gap \(\lambda(U)\ge\gamma>0\) and maximum internal weighted degree at most \(D\). Let \(1\le r\le m/4\) be integral. If
\[
                         t\gamma\ge32\log(em/r),              \tag{5}
\]
then with probability at least
\[
                    1-3\exp(-t\gamma r/256),                 \tag{6}
\]
there is \(W\subseteq U\) with
\[
 |W|\ge m-r+1,\qquad \widehat h(W)\ge\gamma/64,\qquad
 \max_{v\in W}\sum_{u\in W}\widehat w_{uv}(t)\le 6D,\qquad
 \widehat\lambda(W)\ge \gamma^2/(49152D).                     \tag{7}
\]
The set \(W\) may be found by peeling high observed degrees and small cuts from \(U\), or specified by existence alone. Computational cost of finding an exact minimum expansion cut is not claimed to be polynomial; the source's observation-cost model intentionally disregards such computational costs. The theorem holds as stated if \(U\) is chosen deterministically from the true graph, without knowing it from observations.

Taking \(r\) of order \(\varepsilon m\) shows that a time of order \(\gamma^{-1}\log(1/\varepsilon)\) suffices to transfer any true induced giant gap into an observed induced giant gap, with one additional arbitrarily small fixed vertex-loss fraction. This order cannot in general be reduced, even if only connectivity, instead of a positive spectral gap, is required in the observed giant. Section 5 gives the exact obstruction and a concentration proof for diffuse weights.

Neither theorem asserts the same gap constant on both induced graphs, nor resolves arbitrary unbounded-degree spectral inference in (4) without the stated normalization. The implication in (3) concerning expansion is valid in that unrestricted setting.

## 2. Elementary spectral and Poisson ingredients

For \(A\subset U\), \(a=|A|,b=|U\setminus A|\), the centered indicator trial function gives exactly
\[
                  \lambda(U)\le w(A,U\setminus A)\frac{|U|}{ab}.
                                                                  \tag{8}
\]
In particular if \(\lambda(U)\ge\gamma\) then every cut has weight at least \(\gamma ab/(a+b)\ge(\gamma/2)\min(a,b)\). Also (8) implies \(\lambda(U)\le2h(U)\).

For completeness, to prove the lower bound in (1), choose a zero-mean minimizer \(f\) and a median \(c\) of its coordinates, so that each strictly positive part \(g=(f-c)_+\) and \(k=(c-f)_+\) is supported on at most half the vertices. The coarea identity gives \(\sum_e w_e|g(u)^2-g(v)^2|\ge h(U)\sum_v g(v)^2\), with the analogous inequality for \(k\). Cauchy–Schwarz bounds its square by the product of \(\sum_e w_e(g(u)-g(v))^2\) and \(\sum_e w_e(g(u)+g(v))^2\); the latter is at most \(2D\sum_vg(v)^2\). If \(g=0\) the resulting inequality is automatic. Sum the two inequalities. Across every edge, the squared differences of \(g\) and \(k\) sum to at most the squared difference of \(f\), and their squared vertex norms sum to \(\sum_v(f(v)-c)^2\ge\sum_v f(v)^2\). This proves (1). The upper bound \(2D\) follows from \((f(u)-f(v))^2\le2f(u)^2+2f(v)^2\).

For a FIXED disjoint pair of sets \(A,B\), the observed total edge count across the cut is Poisson with mean \(t w(A,B)\). We use
\[
 \Pr(X\le\mu/2)\le e^{-\mu/8},\qquad
 \Pr(X\ge z)\le \exp[-z\log(z/\mu)+z-\mu]\quad(z\ge\mu)
                                                                  \tag{9}
\]
for \(X\sim\operatorname{Poisson}(\mu)\). These are the standard exponential moment bounds, also the method used in §2 of the source. When \(\mu=0\) the count is identically zero. For the upper tail with \(\mu\le z/4\), (9) is at most \(\exp[-z(\log4-3/4)]\le e^{-z/2}\), since the exponent worsens monotonically in \(\mu\le z\). The thresholds \(z\) need not be integer.

## 3. Reverse inference: one deterministic witness cut

Here is the decisive step. The true graph, even though unknown from observations, is deterministic. If it has no sufficiently large expanding induced graph, we can choose **a fixed true cut** before any observations. This removes the need to union bound over random observed giant sets.

Let \(h_0=\gamma/32\). Assume that no true subset of order at least \(n-R+1\) has expansion at least \(h_0\). Start with all the vertices. So long as the number \(a\) already removed is less than \(R\), the remaining induced graph has order at least \(n-R+1\ge2\), and its expansion is strictly less than \(h_0\). Choose a nonempty smaller side \(A_j\) of one such cut in the remaining graph and delete it. Thus \(|A_j|\le (n-a)/2\), and its cut weight to the vertices then left behind is less than \(h_0|A_j|\). Fix any deterministic rule for ties. Continue until for the first time at least \(R\) vertices have been removed. The process must reach this point because every step removes at least one vertex.

Put \(A=\bigcup_jA_j\), \(B=V\setminus A\), and \(a=|A|\). Just before the last deletion fewer than \(R\) vertices had been removed. Therefore
\[
                   R\le a\le(n+R)/2,\qquad
                   w(A,B)\le h_0 a.                          \tag{10}
\]
Indeed an edge of the final \(A\)–\(B\) cut is counted at the step when its endpoint in \(A\) was removed, and the other counted edges can only increase the bound. All vertices in \(A,B\) and all choices in (10) depend only on the true weights, never on the observed data.

Suppose the observed hypothesis holds for some (possibly data-dependent) \(U\) with at most \(s\) deleted vertices. Write \(A'=A\cap U\), \(B'=B\cap U\), which partition \(U\). We claim
\[
                         \min(|A'|,|B'|)\ge a/4.             \tag{11}
\]
For the first part \(|A'|\ge a-s\ge a/2\) since \(2s\le R\le a\). For the second,
\[
 \frac{|B'|}{a}\ge\frac{n-a-s}{a}
     \ge \frac{n-R-2s}{n+R}
     \ge\frac{n-2R}{n+R}\ge1/4
\]
by (10) and \(R\le n/3\). In particular both intersections are nonempty. By the gap trial function (8), or directly by the weaker observed expansion condition \(\widehat h(U)\ge\gamma/2\),
\[
 \widehat w(A,B)\ \ge\ \widehat w(A',B')\
               \ge(\gamma/2)\min(|A'|,|B'|)\
               \ge \gamma a/8.                              \tag{12}
\]
Thus existence of ANY such observed \(U\) implies the upper-tail event for the ONE fixed cut count, with threshold \(z=t\gamma a/8\) and mean \(\mu=t w(A,B)\le t\gamma a/32=z/4\). Equation (9) bounds its probability by \(\exp(-t\gamma a/16)\le\exp(-t\gamma R/16)\).

This proves (2)–(3) by contraposition, including the case of no true positive-rate edges. If the conclusion (3) holds and \(D>0\) is the full true maximum weighted degree, (1) gives (4) without any lower degree hypothesis. If \(D=0\), the observed hypothesis at \(\gamma>0\) is impossible. The implication is uniform over all true edge weights. Notice that the bound does not say that observing an extremely rare event changes a Bayesian posterior in a particular way; it is precisely the frequentist logic in §4.2 of the source.

If \(0<\delta<1/6\) is fixed and \(s=\lfloor\delta n\rfloor,\ R=2s+1\), then for all large \(n\) the integer assumptions hold. The observed domain of size at least \(n-s\) includes every subset of size at least \((1-\delta)n\), and the guaranteed true size \(n-R+1=n-2s\) is at least \((1-2\delta)n\). The exponential rate in (2) is proportional to \(t\gamma\delta n\), as claimed.

A more general tradeoff is implicit in exactly the same proof: for any \(0\le s<R\) with \(R<n-2s\), define
\[
        \kappa=\min(1-s/R,\,(n-R-2s)/(n+R))>0 .
\]
Then the lower bound in (11) is \(\kappa a\), and using \(h_0=\gamma\kappa/8\) instead of \(\gamma/32\) yields false-positive probability at most \(\exp(-t\gamma\kappa R/4)\). This allows arbitrarily small additional vertex deletion beyond the observed missing vertices, with a correspondingly weaker guaranteed expansion. The simple \(\beta(\delta)=2\delta\) choice keeps the expansion threshold bounded away from zero uniformly as \(\delta\downarrow0\).

## 4. Forward inference: all large cuts, degree trimming, then peeling

Now fix the deterministic true induced graph \(U\) in Theorem 2. Work entirely within it; write \(m=|U|\). Its maximum true degree is at most \(D\), and \(\lambda(U)\ge\gamma\) implies \(D\ge\gamma/2>0\). In particular all Poisson variables used below are internal to \(U\).

### 4.1. Every large cut survives with uniformly positive expansion

For any fixed \(A\subset U\) with \(r\le a=|A|\le m/2\), its true cut weight is at least \(\gamma a/2\) by (8). The first inequality in (9) bounds the probability that \(\widehat w(A,U\setminus A)<\gamma a/4\) by \(\exp(-t\gamma a/16)\). Count the possible sets of size \(a\) by \(\binom ma\le(em/a)^a\le(em/r)^a\). Assumption (5) then yields
\[
\begin{split}
 \Pr(\exists \text{ such failing cut})
 &\le \sum_{a=r}^{\lfloor m/2\rfloor}
        \exp\{a\log(em/r)-t\gamma a/16\}\\
 &\le \sum_{a=r}^\infty e^{-t\gamma a/32}
 \le 2e^{-t\gamma r/32}.                                    \tag{13}
\end{split}
\]
The last bound holds since \(\exp(-t\gamma/32)\le r/(em)\le1/(4e)<1/2\). On the good event, every original cut whose smaller side has at least \(r\) vertices has observed weight at least \((\gamma/4)\min(a,m-a)\). Small cuts may be bad, because isolated observed vertices are natural at constant time.

### 4.2. Control total incident mass at exceptional high-degree vertices

A naive maximum degree bound for \(m\) observed vertices at constant time is not uniform in \(m\), even if every true degree equals one. We instead bound the total weight of edges incident to high-degree vertices, at the scale of the permitted deletion budget.

Let \(d_v=\sum_{u\in U}N_{uv}(t)\) denote the observed degree **in counts**, and put
\[
        L=(e-1)tD+2\log_+\left(\frac{256m}{t\gamma r}\right),
        \qquad Q=\sum_{v\in U}(d_v-L)_+,
                                                                  \tag{14}
\]
where \(\log_+ x=\max(0,\log x)\). Then
\[
                         \Pr(Q>t\gamma r/64)
                            \le e^{-t\gamma r/256}.             \tag{15}
\]

To prove this without assuming independent vertex degrees, use the deterministic identity \(Q=\max_{S\subseteq U}\sum_{v\in S}(d_v-L)\). For fixed \(S\), the sum of degrees in counts is \(\sum_{e\subset U}a_e N_e(t)\), with \(a_e\in\{0,1,2\}\) counting the endpoints in \(S\). The Poisson exponential formula and the inequality \(e^{a/2}-1\le a(e-1)/2\) for \(0\le a\le2\) give
\[
 \mathbb E e^{\frac12\sum_{v\in S}d_v}
 =\exp\left(t\sum_e w_e(e^{a_e/2}-1)\right)
 \le\exp\left(\frac{(e-1)tD}{2}|S|\right).                      \tag{16}
\]
Every edge count used in (16) is independent; no independence of the vertex degrees is invoked. Apply Markov and sum over all \(S\), including the empty set harmlessly:
\[
 \Pr(Q>b)\le e^{-b/2}
     (1+\exp(-L/2+(e-1)tD/2))^m.
\]
By (14),
\[
 m\exp(-L/2+(e-1)tD/2)=m\min(1,t\gamma r/(256m))
                              \le t\gamma r/256.
\]
Taking \(b=t\gamma r/64\) and \(1+x\le e^x\) proves (15).

Let \(S_0=\{v:d_v>2L\}\). On the good event in (15), the total observed degree weight of these vertices is at most
\[
              t^{-1}\sum_{v\in S_0}d_v
                   \le 2Q/t\le \gamma r/32,                 \tag{17}
\]
because for \(d_v>2L\), \(d_v\le2(d_v-L)_+\). In particular \(S_0\) has fewer than \(r\) vertices: each contributes more than \(2L\) counts, and \(L\ge(e-1)tD\ge(e-1)t\gamma/2\). The exact total incident *cut* weight of \(S_0\) is no more than its sum of degrees (internal edges in the latter sum are counted twice, an innocuous overestimate).

All remaining observed degree weights within the remaining graph are at most \(2L/t\). Moreover the constants in (5) and (14) give \(2L/t\le6D\). Indeed \(t\gamma\ge1\), so
\[
 \log_+(256m/(t\gamma r))\le\log(256m/r)
         \le (\log256+1)\log(em/r).
\]
It follows from (5) that
\[
 2L/t \le 2(e-1)D+\frac{\log256+1}{8}\gamma
       \le [2(e-1)+(\log256+1)/4]D < 6 D.                    \tag{18}
\]
Thus high-degree trimming controls the cap by the actual true degree scale, not by a logarithm of the graph order.

### 4.3. Retaining an induced expanding giant

Take both good events from (13) and (15). Delete \(S_0\) first, and then, whenever the currently induced remaining graph has \(\widehat h<h_1=\gamma/64\), delete a nonempty smaller side of one witnessing cut in it. Stop if expansion reaches \(h_1\). We show the cumulative deletion can never reach \(r\).

If it did, let \(A\) be the union of all deletes at the first time \(|A|\ge r\), put \(a=|A|\), \(B=U\setminus A\). The previous deletion total was less than \(r\), because \(|S_0|<r\), and the last small cut deletes no more than half of the vertices still present. Therefore
\[
              r\le a\le(m+r)/2,\qquad
              \min(a,m-a)\ge (3/5)a,\qquad
              \min(a,m-a)\ge r .
\]
For the middle inequality use \(r\le m/4\), so \((m-r)/(m+r)\ge3/5\) in the case \(a>m/2\). For the last use \(m-a\ge(m-r)/2\ge r\). The good event (13), applied to the smaller side of this very cut, gives
\[
                 \widehat w(A,B)\ge(3\gamma/20)a.
\]
On the other hand every edge from \(A\) to \(B\) was either incident to the initially deleted \(S_0\), or counted in some later removed side's witnessing cut. Equation (17) and the later expansion threshold imply
\[
                  \widehat w(A,B)\le\gamma r/32+h_1a
                                      \le 3\gamma a/64,
\]
a contradiction. All these cuts except the fixed original ones in §4.1 may be selected adaptively from the observed graph; uniformity of (13) is exactly why this is allowed.

The process therefore terminates with fewer than \(r\) vertices deleted, since it cannot continue removing one vertex at a time indefinitely. Its remaining set \(W\) has expansion at least \(h_1\), internal observed maximum weighted degree at most \(6D\) by (18), and gap at least \(h_1^2/(12D)=\gamma^2/(49152D)\) by (1). Combining (13) and (15) gives total failure probability at most \(3e^{-t\gamma r/256}\). This proves Theorem 2.

## 5. Necessity of the logarithmic loss scale

The forward time scale cannot be improved in order as the permitted deletion fraction tends to zero. This is already seen in the simplest diffuse model, without any extra structure or degree heterogeneity.

Take the true complete graph on \(m\) vertices with every edge weight \(\gamma/m\). Its ordinary Laplacian is \(\gamma(I-\mathbf 1\mathbf 1^T/m)\), so its gap is exactly \(\gamma\) and its maximum rate is \(D=\gamma(1-1/m)\). Let \(c=t\gamma\). The observed support graph has independent Poisson edge counts of mean \(c/m\), and an edge is present exactly when its count is positive. An observed isolated vertex belongs to no connected induced subgraph of size two or more. Let \(I_m\) count such vertices. Independence of edge counts gives for distinct \(u,v\)
\[
 p_m=\Pr(u\text{ isolated})=e^{-c(m-1)/m},\qquad
 \Pr(u,v\text{ isolated})=e^{-c(2m-3)/m}=p_m^2 e^{c/m}.
\]
Consequently
\[
 \mathbb E(I_m/m)=p_m,\qquad
 \operatorname{Var}(I_m/m)\le p_m/m+p_m^2(e^{c/m}-1).
\]
For fixed \(c>0\), \(I_m/m\to e^{-c}\) in probability. Thus with high probability no connected observed induced set has more than \((1-e^{-c}+o(1))m\) vertices. If an additional loss fraction \(\varepsilon\) is to be allowed and \(t\gamma=c<\log(1/\varepsilon)\), even mere connectivity on at least \((1-\varepsilon)m\) vertices fails with probability tending to one. In this precise sense \(t\gamma\) of order at least \(\log(1/\varepsilon)\) is necessary. This matches (5) in its order as \(\varepsilon\downarrow0\), though the numerical constant and the guaranteed target spectral gap are not claimed optimal.

The same mechanism yields a moving-parameter statement: for sequences \(c_m=O(\log m)\) with \(m p_m\to\infty\), the variance divided by \((mp_m)^2\) tends to zero, since \(c_m/m\to0\). Hence \(I_m/(mp_m)\to1\) in probability. In particular when \(\varepsilon_m m\to\infty\) and \(c_m\le \log(1/\varepsilon_m)-a\) for a fixed \(a>0\), the isolation obstruction excludes connectivity on the desired fraction with probability tending to one. To see that the stated hypotheses hold, \(c_m>0\) and the bound imply \(c_m=O(\log m)\) and \(mp_m\ge e^a m\varepsilon_m\to\infty\). The reverse theorem's condition \(t\gamma R\to\infty\) and forward theorem's analogous exponential confidence also retain their exact stated finite-count meaning for moving budgets.


### 5.1 Exact leading constant of the universal forward observation threshold

The preceding sufficient constant \(32\) in (5) is convenient for a simple uniform finite inequality. In fact the sharp leading constant as the deletion fraction tends to zero is **one**, uniformly over all weighted networks in the same degree-normalized spectral formulation. More precisely:

**Theorem 3 (sharp leading threshold).** For every fixed \(\eta>0\) there exist constants \(\varepsilon_\eta>0,\ c_\eta>0,\ b_\eta>0\), depending only on \(\eta\), with the following property. In the setting of Theorem 2 write \(\varepsilon=r/m\) and suppose \(0<\varepsilon\le\varepsilon_\eta\). If
\[
                    t\gamma\ge(1+\eta)\log(m/r),              \tag{19}
\]
then with probability at least \(1-3\exp(-c_\eta t\gamma r)\) there is an observed induced \(W\subseteq U\) satisfying
\[
 |W|\ge m-r+1,\qquad
 \max_{v\in W}\sum_{u\in W}\widehat w_{uv}(t)\le20D,\qquad
 \widehat\lambda(W)\ge b_\eta\,\gamma^2/D.                    \tag{20}
\]
The constants in (20) do not depend on \(\varepsilon,m,t,\gamma,D\) or on the law of the rates. The previous diffuse complete-graph obstruction shows that the coefficient \(1+\eta\) in (19) cannot be replaced by any fixed coefficient \(1-\eta'>0\) less than one while still guaranteeing even a connected observed induced set of size \(m-r+1\) with high probability. Thus the leading observation-time coefficient is one in the universal sense with an arbitrary fixed positive multiplicative slack and a guaranteed target gap depending on that slack.

To prove the sharpened upper bound, it suffices to refine the lower-tail cut bound (13) and decrease the fixed trimming and peeling thresholds. Write \(c=t\gamma\), \(\ell=\log(m/r)\), and
\[
                    z_0=\frac{\eta}{4(1+\eta)}\in(0,1/4).
\]
Choose a number \(q=q_\eta\in(0,1/8)\) so small that
\[
  R_1=(1-z_0)-q+q\log\frac{q}{1-z_0}\ \ge 1-2z_0,
  \qquad R_2=1/2-q+q\log(2q)>0.                              \tag{21}
\]
This is possible by continuity at \(q=0\) with limit \(1-z_0\) and \(1/2\), respectively. For a fixed size \(a\in[r,m/2]\), the true cut count mean is at least \(c a(1-a/m)\) by the exact centered-indicator trial (8), rather than the cruder \(c a/2\) previously used. The exponential lower-tail estimate
\[
 \Pr(\operatorname{Poisson}(\mu)\le z)\le
              \exp(-\mu+z-z\log(z/\mu))\qquad(0<z\le\mu)
\]
applied at \(z=c q a\), whose rate worsens as the mean decreases toward \(z\), shows that failure of the cut lower bound \(\widehat w(A,U\setminus A)\ge q\gamma a\) has probability at most \(e^{-R_1 c a}\) when \(a\le z_0m\), and at most \(e^{-R_2 c a}\) when \(a> z_0m\).

For small cuts, the number of choices is at most \(e^{(1+\ell)a}\). By (19) and (21), \(R_1(1+\eta)\ge1+\eta/2\). Hence for all sufficiently large \(\ell\) depending only on \(\eta\), there is a fixed \(d_\eta>0\) such that
\[
                  R_1 - (1+\ell)/c\ge d_\eta>0 .
\]
For example \(d_\eta\) may be taken at most \(\eta/[4(1+\eta)]\) once \(\ell\ge4/\eta\). For cuts \(a>z_0m\), the number of choices is at most \(\exp(a\log(e/z_0))\). Since \(c\ge(1+\eta)\ell\), for all sufficiently large \(\ell\) this entropy term has coefficient at most \(R_2c/2\). Decrease \(d_\eta\) to at most \(R_2/2\). Thus the failing-cut probability summed over all sizes is at most
\[
               \sum_{a=r}^\infty e^{-d_\eta c a}
                        \le2e^{-d_\eta c r}                 \tag{22}
\]
once \(\ell\) is large enough that \(e^{-d_\eta c}\le1/2\). This treats both small and macroscopic sides without losing the leading constant to the factor \(1/2\) in the trial estimate.

For trimming use exactly (14)–(16), now with
\[
 L=(e-1)tD+2\log_+\left(\frac{256m}{t q\gamma r}\right),
 \qquad b=tq\gamma r/64.
\]
The same exponential moment computation gives \(\Pr(Q>b)\le e^{-tq\gamma r/256}\). On its complementary event \(S_0=\{v:d_v>2L\}\) has fewer than \(r\) vertices and contributes total observed degree weight at most \(q\gamma r/32\). The verification of its cardinality is identical since \(q<1\) and \(D\ge\gamma/2\). For \(\ell\) sufficiently large, independently of \(m\), we have \(t\gamma\ge1\) and
\[
 \log_+(256m/(tq\gamma r))\le \ell+\log(256/q)\le2\ell .
\]
Therefore \(2L/t\le2(e-1)D+8\gamma/(1+\eta)\le20D\). This is the asserted degree cap, with the small-fraction threshold choosing \(\ell\ge\log(256/q)\).

Peel with the lowered expansion threshold \(q\gamma/16\), starting from \(S_0\), just as in §4.3. If the cumulative removed set reaches size \(a\ge r\), its first overshoot satisfies \(a\le(m+r)/2\), so \(\min(a,m-a)\ge(3/5)a\) and is at least \(r\). The good cut event (22) then gives observed cut weight at least \((3/5)q\gamma a\). But (17) with the revised threshold, plus the later witness cuts, bounds the same weight by
\[
                    q\gamma r/32+q\gamma a/16
                                      \le (3/32)q\gamma a,
\]
a contradiction. The retained induced set therefore has fewer than \(r\) deletions, expansion at least \(q\gamma/16\), and maximum degree at most \(20D\). Equation (1) gives its gap at least \(q^2\gamma^2/(10240D)\). Choose \(b_\eta=q_\eta^2/10240\) and \(c_\eta=\min(d_\eta,q_\eta/256)\). The two bad-event bounds establish the asserted confidence. Every restriction on \(\ell\) involved only \(\eta\) and the chosen \(q_\eta\), so a single sufficiently small \(\varepsilon_\eta>0\) meets them all.

For the leading lower bound, fix \(0<\eta'<1\) and use the diffuse complete graph of §5 with \(t\gamma=(1-\eta')\log(m/r)\). Along any sequence \(r=r_m\ge1\), \(m\to\infty\), \(r/m\to0\), one has \(t\gamma=O(\log m)\), \(mp_m\ge m(r/m)^{1-\eta'}\ge m^{\eta'}\to\infty\), and
\[
                     \frac{mp_m}{r}\ge(m/r)^{\eta'}\to\infty .
\]
The moving-parameter variance calculation of §5 therefore gives \(I_m/r\to\infty\) in probability. No connected induced observed graph on \(m-r+1\) vertices can then exist. This includes fixed positive \(r\), so the small-deletion regime does not introduce an unmentioned concentration assumption on \(r\) itself. Conversely in (19), if \(r/m\to0\), the error bound in Theorem 3 tends to zero even for \(r=1\), since \(t\gamma r\ge(1+\eta)r\log(m/r)\to\infty\). Together these statements are the exact leading-threshold assertion in the joint limit \(m\to\infty,\ r/m\to0\). If a small real fraction \(\varepsilon>0\) is specified before \(m\to\infty\), using \(r=\lfloor\varepsilon m\rfloor\) gives the identical leading constant upon then sending \(\varepsilon\downarrow0\), since \(\log(m/r)=\log(1/\varepsilon)+o(1)\) for each fixed fraction.

No exact critical-window law at coefficient one is claimed for arbitrary networks, and the attainable target spectral gap coefficient may deteriorate as the positive slack \(\eta\downarrow0\).

## 6. Interpretation and exact boundaries

The two transfer directions address distinct statistical questions. The reverse implication exploits the existence of one deterministic true witness cut if the desired true conclusion is false. Its probability estimate is exponential in the deletion budget and requires no union bound over possible observed giant choices, nor the observation scale needed to connect all vertices. The forward direction uses a union bound over sufficiently large cuts and cannot avoid the logarithmic loss scale in general. Weighted-degree trimming is essential to deduce an ordinary Laplacian gap independent of \(n\) from expansion of the observed graph; at constant time the raw maximum observed degree need not be bounded.

In particular when the source's bounded interaction-rate normalization \(D=O(1)\) holds, our reverse conclusion is strictly positive at every fixed \(\gamma,t>0\), while the additional loss fraction can be arbitrarily small but fixed. If a true giant with gap \(\gamma\) has already been specified, the forward theorem loses only another \(\varepsilon\) fraction of that giant's vertices, and operates at \(t\) of order \(\log(1/\varepsilon)/\gamma\), independent of network order. There is no assumption of uniformity of positive edge weights, local compactness, diffuseness, regularity, graphon convergence, or a positive minimum rate. The expansion reverse result is independent even of the bounded maximum degree normalization; the spectral conversion uses that normalization explicitly.

We do not claim a statistically valid conclusion conditional on any extremely rare event, an exact critical-window law at the unit leading constant in the forward threshold, an unrestricted unbounded-degree spectral statement, a pointwise estimate of the full graph gap at constant observation time, or a polynomial-time exact minimum expansion computation. These distinctions are part of the theorem.

## 7. Prior scope and sources

The actual Aldous–Li primary author PDF [linked above](https://www.stat.berkeley.edu/~aldous/Papers/aldous_li.pdf), pp. 2, 4–5, 15–17, was inspected directly. It defines precisely the Poisson independent-edge model, explicitly identifies the maximum-rate normalization in §1.2, asks the giant connectivity inference, offers the different flow proxy §4.1 Eq. (26), and states the correct logic of frequentist false-positive control in §4.2. We credit all elementary Poisson exponential bounds to standard probability and §2 of the same source. The Cheeger inequality (1) and the centered-indicator trial are elementary standard spectral graph tools, proved for completeness and not claimed as new.

The previous repository papers are distinct, and are explicitly credited rather than re-claimed:

- *Uniform relative spectral concentration and the exact observation-time criterion for Bayesian graph Laplacians*, Dec. 24, 2026, [immutable source](https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Probability/Aldous-Bayesian-Laplacian-Spectral-Gap-Uniform-Observation-Time-20261224/paper.tex), concerns posterior concentration and full-spectrum/observation time.
- *Aldous universal frequentist spectral-gap stopping rule*, Dec. 24, 2026, [immutable source](https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Probability/Aldous-Universal-Frequentist-Spectral-Gap-Stopping-Rule-20261224/paper.tex), explicitly states in its prior-art and scope section that the stronger medium-time restricted-giant inference of Aldous–Li §4.1 is not addressed. Its stopping criterion is a different statistical problem.
- *Bayesian Laplacians: exact joint root-spectrum concentration, conditional posterior and functional Gaussian limit*, Jan. 1, 2027, [immutable source](https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Probability/Aldous-BayesianLaplacians-ExactJointRootSpectrumConcentration-ConditionalPosteriorAndFunctionalGaussianLimit-20270101/paper.md), refines the Bayesian question rather than medium-time induced-giant inference.

Fresh current direct searches (January 2, 2027) for Aldous–Li imperfectly observed networks + spectral gap + giant component connectivity, Poisson observed networks + induced expander + spectral gap transfer, and exact source wording returned the author's primary question and existing flow work, with related random-graph/percolation results but no matching universal two-direction induced-subgraph theorem. Fresh WRS raw index 14,045 title-only and AIRR 5,386 catalog title+abstract records were also searched using broad unordered model/topic intersections ('imperfect'+'network', 'Aldous'+'observed', 'Poisson'+'network'+'inference', 'spectral'+'gap'+'observed', 'connectivity'+'observed'+'network', 'giant'+'observed'), with no matching theorem found. The current public repository tree at 2118f656a6197d8f727b2500c5cfa5a2d948c582 was checked via untruncated relevant subtree listings and independent code search. This is a scoped prior check, not a claim of exhaustive world priority.

The proof is independently auditable using only the explicit cut and Poisson calculations above. Independent cold mathematical review passed for the original 27,458-byte core and the integrated sharp-leading Theorem 3 refinement, each by three independent readers. The logarithmic observation threshold is sharp in leading coefficient; no exact critical-window law is asserted.
