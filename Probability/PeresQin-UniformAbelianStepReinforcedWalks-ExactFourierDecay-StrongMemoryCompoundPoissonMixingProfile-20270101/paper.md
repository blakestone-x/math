# Exact spectral decay and the full strong-memory mixing profile of step-reinforced walks on finite abelian groups

Blake Stone — January 1, 2027

## Abstract

Peres and Qin's transition-probability theorem gives exponential upper and lower bounds on the parity bias of the step-reinforced walk on \(\mathbb Z_2\), and their finite-group mixing paper studies its exponential mixing scale. We determine exact Fourier decay, including prefactor and lattice residue restrictions, for every finite abelian group when the fresh step is uniform. For each character order \(q\geq2\) and fixed \(0<\alpha<1\), define
\[
 R_q(\alpha)=\frac1\alpha\int_0^1(1-u^q)^{(1-\alpha)/(q\alpha)}du .
\]
Then the order-\(q\) Fourier coefficient is zero for \(q\nmid n\), and for \(q\mid n\) is asymptotic to \(qR_q(\alpha)^{-n}/(1+(q-1)\alpha)\). We derive this from an exact root-of-unity multitype Yule generating function and prove all its dominant singularities and residues. This determines the leading total variation error on every arithmetic subsequence. Moreover for \(n(1-\alpha_n)\to\lambda<\infty\) we identify the full distributional crossover, not just the order of the mixing scale: a compound Poisson mixture of uniform subgroup laws with an explicit jump distribution. It gives the sharp limit of \((1-\alpha)t_{\mathrm{mix}}^{(\alpha)}(\varepsilon)\) as \(\alpha\uparrow1\) for each fixed group and accuracy. The result uses uniform fresh steps and an abelian group; it does not give an arbitrary-step or general nonabelian exact spectral formula.

## 1. Model, direct sources, and statement

Let \(G\) be a nontrivial finite abelian group written additively, with exponent \(m\), group size \(|G|\), and Haar-uniform probability \(U_G\). The ordinary step-reinforced walk starts at zero, takes its first step \(g_1\) uniform in \(G\), and at integer time \(n\geq2\) independently chooses either a fresh uniform step \(g_n\) with probability \(1-\alpha\), or repeats a uniformly chosen past step with probability \(\alpha\). Write \(S_n\) for its position.

This is the case \(T_n=\mathrm{Id}\) of Peres and Qin [1, Definition 1] and the uniform-step model of their finite-group companion [2]. Their Corollary 1.6, Eq. (5) in [1], gives the parity estimate for \(G=\mathbb Z_2\):
\[
 e^{-(1-\alpha)k}\alpha^k
 \leq 2\mathbb P(S_{2k}=0)-1\leq\alpha^k,
\]
with the odd-time law exactly uniform. Their actual Eq. (37) identifies this bias as the probability that every percolation cluster in a random recursive tree has even size. The present work gives the full asymptotic and extends it to all character orders. The companion [2, Proposition 1.3 and Eq. (3)] proves exponential convergence and defines the mixing time as
\[
 t_{\mathrm{mix}}^{(\alpha)}(\varepsilon)
 =\inf\{n:\|\mathcal L(S_k)-U_G\|_{\mathrm{TV}}\leq\varepsilon
                  \text{ for every } k\geq n\},
 \tag{1}
\]
since distance need not be monotone. Zixuan He's later result [3] gives a general finite-group reinforcement-uniform bound \(C\exp(-c(1-\alpha)n)\). We use and credit the known finite-group mixing and forest framework. Our exact fixed-\(\alpha\) spectral and strong-memory profile statements are for the more restricted uniform abelian case.

For a character \(\chi\in\widehat G\), write \(q=\operatorname{ord}\chi\). For \(q\geq2\), define
\[
 \begin{split}
 \nu_q&=\frac{1-\alpha}{q\alpha},\qquad
 \delta_q=\frac1{1+\nu_q},\\
 R_q(\alpha)
 &=\alpha^{-1}\int_0^1(1-u^q)^{\nu_q}\,du
 =\frac1{q\alpha}\mathrm B(1/q,1+\nu_q)>1 .
 \end{split}
 \tag{2}
\]

**Theorem 1 (exact Fourier coefficients).** For fixed \(0<\alpha<1\) and fixed \(q\), the Fourier coefficient \(p_{n,q}=E[\chi(S_n)]\) is real, nonnegative, depends only on the character order, and satisfies
\[
 p_{n,q}=0\quad(q\nmid n),\qquad
 p_{n,q}=\frac{q}{1+(q-1)\alpha}R_q(\alpha)^{-n}
       \left(1+O(n^{-\delta_q})\right)\quad(q\mid n,\ n\to\infty).
 \tag{3}
\]
For the trivial character it is identically one. The constants in the fixed-parameter error term may depend on \(\alpha,q\). No uniform transfer estimate as \(\alpha\uparrow1\) is assumed.

