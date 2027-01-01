# The exact low-density spectrum of facilitated branching–coalescence on every finite graph

## A fixed-graph answer to the spectral part of Aldous–Fill Open Problem 14.31, including count and indicator facilitation

Blake Stone — January 1, 2027

### Abstract

Consider the nonempty subsets of any finite connected simple graph, with an occupied vertex removed at rate equal to its number of occupied neighbours and an empty vertex made occupied at a small multiple \(\theta\) of that rate. This is the model in Aldous and Fill's Open Problem 14.31. We determine every eigenvalue to its first nonzero order as \(\theta\downarrow0\). There is one slow eigenvalue for each nonempty independent set. Their rescaled spectrum is exactly the direct sum of independent-particle graph Laplacians killed on encountering adjacency; all other eigenvalues converge to explicit even integers. In particular the exact leading spectral gap is the smaller of the single-particle relaxation rate and the principal two-particle killed eigenvalue. No larger particle sector can reduce it. We also establish the corresponding full slow-spectrum theorem for arbitrary positive facilitation rates and the two-particle reduction for every nondecreasing rate function, including the standard indicator-facilitated FA-1f model. An explicit graph-dependent error yields a quantitative sufficiently dilute regime. The original process also converges on the scaled physical time to an explicitly described coalescing process: we give its entire transition law after a birth, full finite-dimensional semigroup limit, and exact limiting worst-case mixing profiles. This concerns fixed graphs (or families satisfying the stated error condition), not the unrestricted all-density or thermodynamic-limit question.

## 1. Source and model

Aldous–Fill [AF], Chapter 14, §14.6, describes the Neuhauser–Sudbury process with the following precise convention: an occupied vertex \(w\) removes an occupied neighbour at rate one and places a particle on an empty neighbour at rate \(\theta\). The two endpoints of an edge are not interchangeable in the event description: each occupied source vertex contributes independently. Thus a vacant vertex with \(m\) occupied neighbours receives particles at rate \(\theta m\), and an occupied vertex with \(m\) occupied neighbours is removed at rate \(m\). Their Open Problem 14.31 requests relaxation-time bounds for this process. Unlike the exclusion process, particle number is not fixed. Unlike independent single-site flips, isolated particles cannot disappear.

We work on a finite connected simple undirected graph \(G=(V,E)\) with \(n=|V|\ge2\), maximum degree \(\Delta\ge1\). Let \(\phi:\{0,1,\ldots,\Delta\}\to[0,\infty)\) satisfy
\[
\phi(0)=0,\qquad \phi(j)>0\quad(1\le j\le\Delta).
\]
For a nonempty occupied set \(A\subseteq V\) put \(r_A(v)=|A\cap N(v)|\). The continuous-time rates, with parameter \(\theta>0\), are
\[
q_\theta(A,A\cup\{v\})=\theta\phi(r_A(v))\quad(v\notin A),\qquad
q_\theta(A,A\setminus\{v\})=\phi(r_A(v))\quad(v\in A).
\tag{1}
\]
A singleton cannot be removed, so the nonempty state space is closed. The count model is \(\phi(j)=j\); indicator facilitation is \(\phi(j)=1\) for \(j>0\). In the conventional rate-one heat-bath FA-1f notation with vacancy probability \(q\), one regards vacancies as occupied in (1), uses \(\theta=q/(1-q)\), and multiplies every rate in (1) by \(1-q\). Thus the first-order coefficient in \(q\) is identical to that in \(\theta\).

Write \(a=\phi(1)>0\), and normalize time initially so \(a=1\), replacing \(\phi\) by \(\psi=\phi/a\). The eigenvalues in original time are \(a\) times those in normalized time. Set
\[
W=n\max_{1\le j\le\Delta}\psi(j)\ge2.
\]
Let \(\mathcal I_k\) be the collection of independent sets of size \(k\), and let \(\mathcal I=\bigcup_{k\ge1}\mathcal I_k\), \(J=|\mathcal I|\). The complement \(\mathcal T\) consists of configurations with at least one occupied edge.

The invariant law is exactly
\[
\pi_\theta(A)=\frac{\theta^{|A|}}{(1+\theta)^n-1}.
\tag{2}
\]
Indeed \(r_A(v)=r_{A\triangle\{v\}}(v)\), so each addition/removal pair satisfies detailed balance. Irreducibility follows by growing any nonempty occupied set through adjacent additions until all vertices are occupied, and reversing such a growth path for any target. Consequently the eigenvalues of the negative generator are real, nonnegative, and zero is simple.

## 2. Explicit effective matrices

