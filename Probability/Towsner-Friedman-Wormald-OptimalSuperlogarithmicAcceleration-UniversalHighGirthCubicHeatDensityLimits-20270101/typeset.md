# The exact superlogarithmic time threshold for universal normalized heat-density limits of high-girth cubic graphs

Blake Stone — January 1, 2027

## Abstract

The preceding fixed-degree realization theorem shows that every reversible Markov density limit, including arbitrary admissible invisible heat-trace modes, can be realized by time-rescaled simple random walks on high-girth bipartite cubic graphs. We determine the sharp lower scale of that time rescaling. If M vertices grow without bound and all positive-time heat traces remain bounded, the per-edge acceleration a must satisfy a/log M→∞. Conversely, any arbitrarily slowly diverging function ω allows every admissible joint density/trace limit to be realized with a≤ω(M)log M, with exact time-one trace normalization and the same graph restrictions. The proof replaces each of the finitely many electrical corridors in the earlier construction by a growing number of parallel corridors, while preserving fixed degree three. A many-port Poincaré estimate and a weighted port-error estimate control all macro energies even though no individual port need become uniformly constant. All remaining eigenvalues have a gap \(\gg\log M\); their entire heat trace, including diagonal samples, disappears. This identifies a sharp superlogarithmic threshold, not merely a polynomial-order construction.

## 1. Precise result

For a finite connected simple cubic graph G, let M=|V|, H_G=3I−A_G its combinatorial Laplacian, and \(a>0\) its per-edge jump rate. Its continuous-time simple random walk has generator −aH_G and total jump rate 3a, with uniform stationary probability. Write

\[
 \mathcal G_{G,a}(t)=\operatorname{Tr} e^{-taH_G},\qquad
 k_{G,a,t}(v,w)=M(e^{-taH_G})_{v,w}.
\tag{1}
\]

The time-one normalization is \(\mathcal G_{G,a}(1)=2\). We use the positive-time sampled density-array topology for iid stationary samples, including diagonals and uniform convergence on compact time intervals as in [S, C].

Let k be any reversible kernel model of [S], with finite positive-time heat trace g(t). Let (b_j) be any multiset of nonnegative real rates with \(\sum_j e^{-tb_j}<\infty\) for every t>0. Suppose

\[
 g(1)+\sum_j e^{-b_j}=2.
\tag{2}
\]

Such pairs (visible sampled array, full trace \(g(t)+\sum_j e^{-tb_j}\)) constitute the joint limit class established by [E, S]. The same visible models include those represented by literal integrable abstract density arrays of Towsner [T], Definition 2.15, as explained in [S].

**Theorem 1 (sharp necessary and sufficient lower scale).**

(i) For any sequence of cubic graphs with \(M_n\to\infty\) and per-edge rates a_n, if the traces are bounded uniformly in n for every fixed positive t, then

\[
 {a_n\over \log M_n}\longrightarrow\infty.
\tag{3}
\]

No density convergence or irreducibility assumption is needed for this particular implication.

(ii) For every pair satisfying (2), and every function \(\omega:\mathbb N\to(0,\infty)\) with \(\omega(M)\to\infty\), there is a sequence of finite connected simple bipartite cubic graphs G_n with girth tending to infinity, \(M_n\to\infty\), and rates a_n such that

\[
 \mathcal G_{G_n,a_n}(1)=2,\qquad
 a_n\le \omega(M_n)\log M_n
\tag{4}
\]

eventually. The trace functions converge locally uniformly on (0,\infty) to \(g(t)+\sum_j e^{-tb_j}\), and all finite families of sampled density time functions, including the diagonal, converge in law in the compact-open topology to those of k.

Thus any fixed constant times \(\log M\) is insufficient, but there is no necessary faster diverging factor than an arbitrarily prescribed \(\omega(M)\to\infty\). The statement concerns the common per-edge rate; using the common total jump rate multiplies it by three and makes no difference to this threshold.

Our construction gives a more quantitative intermediate assertion.

**Theorem 2 (finite macro realization at any prescribed sublinear superlogarithmic scale).** Fix a finite irreducible reversible continuous-time generator Q on {1,…,m}, with stationary probability π. Let \(a_N^0\) be any positive real sequence with