For any nonzero residue class \(r\) modulo \(m\), or residue zero, put \(g_r=\gcd(r,m)\), with \(g_0=m\). If \(g_r=1\), the law is exactly Haar uniform at every positive time \(n\equiv r\pmod m\). Otherwise let \(q_r\) be the least prime dividing \(g_r\), and write \(Q_r=|G/q_rG|\). Then, along this residue,
\[
 \|\mathcal L(S_n)-U_G\|_{\mathrm{TV}}
 \sim (1-Q_r^{-1})\,
       \frac{q_r}{1+(q_r-1)\alpha}\ R_{q_r}(\alpha)^{-n}.
 \tag{4}
\]
In particular on \(\mathbb Z_2\) the exact even-time bias in [1] is
\[
 2\mathbb P(S_{2k}=0)-1
 \sim\frac2{1+\alpha}\,R_2(\alpha)^{-2k}.
 \tag{5}
\]

**Theorem 2 (strong-memory crossover and sharp mixing time).** Define a positive integer variable \(B\) by
\[
 \mathbb P(B=k)=\frac1{k(k+1)},\quad k\geq1,
 \qquad c_q:=\mathbb P(q\mid B)=\sum_{k\geq1}\frac1{qk(qk+1)}.
 \tag{6}
\]
Let \(\sigma\) be the probability law on \(G\) obtained by sampling \(B\) and then an independent uniform point of the image subgroup \(BG=\{Bg:g\in G\}\). For \(\lambda\geq0\), denote its compound Poisson distribution by \(CP(\lambda,\sigma)\), i.e. the law of the sum of \(\operatorname{Poisson}(\lambda)\) independent \(\sigma\)-steps.

If \(n\to\infty\), \(\alpha_n\in[0,1)\), \(n(1-\alpha_n)\to\lambda<\infty\), and \(n\equiv r\pmod m\), then
\[
 \mathcal L_{\alpha_n}(S_n)
 \xrightarrow{\mathrm{TV}} U_{rG}*CP(\lambda,\sigma).
 \tag{7}
\]
The subgroup \(0G\) is \(\{0\}\), so \(U_{0G}=\delta_0\). Equivalently its character of order \(q\geq2\) has limiting coefficient
\[
 1_{\{q\mid r\}}\exp[-\lambda(1-c_q)].
 \tag{8}
\]
The fixed-\(\alpha\) rate in (2) matches this crossover at first order:
\[
 \log R_q(\alpha)=(1-\alpha)(1-c_q)+O_q((1-\alpha)^2)
       \qquad(\alpha\uparrow1).
 \tag{9}
\]

For every \(0<\varepsilon<1-|G|^{-1}\) there is a unique positive \(\lambda_\varepsilon\) satisfying
\[
 \|CP(\lambda_\varepsilon,\sigma)-U_G\|_{\mathrm{TV}}=\varepsilon.
 \tag{10}
\]
The full nonmonotonic mixing-time convention (1) has the sharp limit
\[
 \lim_{\alpha\uparrow1}(1-\alpha)t_{\mathrm{mix}}^{(\alpha)}(\varepsilon)
   =\lambda_\varepsilon.
 \tag{11}
\]

We prove these claims independently below.

## 2. Forest divisibility and a root-of-unity Yule generating function

The random recursive tree/percolation representation of ordinary SRRW is established in [1,2]: vertex \(j\geq2\) attaches to a uniformly chosen earlier vertex, and its edge is retained when \(j\) repeats a step, deleted when it takes a fresh step. Conditional on the forest, each connected component receives a fresh independent uniform \(G\)-label, and all its vertices carry that value. Therefore if its component sizes are \(s_1,\ldots,s_\ell\),
\[
 S_n\stackrel{\mathrm{law}}{=}\sum_{i=1}^\ell s_i g_i,
 \qquad
 E[\chi(S_n)\mid\text{forest}]
 =\prod_{i=1}^\ell 1_{\{q\mid s_i\}}.
 \tag{12}
\]
The last equality is the elementary character orthogonality for uniform \(g_i\): \(\chi(g_i)^{s_i}\) has mean zero unless \(\chi^{s_i}\) is trivial. In particular
\[
 p_{n,q}=\mathbb P\{\text{every component size is divisible by }q\}
\]
for every \(n\). It is zero unless \(q\mid n\) and is positive whenever \(q\mid n\) and \(0<\alpha<1\) (the no-deletion event has positive probability). The formula of [1, Eq. (37)] is the case \(q=2\).

To derive the exact generating function, it suffices to use the \(q\) possible character values \(\zeta_j=\exp(2\pi i j/q)\) as types. Embed the population growth in a continuous-time Yule branching process: every individual gives birth at rate one, the parent remains, and the new child's type is the parental type with probability \(\alpha\) or an independent uniform type with probability \(1-\alpha\). Start with one individual of uniformly random type. At each total-population birth, the parent is uniformly random among the existing individuals, and the next waiting time is exponential of parameter given by the total population, independent of that parent and the type choice. Thus the type and parent sequence up to population size \(n\) has exactly the ordinary SRRW forest law, independent of the holding times. The product of all type values at that population is the character value in (12).