Use the normalized rates \(\psi\), and put
\[
\kappa(m)=\frac{m\psi(m)}{\psi(m)+m},\qquad 1\le m\le\Delta.
\tag{3}
\]
Thus \(\kappa(1)=1/2\). Define a symmetric matrix \(F_k\) on \(\mathcal I_k\) as follows. An allowed move replaces one occupied vertex \(w\in I\) by an adjacent unoccupied vertex \(v\), with the result \(I-w+v\) independent. Each allowed move has off-diagonal entry \(-1/2\); other off-diagonal entries are zero. The diagonal at \(I\) is
\[
F_k(I,I)=\sum_{v\notin I:\ r_I(v)>0}\kappa(r_I(v)).
\tag{4}
\]
Equivalently the off-diagonal moves are jumps at rate \(1/2\), and the independent configuration is killed at the total rate
\[
\sum_{v\notin I:\ r_I(v)\ge2}\kappa(r_I(v)).
\tag{5}
\]
To see the equivalence, a destination with one occupied neighbour admits exactly one independent move, while a destination with two or more occupied neighbours admits none. Set \(F=\bigoplus_{k\ge1}F_k\). All spectra here count multiplicities.

**Theorem 1 (full fixed-graph spectrum).** Let
\[
0=\lambda_1(\theta)<\lambda_2(\theta)\le\cdots
\]
be the eigenvalues of the negative generator (1), in normalized time, and let \(\mu_1\le\cdots\le\mu_J\) be those of \(F\). Put \(b=\min_{1\le j\le\Delta}\psi(j)>0\) (so \(b\le1\)). For \(0<\theta\le b^2/(16W^2)\),
\[
|\lambda_i(\theta)-\theta\mu_i|\le 2W^3b^{-2}\theta^{3/2}\qquad(1\le i\le J).
\tag{6}
\]
The remaining eigenvalues, in nondecreasing order, differ by at most \(W(\sqrt\theta+\theta)\) from the sorted positive list
\[
d_0(A)=\sum_{v\in A}\psi(r_A(v)),\qquad A\in\mathcal T.
\tag{7}
\]
In particular these eigenvalues stay bounded away from zero. The effective matrix has a simple zero eigenvalue in its one-particle block and all its other eigenvalues are strictly positive. This theorem holds without monotonicity of \(\phi\).

In the count model \(\kappa(m)=m/2\), so \(F_k\) is precisely the Dirichlet operator for \(k\) indistinguishable walkers, each jumping to each neighbour at rate \(1/2\), killed when the new configuration is not independent. Its diagonal equals \(\frac12\sum_{w\in I}\deg(w)\), counting even the attempted jumps that cause killing. The fast list (7) then consists of \(2e(A)\), twice the number of internal occupied edges.

In the indicator model the ordinary allowed jump rates remain \(1/2\), but an attempted encounter involving \(m\ge2\) occupied neighbours at the same destination kills at rate \(m/(m+1)\), not \(m/2\). This distinction is essential even for two particles on a short graph.

**Theorem 2 (the two-particle principle).** Suppose \(\phi\) is nondecreasing on \(\{1,\ldots,\Delta\}\). Define \(L_G\) to be the combinatorial graph Laplacian, i.e. the negative generator whose random walker jumps to each neighbour at rate one. Put
\[
g_1=\tfrac12\lambda_2(L_G),\qquad
g_2=\lambda_{\min}(F_2)
\quad\text{if }\mathcal I_2\ne\varnothing,\qquad
g_2=+\infty\quad\text{otherwise}.
\tag{8}
\]
Then the first positive eigenvalue of \(F\) is
\[
g_*=\min(g_1,g_2)>0.
\tag{9}
\]
For the original rates, without normalization, the exact asymptotic is
\[
\operatorname{gap}(Q_\theta)=a\theta g_*+O(a W^3\theta^{3/2}),\qquad
\tau_{\mathrm{rel}}(\theta)\sim (a\theta g_*)^{-1}.
\tag{10}
\]
More precisely, (6) gives the explicit absolute error in (10). The estimate holds uniformly over a varying graph and rate function whenever the displayed \(W,\theta\) condition holds. The relative asymptotic follows for such a family if \(W^3\sqrt\theta/g_*\to0\). This is a sufficient condition, not an assertion that it is optimal.

The practical simplification is substantial. Although the original state space has \(2^n-1\) configurations and its slow cluster can itself have exponentially many states, only matrices of order \(n\) and at most \(\binom n2\) are needed to compute the exact leading relaxation coefficient. The assertion does not follow from just counting particles in the invariant measure; rare configurations with two isolated particles can control relaxation.

## 3. Proof of Theorem 1

The inner product for reversibility is weighted by (2). Let \(\Pi_\theta\) denote its diagonal matrix and \(H_\theta=-\Pi_\theta^{1/2}Q_\theta\Pi_\theta^{-1/2}\) for the row-generator convention. This is real symmetric. At an allowed toggle of vertex \(v\), the off-diagonal entry is
\[
-\sqrt\theta\,\psi(r_A(v)).
\]
Its diagonal is \(d_0(A)+\theta d_1(A)\), where
\[
d_1(A)=\sum_{v\notin A}\psi(r_A(v)).
\]
Consequently
\[
H_\theta=D_0+\sqrt\theta B+\theta D_1,
\tag{11}
\]
with diagonal nonnegative \(D_0,D_1\), zero-diagonal real symmetric \(B\) consisting of the stated negative toggle coefficients, and
\[
\|B\|\le \max_A\sum_v\psi(r_A(v))\le W,\qquad
\|D_1\|\le W.
\tag{12}
\]
The absolute row-sum bound implies the norm estimate because \(B\) is symmetric.

