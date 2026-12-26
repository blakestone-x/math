# Universal intrinsic-clock functional convergence of near-critical INAR(1), without immigration moments

26 December 2026. Mathematical companion to the complete DSD marginal-limit characterization of the 2007 Györfi–Ispány–Pap–Varga INAR open problem. The prior functional theorem of Kevei–Kubatovics, arXiv:2412.03325, Journal of Applied Probability 2026, establishes a stationary continuous-time branching-immigration functional limit under specified offspring and immigration moment/regularity assumptions, including pure death for Bernoulli offspring. We explicitly credit that theorem and transition structure. The new proposed strengthening is a universal converse: in the Bernoulli-thinning INAR(1) case, **mere convergence of the one-time marginal laws**, with no immigration moment assumptions, already implies functional convergence on the intrinsic time clock. No claim of new general branching-process functional machinery or external priority.

## 1. The theorem and exact limiting process

For independent nonnegative integer immigrations ε_n and independent Bernoulli thinnings let
\[
X_0=0,\quad X_n=T_{\rho_n}X_{n-1}+\varepsilon_n,\quad
0\le\rho_n<1,\quad \rho_n\to1,\quad \sum_n(1-\rho_n)=\infty .
\tag{1}
\]
As usual \(T_s X\) is binomial thinning conditional on X, and all immigrant and offspring variables are independent over times, with the branching convention of the original INAR model. Assume only that \(X_n\Rightarrow\pi\) for a proper probability law π on N_0. In particular finite immigration means, uniformly bounded moments, and regularity of normalized immigration probabilities are not assumed.

By the preceding exact marginal classification, π is discretely self-decomposable, i.e. its pgf P is
\[
P(z)=\exp\left(\sum_{j≥1}\mu_j(z^j-1)\right),\quad
\mu_j\ge0,\quad \sum_j\mu_j<∞,\quad
j\mu_j\ \text{nonincreasing}.
\tag{2}
\]
Let \(c_j=j\mu_j-(j+1)\mu_{j+1}\ge0\), so \(\sum_j c_j=\mu_1<∞\). If π=δ0 then all rates are zero. Let \(Y(t)\) be the stationary pure-death process with compound Poisson batch immigration: each individual independently dies at rate 1, and independent immigration batches of size j occur at rate c_j. Equivalently take a Poisson point process of marked batches of total rate μ_1, with mark distribution c_j/μ_1 if μ_1>0. Starting with law π independent of future clocks gives the process on t≥0; its stationary consistent distributions give a two-sided version. This process is well defined even if the immigration batch mean is infinite: its event count is locally finite, initial population finite almost surely, and every batch has finite integer size, so on every finite time window there are only finitely many immigration events and possible deaths, with finite population throughout.

Choose n_0 such that 0<ρ_n<1 for n>n_0. Define the intrinsic clock
\[
a_{n_0}=0,\qquad a_n=\sum_{k=n_0+1}^n-\log\rho_k,\qquad
\kappa(u)=\max\{k≥n_0:a_k\le u\}\quad(u≥0).
\tag{3}
\]
The clock is strictly increasing to infinity, and its deterministic step sizes tend to zero. For every T>0 and all sufficiently large n so a_n≥T, define
\[
Y_n(t)=X_{\kappa(a_n+t)},\quad -T\le t\le T.
\tag{4}
\]
This is a right-continuous step process, equal to X_k on the interval where κ=k, with every generation jump retained at its actual intrinsic grid time.

**Theorem.** Under (1) and proper marginal convergence alone, for every finite T>0,
\[
\boxed{(Y_n(t))_{-T\le t\le T}
\Rightarrow (Y(t))_{-T\le t\le T}
\quad\text{in the Skorokhod }J_1\text{ topology}.}
\tag{5}
\]
Thus the convergence holds on every bounded intrinsic-time window, including the past and the future of generation n. The two-sided limit is stationary. Combined with the exact DSD marginal classification, every stationary law in (2) can be realized with this functional limit along any schedule (1), through the previously given exact independent residual immigration construction. Conversely any proper functional limit with these converging marginals has precisely this stationary batch-immigration/death transition law. No claim for non-Bernoulli offspring, summable cumulative deficits, or a rate of convergence.