\[
 {a_N^0\over\log N}\to\infty,\qquad {a_N^0\over N}\to0.
\tag{5}
\]

For every fixed target girth there are connected simple bipartite cubic graphs \(G_N\) of orders \(M_N/N\to1\), with that girth bound for all sufficiently large N, using rates \(a_N^0\). Their sampled array and trace converge to those of Q. If the prescribed finite chain is normalized at time one, the unique exact normalization of these graphs has rate \(a_N/a_N^0\to1\) and preserves both limits.

In particular Theorem 2 includes all slowly superlogarithmic accelerations; it makes no assertion about every possible superlinear or diffusive scale for every prescribed macro model. Theorem 1(ii) is the sharp *lower* scale statement, which is sufficient for universality.

The necessity proof is immediate: every eigenvalue of H_G is in [0,6], since the adjacency operator of any cubic graph has operator norm at most 3. Hence

\[
 \mathcal G_{G,a}(t)\ \ge\ M e^{-6at}.
\tag{6}
\]

If (3) failed, along some infinite subsequence \(a_n/\log M_n\le C<\infty\). Choose any t>0 with 6Ct<1 (if C=0 any t works). The lower bound (6) diverges on that subsequence, contradicting boundedness. This proves (i). For a sequence with local trace convergence, boundedness at every fixed positive t is automatic. We now prove the sufficient construction and then diagonalize.

## 2. Finite macro chain and many-port graph

Fix Q and π as in Theorem 2. Reversibility gives the undirected macro conductances \(c_{ij}=\pi_iq_{ij}=\pi_jq_{ji}>0\) for every positive edge, and the positive generator A=−Q has Dirichlet bilinear form on L²(π)

\[
 \mathcal E(x,y)=\sum_{i<j:c_{ij}>0}c_{ij}(x_i-x_j)(y_i-y_j).
\tag{7}
\]

Every constant below may depend on this fixed finite chain and fixed girth bound, but not on N. No assumption of rational π or rates is made.

Write \(\beta_N=a_N^0\). Choose integers \(\ell_N\to\infty\) slowly enough that

\[
 {\ell_N^2 \log N\over\beta_N}\longrightarrow0 .
\tag{8}
\]

For example take \(\ell_N=\max(1,\lfloor(\beta_N/\log N)^{1/4}\rfloor)\). In particular \(\ell_N^2/\beta_N\to0\). We abbreviate \(\ell_N=\ell\).

### 2.1. Classical block and corridor ingredients

We recall the exact elementary graph ingredients from [C]. Their construction is independent of the density-limit theory.

For every fixed desired girth \(g_0\ge4\) and every sufficiently large integer order divisible by four, there is a simple connected bipartite cubic graph of that order, girth at least g_0, whose combinatorial Laplacian spectral gap is bounded below by a fixed positive constant. Indeed Friedman's random regular graph theorem gives, on every sufficiently large even number of vertices, an absolute nonprincipal adjacency eigenvalue bound \(2\sqrt2+\varepsilon<3\) with probability tending to one. The classical fixed-length cycle distribution of Wormald (and its girth formulation in McKay–Wormald–Wysocka) gives positive limiting probability of no cycles shorter than g_0. Their intersection thus exists. Take its bipartite double cover, which is connected by the strict absolute spectral bound, preserves that Laplacian gap, and cannot decrease girth. The exact references are [F, W, MWW].

Fix once at this girth a finite connected simple bipartite cubic graph D of girth at least g_0 and remove one nonbridge edge. Its endpoints become opposite-color degree-two terminals of the connected two-terminal network D', all other vertices retaining degree three. Write r>0 for the electrical resistance of D' (every edge conductance one). For \(\ell\) copies of D' in series, joined by single edges to one another and to two external ports of opposite colors, the resistance between external ports is

\[
 R_N=(r+1)\ell+1.
\tag{9}
\]

