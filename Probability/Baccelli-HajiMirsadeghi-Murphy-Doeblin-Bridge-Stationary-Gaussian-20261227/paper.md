# Doeblin bridge layers: exact transition and stationary avoidance formulas, and a diffuse triangular stationary Gaussian law

Two independent internal mathematical/source audits passed, 27 December 2026. Priority provisional. The finite formula uses classical inclusion-exclusion and linear algebra; the asymptotic theorem is a distinct stochastic result.

## 1. Source, exact model and conclusions

François Baccelli, Mir-Omid Haji-Mirsadeghi and James T. Murphy III, *Doeblin trees*, arXiv:1811.10058, https://arxiv.org/pdf/1811.10058, §4.4 Proposition4.22 Eq(24)–(26), PDF physical pp34–35, defines the transition of bridge layer \(B_t\) and gives a recursive calculation of \(P_B(E,E')\). Immediately after Example4.23 (physical p35) the authors explicitly ask for a closed-form expression of \(P_B\) in terms of the original transition \(P\), or the stationary layer law \(\pi_B\) in terms of \(P,\pi\). Murphy's 2019 dissertation *Coupling and Unimodularity in Stationary Settings*, https://intfxdx.com/downloads/coupling-unimodularity-2019.pdf, physical p117, Example4.2.24 and following text repeat the exact question. 

Let \(S\) be finite or countable, \(o\in S\) fixed. For each time \(t\in\mathbb Z\) and state \(x\in S\), let \(F_t(x)\) be independent over all t,x, with distribution \(P(x,\cdot)\). All paths use these same random maps, so meeting at the same time merges their futures. The bridge layer is the set of points at time t reached by any path started at o at a time ≤t:
\[
 B_t=\{o\}\cup\{F_{t-1}\cdots F_{t-j}(o):j\ge1\}.
\]
It is stationary by time-shift invariance, measurable from maps before t, and satisfies \(B_{t+1}=\{o\}\cup F_t(B_t)\). For the positive recurrent irreducible aperiodic countable model, finiteness a.s. and the layer-chain theory are source results; we only require finite E,E' in the formula below. For finite S, irreducible aperiodic P is sufficient for the invariant layer law formula without requiring every subset be reachable.