For a process started with single type \(j\), put
\[
 F_j(t)=E_j\prod_{\text{individuals at time }t}\zeta_{\text{type}},
 \qquad \overline F(t)=q^{-1}\sum_j F_j(t).
\]
The bounded product has absolute value one. The branching property and first-birth argument give the system
\[
 F_j'=-F_j+\alpha F_j^2+(1-\alpha)F_j\overline F,\qquad F_j(0)=\zeta_j .
 \tag{13}
\]
Indeed after the first birth the continuing parent and the new child initiate independent Yule populations from their indicated types; the child starts as type \(j\) with the first probability and as uniform type with the second. This yields (13) as the derivative of the elementary first-event integral equation. Independence of holding times and embedded discrete sequence, and the geometric Yule size law starting from one individual, also give
\[
 \overline F(t)=e^{-t}\sum_{n\geq1} p_{n,q}(1-e^{-t})^{n-1}.
 \tag{14}
\]
The geometric distribution here is \(\mathbb P(N_t=n)=e^{-t}(1-e^{-t})^{n-1}\), obtained from the standard linear-rate pure-birth equations, and the series is absolutely convergent for finite \(t\).

Set \(z=1-e^{-t}\), \(U_j(z)=e^t F_j(t)\), and \(U(z)=q^{-1}\sum_j U_j(z)\). On \(0\leq z<1\) and as analytic germs at zero, (13),(14) become
\[
 U_j'=\alpha U_j^2+(1-\alpha)U_j U,\quad U_j(0)=\zeta_j,
 \qquad U(z)=\sum_{n\geq1}p_{n,q} z^{n-1}.
 \tag{15}
\]
The analytic germ assertion follows either from analytic local existence for the polynomial ODE and the real identity near zero, or directly from the convergent series in (14).

We solve (15) by one common Bernoulli integrating factor. Let \(H(0)=1,L(0)=0\), \(H'=(1-\alpha)UH\), and \(L'=H\). Direct differentiation, or integration of the inverse Riccati equation for each \(U_j\), gives
\[
 U_j(z)=\frac{\zeta_j H(z)}{1-\alpha\zeta_j L(z)}.
 \tag{16}
\]
Using the root-of-unity geometric sum,
\[
 \frac1q\sum_j\frac{\zeta_j}{1-\zeta_j w}
  =\frac{w^{q-1}}{1-w^q},
\]
and \(w=\alpha L\), we obtain
\[
 U=H\frac{w^{q-1}}{1-w^q},\qquad
 H=(1-w^q)^{-\nu_q}.
\]
For the second identity differentiate \(\log H\) with respect to \(w\), giving
\(\frac{1-\alpha}{\alpha}\frac{w^{q-1}}{1-w^q}\), and integrate from zero. We have proved the exact analytic generating function
\[
 \boxed{\displaystyle
 w'(z)=\alpha(1-w(z)^q)^{-\nu_q},\quad w(0)=0,\qquad
 U(z)=\frac{w(z)^{q-1}}{(1-w(z)^q)^{1+\nu_q}} .
 }\tag{17}
\]
In particular on the positive real branch,
\[
 z=\frac1\alpha\int_0^{w(z)}(1-u^q)^{\nu_q}\,du .
 \tag{18}
\]
The first time this inverse reaches \(w=1\) is exactly \(R_q(\alpha)\). The inequality \(R_q>1\) used in (2) follows from \(1-u^q>1-u\) on \(0<u<1\):
\[
 R_q>\frac{1}{\alpha(1+\nu_q)}
      =\frac{q}{1+(q-1)\alpha}>1.
\]

## 3. Dominant singularities and rigorous coefficient asymptotics

In this section \(q\geq2\) and \(0<\alpha<1\) are fixed; abbreviate \(R=R_q,\nu=\nu_q,\delta=(1+\nu)^{-1}\in(0,1)\). We justify that all singularities on the dominant convergence circle are the \(q\) rotated real singularities, and no other point contributes at the same exponential scale.