All internal vertices become cubic; their number and their maximum distance from the starting external port are \(O(\ell)\). The series formula follows by the Dirichlet principle: prescribed terminal values x,y have minimum unscaled squared-difference energy \((x-y)^2/R_N\), achieved by harmonic extension with intermediate values between x and y. It is exact for this finite network. We call it a corridor. For example one may take D=K_{3,3} for g_0=4, where r=5/4. The high-girth proof allows any fixed gadget D for each fixed target girth.

### 2.2. Many parallel corridors and the graph-size accounting

For each state i choose a large expander block of size \(N_i=4\lfloor\pi_iN/4\rfloor\), as above. For each positive macro edge i,j define

\[
 p_{ij,N}=
 \max\left(1,\ \left\lfloor{c_{ij}NR_N\over 2\beta_N}+\tfrac12\right\rfloor\right)
\tag{10}
\]

and put p=0 when the macro conductance is zero. By (5), (9) and \(\ell\to\infty\), every p for a positive edge tends to infinity and is \(O(N\ell/\beta_N)\). A state i needs \(\sum_j p_{ij,N}\) distinct edges of its expander for the ports. This is \(o(N)\) since \(\ell/\beta_N\to0\); the block has \(3N_i/2\) original edges, so enough distinct edges exist, with no disjointness requirement on their old endpoints.

Replace every selected edge by a length-three path, making two internal degree-two ports of opposite colors. For each macro edge i,j match its p chosen subdivided edges at i to the p at j in any one-to-one fashion. For every such matched pair, connect the first-color port at i to the opposite-color port at j by one corridor of \(\ell\) gadgets, and connect the other two ports by another disjoint equal corridor. Each port is used exactly once. All edges of the final graph have unit conductance before time rescaling.

The graph is connected, simple, bipartite and exactly 3-regular. Original block vertices keep degree three. The new ports have degree three after the corridor attachments, and the serial gadget construction makes every internal vertex degree three. Simplicity follows because new vertices of distinct subdivisions and corridors are disjoint; no port is reused, and the macrograph uses no loops. Connectedness follows from expander connectedness, connected gadgets and the connected macrograph. This includes m=1 without any corridor.

The total number of ports and corridors is \(O(N\ell/\beta_N)\). The total number of corridor internal vertices is \(O(N\ell^2/\beta_N)=o(N)\) by (8). Thus the final graph order satisfies

\[
 M_N=N+O(1)+O(N\ell/\beta_N)+O(N\ell^2/\beta_N)
     =N(1+o(1)).
\tag{11}
\]

Every subdivided block and every gadget has girth at least g_0. Any simple cycle using a connector edge not contained in one such block or gadget must traverse a whole corridor between its external ports: within the corridor each connector is a cut edge of the serial network, and there is no outside exit except the two ports. A simple cycle cannot return through the same connector edge. Traversing a whole corridor requires at least \(\ell+1\) connector edges. Hence as \(\ell\to\infty\) no cycle shorter than g_0 is introduced, and the desired fixed girth holds eventually despite the growing number of corridors.

Use the rate \(\beta_N\) on every final graph edge. With the uniform law \(\mu_N\) the graph energy is exactly

\[
 \mathcal E_N(f,h)
 ={\beta_N\over M_N}\sum_{\{v,w\}\in E(G_N)}
                     (f(v)-f(w))(h(v)-h(w)).
\tag{12}
\]

In particular the aggregate coefficient that would be obtained by constant block potentials is

\[
 d_{ij,N}={2p_{ij,N}\beta_N\over M_NR_N}\ \longrightarrow\ c_{ij}.
\tag{13}
\]

This follows from (10), (11), since the nearest-integer error is at most a bounded number, and \(\beta_N/(M_NR_N)\to0\). The remainder of the proof verifies that actual low-energy functions behave this way, notwithstanding the growing number of ports.

## 3. Uniform many-port Poincaré and the micro-mode gap

Let C_i be the i-th subdivided block including its ports, but excluding all internal corridor vertices, and let \(\bar f_i\) be the unweighted mean of f on C_i. Define \(D_{C_i}(f)=\sum_{E(C_i)}|\Delta f|²\), with the analogous notation D_P on a corridor including its two external connector edges. Write \(D_N(f)=\sum_{E(G_N)}|\Delta f|²\). We claim