## 2. Exact transitions and finite-dimensional limits

Write \(L_s(z)=1-s+s z\), and let P_n be the pgf of X_n. For k≤l put \(p_{k,l}=\prod_{r=k+1}^l\rho_r\), so for k≥n_0 it equals \(e^{-(a_l-a_k)}\). By the independent thinning/immigration decomposition
\[
X_l\stackrel d=T_{p_{k,l}}X_k+Z_{k,l},
\]
where Z consists of all surviving immigrants after k and is independent of X_k and its descendants. It gives, for real z∈[0,1] with positive denominator,
\[
E[z^{Z_{k,l}}]=\frac{P_l(z)}{P_k(L_{p_{k,l}}(z))}.
\tag{6}
\]
For large k the denominator is at least \(P_k(0)\ge P(0)/2>0\): discrete self-decomposable proper laws have positive mass at zero (proved in the marginal companion). Conditional on X_k=x, the full transition law of X_l is the convolution of Bin(x,p_{k,l}) and the law of Z_{k,l}.

Fix times −T≤t_1<⋯<t_m≤T and write k_i=κ(a_n+t_i). Every k_i→∞, and as the mesh shrinks, \(a_{k_i}-(a_n+t_i)\to0\). Thus \(p_{k_i,k_{i+1}}\to s_i=e^{-(t_{i+1}-t_i)}\). Marginal convergence P_{k_i}→P, tightness and continuity of the pgf evaluation give, for each z∈[0,1],
\[
E[z^{Z_{k_i,k_{i+1}}}]\to Q_{s_i}(z):=\frac{P(z)}{P(L_{s_i}(z))}.
\tag{7}
\]
For example to justify moving argument in the denominator, truncate X_{k_i} to a fixed finite set by tightness, use uniform continuity of finitely many monomials on [0,1], and then make the discarded probability small. The ratio is a probability pgf since P is DSD; residual variables are also tight because stochastically bounded by X_{k_{i+1}}. Hence pointwise ratio convergence and pgf uniqueness imply weak residual convergence. For every fixed starting x, the binomial law converges, and so the conditional transition kernel converges weakly to \(T_{s_i}x+\zeta_{s_i}\), where \(\zeta_{s_i}\) has pgf Q_{s_i} and is independent of the thinning.