First the analytic germ \(w(z)\) has nonnegative Taylor coefficients: the series for \((1-w^q)^{-\nu}\) has positive coefficients in all powers of \(w^q\), and coefficient recursion in the first ODE of (17) preserves nonnegativity starting from zero. Its first nonzero powers are \(\alpha z\) and a strictly positive multiple of \(z^{q+1}\). Also uniqueness of the ODE gives
\[
 w(\zeta z)=\zeta w(z),\qquad
 U(\zeta z)=\zeta^{q-1}U(z)
 \quad(\zeta^q=1).
 \tag{19}
\]
The positive real solution of (18) exists analytically for every \(0\leq z<R\), with \(w(z)<1\). Since its nonnegative Taylor coefficients would force a singularity at the positive radius of convergence (Pringsheim's theorem), its Taylor series has radius at least \(R\). Thus \(w\) is analytic on \(|z|<R\), with \(|w(z)|\leq w(|z|)<1\), and \(U\) is analytic there by (17).

Let now \(\theta\) not be a multiple of \(2\pi/q\), and choose any \(0<r_0<R\). The first two strictly positive Taylor terms of \(w\) have different phases on this ray, so the strict triangle inequality gives
\[
 |w(r_0e^{i\theta})|<w(r_0).
 \tag{20}
\]
On this radial path the ODE and the positivity of \(\nu\) yield the upper derivative bound
\[
 \frac{d^+}{dr}|w(re^{i\theta})|
 \leq\alpha |1-w(re^{i\theta})^q|^{-\nu}
 \leq\alpha(1-|w(re^{i\theta})|^q)^{-\nu}
 \tag{21}
\]
as long as its modulus is below one. The first inequality is the upper right derivative inequality for the norm of a differentiable complex function; away from zero it follows by differentiating the modulus, and at zero the same upper bound holds. For the second, in the unit \(w\)-disk the analytic branch of the positive real power in (17) has modulus \(|1-w^q|^{-\nu}\).

Compare (21) with the real increasing solution \(v'=\alpha(1-v^q)^{-\nu}\) starting \(v(r_0)=|w(r_0e^{i\theta})|\). By (18) its time to reach one is strictly larger than \(R-r_0\), precisely because of (20). Ordinary scalar differential comparison, or integration of \((1-v^q)^\nu d v/\alpha\), gives \(|w(re^{i\theta})|\leq v(r)\) up to \(R\). Hence on this ray it stays in a compact subdisk of \(|w|<1\) at \(r=R\), and the derivative is bounded. The value has a limit there. Analytic local existence for the complex ODE with that limiting value continues \(w\), and hence \(U\), through the point \(Re^{i\theta}\). To see it is the original analytic function on the interior side, restrict the new analytic solution to the radial segment; uniqueness of the Lipschitz real-parameter ODE along that segment gives equality, then the identity theorem gives a holomorphic continuation. Thus the circle is analytic away from the \(q\) rotations of \(R\).

Near the positive singularity, write \(v=1-w\). From (18),
\[
 R-z=\frac1\alpha\int_0^v[1-(1-u)^q]^\nu du
 =c\,v^{1+\nu}(1+O(v)),
 \qquad c=\frac{q^\nu}{\alpha(1+\nu)}.
 \tag{22}
\]
The factor \(1+O(v)\) extends analytically near zero as a nonvanishing analytic unit: factor \(q u\) out of \(1-(1-u)^q\), raise the resulting analytic unit to the branch power \(\nu\), and integrate its convergent power series termwise against \(u^\nu\). Consequently the local analytic inverse function theorem applied after taking the power \(\delta=(1+\nu)^{-1}\) gives a slit-neighborhood continuation
\[
 v=( (R-z)/c)^\delta
       \big(1+O(|R-z|^\delta)\big)
\]
with the branch positive for \(z<R\). Inserting into (17) yields
\[
 \begin{split}
 U(z)
 &=q^{-1-\nu}v^{-1-\nu}(1+O(v))\\
 &=\frac{1}{q\alpha(1+\nu)}\frac1{R-z}
     +O(|R-z|^{-1+\delta})
 =\frac{1}{1+(q-1)\alpha}\frac1{R-z}
     +O(|R-z|^{-1+\delta}).
 \end{split}
 \tag{23}
\]
This proves both the actual singularity at \(R\) and the same local estimate at every rotated point by (19). There is a dented complex domain outside the convergence circle except for small excluded outward wedges at these \(q\) points: outside neighborhoods of the roots, compactness of the remaining circular arcs and the continuation already proved give a common neighborhood extending beyond the circle. Near each root the inverse construction (22) is valid in a fixed slit neighborhood, with branches identified on the original disk. Shrinking these neighborhoods yields the standard domain required for coefficient singularity transfer. In particular the error bound in (23) holds in those dented domains, not merely along the real interval.

The principal singular part of \(U\) is the sum of its \(q\) poles:
\[
 U_{\rm pole}(z)=\frac1{1+(q-1)\alpha}
        \sum_{\zeta^q=1}\frac1{\zeta R-z}.
 \tag{24}
\]
Indeed (19) transforms the local pole at \(R\) to precisely this local pole without changing its numerator. Subtracting (24) leaves the \(O(|z-\zeta R|^{-1+\delta})\) remainder at all dominant singularities, and the remainder is holomorphic elsewhere on the indicated dented domain. The standard multi-singularity coefficient transfer bound (the classical Cauchy-contour singularity analysis; see [5, Chapter VI] for its big-O and several-singularity form) gives
\[
 [z^{n-1}](U-U_{\rm pole})
    =O(R^{-n} n^{-\delta}).
 \tag{25}
\]
The factor \(R\) from shifting \(n-1\) rather than \(n\) is absorbed in the fixed constant. Explicitly the transfer exponent is \(1-\delta\in(0,1)\), so a singularity bound \(O((1-z/R)^{-(1-\delta)})\) gives coefficients \(O(R^{-k}k^{-\delta})\). Applying this at each of finitely many equal-modulus roots gives (25); contributions from the other arcs are exponentially smaller.

Finally
\[
 [z^{n-1}]U_{\rm pole}
  =\frac{R^{-n}}{1+(q-1)\alpha}\sum_{\zeta^q=1}\zeta^{-n}
  =1_{\{q\mid n\}}\frac{q R^{-n}}{1+(q-1)\alpha}.
\]
The coefficients at the other residues are exactly zero by (12), not just small error terms. Equations (23)–(25) prove the exact asymptotic (3).

## 4. All finite abelian residue mixing laws

For fixed \(\alpha\), \(R_q(\alpha)\) is strictly increasing as the integer \(q\geq2\) increases. In (2), for every \(u\in(0,1)\), \(1-u^q\) is strictly increasing in \(q\) and the positive exponent \((1-\alpha)/(q\alpha)\) is strictly decreasing. Both changes increase the integrand, giving strict monotonicity.

Fourier inversion on the finite group \(G\) gives
\[
 \mathbb P(S_n=g)
  =|G|^{-1}\sum_{\chi\in\widehat G}
              p_{n,\operatorname{ord}\chi}\overline{\chi(g)}.
 \tag{26}
\]
In a residue \(n\equiv r\pmod m\), only the orders dividing \(g_r=\gcd(r,m)\) can appear. If \(g_r=1\), the trivial character alone remains, giving exactly Haar. Otherwise the smallest nontrivial order available is \(q_r\), the least prime divisor of \(g_r\), and it occurs in the character group by the finite abelian group decomposition. All the other possible orders \(q>q_r\) decay exponentially faster by strict monotonicity and (3). The characters of order exactly \(q_r\), together with the trivial character, are all the characters trivial on \(q_rG\), since \(q_r\) is prime. Therefore
\[
 \sum_{\operatorname{ord}\chi=q_r}\overline{\chi(g)}
 =Q_r 1_{\{g\in q_rG\}}-1,\qquad Q_r=|G/q_rG|.
\]
Uniformly for this finite group, (26) gives the leading signed density difference
\[
 |G|\mathbb P(S_n=g)-1
 =p_{n,q_r}(Q_r1_{\{g\in q_rG\}}-1)+o(p_{n,q_r}).
\]
Half the uniform-group average of the absolute value of the displayed factor is \(1-Q_r^{-1}\). Substituting (3) proves (4). Its \(\mathbb Z_2\) specialization is (5). This establishes the exact fixed-\(\alpha\) finite-group rate in every arithmetic residue, including exact cancellation on residues coprime to the exponent.

## 5. Rare deletions and asymptotically independent descendant sizes

We now prove the high-memory limit with varying \(\alpha_n\to1\) directly, not by assuming a uniform version of the fixed-\(\alpha\) singularity analysis.

Let a random recursive tree on \([n]\) use independent uniform earlier parents. Independently delete each edge from vertex \(j\geq2\) to its parent with probability \(1-\alpha_n\). Let \(K_n\) be the number of deleted edges and \(D_n\subset\{2,\ldots,n\}\) their child labels. If \(n(1-\alpha_n)\to\lambda<\infty\), then \(K_n\Rightarrow\operatorname{Poisson}(\lambda)\), and conditional on \(K_n=k\), \(D_n\) is a uniformly chosen distinct \(k\)-subset independent of the tree. We require their original-tree descendant subtree sizes, not an independent approximation assumed without proof.

**Lemma 1.** For any fixed \(k\), the original descendant subtree sizes of \(k\) uniformly sampled distinct vertices in \(\{2,\ldots,n\}\), ordered by a separate random permutation to keep an exchangeable list, converge jointly to independent variables with law (6). Also the probability that any one of these sampled vertices is an ancestor of another tends to zero.

**Proof.** We give a deterministic-label convergence first. Suppose \(j_{i,n}/n\to u_i\), with \(u_i\in(0,1)\) pairwise distinct. For any two labels \(j<l\), the probability \(j\) is an ancestor of \(l\) is \(1/j\): the subtree size of \(j\) when the tree has \(t\) vertices has mean \(t/j\), by the recursion \(E D_j(t+1)=(1+1/t) E D_j(t)\), initial size one at \(t=j\), and the probability that \(l\) joins it is \(E D_j(l-1)/(l-1)=1/j\). Union over finitely many pairs gives ancestor probability \(O(n^{-1})\) when all \(u_i\) are bounded away from zero. The corresponding descendant subtrees are then disjoint: descendant sets in a rooted tree either are nested or are disjoint.

To identify the joint law, track the sizes of these subtrees as the recursive tree grows. Order the deterministic labels \(j_{i,n}\) increasingly, equivalently their distinct limiting times. At its birth each tracked subtree size is one. When a new ordinary vertex is added at total size \(t+1\), as long as the current tracked subtrees are disjoint, exactly one of them increases by one with probabilities \(D_i(t)/t\), one for each active tracked component, and with the remaining probability none increases. At a designated future label \(j_{i,n}\) there is an exceptional possibility that it attaches to a previously tracked subtree and produces a nesting. Its total probability is \(O(n^{-1})\) by the ancestor bound; for comparison one can simply force the designated vertex to start a new size-one tracked subtree without increasing a previous one (couple until such an exception would occur). This changes the joint final law by \(o(1)\).

We now justify the independent limiting pure-birth processes. Work on a fixed macroscopic interval \(t/n\in[\epsilon,1]\) where all designated label proportions are at least \(\epsilon>0\). For any fixed cutoff \(M\), stop/absorb each tracked size upon exceeding \(M\), allowing all other coordinates to continue until their own cutoffs. Between deterministic birth times the finite-state transition kernel is, on the live coordinates, exactly
\[
 I+\frac1n {\cal L}_{t/n},
 \qquad {\cal L}_x f(s)=x^{-1}
     \sum_{i\text{ active}}s_i(f(s+e_i)-f(s)),
 \tag{27}
\]
with the absorbing convention. Here \(x=t/n\), and all rates are uniformly bounded and continuous in \(x\) on \([\epsilon,1]\) for the finite state space. Ordinary Euler integration of finite-dimensional inhomogeneous Markov matrices therefore converges to the evolution generated by \({\cal L}_x\): this follows by summing the local \(O(n^{-2})\) error for the bounded Lipschitz generator on subintervals away from birth times, with the deterministic initial-coordinate insertions at those times. The birth times converge to the \(u_i\)'s; any discrepancy over the finitely many short boundary subintervals tends to zero by the same bounded-rate estimate. The limiting generator is a sum of generators acting on separate coordinates, giving independent time-inhomogeneous linear birth processes, each born with size one at time \(u_i\) and rate size divided by time. This independence also follows by constructing the coordinates as separate rate-one Yule processes with elapsed Yule times \(\log(x/u_i)\).

Remove the cutoff: \(E D_i(n)=n/j_{i,n}\leq 2/\epsilon\) for large \(n\), and sizes are monotone, so the event a size exceeds \(M\) is at most \(2k/(\epsilon M)\) by Markov and union bound. The limiting independent Yule sizes have the same finite means \(1/u_i\), so their cutoff removal is justified as well. This proves joint convergence for the deterministic label proportions. A Yule process started at one and run for time \(-\log u_i\) has the geometric law with parameter \(u_i\):
\[
 \mathbb P(D_i=k_i\mid u_i)=u_i(1-u_i)^{k_i-1},\quad k_i\geq1.
\]
For uniform distinct sampled labels their random ordered-list proportions converge to independent uniform \((0,1)\) variables \(u_i\), with distinct positive values almost surely. One may couple these proportions to converge almost surely (or use the elementary convergence of uniform finite-grid samples without replacement) independently of the tree; the deterministic convergence just proved, boundedness of probabilities, and dominated convergence identify the unconditional joint limit as the mixture of the product geometric laws. Equivalently condition first on proportions bounded away from zero and then let \(\epsilon\downarrow0\); the exceptional probability is at most \(k\epsilon+o(1)\). The mixture is a product because the limiting proportions are independent, and each marginal is
\[
 \int_0^1 u(1-u)^{k-1}\,du=\frac1{k(k+1)}.
\]
The same cutoff of small label proportions followed by the \(O(n^{-1})\) conditional ancestor estimate proves the final nonnesting assertion. \(\square\)

We can now compute the limiting divisibility event (12). On the no-nesting event for the deleted children, their original descendant subtrees are exactly the detached connected components of the percolated forest: no other deleted child lies within them, and the remaining component is the original tree with all these disjoint subtrees removed. Thus, when \(q\mid n\), all clusters have size divisible by \(q\) if and only if every detached subtree size is divisible by \(q\). The remaining component then has size \(n-\sum\) detached sizes, automatically divisible by \(q\). If \(q\nmid n\), the event is always impossible, regardless of nesting.

Conditional on \(K_n=k\) with fixed \(k\), Lemma 1 and the negligibility of nesting give convergence of this probability, for \(q\mid n\), to \(c_q^k\). The probability for fixed \(k=0\) equals one. Joint convergence of discrete sizes permits evaluation of the divisibility event even though it contains infinitely many integer vectors: convergence in distribution on the countable discrete space plus total mass one implies convergence of probabilities of every subset (or apply finite truncation and tightness). Average over \(K_n\), using its Poisson limit and tightness to restrict the argument first to finitely many \(k\)'s, and obtain
\[
 p_{n,q}\longrightarrow
 1_{\{q\mid r\}}E[c_q^{\operatorname{Poisson}(\lambda)}]
 =1_{\{q\mid r\}}e^{-\lambda(1-c_q)}.
 \tag{28}
\]
This proves (8), uniformly in the sense of any sequence \(n,\alpha_n\) satisfying its conditions, without a fixed-\(\alpha\) asymptotic uniformity assumption.

## 6. Compound Poisson representation and exact mixing-time limit

The jump law \(\sigma=E\,U_{BG}\) has Fourier coefficient of order \(q\) equal to \(c_q\): averaging a character over the image subgroup \(BG\) gives one if \(\chi^B\) is trivial, otherwise zero. The compound Poisson Fourier coefficients are therefore \(e^{-\lambda(1-c_q)}\), and the subgroup law \(U_{rG}\) has Fourier coefficient \(1_{\{q\mid r\}}\). Equation (28) and inversion on the finite group prove the total-variation convergence (7).

To check (9), put \(\epsilon=1-\alpha\). Expanding (2) under its real integral, since both \(|\log(1-u^q)|\) and its square are integrable on \((0,1)\), gives
\[
 \log R_q
 =\epsilon+\frac{\epsilon}{q}\int_0^1\log(1-u^q)\,du+O_q(\epsilon^2).
\]
For example use the integral remainder bound for \(e^{x}\) at the negative \(x=\nu_q\log(1-u^q)\), which is bounded by \(x^2/2\), and \(\nu_q=\epsilon/q+O_q(\epsilon^2)\). By expanding the logarithm with its nonnegative sign reversal and integrating termwise,
\[
 -\int_0^1\log(1-u^q)\,du
 =\sum_{j\geq1}\frac1{j(qj+1)}
 =q c_q.
\]
This proves (9). It matches the independently established crossover; we did not deduce it from a nonuniform complex singularity expansion.

Write
\[
 D(\lambda)=\|CP(\lambda,\sigma)-U_G\|_{\mathrm{TV}} .
\]
The compound Poisson family is a continuous convolution semigroup. Its jump law is \(\sigma=\frac12 U_G+\frac12\sigma'\) for another probability \(\sigma'\), since \(P(B=1)=1/2\). Over an additional time \(t\), the probability of no uniform-type jump is \(e^{-t/2}\) by Poisson thinning. Thus for all \(\lambda,t\geq0\),
\[
 D(\lambda+t)\leq e^{-t/2}D(\lambda)
 \tag{29}
\]
by contraction of total variation under convolution and the fact that a single independent uniform group jump makes the law uniform. The initial value is \(D(0)=1-|G|^{-1}\), continuity follows from the compound Poisson series, and \(D(\lambda)>0\) for every finite \(\lambda\) because at least one nontrivial Fourier coefficient \(e^{-\lambda(1-c_q)}\) is strictly positive. Hence the profile decreases strictly and continuously to zero; this proves existence and uniqueness in (10). Every residue profile in (7) has total variation at most \(D(\lambda)\) by convolution with \(U_{rG}\), with equality for \(r=0\) by definition.

To pass from individual-time profiles to the mixing time that controls *all* subsequent times, we also need a uniform tail estimate in the region \(n(1-\alpha)\to\infty\). Let \(I(n)\) denote the number of isolated vertices (singleton components) of the percolated recursive tree. The source [1, Eq. (14), attributed to [2, Proposition 3.1]] gives
\[
 P(I(n)\leq (1-\alpha)n/8)\leq 2e^{-(1-\alpha)n/18}.
\]
If even one singleton is present, its fresh group value is uniform independent of every other cluster and makes the conditional sum uniform. Thus
\[
 \|\mathcal L(S_n)-U_G\|_{\mathrm{TV}}
 \leq P(I(n)=0)\leq2e^{-(1-\alpha)n/18}.
 \tag{30}
\]
This is only a tail bound and no claim is made that its exponent is sharp. It is valid uniformly in \(\alpha<1\) and \(n\), and is sufficient for the definition (1).

For the lower bound in (11), fix \(0<\eta<\lambda_\varepsilon\) and take times \(n_\alpha\) multiples of \(m\) with \((1-\alpha)n_\alpha\to\lambda_\varepsilon-\eta\) as \(\alpha\uparrow1\). Equation (7) gives distance tending to \(D(\lambda_\varepsilon-\eta)>\varepsilon\), so the all-future condition in (1) forces \(t_{\mathrm{mix}}^{(\alpha)}(\varepsilon)>n_\alpha\) for all sufficiently large \(\alpha\). This yields the desired liminf as \(\eta\downarrow0\).

For the upper bound, fix \(\eta>0\). If for arbitrarily large \(\alpha\) there were a time \(n\geq\lceil(\lambda_\varepsilon+\eta)/(1-\alpha)\rceil\) with distance \(>\varepsilon\), choose such a sequence \(\alpha_k\uparrow1,n_k\). By (30), \((1-\alpha_k)n_k\) must remain bounded after discarding a possible diverging subsequence (on which the distance would tend to zero). Pass to a subsequence with this product tending to \(\lambda\geq\lambda_\varepsilon+\eta\) and with constant residue \(r\bmod m\). Equation (7) gives limiting distance at most \(D(\lambda)\leq D(\lambda_\varepsilon+\eta)<\varepsilon\), a contradiction. Thus the chosen threshold controls *every* subsequent time for sufficiently large \(\alpha\), proving the limsup after \(\eta\downarrow0\). This proves (11).

The exact constant profile in (10) also admits finite Fourier computation on the group. All \(|G|\) characters have explicit coefficients from (6) and (8), and inverse Fourier transformation followed by the finite total variation sum gives \(D\). For example if \(G\) is an elementary abelian \(q\)-group for a prime \(q\), all nontrivial characters have order \(q\); hence
\[
 D(\lambda)=(1-|G|^{-1})e^{-\lambda(1-c_q)},\qquad
 \lambda_\varepsilon=\frac{\log((1-|G|^{-1})/\varepsilon)}
 {1-c_q}.
\]
For general finite abelian groups the finite subgroup residue formula above, rather than a single exponential identity, is the exact profile.

## References and scope

[1] Y. Peres and S. Qin, *Transition probabilities of step-reinforced random walks*, arXiv:2604.07227v2, September 14, 2026. Actual Definition 1, Corollary 1.6 Eq. (5), forest Proposition 2.1, isolated-vertex estimate (14), and parity identity (37). https://arxiv.org/html/2604.07227v2 . These are the direct antecedents of the coarse parity bound and the cluster identity for \(q=2\). We derive all orders and exact asymptotic rather than merely improve one inequality. The revised v2 uses independence of fresh labels as specified in that version; we do not challenge its other theorems.

[2] Y. Peres and S. Qin, *Mixing times of step-reinforced random walks*, arXiv:2604.07207, https://arxiv.org/html/2604.07207 . Actual Proposition 1.3 and Eq. (3) on exponential mixing and the all-future mixing-time definition, Proposition 2.1 on the forest representation, and Proposition 3.1 on isolated cluster counts. This paper gives mixing orders and general upper bounds, not the fixed-uniform-abelian exact Fourier or strong-memory profile computed here.

[3] Z. He, *A reinforcement-uniform mixing rate on finite groups*, WRS-P009716, version 1, December 14, 2026. Actual Theorem 1 gives a reinforcement-uniform upper bound \(C e^{-c(1-\alpha)n}\) for arbitrary irreducible aperiodic finite-group laws, by leaf blocks and norm contraction, directly addressing the source's general uniform-rate question. That exact prior is expressly credited: our result gives the precise fixed-\(\alpha\) exponential base/prefactor and near-unit-reinforcement limiting distribution and mixing constant for uniform abelian steps, not the first uniform finite-group mixing order. https://worldresearchstate.com/research/papers/WRS-P009716/v/1/

[4] H. Guérin, L. Laulin and K. Raschel, *Elephant polynomials*, Aequationes Math. 99 (2025), 751–766, arXiv:2401.04959v2, https://arxiv.org/pdf/2401.04959v2 . Exact recurrence (1), algebraic and special-parameter generating-function results, used in [1] to get its parity bound. In particular their explicit derivative/return computations for special parameters are antecedents, not our claimed scope. The root-of-unity Yule system (17) instead computes the finite-group uniform-step Fourier coefficient of any order \(q\).

[5] P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press (2009), Chapter VI, singularity analysis and transfer theorems including the big-O bound and multiple dominant singularities. The ordinary Yule embedding, root-of-unity Fourier orthogonality, Riccati solution, scalar pure-birth approximations and Poisson limit are classical ingredients. The exact generating function and its complete dominant singularity analysis for divisible forest clusters, and the rare-deletion compound Poisson group profile, are the specific results here.

Targeted searches for exact fixed-parameter parity/cluster-divisibility rates, all character-order uniform abelian reinforced mixing, and strong-memory exact profile found [1,2], classical elephant polynomial work [4], and the directly adjacent reinforcement-uniform estimate [3], not the exact asymptotic and profile derived here. The raw recent research index has the direct adjacent He result and it is credited; the own repository had no exact source-ID match. No first generic branching embedding, finite group mixing theorem, Catalan generating function or general nonabelian formula is asserted. No claim is made when the fresh step distribution is not uniform or when the group itself varies with \(n\), or of a cutoff window for growing finite groups.