\[
 \sum_{v\in C_i}|f(v)-\bar f_i|²\le C D_{C_i}(f),
 \qquad
 \sum_{v\ {\rm port\ of}\ C_i}|f(v)-\bar f_i|²\le C D_{C_i}(f)
\tag{14}
\]

with constants independent of the number of subdivided edges.

To prove this, let m_i^0 be the mean over the original vertices. The expander spectral gap gives the sum of squared original-vertex deviations from m_i^0 bounded by a constant times the original-edge energy of f restricted to them. On every replaced edge, the original-endpoint difference squared is at most three times the sum of squared differences along its length-three replacement. Thus that original energy is bounded by 3D_{C_i}(f). Each new port is adjacent to a respective old endpoint; its deviation squared from m_i^0 is at most twice the squared port-to-endpoint difference plus twice the squared deviation of the old endpoint. Each original endpoint is adjacent to at most three such subdivided edges, regardless of how many were selected. Each new port has exactly one such old endpoint and each terminal replacement edge is counted once. Summing over all new ports therefore gives a constant multiple of the original deviation sum and D_{C_i}(f), with no factor involving the number of ports. The total deviation sum over C_i from m_i^0 is bounded by C D_{C_i}(f). Its own mean minimizes that sum, proving the first inequality; the second is the corresponding subset bound.

The following path estimate is also uniform for every corridor P, where u is either external port:

\[
 \sum_{v\text{ internal to }P}|f(v)|²
     \le C\ell |f(u)|²+C\ell^2D_P(f).
\tag{15}
\]

Every internal vertex can be joined to u within P by a path of at most \(C\ell\) edges, since the gadget size is fixed and the corridor length is \(\ell\). By path Cauchy–Schwarz its deviation squared from f(u) is at most \(C\ell D_P(f)\). There are \(O(\ell)\) vertices, proving (15). Constants are independent of the number of corridors.

Let \(\mathcal W_N=\{f:\bar f_i=0\ (1\le i\le m)\}\), a subspace of codimension m. On it the sum of squared values at all ports is bounded by \(C\sum_iD_{C_i}(f)\) by (14). Each port can be the chosen start of at most one corridor, since all ports are used exactly once. Summing (15) gives

\[
 \sum_P\sum_{v\ {\rm internal\ to}\ P}|f(v)|²
       \le C\ell\sum_iD_{C_i}(f)+C\ell^2\sum_PD_P(f).
\]

Together with (14) on the blocks, division by M_N yields

\[
 \|f\|_{L²(\mu_N)}²
 \le {C\ell^2\over M_N}D_N(f)
 = {C\ell^2\over\beta_N}\mathcal E_N(f,f),
 \qquad f\in\mathcal W_N .
\tag{16}
\]

The energies of C_i and P partition the graph edge sum, even though external ports lie in blocks; connector edges are assigned to their corridors only. Min–max on the codimension-m subspace implies for the sorted graph eigenvalues \(\lambda_{N,1},\ldots,\lambda_{N,M_N}\),

\[
 \lambda_{N,j}\ \ge\ c_0{\beta_N\over\ell^2}
 \quad (j>m).
\tag{17}
\]

By (8) and (11), \(\beta_N/(\ell^2\log M_N)\to\infty\). Hence the entire micro-mode trace tail satisfies for every fixed \(\eta>0\)

\[
 \sup_{t\ge\eta}\sum_{j>m}e^{-t\lambda_{N,j}}
 \le M_N\exp\left(-\eta c_0{\beta_N\over\ell^2}\right)\to0.
\tag{18}
\]

This argument is precisely why the growing number of corridor channels does not add unintended visible or invisible positive-time spectral modes.

## 4. Weighted port control and macro spectral convergence

Let f_N be any family with bounded L²(μ_N) norms and bounded scaled energies \(\mathcal E_N(f_N,f_N)\). Then

\[
 D_N(f_N)=O(M_N/\beta_N)=O(N/\beta_N).
\tag{19}
\]

The block means are uniformly bounded because \(|C_i|/M_N\to\pi_i>0\). By (14), the total within-block deviational squared L²(μ_N) norm is \(O(1/\beta_N)\), which tends to zero. Individual port deviations need not tend to zero if \(\beta_N=o(N)\). Instead the all-port sum is bounded exactly as needed:

\[
 \sum_{\text{all ports }u}|f_N(u)-\bar f_{i(u)}|²
 \ \le C D_N(f_N)=O(N/\beta_N).
\tag{20}
\]

Here i(u) is the block index of u. The sum of squared values at all starting ports is at most twice (20) plus twice the bounded squared means times the total port count \(O(N\ell/\beta_N)\). It is consequently \(O(N\ell/\beta_N)\). Summing (15) and using (19) shows that the total normalized squared mass on corridor vertices is

\[
 O(\ell^2/\beta_N)\longrightarrow0 .
\tag{21}
\]

These estimates give convergence of norms to the macro norms along any subsequence of converging means, and convergence of inner products of any finite list of bounded-energy vectors by polarization. They also guarantee the vanishing mass of all the additional corridor vertices in each low eigenfunction.

### 4.1. The crucial weighted port-error lemma

For each corridor e, fix an orientation from block i to block j and external ports u_e,v_e. Set \(d_e=\bar f_i-\bar f_j\) and \(z_e=(f(u_e)-f(v_e))-d_e\). Since each port appears in exactly one corridor, (20) gives

\[
 \sum_e|z_e|²
 \le 2\sum_{\rm ports}|f_N(u)-\bar f_{i(u)}|²
 =O(N/\beta_N).
\]

All corridors have the same resistance R_N. After multiplication by their common scaled conductance \(w_N=\beta_N/(M_NR_N)\), this becomes

\[
 w_N\sum_e |z_e|² = O(1/R_N)\longrightarrow0 .
\tag{22}
\]

At the same time,

\[
 w_N\sum_e |d_e|²
 =\sum_{i<j}d_{ij,N}|\bar f_i-\bar f_j|²
\tag{23}
\]

is bounded and converges to the macro energy when the block means converge to x, by (13). Cauchy–Schwarz or the weighted Euclidean triangle inequality now gives the same convergence for \(w_N\sum_e|d_e+z_e|²\). This is the essential replacement for single-port pointwise convergence. Every corridor's actual graph energy is at least its terminal difference squared divided by R_N, by the Dirichlet principle. The internal block energy is nonnegative. Thus along every subsequence of converging means x,

\[
 \liminf_N\mathcal E_N(f_N,f_N)\ \ge\mathcal E(x,x).
\tag{24}
\]

Conversely, for any macro vector x define \(\mathcal J_Nx\) constant x_i on C_i, and the exact harmonic interpolation of those constants on each corridor. The maximum principle bounds its absolute values by \(\max_i|x_i|\); corridor vertices have vanishing proportion by (11). Consequently

\[
 \langle\mathcal J_Nx,\mathcal J_Ny\rangle_{\mu_N}
 \longrightarrow\langle x,y\rangle_\pi,\qquad
 \mathcal E_N(\mathcal J_Nx,\mathcal J_Ny)
 =\sum_{i<j}d_{ij,N}(x_i-x_j)(y_i-y_j)
 \longrightarrow\mathcal E(x,y).
\tag{25}
\]

This exact harmonic recovery proves the matching energy upper bounds.

### 4.2. Eigenvalues and eigenfunctions

Let \(0=\alpha_1\le\cdots\le\alpha_m\) be the eigenvalues of A on L²(π), with multiplicity. From (25) and the finite-dimensional min–max principle, testing the span of the first j recovered macro eigenvectors gives \(\limsup_N\lambda_{N,j}\le\alpha_j\) for j≤m. For the reverse inequality fix a subsequence realizing the lower limit of \(\lambda_{N,j}\), and choose the first j orthonormal graph eigenfunctions. They have bounded energies. Passing to a further subsequence, the block means converge and yield mutually orthonormal macro vectors by (19)–(21). Applying (24) to every fixed linear combination bounds the macro energy on their j-dimensional span by the limiting j-th graph eigenvalue times the squared coefficient norm. Hence the macro min–max principle gives \(\liminf_N\lambda_{N,j}\ge\alpha_j\). Thus