The limiting batch/death process has exactly this transition kernel. Its initial individuals have independent survival probabilities e^-t over an elapsed interval t. For immigrants arriving at time u∈[0,t], each of their particles survives to t with probability e^{-(t-u)}. The Poisson marked-batch formula for surviving immigrants therefore gives exponent
\[
\int_0^t \sum_{j≥1}c_j\{(1-e^{-v}+e^{-v}z)^j-1\}\,dv
=H(z)-H(L_{e^{-t}}(z)),\qquad H=\log P,
\]
using the identity (9) of the marginal companion, \(B(z)=-(1-z)H'(z)=\sum c_j(z^j-1)\). The sum/integral are absolutely convergent for real z∈[0,1] because total batch intensity finite; no batch mean is required. Thus the residual pgf is Q_{e^-t}. Starting with π, the product of its thinned pgf and this residual pgf equals P, so the process is stationary; its finite-dimensional distributions are shift invariant. Its paths have no jump at any fixed deterministic time almost surely, as each of finitely many possible events on a bounded window has a continuous time law (initial particle lifetimes and Poisson times).

Finally apply the Markov transition factorization at the selected k_i. The first marginal converges to π, and successive kernels converge on each fixed finite start x as established. Restrict intermediary state values to a finite set using tightness of each marginal, so on that finite set transition convergence is uniform; sum finitely many joint point masses or expectations of bounded test functions. Make discarded marginal tails arbitrarily small by a union bound. This proves convergence of all finite-dimensional distributions to the stationary limit above, including the endpoints −T and T.

## 3. Compact containment without moments: total immigration is tight

The key tightness input is stronger than one-time tightness and uses nonnegativity of descendants. For fixed T let \(k_n=\kappa(a_n-T)\) be the first index of the window and \(l_n=\kappa(a_n+T+1)\) a slightly extended right endpoint. Both tend to infinity. Let
\[
S_n=\sum_{r=k_n+1}^{l_n}\varepsilon_r
\]
be the total number of immigrant individuals over this whole finite window, not only surviving immigrants. Although each term has finite values almost surely, their expectations can be infinite. We claim the laws of S_n are tight.

Indeed, conditional on all immigration counts in that window, surviving immigrant individuals at l_n are independent Bernoulli variables with survival probabilities \(p_{r,l_n}=\exp(-(a_{l_n}-a_r))\). They come from disjoint immigrant lineages in the independent branching construction. Since the maximal intrinsic interval length \(a_{l_n}-a_{k_n}\le2T+1+o(1)\), their probabilities are all at least some deterministic \(s_0=e^{-(2T+2)}>0\) for all sufficiently large n. Thus the immigrant survivor count conditionally dominates a binomial variable \(\mathrm{Bin}(S_n,s_0)\), by a coupling with independent common uniform random variables for the survival indicators. The full X_{l_n} moreover includes the surviving earlier population, so for every integers M,K≥1,
\[
\mathbb P(X_{l_n}>K)\ge
\mathbb P(S_n\ge M)\,\mathbb P(\mathrm{Bin}(M,s_0)>K).
\tag{8}
\]
This inequality follows by conditioning on the immigration counts, using monotonicity in binomial trial number; independence between S_n and the full state X_{l_n} is not asserted or needed. The marginal laws of X_{l_n} are tight by hypothesis. Given an error tolerance, choose K such that their tails are small, and then choose M large so the fixed binomial tail on the right exceeds, say, 1/2 (its mean tends to infinity and binomial LLN or Chebyshev suffices). Inequality (8) proves S_n tight.

At every generation in the extended window, the queue population is at most the starting population \(X_{k_n}+S_n\) pathwise, because Bernoulli reproduction can only delete existing particles. Thus
\[
\sup_{-T\le t\le T+1}Y_n(t)\le X_{k_n}+S_n
\tag{9}
\]
is tight (the definition (4) is extended to T+1). This is compact containment in the discrete state space. No expected total immigration bound was used; (8) works when all immigration means are infinite.

## 4. Uniform rarity of any immigration on shrinking intrinsic intervals

We next show a deterministic small-window estimate that will apply at stopping times. Let \(\eta_n\) be any deterministic sequence decreasing to zero, and consider any integer pair k≤l in the extended analyzed index window \([k_n,l_n]\), with \(a_l-a_k\le\eta_n\). Endpoints k,l both tend uniformly to infinity. Write \(p=p_{k,l}\ge e^{-\eta_n}\to1\) uniformly. From (6) at z=0,
\[
\mathbb P(Z_{k,l}=0)=\frac{P_l(0)}{P_k(1-p)} .
\tag{10}
\]
Uniformly over this family of pairs, \(P_l(0),P_k(0)\to p_0=P(0)>0\), because the index minimum tends to infinity and degree-zero probabilities converge under marginal weak convergence on N_0. Also, for any pgf and 0≤q≤1,
\[
0\le P_k(q)-P_k(0)=\sum_{m≥1}P(X_k=m)q^m\le q .
\]
So both numerator and denominator in (10) tend to p_0 uniformly, giving
\[
\sup_{k,l:\,a_l-a_k\le\eta_n}\mathbb P(Z_{k,l}>0)\longrightarrow0.
\tag{11}
\]
This is a uniform zero-probability argument, not an exchange of growing-window moments.

Let \(S_{k,l}=\sum_{r=k+1}^l\varepsilon_r\) count all immigrant individuals in this shorter interval. On \(\{S_{k,l}>0\}\) there is at least one immigrant. Conditional on the immigration counts, each immigrant's survival probability until l is at least \(p_{k,l}\ge e^{-\eta_n}\) (choose, for example, the first immigrant under any deterministic labeling). Hence
\[
\mathbb P(Z_{k,l}>0)\ge e^{-\eta_n}\mathbb P(S_{k,l}>0).
\]
Combining with (11) proves
\[
\boxed{\sup_{k,l:\,a_l-a_k\le\eta_n}\mathbb P(S_{k,l}>0)\longrightarrow0 .}
\tag{12}
\]
The case k=l is harmless (zero immigration). This controls **any** immigration, including those born and dead before l, not just changes in the endpoint state or observed survivors. It resolves the possibility of hidden rapid intermediate bursts. It needs only proper marginal convergence and p_0>0, not bounds on normalized immigration probabilities.

## 5. Aldous tightness on the intrinsic grid

Work on [−T,T] with filtration \(\mathcal G^{(n)}_t=\mathcal F_{\kappa(a_n+t)}\), where \(\mathcal F_k\) contains all graphical data through generation k. This step filtration is right-continuous, is constant between deterministic intrinsic grid times, and Y_n is adapted. Include the window extension through T+1 to permit endpoint comparisons.

Let τ_n be any \(\mathcal G^{(n)}\) stopping time with −T≤τ_n≤T, and δ_n≥0 be deterministic with δ_n→0. Put \(K_n=\kappa(a_n+\tau_n)\). This is a discrete \(\mathcal F_k\)-stopping time: for integer m within the range,
\[
\{K_n\le m\}=\{\tau_n<a_{m+1}-a_n\},
\]
which is \(\mathcal F_m\)-measurable because it is a countable union over rational r<a_{m+1}−a_n of events \(\{\tau_n\le r\}\), and for r before the next grid time the available information is contained in \(\mathcal F_m\). Bounds at the interval endpoints give the same claim for all m; the strict inequality ensures exact next-grid boundary is not misclassified. Since the future offspring and immigration arrays are independent of the past at each deterministic generation, conditioning at K_n leaves them independent with their corresponding deterministic index-specific laws, by summing over possible values of this stopping index.

Define \(h_n=\delta_n+\sup_{r≥k_n,\,r\le l_n+1}(a_r-a_{r-1})\), treating the first term in the sup only for r>n_0. The deterministic mesh bound tends to zero, hence \(h_n\to0\). For any τ_n as above the generation interval from K_n through \(\kappa(a_n+\tau_n+\delta_n)\) is contained in \([K_n,L^+_n(K_n)]\), where
\[
L^+_n(k)=\min\left(l_n,\ \max\{r\ge k:a_r-a_k\le h_n\}\right).
\]
For n large δ_n≤1/2, so the actual endpoint lies within the extended window and the inclusion holds. In fact \(a_n+\tau_n-a_{K_n}\) is less than one grid increment, hence the intrinsic time displacement to the actual endpoint is at most δ_n plus that mesh. The deterministic function \(L^+_n(k)\) is defined on the possible k's, and its interval length is at most h_n.

Conditional on \(\mathcal F_{K_n}\), the probability of any immigration after K_n and up through \(L^+_n(K_n)\) is at most the deterministic supremum in (12) with \(\eta_n=h_n\), tending to zero. For the individuals already present at K_n, conditional on their count \(X_{K_n}\), each survives independently until \(L^+_n(K_n)\) with probability \(p_{K_n,L^+_n(K_n)}\ge e^{-h_n}\). On \(\{X_{K_n}\le M\}\), the conditional probability that any such individual dies at any point in that interval is at most \(M(1-e^{-h_n})\), by a union bound (once an individual dies it cannot reappear in Bernoulli thinning). If no new immigrant and no death of existing individuals occur, the path is constant over that generation interval, regardless of possible grid time equality.

Consequently, for any M≥1,
\[
\begin{split}
\mathbb P(Y_n(\tau_n+\delta_n)\ne Y_n(\tau_n))
&\le \mathbb P\!\left(\sup_{-T\le t\le T+1}Y_n(t)>M\right)\\
&\quad+\sup_{k,l:\,a_l-a_k\le h_n}\mathbb P(S_{k,l}>0)
+M(1-e^{-h_n}).
\end{split}
\tag{13}
\]
The first term can be made arbitrarily small uniformly for sufficiently large n by (9), and the other two tend to zero for fixed M. Thus for any such stopping time sequence and δ_n→0 the probability of a change over the corresponding short interval tends to zero. This proves Aldous's stopping-time increment condition for Skorokhod tightness (stronger than convergence in probability of increments in the usual real metric). If one uses the formulation stopping at T, the same bound applies to (τ_n+δ_n)∧T because the generation interval only shortens.

Compact containment (9) together with Aldous's criterion gives tightness of Y_n in D([−T,T],N_0) with J1 topology. One may view the state space as the closed subset N_0 of the real line, a complete separable metric space; the same criterion applies. For any subsequential limit, finite-dimensional distributions at a convergence-determining dense set of times agree with those of the stationary pure-death/immigration process proved in §2 (using standard tightness plus finite-dimensional convergence to a stochastically continuous process). That process has no deterministic-time jumps and is càdlàg, so its law is determined on this space by such finite-dimensional distributions and the endpoint marginals. Hence every subsequential limit is the same, and tightness yields (5). This completes the theorem.

## 6. Source, prior and precise scope

- Györfi–Ispány–Pap–Varga, “Poisson limit of an inhomogeneous nearly critical INAR(1) model,” Acta Sci. Math. (Szeged) 73 (2007),789–815, arXiv:math/0703754, primary journal PDF https://acta.hu/download.phtml?id=2967, p.789 recursion and p.809 compound-Poisson open problem. The separate marginal companion supplies its exact DSD characterization and exact source-Theorem-5 subclass. No claim of new DSD theory (Steutel–van Harn 1979) or standard generating-function thinning.
- Péter Kevei and Kata Kubatovics, “Functional limit theorems for branching processes in a nearly degenerate varying environment,” Journal of Applied Probability, published online 20 May 2026, arXiv:2412.03325, primary source https://arxiv.org/pdf/2412.03325, Theorem 5 and following text, PDF pp.7–8; published page https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/functional-limit-theorems-for-branching-processes-in-a-nearly-degenerate-varying-environment/6C815EAF31E68938B97D6EB15247F2CA. Their functional theorem assumes offspring conditions (C1)–(C3) and immigration moment/regularity (C4) or (C4′), treats broader branching mechanisms, and already gives a stationary continuous-time branching process with immigration and transition pgf quotient. In their Bernoulli/single-survivor case ν=0 reproduction becomes rate-one pure death. The deterministic time clock they use is equivalent to a log-clock in this case via inverse cumulative thinning products. We expressly credit that prior restricted-regularity functional result and transition formula. The proposed strengthening here is for Bernoulli thinning only: once a proper marginal limit exists, no additional immigration moment or normalization assumptions are needed for J1 convergence, with proof of compact containment through the surviving fraction of total immigrant counts, and uniform shrinking-interval immigration/no-death estimates controlling stopping-time increments.
- Aldous's tightness criterion, Markov kernel finite-dimensional convergence, Poisson batch thinning, and DSD stationary pgf factorization are standard methods, not independently claimed as discoveries. Conventional focused searches using exact source and near-critical INAR/no-moment functional keywords found the Kevei–Kubatovics theorem and adjacent prior; comprehensive specialist priority remains provisional.
- No functional theorem for arbitrary non-Bernoulli offspring, summable deficits, absence of marginal convergence, or rates of convergence is claimed. This result concerns compact intrinsic-time windows. It includes infinite-mean DSD targets and infinite-mean immigration (when model realizes those) precisely because the proof uses only tightness, nonnegativity and thinning survival, not expected populations. No formal verification or external peer review claimed.