The zero set of \(D_0\) is precisely \(\mathcal I\). Moreover \(B_{II}=0\) since an independent configuration cannot make a permitted toggle to another independent configuration. For the transient block, define
\[
b=\min_{1\le j\le\Delta}\psi(j)>0.
\]
Then \(D_{0,T}\ge2b I\), because any occupied edge has two endpoints with occupied neighbours. In the possibly nonmonotone case \(b\) can be smaller than one. The general-purpose estimate is
\[
0<\theta\le \frac{b^2}{16W^2},\qquad
|\lambda_i-\theta\mu_i|\le \frac{2W^3}{b^2}\theta^{3/2}.
\tag{13}
\]
Under monotonicity \(b=1\). In the remaining proof we use (13).

Write
\[
D_\theta=D_{0,T}+\sqrt\theta B_{TT}+\theta D_{1,T}.
\]
Then \(D_\theta\ge(2b-\sqrt\theta W)I\ge7bI/4\). By min-max on the \(J\)-dimensional independent-set subspace, \(\lambda_J(H_\theta)\le\theta W\). By the other min-max principle restricting to the transient subspace, \(\lambda_{J+1}(H_\theta)\ge7b/4\). (There is a transient state because the connected graph has an edge.) The low eigenvalues are therefore separated from the high eigenvalues.

At \(z\in[0,\theta W]\), form the Schur complement
\[
S_\theta(z)=\theta D_{1,I}-\theta B_{IT}(D_\theta-zI)^{-1}B_{TI},
\qquad
F_{\mathrm{Schur}}=D_{1,I}-B_{IT}D_{0,T}^{-1}B_{TI}.
\tag{14}
\]
Since \(\theta W\le b/8\), \(D_\theta-zI\ge bI\). By the resolvent identity and (12),
\[
\begin{split}
\|(D_\theta-zI)^{-1}-D_{0,T}^{-1}\|
&\le b^{-1}(2b)^{-1}\big(\sqrt\theta W+\theta W+z\big)\\
&\le \frac{2W}{b^2}\sqrt\theta.
\end{split}
\]
Thus
\[
\|S_\theta(z)-\theta F_{\mathrm{Schur}}\|\le
2W^3 b^{-2}\theta^{3/2}.
\tag{15}
\]

It remains to justify that a spectral-parameter-dependent Schur complement gives ordered eigenvalue estimates, rather than just a set-valued proximity. Fix \(i\le J\) and take \(z=\lambda_i(H_\theta)\). Block Gaussian elimination is an invertible congruence between \(H_\theta-zI\) and the direct sum of \(S_\theta(z)-zI\) and \(D_\theta-zI\). The second matrix is strictly positive definite. Sylvester's inertia theorem therefore gives equality of the counts of strictly negative and zero eigenvalues between \(H_\theta-zI\) and \(S_\theta(z)-zI\). Hence \(z\) is the \(i\)-th ordered eigenvalue of \(S_\theta(z)\), even when eigenvalues coincide. Weyl's norm inequality applied to (15) yields (13), once \(F_{\mathrm{Schur}}=F\). Weyl applied directly to (11) proves the fast-list estimate.

We now calculate \(F_{\mathrm{Schur}}\) exactly. From an independent set \(I\) the only permitted toggles are births \(v\notin I\) with \(m=r_I(v)>0\). The resulting configuration \(A=I\cup\{v\}\) induces a star with \(m\) internal edges from \(v\) to its occupied neighbours, and possibly isolated occupied vertices. Its deletion rates sum to
\[
d_0(A)=\psi(m)+m,
\]
because each leaf has one occupied neighbour, the centre has \(m\), and isolated occupied vertices contribute zero. The corresponding entry of \(B\) is \(-\psi(m)\). Thus the diagonal subtraction in (14) is
\[
\psi(m)-\frac{\psi(m)^2}{\psi(m)+m}
=\kappa(m).
\]
Summing gives (4).

If two distinct independent sets \(I,I'\) have a nonzero Schur cross term, they share a transient neighbour \(A\) by addition of one vertex each, so they have the same size. Write \(I=A-v\), \(I'=A-w\), \(v\ne w\). Every occupied edge in \(A\) must meet \(v\), and also meet \(w\), since both deletions leave independent sets. Therefore the only occupied edge is \(vw\). Its contribution is \(-1/(1+1)=-1/2\), and the move is exactly \(v\leftrightarrow w\). Conversely such a move has this common intermediate configuration, with no other possible common intermediate. This proves the block decomposition and (5).