\[
 \lambda_{N,j}\longrightarrow\alpha_j\quad(1\le j\le m).
\tag{26}
\]

We verify identification of the limit eigenbasis so that sampled kernels, not only traces, are recovered. Along any subsequence on which the block means of the first m orthonormal graph eigenfunctions \(\psi_{N,j}\) converge to \(\phi_j\), the latter form an orthonormal macro basis. For each corridor P from u in block i to v in block j, the harmonic interpolation of y_i,y_j has the exact boundary-flux identity

\[
 \sum_{E(P)}\Delta f\,\Delta(\mathcal J_N y)
       ={(f(u)-f(v))(y_i-y_j)\over R_N}
\tag{27}
\]

for every graph function f. Indeed at internal vertices its discrete Laplacian vanishes, and the two endpoint currents are opposing values equal in magnitude to (y_i−y_j)/R_N. This is an ordinary finite summation-by-parts identity. Internal block energy paired with \(\mathcal J_Ny\) is zero.

Use (27) in the scaled graph energy with f=ψ_{N,j}. The sum of the differences between actual port differences and block-mean differences, paired with the recovered macro differences, is bounded by Cauchy–Schwarz:

\[
 \left|w_N\sum_e z_e(y_{i(e)}-y_{j(e)})\right|
 \le \left(w_N\sum_e z_e^2\right)^{1/2}
     \left(\sum_{i<j}d_{ij,N}(y_i-y_j)^2\right)^{1/2}\to0
\tag{28}
\]

by (22) and (13). Thus the graph eigen-equation tested against \(\mathcal J_Ny\), together with (26) and norm/inner-product convergence, gives

\[
 \mathcal E(\phi_j,y)=\alpha_j\langle\phi_j,y\rangle_\pi
 \quad\text{for every }y\in\mathbb R^m.
\]

Therefore \(\phi_j\) is a macro eigenvector of the correct eigenvalue; repeated eigenspaces pose no problem. The argument also demonstrates why no simultaneous pointwise information at the \(O(N\ell/\beta_N)\) ports is required.

## 5. Trace, diagonal, time functions, and exact finite normalization

The trace convergence follows from (26) on the first m modes and (18) on the remainder, uniformly on compact positive-time intervals. We record details connecting eigenvector convergence to the sampled arrays, including the diagonal where uniform integrability matters.

Give each vertex in C_i label i. Give arbitrary labels to the corridor vertices; their total proportion tends to zero. Let \(\iota_N\) denote this label map. Along the subsequences of graph eigenvectors with converging block means considered above, (14), (19), (21) give

\[
 \|\psi_{N,j}-\phi_j\circ\iota_N\|_{L²(\mu_N)}\to0,\qquad j\le m.
\tag{29}
\]

Indeed the within-block deviation term is \(O(\beta_N^{-1/2})\), the block means converge, the eigenfunctions' corridor norm tends to zero, and the bounded macro functions contribute only vanishing mass there. The label law under μ_N tends to π. The graph transition density is the spectral sum \(\sum_{j=1}^{M_N}e^{-t\lambda_{N,j}}\psi_{N,j}(v)\psi_{N,j}(w)\). The first m terms converge in the L² product norm to the macro kernel evaluated at the two labels, by (26), (29), and the inequality \(\|h\otimes h-l\otimes l\|_2\le(\|h\|_2+\|l\|_2)\|h-l\|_2\). The remaining squared L² product norm is precisely the tail at time 2t and tends to zero by (18). On the diagonal the remainder's L¹ norm equals its trace tail at t, since every term there is nonnegative. The first m diagonal terms converge in L¹ by \(\|h²-l²\|_1\le(\|h\|_2+\|l\|_2)\|h-l\|_2\).

For any finite iid uniform sample of graph vertices, this proves convergence in probability of all the indicated entries at fixed positive times, relative to the macro label coupling. The label samples themselves can be coupled to iid π samples with mismatch probability tending to zero, by total variation convergence on the finite set of labels. Every subsequence has a further one with the verified limiting macro eigenbasis, and the macro kernels do not depend on the choice of basis in a repeated eigenspace. Hence all the asserted array laws converge along the full sequence.

To strengthen this to compact-time convergence, spectral differentiation implies for t≥η>0