**Theorem A.** For every finite \(E,E'\subset S\) containing o, on source's extended transition kernel (Eq24), the following exact nonrecursive formula holds, even for countable S:
\[
\boxed{P_B(E,E')=\sum_{A\subset E'\setminus\{o\}}(-1)^{|A|}
                 \prod_{x\in E} P(x,E'\setminus A).}
\tag{1}
\]
For finite irreducible aperiodic S, \(\pi_B\) is given by a finite determinant formula in the entries of P alone, using exact backward avoidance probabilities (Theorem B below). Its dimension is \(2^{|S|-1}-1\); this is not a polynomial-time general algorithm. The countably infinite stationary-law question is not fully answered by a finite determinant; no such claim is made.

**Theorem C (diffuse iid-destination triangular arrays).** For each row n take a finite set \(S_n\), designated \(o_n\), a strictly positive probability vector \(p^{(n)}=(p_j)\) on \(S_n\), and the original transition with **identical rows** \(P(x,j)=p_j\). The fully independent transitions condition is unchanged; identical rows are not a shared common destination for all particles. Define
\[
 S_{2,n}=\sum_j p_j^2,\quad R_n=S_{2,n}^{-1/2},
 \quad \epsilon_n=R_n\max_j p_j.
\]
Assume \(\epsilon_n\to0\) (which implies \(R_n\to\infty\)). Let \(K_n=|B_0|\) in the actual bi-infinite stationary bridge. Define \(k_n^*>0\) as the unique positive real zero of the deterministic drift function
\[
 d_n(k)=1-k+\sum_{j\ne o_n}[1-(1-p_j)^k],\qquad k\ge0.
\tag{2}
\]
Then
\[
 k_n^*/R_n\to\sqrt2,\qquad
 \boxed{\frac{K_n-k_n^*}{\sqrt{R_n}}\Rightarrow \mathcal N(0,1/(2\sqrt2)).}\tag{3}
\]
The centered convergence holds with all fixed absolute and integer signed moments; in particular
\[
 K_n/R_n\to\sqrt2\text{ in every fixed }L^q,\quad
 EK_n=k_n^*+o(\sqrt{R_n}),\quad
 \operatorname{Var}(K_n)\sim R_n/(2\sqrt2).
\]
Only convergence along the triangular size sequence is asserted; no across-row independence needed.

**Uniform example with second-order mean.** For \(|S|=m\), \(p_j=1/m\),
\[
\boxed{EK=\sqrt{2m}-7/24+o(1),\qquad
\operatorname{Var}(K)\sim\frac{\sqrt m}{2\sqrt2},\qquad
 \frac{K-\sqrt{2m}}{m^{1/4}}\Rightarrow\mathcal N(0,1/(2\sqrt2)).}
\tag{4}
\]
All centered moments of the last normalized variable converge as well. Here the error \(o(1)\) in the first equation is an actual mean correction, not just a fitted constant. No universal O(1) centering correction is claimed for nonuniform triangular p; the exact root of (2) is needed without a rate on \(\epsilon_n\).

## 2. Exact kernel and stationary law via backward avoidance

For (1), the event \(F_t(E)\cup\{o\}=E'\) requires every image in E' and each target of \(E'\setminus\{o\}\) hit at least once. Inclusion-exclusion over omitted required targets, plus independent image choices from E, gives exactly (1). This does not require any limiting transition or irreducibility. The source recurrence is credited; we simply unroll it into a finite inclusion-exclusion closed form.

**Theorem B.** Suppose S finite and P irreducible aperiodic. Put \(D=S\setminus\{o\}\) and let \(\mathcal U\) be its nonempty subsets. For \(A\in\mathcal U\), \(C\subset D\), define
\[
 Q(A,C)=\prod_{x\in C}P(x,A)\prod_{x\in S\setminus C}(1-P(x,A)).
\]
Use \(Q_*\) for the square matrix restricting C to \(\mathcal U\), and \(b(A)=Q(A,\varnothing)\). Set \(u(\varnothing)=1\), \(u(A)=0\) when \(o\in A\); for \(A\in\mathcal U\), let
\[
 u(A)=\frac{\det L_A}{\det L},\qquad L=I-Q_*,
\tag{5}
\]
where \(L_A\) is L with the column indexed by A replaced by the column b (same arbitrary enumeration for rows and columns). Then
\[
\boxed{\pi_B(E)=\sum_{C\subset E}(-1)^{|E\setminus C|}u(S\setminus C),\qquad o\in E\subset S.}\tag{6}
\]
Subsets C not containing o have zero contribution by convention. Formula applies to all E containing o, including zero-mass unreachable sets. The one-state case is trivial \(\pi_B(\{o\})=1\), no nonempty-subset matrix. The denominator in (5) is nonzero, as proved next.

For any target set A at time 0, trace its backward preimages:
\[
 A_0=A,\qquad A_{j+1}=F_{-j-1}^{-1}(A_j).
\]
Then \(B_0\cap A=\varnothing\) iff o never belongs to \(A_j\) at any j≥0. Once a preimage becomes empty it stays empty. If the preimage meets o at any step, the event fails. For finite S absorption at empty or at a set containing o occurs a.s., with geometric block tail. Indeed finite irreducible aperiodic P is primitive: for some common length \(\ell\), every state has a positive-probability \(\ell\)-step path to o. There exists a specified sequence of \(\ell\) allowed maps taking every state to o simultaneously: at backward distance r choose for each state with a positive (r+1)-step path to o one outgoing edge leading to a state with a positive r-step path, using arbitrary allowed choices for unused states. Starting from all S, this policy maps to o after \(\ell\) steps. Its finite product probability is positive by fully independent maps. In disjoint chronological blocks it occurs independently with identical positive probability. If their composition is constant o, its preimage of any set at the block's later time is either S or empty. Thus in backward testing there must have been absorption within that block (even if there was earlier entry into o). This proves \(\|Q_*^{k\ell}\|_\infty\le(1-\eta)^k\) for some \(\eta>0\), hence \(L^{-1}=\sum_{j\ge0}Q_*^j\) exists.

Independence across times means the preimage set transition from A has independent Bernoulli memberships, with probabilities \(P(x,A)\), giving Q as displayed; root-containing sets are killed. The desired avoidance probability is exactly the chance to absorb at empty before root hit. First-step equations \(u=b+Q_*u\) uniquely determine it, and (5) is Cramer's rule. Since \(u(A)=\Pr(B_0\cap A=\varnothing)\), one has \(\Pr(B_0\subset C)=u(S\setminus C)\), and standard Möbius inversion gives (6).

The same positive-probability constant-map block argument also ensures uniqueness of the forward stationary subset law: couple any two initial nonempty subsets containing o with the same maps and constant immigrants o. After a constant composition block both original starting subsets have the same final image, and all immigrants within the block have identical images in both chains; hence the full subsets agree. Future updates preserve equality. This proves geometric coupling for each finite P (no dimension-uniform rate asserted). Thus (6) indeed gives the unique stationary distribution of the extended kernel (restricted to source's realized layer state space automatically).

This is a closed finite algebraic expression in P rather than merely an iteration of source's recursion. Matrix inversion, absorbing-chain formula, Cramer's rule and inclusion-exclusion are standard prior mathematical tools. We are not claiming a new universal linear-algebra formula. The distinct representation directly encodes backward ancestry and avoids searching for a reachable subset class. Alternatively the usual Markov chain tree theorem could give a finite stationary expression from (1). For countably infinite S, the avoidance identity remains a path event but the finite geometric-block argument need not hold, and the preimage of a finite subset may be infinite. No infinite determinant or finite absorption assertion is made there.

## 3. Uniform finite-state check and exact count chain

In the identical-row case, conditional on \(K_t=k\), the k images are iid with law p, independent of the past even though the current set is random. Since o always joins the next layer, we have the exact occupancy update
\[
 K_{t+1}=1+\#\{\text{distinct nonroot colors among k iid p draws}\}.
\tag{7}
\]
It defines a Markov chain on \(1,\ldots,|S|\), with a unique invariant law by the previous argument. For uniform p on m states, writing Stirling numbers of the second kind \({k\brace j}\) with the conventional zero outside their range,
\[
 \Pr(K_{t+1}=\ell\mid K_t=k)
 =\binom{m-1}{\ell-1}
 \frac{(\ell-1)!{k\brace \ell-1}+\ell!{k\brace\ell}}{m^k}.
\tag{8}
\]
The two terms count root unused or used. The full layer distribution is uniform conditional on its size among subsets containing o by permutation symmetry on nonroot states. The backward avoidance system (5) also reduces by cardinality j of A to an \((m-1)\)-dimensional system, with
\[
 Q_*(j,\ell)=\binom{m-1}{\ell}(j/m)^\ell(1-j/m)^{m-\ell},
 \quad b(j)=(1-j/m)^m .
\]
For source Example4.23, m=3, the equations are \(19u_1-2u_2=8\) and \(-4u_1+23u_2=1\). Thus \(u_1=62/143,u_2=17/143\). Equation (6) gives exactly \((17,45,45,36)/143\) on subsets \(\{o\},\{o,1\},\{o,2\},S\), reproducing the source numerical formula by exact rational linear algebra. Our asymptotic theorem below generalizes beyond this example.

## 4. Exact conditional lost-image moments

For the triangular model in Theorem C suppress index n. All asymptotic constants may be chosen for sufficiently large n; R→∞ follows from \(S_2\le p_{\max}\), so \(\epsilon=Rp_{\max}\ge1/R\). For k draws let \(Z_j\) be the count of color j. Write \(K'=k+1-L\) from (7), where
\[
 L=Z_o+\sum_{j\ne o}(Z_j-1)_+
\]
is the number of draws lost either to the already occupied root or to a repeated nonroot color. Conditional increments \(\Delta=K'-k=1-L\). Their drift is exactly (2). Introduce a simple upper bound
\[
 C=Z_o+\sum_j\binom{Z_j}{2}.
\]
Then \(0\le L\le C\), and
\[
 0\le C-L\le \binom{Z_o}{2}+
                 \sum_{j\ne o}\binom{Z_j}{3}.
\tag{9}
\]
For a nonroot count z≥3, \(\binom z2-(z-1)=\binom{z-1}2\le\binom z3\); for z≤2 the difference is zero. Consequently, with \(S_3=\sum p_j^3\),
\[
 E(C-L\mid k)\le\binom k2 p_o^2+\binom k3 S_3.
\tag{10}
\]
Under the diffuse hypothesis, \(p_{\max}=o(1/R)\), \(S_3\le p_{\max} S_2=o(R^{-3})\), and \(p_o=o(1/R)\). Hence (10) is o(1) uniformly for k≤A R, every fixed A.

We also need global conditional moment bounds even for k much larger than typical. For any fixed positive integer q, expand \(C^q\) as a sum over q ordered indicators: root hits and coincident pairs. Remove duplicate indicators in each term. Associate a graph to the participating draw indices, marking those for which root hits are required, drawing an edge for each required equality. Each connected component of v distinct indices is either root-marked, with probability \(p_o^v\le R^{-v}\), or unmarked, necessarily v≥2, with probability \(S_v=\sum_j p_j^v\le p_{\max}^{v-2} S_2\le R^{-v}\). Here \(p_{\max}\le1/R\) always because \(\max p_j^2\le S_2\). Components use independent disjoint draws. A term with v vertices therefore has probability at most \(R^{-v}\); finitely many graph patterns depending only on q and ≤\(k^v\) assignments yield
\[
 E(C^q\mid k)\le C_q\sum_{v=1}^{2q}(k/R)^v
 \le C'_q[1+(k/R)^{2q}].
\tag{11}
\]
This covers repeated indicators, marked singleton components and components with both marks/edges. In particular all such moments of L and \(|\Delta|\) obey the same final bound up to constants. For k≤A R, moments are uniformly bounded. Equations (10)–(11) imply \(E|C-L|^2=o(1)\) uniformly in this range, by e.g. splitting on C above a fixed threshold and using the bounded fourth moment, then (10).

At \(k/R\to\rho\in[0,\infty)\),
\[
 EC=k p_o+\binom k2 S_2\to \rho^2/2=:\lambda .
\]
We also have \(\operatorname{Var}C\to\lambda\). To show: root singleton indicators independent of each other; distinct pair indicators independent unless they share a vertex; root/pair indicators independent unless the root index is an endpoint. The sum of individual variances differs from EC by at most \(k p_o^2+\binom k2 S_2^2=o(1)\). Pair-pair cross covariance in absolute value \(\le S_3+S_2^2\), with O(k³) pairs. Root-pair overlap covariance in absolute value \(\le p_o^2+p_o S_2\), with O(k²) pairs. Both totals are o(1) when k/R bounded. Thus \(EL\to\lambda\), \(EL^2\to\lambda+\lambda^2\) by (10) and L² comparison. In particular
\[
 E(\Delta^2\mid k)\to 1-\lambda+\lambda^2
\tag{12}
\]
uniformly in the sense that the errors tend to zero for all bounded k/R when evaluated at \(\lambda=(k/R)^2/2\). At the equilibrium scale \(\rho=\sqrt2\) this is exactly 1. No assumption that increments equal birth-death steps or are exactly Poisson is used.

## 5. Deterministic drift root, global restoration and stationary moments

Define d(k) on all real k≥0 by (2). It is strictly concave for each nontrivial row (\(0<p_j<1\); discard finitely many possible trivial rows under the asymptotic hypotheses), since
\[
 d''(k)=-\sum_{j\ne o}[\log(1-p_j)]^2(1-p_j)^k<0 .
\]
It starts at d(0)=1 and goes to −∞ as k→∞ for each finite row, so has a unique positive zero \(k^*\). For uniformly bounded k/R, Taylor expansion gives
\[
 d(k)=1-k p_o-\tfrac12 k(k-1)(S_2-p_o^2)
       +O((k+1)^3 S_3)=1-\tfrac12(k/R)^2+o(1).
\tag{13}
\]
To justify for real k use the third derivative in p of (1−p)^k: its absolute value on [0,pmax] bounded by \(C_A(k+1)^3\), since k≥0 and pmax→0 (the possible negative exponent ≥−3 only). This proves k*/R→√2 by concavity and evaluation at fixed constants on either side.

For k=O(R), expanding \(-\log(1-p)(1-p)^k=p+(1/2-k)p^2+O((k+1)^2p^3)\) with uniform constant yields
\[
 d'(k^*)=-p_o+(1/2-k^*)(S_2-p_o^2)+O((k^*+1)^2 S_3)
         =-\frac{\sqrt2+o(1)}R.
\tag{14}
\]
Uniformly on k≥0, \(|d''(k)|\le C S_2=C/R^2\) because pmax→0. Thus
\[
 d(k)=d'(k^*)(k-k^*)+O((k-k^*)^2/R^2)
\tag{15}
\]
globally, by the ordinary Taylor remainder on the nonnegative segment.

There is also a global one-sided restoring estimate with absolute c>0 for large rows:
\[
 (k-k^*)d(k)\le -c (k-k^*)^2/R,\qquad k\ge0.
\tag{16}
\]
For k≥k*, concavity bounds d above by its tangent and (14). For k≤k*, concavity bounds d below by the chord joining (0,1) and (k*,0), i.e. \(d(k)\ge1-k/k^*\); multiply by nonpositive k−k*, use \(k^*\asymp R\). This argument handles small k without a local drift approximation. In particular \(EL=1-d(k)\ge c(k+1)/R-C\) for some absolute C independent of row: use (14) beyond k* and trivial L≥0 before it.

Let K be stationary under the finite chain. We first bound raw scaled moments. For integer p≥1, \(K'=k+1-L\ge1\). The inequality
\[
 (k+1)^p-(k+1-L)^p\ge (k+1)^{p-1}L
\]
holds because \(1-(1-x)^p\ge x\) for \(0\le x\le1\). Also \((k+1)^p-k^p\le p(k+1)^{p-1}\). Stationarity therefore gives
\[
 0=E[(K')^p-K^p]\le E[(K+1)^{p-1}(p-E[L\mid K])].
\]
Using \(EL\ge c(K+1)/R-C\) conditionally,
\[
 E(K+1)^p\le C_p R E(K+1)^{p-1}.
\]
Induction proves \(E(K/R)^p=O_p(1)\) for every integer p. All these moments are finite in each row because S finite. Inserting into (11) gives
\[
 E|\Delta|^q=O_q(1)
\tag{17}
\]
under the stationary one-step joint law for every fixed integer q.

For \(D=K-k^*\), stationarity of \(D^2\) gives \(0=2E[Dd(K)]+E\Delta^2\). From (16)–(17), \(ED^2=O(R)\). Hence \(Y=D/\sqrt R\) is tight, and \(K/R\to\sqrt2\) in probability. Stronger, for any integer h≥1,
\[
 E |D|^{2h}=O_h(R^h).\tag{18}
\]
Indeed expand the stationary identity \(E[(D+\Delta)^{2h}-D^{2h}]=0\). The leading term \(2h E[D^{2h-1}d(K)]\le-(2hc/R)E|D|^{2h}\). The remainder is bounded by
\[
 C_h\sum_{j=2}^{2h} E(|D|^{2h-j}|\Delta|^j)
 \le C'_h \sum_{j=2}^{2h}
           (E|D|^{2h})^{(2h-j)/(2h)}
 \le C''_h(1+E|D|^{2h})^{1-1/h}
\]
using Hölder and (17); for j=2h the term is a constant. Rearrangement proves (18) (if the moment≤1 trivial). Thus Y has bounded all fixed moments; in particular the powers of any fixed order are uniformly integrable. No unstated moment hypotheses on the varying p are needed.

## 6. Stationary Gaussian identification and mean correction

Conditional on K, put \(a_R(K)=\sqrt R\,d(K)\), \(b_R(K)=E(\Delta^2\mid K)\). By (14)–(15) and (18),
\[
 a_R(K)=-\sqrt2\,Y+o_{L^1}(1).
\]
Indeed leading coefficient \(R d'(k^*)\to-\sqrt2\), and remainder \(C\sqrt R\,D^2/R^2=C Y^2/\sqrt R\) vanishes in L1. By (12), \(b_R(K)\to1\) in probability since K/R→√2. Equation (11) and the uniform scaled raw moments imply uniform integrability of \(b_R(K)\) (or Jensen with (17) at q=4), so convergence also in L1.

For every real t, stationary identity for \(f(y)=e^{ity}\) is
\[
0=R E[f(Y+\Delta/\sqrt R)-f(Y)]
 =E[f'(Y)a_R(K)+\tfrac12 f''(Y)b_R(K)]+o(1).
\tag{19}
\]
Taylor remainder bounded by \(C_t R E|\Delta|^3/R^{3/2}=O_t(R^{-1/2})\) via (17). Any subsequential limit Y∞ (tightness) must therefore satisfy
\[
 -\sqrt2\, it\,E[Y_\infty e^{itY_\infty}]
 -\tfrac12 t^2 E[e^{itY_\infty}]=0
\]
because bounded second moments allow convergence of the linear-in-Y expectation. Its characteristic function \(\phi\) is continuously differentiable (finite first moment) and satisfies \(\sqrt2\,t\phi'(t)+\frac12t^2\phi(t)=0\), \(\phi(0)=1\). On each half-line the unique continuous-at-zero solution is \(\phi(t)=\exp[-t^2/(4\sqrt2)]\). This is exactly the centered normal of variance \(1/(2\sqrt2)\). Hence the entire sequence converges, and (18) supplies all claimed moment limits. This uses the actual stationary identity, not a formal diffusion approximation or a premature interchange of time and dimension.

For uniform p on m states, \(R=\sqrt m\), \(p_o=1/m\), \(S_2=1/m\). Exact drift \(d(k)=1-k+(m-1)(1-(1-1/m)^k)\). For integer \(1\le k\le m\), expand the binomial series:
\[
 d(k)=1-\frac{k(k+1)}{2m}
       +\frac{k^3-k}{6m^2}
       +O((k+1)^4/m^3).
\tag{20}
\]
The alternating binomial terms beyond third are decreasing in magnitude for k≤m, hence first-neglected bound; also the factor (m−1)× third term contributes at most \(C(k+1)^3/m^3\). Formula near the real root similarly follows by Taylor in 1/m, or just compare integer values bracketing \(\sqrt{2m}\) at fixed additive distance; (20) there yields d sign changes and \(k^*=\sqrt{2m}+O(1)\). Let \(D_0=K-\sqrt2R\). By (3),(18) and bounded deterministic shift, \(ED_0^2/R\to1/(2\sqrt2)\), and \(EK^3/R^3\to2\sqrt2\) by raw Lp convergence. Stationarity says \(Ed(K)=0\). Substitute (20), multiply by R, and use the uniform fourth raw moment to bound the remainder by \(O(R\cdot R^4/R^6)=O(R^{-1})\). This gives
\[
 0=-\sqrt2\, E D_0-\frac{ED_0^2}{2R}-\frac{\sqrt2}{2}
     -\frac{ED_0}{2R}+\frac{EK^3-EK}{6R^3}+o(1).
\]
Here \(ED_0/R\to0\) from (18), and \(EK/R^3\to0\). Taking limits in all terms except ED0 and solving yields
\[
 ED_0\to \frac{-1/(4\sqrt2)-\sqrt2/2+2\sqrt2/6}{\sqrt2}
 =-1/8-1/6=-7/24 .
\]
This is the advertised second-order mean; the variance and centered CLT statements follow with the deterministic center shift negligible on scale \(\sqrt R=m^{1/4}\).

As a non-premise sanity check, numerical power iteration of the exact occupancy transition (8) gives expected cardinality minus \(\sqrt{2m}\) at m=3,10,30,100,300 approximately −0.31662, −0.29771, −0.29314, −0.29181, −0.29155, converging to −7/24≈−0.29167. For m=3 exact probabilities were also derived above. No float computation is used in the theorem.

## 7. Priority and scope

Original source arXiv:1811.10058 primary Eq(24) and explicit following open question directly checked, and Murphy dissertation repeats it. Baccelli–Haji-Mirsadeghi–Khaniha, *Coupling from the Past for the Null Recurrent Markov Chain*, arXiv:2203.13585, studies null recurrence, taboo and potential random measures, not these finite diffuse stationary fluctuations. Recent *Coalescence in Markov Chains*, DOI10.1007/s10959-026-01500-w, concerns possible grand couplings and coalescence structure; no exact immigration stationary Gaussian law found in conventional searches. Classical finite random mapping synchronization, inclusion-exclusion, matrix-tree/absorbing Markov chain formulas, occupancy counts, related Wright–Fisher collisions and stationary generator identification are prior tools. The actual source P_B recursion and example are prior. The finite formulas are a short direct answer to the literal expression question, not substantial new combinatorics by themselves; the main new-candidate theorem is (3)–(4) for actual stationary fully independent bridge layers. Conventional exact author/source/closed-form/occupancy immigration queries, indexed specialty search aiXiv/Hexagon/Zenodo and current exact arXiv/SauersML and broad repo queries yielded no matching full theorem; latest broad internal search at 635c7191af6b079d3f06f5eec1dc914ca3ba7d25 returned only unrelated computational-time bridge notes. These negative checks are provisional, not priority proof. No arbitrary general P asymptotic theorem, countably infinite stationary finite determinant, non-diffuse p Gaussian law, or mixing cutoff claimed. No public edits.