Each \(F_k\) is now a symmetric killed-move Laplacian. Its quadratic form for the counting inner product on independent sets is nonnegative:
\[
\langle f,F_k f\rangle=
\frac12\sum_{\{I,I'\}\ \mathrm{allowed}} |f(I)-f(I')|^2+
\sum_I\sum_{v:\,r_I(v)\ge2}\kappa(r_I(v))|f(I)|^2.
\tag{16}
\]
The first sum is over unordered allowed move edges.

The block \(F_1=L_G/2\) has simple zero because \(G\) is connected. For \(k\ge2\), every connected component of the allowed-move graph contains a state with a killing destination. Indeed, from any independent set choose two of its occupied vertices having minimal graph distance \(d\ge2\). If \(d=2\), their common neighbour is a killing destination. If \(d>2\), follow a shortest path from one chosen vertex toward the other until either the next move would create adjacency to some other occupied vertex (then that destination has at least two occupied neighbours), or until the moving vertex comes within graph distance two of the other chosen vertex. In the latter case a common neighbour is a killing destination. The path cannot have an occupied interior vertex before such an event, since the first violation would already occur. Thus the path consists entirely of allowed moves until a kill is possible. As \(\kappa(m)>0\), (16) forces every zero-energy vector on each component to vanish. All \(F_k\), \(k\ge2\), are strictly positive definite. This completes Theorem 1.

## 4. Proof of the two-particle principle

We give a labelled version to make the comparison unambiguous. Let
\[
\Omega_k=\{(x_1,\ldots,x_k)\in V^k:\ x_i\ne x_j,\ x_i\not\sim x_j\text{ for }i\ne j\}.
\]
It is the space of ordered independent configurations. On it define \(\widetilde F_k\) using the same diagonal (4), allowing a move of one coordinate along an edge with rate \(1/2\) exactly when the new ordered tuple is still in \(\Omega_k\). Killing is again (5). On the subspace invariant under permutations of the \(k\) labels this is unitarily equivalent to \(F_k\) (multiply the lifted function by \(1/\sqrt{k!}\)). The smallest eigenvalue of \(\widetilde F_k\) is the smallest eigenvalue of \(F_k\): a minimizing eigenfunction can first be replaced by its componentwise absolute value, which cannot increase (16), and then averaged over all label permutations. The nonnegative average is nonzero, and still an eigenfunction with the same eigenvalue because the operator commutes with all permutations.

Assume \(k\ge2\). For each fixed ordered choice of the final \(k-2\) labels \(z=(x_3,\ldots,x_k)\), extend \(f(x_1,x_2,z)\) by zero to all of \(\Omega_2\) whenever the full tuple is not independent. Call the resulting function \(f_z\). We claim
\[
\langle f,\widetilde F_k f\rangle\ge
\sum_z \langle f_z,\widetilde F_2 f_z\rangle.
\tag{17}
\]
Here the counting measure is used on every tuple space, and \(z\) ranges over all ordered choices (invalid choices merely give a zero function).

For clarity examine the energy ending at a fixed possible destination \(v\) and a full independent tuple. Let \(m\) be the number of all its occupied neighbours, and \(m'\in\{0,1,2\}\) the number belonging to the first two labels. Full moves of either of these labels that stay in the full independent tuple produce exactly the same pair-edge energy on the right side as on the left. This accounts for the allowed pair edges whose endpoints are both valid with the fixed \(z\).

For a pair edge from a valid tuple to a pair configuration invalidated by one of the other labels, its zero-extension energy is \(1/2\) times the squared value at the valid endpoint. At this destination \(m'=1\) and \(m\ge2\), since the pair alone could move there and the other labels prevent the full move. There is at most one such move for a given valid full tuple and destination. Under the monotonicity hypothesis, \(\kappa(m)\ge\kappa(1)=1/2\) because (3) is the reciprocal sum of \(1/m\) and \(1/\psi(m)\), both nonincreasing. The full killing energy at that destination dominates this boundary energy. If \(m'=2\), the pair operator itself kills at rate \(\kappa(2)\), which is at most \(\kappa(m)\). No allowed pair edge exists at such a destination. If \(m'=0\), neither a pair move nor pair killing is contributed. Finally, if \(m'=m=1\), the full move is valid and has already been counted. These alternatives are disjoint; there is no double counting of killing and boundary edges. In the quadratic form written with unordered move edges, a boundary edge is counted once at its unique valid endpoint, with coefficient \(1/2\), as required. All full moves of labels beyond the first two have nonnegative energy and need not be used. This proves (17).

Since the principal eigenvalue of \(\widetilde F_2\) is \(g_2\), (17) gives
\[
\langle f,\widetilde F_k f\rangle\ge g_2\sum_z\|f_z\|^2
=g_2\|f\|^2.
\]
The same inequality holds on the symmetric subspace, proving \(\lambda_{\min}(F_k)\ge g_2\). The \(k=2\) block is present whenever any block with \(k\ge2\) is present. Therefore (9) follows, completing Theorem 2.

The mechanism is not the ordinary exclusion spectral gap theorem, which excludes only simultaneous occupation of a vertex and conserves particle count. Here the fast reactions remove adjacency; their Schur complement yields a *killed* independent-configuration walk, and a two- or higher-particle block can have strictly smaller principal value than the graph's singleton relaxation mode.

## 5. Exact illustrative graphs

### 5.1 Three-vertex path

Let the graph be \(1-2-3\). The only independent two-particle configuration is \(\{1,3\}\). A birth at vertex 2 creates a three-vertex star with two leaves. The effective two-particle scalar is \(\kappa(2)\), exactly 1 for count facilitation and \(2/3\) for indicator facilitation. The singleton coefficient is \(1/2\), since the path Laplacian has eigenvalues \(0,1,3\). The two rate conventions have different slow spectra, although their leading gap agrees in this example.

### 5.2 Cycles in the count model

For a cycle with \(n\ge4\), the singleton coefficient is
\[
g_1=1-\cos(2\pi/n).
\]
For the ordered pair configuration use the cyclic difference \(j=x_2-x_1\bmod n\), which on the independent pair domain lies in \(\{2,\ldots,n-2\}\). Translation averaging of a nonnegative principal eigenfunction produces a nonzero principal eigenfunction of the difference alone. Each difference increases or decreases by one at total rate one (the two half-rate coordinate jumps). The forbidden adjacent states correspond to Dirichlet boundary values at 1 and \(n-1\). The sine eigenfunctions of this one-dimensional Dirichlet Laplacian give
\[
g_2=2-2\cos\left(\frac{\pi}{n-2}\right).
\tag{18}
\]
This includes \(n=4\), where the scalar equals 2: two distinct destinations are each shared by both occupied vertices. For \(n=8\), \(g_2=2-\sqrt3<1-1/\sqrt2=g_1\) (equivalently \(\sqrt3>1+1/\sqrt2\), obtained by squaring). Thus rare two-particle configurations genuinely determine the first positive eigenvalue. On long cycles the pair coefficient is asymptotically \(\pi^2/n^2\), half the leading singleton coefficient \(2\pi^2/n^2\). Formula (18) is a fixed-graph coefficient and does not interchange the limits \(n\to\infty\) and \(\theta\to0\).

### 5.3 Complete graphs

For \(K_n\), \(\mathcal I\) consists only of the singletons. Hence \(g_*=n/2\). In the count model the complete list of \(n\) slow eigenvalues is one zero and \(n-1\) with first-order coefficient \(n/2\). This follows directly from \(F_1\) and does not assert a new exact all-\(\theta\) complete-graph spectrum.

## 6. The exact limiting dynamics and the entire mixing profile

The symmetric slow matrix also has a direct stochastic meaning. In this section all time rates are normalized by \(a=\phi(1)\), as before. We determine the limiting transition law of the original chain at times \(t/\theta\), for all starting configurations, together with its full worst-case total-variation mixing profile.

Let \(Q_\theta=Q_0+\theta Q_1\) split the unscaled normalized row generator into the death-only dynamics and the birth-only generator, each with its own negative diagonal. At \(\theta=0\) the particle count decreases strictly at each jump. Every trajectory reaches an independent set after at most \(n-1\) jumps, because a non-independent state has a positive death rate. Write \(R\) for restriction of functions to \(\mathcal I\) and \(H\) for the absorption extension
\[
 (H f)(A)=\mathbb E_A[f(I_{\mathrm{abs}})],
\tag{19}
\]
where \(I_{\mathrm{abs}}\) is the death-only terminal independent set. Then \(R H=I_{\mathcal I}\), \(P=HR\) is a projection on functions on all nonempty subsets, and \(P Q_0=Q_0 P=0\). The latter assertions follow either from absorption and the Markov property, or from the harmonic equations \(Q_0H=0\) and \(R Q_0=0\). Define the effective row generator on independent configurations
\[
K=R Q_1 H .
\tag{20}
\]
In particular \(K\mathbf 1=0\) and off-diagonal entries are nonnegative, since births from \(I\) are followed by a randomized absorption in \(\mathcal I\). No use of a small-\(\theta\) time-change convention is being hidden in (20).

The exact transition law after a birth is as follows. A birth at an unoccupied \(v\) with \(m\ge1\) neighbours in \(I\) occurs at rate \(\psi(m)\) in \(Q_1\). The induced occupied star has one centre and \(m\) leaves, as in §3. While \(j>0\) leaves remain, the centre has death rate \(\psi(j)\), and every leaf has death rate one. All other occupied vertices are isolated and cannot die. Thus there are \(m+1\) possible *types* of terminal outcome. For \(0\le r<m\) the probability of deletion of exactly \(r\) leaves followed by deletion of the centre is
\[
p_{m,r}=
\left(\prod_{j=m-r+1}^{m}\frac{j}{j+\psi(j)}\right)
\frac{\psi(m-r)}{m-r+\psi(m-r)}.
\tag{21}
\]
An empty product is one. The deleted leaf subset is uniform among the \(\binom mr\) possibilities since each leaf has the same removal rate. In the remaining outcome all leaves are deleted, the centre stays, and its probability is
\[
p_{m,m}=\prod_{j=1}^{m}\frac{j}{j+\psi(j)}.
\tag{22}
\]
Equations (21)–(22) sum to one by the successive stopping alternatives. The outcome \(r=0\) simply returns the chain to the original independent set; all others change the state. For count facilitation,
\[
p_{m,r}=2^{-(r+1)}\quad(r<m),\qquad p_{m,m}=2^{-m}.
\tag{23}
\]
For indicator facilitation the product telescopes and \(p_{m,r}=1/(m+1)\) for all \(0\le r\le m\). These formulas concern the final deletion set of the whole star excursion, not independent simultaneous deletions.

For \(r<m\) the final occupied set is \(I\) with those \(r\) leaves removed; for \(r=m\) it is \(I\) with all \(m\) leaves removed and the centre added. Multiplying the probabilities by \(\psi(m)\) and summing over destinations gives all entries of \(K\). The chain's particle count never increases. A same-count move is possible only when \(m=1\) and \(r=1\); it has rate \(\psi(1)p_{1,1}=1/2\). Also the total exit contribution of each destination is
\[
\psi(m)(1-p_{m,0})=\kappa(m).
\]
Therefore, ordering the independent-set space in increasing particle count, \(K\) is block lower triangular with diagonal blocks \(-F_k\). This gives a probabilistic interpretation of the symmetric spectral blocks and shows directly why the same eigenvalues control its relaxation modes (though \(K\) need not itself be symmetric).

**Theorem 3 (fixed-graph transition-semigroup limit and mixing times).** For every fixed graph and positive facilitation function in §1, the original transition semigroup satisfies, for each \(T<\infty\),
\[
\left\|\exp\!\left((Q_0/\theta+Q_1)t\right)-H e^{tK}R\right\|_{\infty\to\infty}
\le C_T(\theta+e^{-c t/\theta}),\qquad 0<t\le T.
\tag{24}
\]
Here \(c>0,C_T<\infty\) may depend on the fixed graph and rate function. Thus all positive-time transition probabilities converge, including non-independent initial states. For a starting independent set the limiting dynamics is precisely \(K\); for any other starting state its limiting initial distribution is the death-only absorption distribution (19). Iterating the finite-state Markov property gives convergence of all finite-dimensional distributions at distinct positive scaled times. This is a deterministic-physical-time assertion, not merely convergence of the chain observed on its visits to independent states.

Let \(u_1\) be the uniform law on singletons, extended by zero to the other states; this is the unique invariant law of \(K\). For the original normalized chain put
\[
d_\theta(s)=\max_{A\ne\varnothing}
 \left\|\mathbb P_A(X_s\in\cdot)-\pi_\theta\right\|_{\mathrm{TV}},
\qquad
d_*(t)=\max_{I\in\mathcal I}
 \left\|e^{tK}(I,\cdot)-u_1\right\|_{\mathrm{TV}}.
\]
Then
\[
d_\theta(t/\theta)\longrightarrow d_*(t)
\tag{25}
\]
uniformly on each compact subinterval of \((0,\infty)\). The function \(d_*\) is continuous, tends to zero at infinity, and is strictly decreasing on \([0,\infty)\); it is positive at every finite time. Its starting value equals \(1\) if \(\mathcal I_2\ne\varnothing\) and \(1-1/n\) otherwise. Define \(\tau_\theta(\varepsilon)=\inf\{s:d_\theta(s)\le\varepsilon\}\), \(0<\varepsilon<1\). Then in normalized time,
\[
\lim_{\theta\downarrow0}\theta\tau_\theta(\varepsilon)=
\begin{cases}
t_\varepsilon,\quad d_*(t_\varepsilon)=\varepsilon, &\varepsilon<d_*(0),\\
0,&\varepsilon\ge d_*(0).
\end{cases}
\tag{26}
\]
For original time the left side is \(a\theta\tau_\theta^{\mathrm{original}}(\varepsilon)\). These are fixed-graph mixing profiles for all fixed error levels, including the case in which fast collapse alone suffices at the chosen error.

**Proof.** Let \(d_{\min}=2b>0\) be the lower bound for death rates in every non-independent state from §3. Conditional on successive visited configurations, the waiting times for death-only jumps are exponential with rates at least \(d_{\min}\), and there are at most \(n-1\) of them. Their sum has an exponential tail: for example use the exponential moment at \(d_{\min}/2\), each successive conditional factor bounded by two, to get a bound \(2^{n-1}e^{-d_{\min}s/2}\). Comparing the state at time \(s\) to its own eventual absorbed state shows
\[
\|e^{sQ_0}-P\|_{\infty\to\infty}\le C e^{-cs}.
\tag{27}
\]
This is uniform over initial configurations and includes all possible initial fast excursions.

For any real or complex test vector \(f\) on the full state space let \(u(t)=\exp((Q_0/\theta+Q_1)t)f\), with \(\|u(t)\|_\infty\le\|f\|_\infty\) by the stochastic semigroup. Decompose \(x(t)=P u(t)\) and \(y(t)=(I-P)u(t)\). Since \(Q_0P=PQ_0=0\), the fast component obeys
\[
 y'(t)=\theta^{-1}Q_0y(t)+(I-P)Q_1u(t).
\]
Variation of constants and (27) give
\[
\|y(t)\|_\infty\le C\left(e^{-ct/\theta}+\theta\right)\|f\|_\infty.
\tag{28}
\]
Indeed \(e^{sQ_0}(I-P)=e^{sQ_0}-P\), and the integral of the exponential kernel is at most \(\theta/c\). The slow component satisfies
\[
 x'(t)=P Q_1 x(t)+P Q_1 y(t),\qquad x(0)=Pf.
\]
On the range of \(P\), \(x=H g\) with \(g=Rx\), and \(P Q_1 H=H K\) by (20). The effective \(K\) is a stochastic generator as shown above; the corresponding semigroup is a contraction on functions on \(\mathcal I\). Therefore the solution of the slow equation with the last forcing omitted is \(H e^{tK}R f\), and difference from this solution is bounded by
\[
 C\int_0^t\|y(u)\|_\infty\,du
 \le C_T\theta\|f\|_\infty\qquad(t\le T).
\]
Combining with (28) proves (24). In finite state spaces the operator supremum norm bound implies row total-variation convergence (with the factor \(1/2\) from the total variation convention). This argument directly handles the physical amount of time spent outside \(\mathcal I\); no assertion that all excursions are instantaneous at unscaled time is used.

For completeness, every state of \(K\) can reach a singleton with positive probability in finite effective time. One proof is from the path to a killing destination in §3: in each independent sector \(k\ge2\) there is a path of allowed same-count moves to a destination with \(m\ge2\), where the outcome \(r=1\) in (21) has positive probability and removes one particle. Repeat until a singleton is reached. Singletons move along the connected graph at rate \(1/2\) per edge. Hence they form the only closed class, with unique invariant \(u_1\). Equivalently all higher blocks \(F_k\) are positive definite, while the singleton block has simple zero.

As \(\theta\downarrow0\), the invariant law (2) converges in total variation to \(u_1\). Equation (24) says that the limiting row from any initial configuration \(A\) is a convex combination of rows from independent configurations, each weighted by the death-only absorption probabilities. Therefore its total variation distance from \(u_1\) is at most the maximum among those independent rows. Equality of the maxima follows because each \(I\) itself is an allowed initial configuration and its absorption distribution is a point mass. This proves (25), including the stated locally uniform convergence.

We check the strict-crossing property explicitly. Every independent state can reach every singleton by a finite path of positive-rate transitions. On any fixed positive time interval \(s>0\), that path has positive probability of completion and holding at the terminal singleton until time \(s\). Thus all \(e^{sK}(I,\{v\})\) are positive, and their minimum over finitely many I and all v is positive. This supplies a common subprobability measure \(\delta_s u_1\), with \(\delta_s>0\), dominated by every row of \(e^{sK}\). Subtracting this common part proves the total-variation contraction coefficient is at most \(1-\delta_s<1\): for any two probability row vectors their difference has total zero, and multiplication by the residual nonnegative matrix of row sum \(1-\delta_s\) contracts total variation by that factor. Applying to the invariant \(u_1\) gives
\[
d_*(t+s)\le(1-\delta_s)d_*(t).
\tag{29}
\]
A singleton-starting row cannot equal \(u_1\) in finite time on a graph with \(n\ge2\); the singleton chain has invertible finite-time matrix \(e^{-tL_G/2}\), and \(u_1\) is invariant, so equality would force the initial point mass to equal \(u_1\). Hence \(d_*(t)>0\) at every finite time. Continuity and convergence to zero follow from the finite matrix exponential and (29), respectively. This proves strict decrease. At time zero a larger independent set, when present, is disjoint from the singleton support, giving total variation one; otherwise every point mass is a singleton, at distance \(1-1/n\).

Finally, for \(\varepsilon<d_*(0)\) strict decrease gives a unique \(t_\varepsilon>0\). Choose arbitrary small positive \(\eta<t_\varepsilon\); values at \(t_\varepsilon-\eta\) and \(t_\varepsilon+\eta\) lie strictly on opposite sides of \(\varepsilon\). Uniform convergence (25), and monotonicity of \(d_\theta\) under its invariant Markov semigroup, squeeze the scaled hitting level between these two times for sufficiently small \(\theta\). Let \(\eta\downarrow0\). If \(\varepsilon\ge d_*(0)\), every positive \(t\) has \(d_*(t)<\varepsilon\) by strict decrease, and hence eventually \(\theta\tau_\theta(\varepsilon)\le t\); letting \(t\downarrow0\) gives the second case. This completes the proof.

## 7. Scope and relation to earlier work

[AF] leaves relaxation-time bounds open in the general finite-graph model. The present theorem determines the exact small-birth asymptotic and the complete slow spectrum, but does not establish sharp all-density bounds.

[Sh] treats finite-graph indicator FA-1f at vacancy density \(q\) and the regime \(|V|=c/q\), with a spectral-gap upper bound proportional to \(q\) divided by the mean two-walker hitting time of distance at most one. That work explicitly identifies the two-walker mechanism; we do not claim it first. Our result instead gives a precise ordered-eigenvalue expansion and exact principal killed eigenvalue on *every fixed graph*, and the equality of the minimizing sector with the first two sectors. In the indicator convention the shared-destination killing rate is different from the ordinary two-walker distance-one hitting rate. The count convention restores the ordinary Dirichlet killing operator.

Hartarsky, Martinelli and Toninelli [HMT] derive finite-graph relaxation and logarithmic-Sobolev bounds for a coalescing-and-branching symmetric exclusion process, then compare its Dirichlet form to FA-1f in §1.2.1, Eq. (3), and Corollary 3.2. In particular the simulation of a vacancy jump by birth and subsequent removal is already explicit in their comparison. Their process retains exclusion jumps as separate transitions and permits adjacent particles at equilibrium; our effective \(K\) lives on independent sets and has the full random-star absorption transitions (21)–(22), including multiple deletions at one destination. We do not claim the first coalescing interpretation or first mixing bounds. The distinct conclusions are the exact fixed-graph operator, ordered coefficient spectrum and complete limiting physical-time mixing profile.

The accompanying standalone Python diagnostic uses exact rational arithmetic on all 771 labelled connected graphs of orders 2–5 with three rate laws (indicator, count and quadratic). For each law it checks 76,086 Schur entries, 4,176 killing destinations, 5,649 two-label local inequalities, 45,020 individual terminal star outcomes by independent death-only recursive enumeration, and 7,502 effective generator rows (including the exact same-count blocks and vanishing higher-count entries). The diagnostic is supplemental to the proofs.

Recent working deposits by Eriksson [E1, E2] assert sharp one- and two-dimensional infinite-volume relaxation constants and growing-cycle or rectangle spectral limits in nontrivial density-size scaling regimes. Those more difficult thermodynamic regimes are distinct from the fixed-graph theorem proved here. None of our error bounds claim to cover their scaling. In particular, neither our fixed-cycle example nor the sufficient varying-graph bound is a substitute for those results.

The proof uses elementary finite-dimensional symmetric perturbation theory, not an unverified asymptotic or external new theorem. The main structural calculation is the exact star Schur complement and the all-sector two-particle comparison; the latter is special to this family of effective killed operators.

### References

[AF] David Aldous and James Allen Fill, *Reversible Markov Chains and Random Walks on Graphs*, unfinished monograph (1994–2002), Chapter 14, §14.6 and Open Problem 14.31, printed p. 484. [Primary HTML](https://stat-www.berkeley.edu/pub/users/aldous/RWG/Book_Ralph/Ch14.S6.html), [book](https://www.stat.berkeley.edu/users/aldous/RWG/book.pdf).

[NS] Claudia Neuhauser and Aidan Sudbury, *The biased annihilating branching process*, Advances in Applied Probability 25 (1993), 24–38, [DOI 10.2307/1427494](https://doi.org/10.2307/1427494). The finite-graph stationary product law and edgewise birth/removal model are credited to the original model and [AF].

[Sh] Assaf Shapira, *A Note on the Spectral Gap of the Fredrickson–Andersen One Spin Facilitated Model*, J. Stat. Phys. 181 (2020), Theorem 1.2 and Remark 1.3. [Primary full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC7683486/).

[HMT] Ivailo Hartarsky, Fabio Martinelli and Cristina Toninelli, *Coalescing and branching simple symmetric exclusion process*, Ann. Appl. Probab. (2023), DOI 10.1214/21-AAP1750. [Primary paper](https://arxiv.org/abs/2006.01426), particularly the FA-1f comparison and finite-graph mixing results.

[E1] Lluis Eriksson, *The sharp low-density spectral gap of the one-dimensional Fredrickson-Andersen model*, working deposit, 25 December 2026, ARR-2026-5KJF7KDFN58S5AHG v1. [AIRR catalogue](https://airr.science/catalog.json).

[E2] Lluis Eriksson, *The sharp relaxation constant of the planar Fredrickson-Andersen model*, working deposit, 27 December 2026, ARR-2026-1M0SSS4SD08RGTS8 v1. [AIRR catalogue](https://airr.science/catalog.json).