\[
 |\partial_t k_{G_N,\beta_N,t}(v,w)|
 \le C_\eta\big(k_{G_N,\beta_N,\eta/2}(v,v)
                    +k_{G_N,\beta_N,\eta/2}(w,w)\big).
\tag{30}
\]

This follows term-by-term from \(\lambda e^{-t\lambda}\le C_\eta e^{-\eta\lambda/2}\) and \(2|xy|\le x²+y²\). The expected values of the two terms under iid stationary sampling are the trace at η/2, already convergent and uniformly bounded. Thus all the finitely many random Lipschitz bounds are tight. A finite time grid and continuity of the macro kernel upgrade finite-time convergence to the claimed compact-open convergence in probability in a coupling, hence in law.

If the finite macro chain satisfies trace normalization \(G(1)=2\), it must have m≥3 and is irreducible. Its trace \(G(t)=1+\sum_{j=2}^m e^{-t\alpha_j}\), with all \(\alpha_j>0\) for j≥2, is strictly decreasing. For each ε∈(0,1/2), positive-time trace convergence implies the graph trace at 1−ε is greater than two and at 1+ε is less than two, for all sufficiently large N. The graph trace is strictly decreasing continuously from M_N to one and has a unique time \(\theta_N\) at which it equals two. Hence θ_N→1. Replacing the per-edge rate \(\beta_N\) by \(a_N=\theta_N\beta_N\) normalizes it exactly. The graph order and girth are unchanged, the ratio \(a_N/a_N^0\to1\), and all the trace and sampled time-function limits just proved are preserved by this change of time. This completes Theorem 2.

## 6. Arbitrarily slowly diverging acceleration budgets

Let any function \(\omega(M)>0\) tending to infinity be given, without requiring monotonicity. Define for sufficiently large integer N

\[
 u_N=\min\left\{N^{1/4},
     \sqrt{\inf_{M\in\mathbb N,\ M\ge\lfloor N/2\rfloor}\omega(M)}\right\},
 \qquad
 \beta_N=u_N\log N .
\tag{31}
\]

The infimum is positive for sufficiently large N, and \(u_N\to\infty\). Thus \(\beta_N/\log N\to\infty\) and \(\beta_N/N\to0\). Choose \(\ell_N\) as in (8). Theorem 2 works with this sequence for every fixed finite macro chain and every fixed girth bound.

Since \(M_N/N\to1\), one has \(M_N\ge\lfloor N/2\rfloor\) and \(\log M_N\ge\tfrac12\log N\) eventually. If this finite macro chain is normalized, its final graph rate has \(a_N=\theta_N\beta_N\le2u_N\log N\) eventually. From (31), \(\omega(M_N)\ge u_N²\). For all sufficiently large N, \(2u_N\log N\le\tfrac12u_N²\log N\le\omega(M_N)\log M_N\), using \(u_N\ge4\). This gives the exact upper budget (4) for that fixed-chain construction; no asymptotic monotonicity of ω is required. The factor θ_N caused by normalization does not invalidate the upper budget.

For the full statement take the sequence of normalized finite reversible approximants to the prescribed pair (2) supplied by [S], which permits every invisible spectral defect. At stage n take girth target at least n+4, and apply the fixed-chain construction with scale sequence (31). Choose N sufficiently large that the graph has at least n vertices, the girth target and rate bound (4) hold, the trace is exactly normalized, and its trace and first n sampled-index time laws approximate those of that finite chain within 1/n on the compact interval [1/n,n], as in the diagonalization of [C]. A metric for weak convergence on the finite product of continuous-function spaces suffices. Each such choice is possible by the fixed-chain convergence just proved, irrespective of changing macro conductances, changing expansion-block sizes, or a limiting trace flat at two. The result is one graph sequence with all the desired properties.

Combining with (6) proves the sharp threshold Theorem 1. All graphs may have the same local rooted tree limit (infinite cubic tree), yet every joint sampled density and trace limit survives the sharp time-scale restriction. The result does not claim the same normalization at a predetermined exact graph size or predetermined exact per-edge rate: one chooses graph orders with \(M_n\to\infty\), and normalization selects its rate. Theorem 2 gives the stronger relative approximation to a prescribed sublinear superlogarithmic scale at orders \(M_N/N\to1\).

## 7. References and exact relation to prior work

[T] Henry Towsner, *Limits of sequences of Markov chains*, Electronic Journal of Probability 20 (2015), paper 77, [DOI 10.1214/EJP.v20-4188](https://doi.org/10.1214/EJP.v20-4188), [arXiv:1404.3815v3](https://arxiv.org/abs/1404.3815v3). Definitions 2.1, 2.6, 2.15; Theorems 3.4–3.5. The original bounded normalized reversible-chain framework and weighted-chain converse are credited.

[S] B. Stone, *Genuine continuous-time approximation of Markov density arrays, and exact attainability of invisible trace spectra*, January 1, 2027. Use only its proven finite weighted-chain approximation theorem, with its all-defect and exact normalization statements. [Immutable parent proof](https://github.com/blakestone-x/math/blob/3edec53e05da73a0543597ad33963b12d67a8e7c/Probability/Towsner-MarkovDensityArrays-GenuineContinuousTimeConverse-ExactInvisibleSpectralDefect-20270101/paper.md).

[C] B. Stone, *Universality of time-normalized heat-density limits of high-girth bipartite cubic graphs*, January 1, 2027. This preceding manuscript constructs the fixed-degree universality using a fixed number of corridors per macro edge and rate \(M\lfloor\sqrt N\rfloor\), and proves the degree-two classification. The new contribution here is the sharp acceleration threshold and many-port approximation; the graph blocks and finite electrical identities are credited to [C]. [Immutable preceding cubic proof](https://github.com/blakestone-x/math/blob/8cc03da74a9dacae999d1365e67e6ef2c56e5888/Probability/Towsner-Friedman-Wormald-UniversalMarkovDensityLimits-HighGirthBipartiteCubicGraphs-20270101/paper.md).

[E] Earlier repository work, *Analytic extraction of reversible Markov density arrays, with the exact trace-normality repair*, December 28, 2026, [immutable text](https://github.com/blakestone-x/math/blob/306d74e27c7a06b7a923c9efe6c2b6d05346c7fe/Probability/Towsner-Aldous-Zhang-Markov-Density-Limits-Trace-Normality-Repair-20261228/Analytic-Extraction-and-Repair.md). Integer spectral-defect necessity and analytic extraction are prior.

[F] Joel Friedman, *A proof of Alon's second eigenvalue conjecture and related problems*, Memoirs of the American Mathematical Society 195 (2008), no. 910, [arXiv:cs/0405020](https://arxiv.org/abs/cs/0405020); J. Friedman and D. Puder, *A note on the trace method for random regular graphs*, [arXiv:2006.13605](https://arxiv.org/abs/2006.13605), introduction (uniform simple regular graph formulation).

[W] N. C. Wormald, *The asymptotic distribution of short cycles in random regular graphs*, J. Combin. Theory Ser. B 31 (1981), 168–182, [DOI 10.1016/S0095-8956(81)80022-6](https://doi.org/10.1016/S0095-8956(81)80022-6).

[MWW] B. D. McKay, N. C. Wormald and B. Wysocka, *Short cycles in random regular graphs*, Electronic Journal of Combinatorics 11 (2004), R66, [DOI 10.37236/1819](https://doi.org/10.37236/1819).

Classical estimates for mixing on bounded-degree expanders have logarithmic mixing-time order; see D. Aldous and J. Fill, *Reversible Markov Chains and Random Walks on Graphs*, [§10.1](https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch10.S1.html). We do not equate those mixing-time estimates with the positive-time all-trace bound, which forces the diverging factor in (3), nor claim novelty of the elementary spectral lower bound (6). The substantive theorem is that the sharp lower scale suffices for arbitrary global visible density and trace-defect data simultaneously while all finite graphs are unweighted, cubic, bipartite and of growing girth.

An independent cold mathematical reconstruction checked the many-port network estimate, low-spectrum and trace/diagonal convergence, and the arbitrary superlogarithmic budget. No first claim on the elementary eigenvalue bound or the preceding universality result.

