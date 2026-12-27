# Careless coupon collector with arbitrary type-dependent loss and sampling: exact finite transforms and full bounded-burden heavy/dust crossover

Independent internal mathematical and source audits passed; priority provisional. Primary source and attribution: Cruciani–Dudeja FUN2026, DOI 10.4230/LIPIcs.FUN.2026.14, https://arxiv.org/html/2602.20705v1, §1 Future research directions explicitly proposes heterogeneous type loss probabilities p_i. The exact post-loss timing is as in source model. Long arXiv:2605.14511v1 §5 and §6 already treat fixed homogeneous losses and combined clumsy-careless laws, not this heterogeneous theorem. The homogeneous finite tilted-cover factorization and all moving-p laws in our companion (independent internal review completed) are special case; this is a distinct extension of same program, not an additional named-count claim. Classical Poissonization of iid labels and immigration-death chains are credited. Current searches for source and heterogeneous-loss collector returned the source's future direction and Long, no equivalent bounded-burden law, prior provisional. No claim about arbitrary diverging heterogeneous burden.

Mandatory direct prior: Igor Kleiner, *The Fragile Coupon Collector: Random Deadlines, Critical Fragility, and Optimal Sampling*, Mathematics 14(20) (14 Oct 2026) 3729, https://doi.org/10.3390/math14203729, https://www.mdpi.com/2227-7390/14/20/3729. §5 Proposition2 Eq19 gives heterogeneous fragile success E prod s_i^{T_i−1}. His Theorem6 Eq20 subset recurrence is h(I)=[sum_i w_i Q_{I\\{i}} h(I\\{i})]/[1−(1−W_I)Q_I] after matching symbols; discovery type is removed before survival. In our age convention acquisition also requires survival, so F_I(1)=Q_I h(I) for every I, and pi_F=Q_[n] h([n]) exactly. Multiplying Eq20 by Q_I gives our Eq2 at z=1, with Q_{I\\{i}} h(I\\{i})=F_{I\\{i}}(1). Thus finite static stationary-mass DP and its O(n2^n) size are explicitly prior-derived, not new. His Thm7 Eq28 proves uniform static bounded-profile approximation for loss c_i/n² and draw weights a_i/n, bounded a_i away from zero/infinity, and §6 provides independent-exponential static comparison. Our limits permit finitely/countably many heavier losses p_i~a_i/n plus diffuse dust, and concern the recurrent post-loss dynamic hitting law, including exact full time transform and independent convolution. Poissonization of arrival ages does not assert that the actual discrete loss epochs themselves become independent exponential clocks by embedding. All prior overlap is credited; the distinct result is the recurrent dynamic law and the stated broader heavy/dust regime.

## 1. Arbitrary finite sampling and loss rates

n≥1, types i∈[n]. Each round independently chooses type i with probability w_i>0, sum_i w_i=1, adds it, then independently loses each held type i with probability p_i∈[0,1), survival q_i=1−p_i>0. Completion checked after loss. Denote F=[n], T_0 first F hit starting empty, T_pi first F hit starting from the stationary law, allowing time zero. Full stationary law unique even if some p_i=0: use bi-infinite iid selection/loss history; coupling removes each initial discrepancy upon first selection of that type or loss, so any two initial laws coalesce eventually. If q_i=0 or w_i=0 the empty-start collector of that type can never finish (excluded). If all p_i=0 then F is absorbing, stationarity F, T_pi=0; formulas below remain valid.

Define A_i≥1 as number of backward rounds since most recent selection of type i (including its acquisition round). Put C=max_i A_i. Under bi-infinite iid labels every age finite a.s.; ages jointly distributed by backward iid coupon sampling. Stationary full mass and entry flux are exactly
$$\pi_F=\mathbf E \prod_i q_i^{A_i},\qquad \mu=\pi_F(1-\prod_i q_i).$$
Conditional on selections, survival requires no losses for type i from last selection inclusive, independent across types. Entry rate equals departure by stationarity; from F stay one round iff all types survive, so departure as given.

Define C* under tilted backward-selection law
$$\frac{d\mathbb P^*}{d\mathbb P}=
\pi_F^{-1}\prod_i q_i^{A_i}.$$
In exact distribution,
$$T_0\stackrel d=C^*+T_\pi,\quad C^*\perp T_\pi\tag{1}$$
where C* denotes a variable with distribution of C under this tilt. This is an independent distributional representation, not a pathwise time decomposition.

For exact evaluation on all subsets I⊆[n], put W_I=sum_{i∈I}w_i, Q_I=prod_{i∈I}q_i, F_empty(z)=1. Let F_I(z) be the generating function of the backward cover of I weighted by prod_{i∈I}q_i^{A_i}. In the initial backward round each type in I contributes its survival factor, and either a previously unseen type i is selected (remove i), or no new type is selected. The exact triangular recurrence is
$$F_I(z)=\frac{z Q_I\sum_{i\in I}w_i F_{I\setminus i}(z)}{1-zQ_I(1-W_I)}\quad(I\ne\emptyset).\tag{2}$$
It holds for 0≤z≤1 and at all finite regular extensions. Thus pi_F=F_[n](1), E z^{C*}=F_[n](z)/F_[n](1). Equivalently condition on the discovery sequence through subsets I; in stage I the original geometric waiting success W_I is independent of its chosen discovery type (probabilities w_i/W_I). Tilt by power Q_I and normalization changes success to 1−Q_I(1−W_I), and the order weights are determined by the products Q_I w_i/[1−Q_I(1−W_I)]. Conditional on order the stage waits remain independent. Unconditional order is generally not uniform and C* is not generally a sum of fixed independent geometric variables with deterministic rates. The recursion is exact O(n2^n) arithmetic operations, not claimed polynomial for arbitrary heterogeneous rates.

For full-start u_t=P_F(S_t=F), and empty-start v_t=P_0(S_t=F),
$$u_t=\mathbf E\prod_i q_i^{\min(A_i,t)},\qquad
v_t=\mathbf E[\prod_i q_i^{A_i}1_{\{C\le t\}}]=\pi_F P(C^*\le t).$$
These use the same exact post-loss conventions: if no selection within t rounds, initial full type survives t times, whereas initial empty cannot contribute. To compute u_t, put U_empty(t)=1, U_I(0)=1 and
$$U_I(t)=Q_I[(1-W_I)U_I(t-1)+\sum_{i\in I}w_i U_{I\setminus i}(t-1)],\quad t\ge1.$$
Then u_t=U_[n](t). Define D(z)=sum_{t≥0}(u_t−pi_F)z^t. Renewal at first hit of F gives
$$
\mathbf E z^{T_0}=\frac{\pi_F\mathbf E z^{C^*}}{\pi_F+(1-z)D(z)},\qquad
\mathbf E z^{T_\pi}=\frac{\pi_F}{\pi_F+(1-z)D(z)}.\tag{3}
$$
Indeed sum_t v_t z^t=pi_F E z^{C*}/(1−z), while stationarity gives sum_t P_pi(S_t=F)z^t=pi_F/(1−z). In each, convolution with the F-start return sequence follows by Markov property incl time-zero hit. Uniqueness of PGFs yields (1). This identity is valid initially on [0,1); convergence of sums beyond 1 used only as explicitly justified in §5. Exact mean E T_0=F_[n]'(1)/F_[n](1)+D(1)/pi_F follows by differentiating (3). Finite exponential moments for fixed parameters follow from repeated blocks of n prescribed distinct draws and no losses, an event of uniformly positive probability from every initial state. No restriction on heterogeneous finite rates other than stated.

Coupling bound: share every future draw and loss across chains started full and stationary. A discrepancy of type i survives t rounds only if no draw of i and no loss of i, probability r_i^t where r_i=(1−w_i)q_i. Its stationary marginal present probability is w_i q_i/(1−(1−w_i)q_i) by the one-step affine recurrence, so stationary missing probability is p_i/[1−(1−w_i)q_i]. Therefore
$$0\le u_t-\pi_F\le\sum_{i=1}^n\frac{p_i}{1-(1-w_i)q_i}\,r_i^t.\tag{4}$$
The lower bound also follows from the age formula, which makes u_t decreasing to pi_F. Thus D analytic in |z|<1/max_i r_i (if all r_i=0 then only D(0) may be nonzero). This gives exact finite positive series and avoids unsupported independence of visits.

## 2. Critical heavy/dust limit under uniform draws

For the following theorem only, w_i=1/n. Set a_{n,i}=n p_{n,i}; sort types so these rates decrease in i. Assume
$$\sum_{i=1}^n a_{n,i}\to A<\infty,\qquad a_{n,i}\to a_i\ge0 \quad\text{for every fixed }i.$$
As usual extend a_{n,i}=0 for i>n; every bounded-total array admits such subsequences. Then sum_{i≥1} a_i≤A by Fatou. The diffuse remainder (dust) is a_0=A−sum_{i≥1}a_i≥0; this is not necessarily a single type.

Let Z(t) be a collection of independent processes:
- For each i≥1 with a_i>0, a type is present or missing, with loss present→missing rate a_i, recovery missing→present rate 1. Begin it in its stationary distribution (missing with probability a_i/(1+a_i)).
- Independently, a dust immigration-death count with immigration rate a_0 and death rate k when there are k missing, begun at stationary Poisson(a_0).
Let Theta be first time all processes have zero missing, allowing time zero. This countable Markov model is well defined: total loss intensity of heavy types≤sum a_i finite, total initial missing count is a.s. finite by summability, each missing type recovers at rate 1; dust has finite immigration and finite initial count. On bounded intervals only finitely many losses/immigrations and resulting departures a.s., and no simultaneous jumps almost surely. Independent construction gives the stated invariant law. Define
$$\pi_*=\exp(-a_0)\prod_{i\ge1}(1+a_i)^{-1}>0,$$
$$u_*(t)=\exp[-a_0(1-e^{-t})]\prod_{i\ge1}\frac{1+a_i e^{-(1+a_i)t}}{1+a_i}.$$
These are the stationary mass of all-present and its time-t return probability from all-present. Product convergence follows by sum a_i<∞; formula comes from explicit two-state transition and surviving immigrants Poisson(a_0(1−e^-t)).

**Theorem.** With G standard Gumbel independent of Theta,
$$T_0/n-\log n\Rightarrow G+\Theta,$$
with convergence of all fixed absolute moments and signed integer moments. More precisely C*/n−log n⇒G and T_pi/n⇒Theta with all moments. Its Laplace transform is
$$\mathbf E e^{-s\Theta}=\frac{\pi_*}{s\int_0^\infty e^{-st}u_*(t)dt}\quad(s>0),$$
and E Theta=π_*^{-1}∫_0∞(u_*(t)−π_*)dt. All initial variables are independent in the effective model. The homogeneous m=n²p→a case corresponds to pure dust a_0=a and no heavy types. This theorem permits, for example, finitely many types with p_i~a_i/n while every other type has p_i of order 1/n² or zero. Total burden bounded is essential to proof; no claim for divergent total or nonuniform sampling in this asymptotic portion.

## 3. Discrete-to-continuous tilted ages via independent Poissonization

Let β_{n,i}=−n log q_i. Max a_{n,i} bounded; hence p_i≤M/n for some M finite. Uniformly for large n, 0≤β_i−a_{n,i}≤C a_{n,i}²/n. Summing gives o(1) (sum a²≤M²), so sum β_i→A, fixed coordinates β_i→a_i, and sorted ordering same as a. Suppress n in β.

Keep the backward iid uniform labels. Attach independent iid Exp(1) interarrival times E_r and τ_k=sum_{r≤k} E_r. This is rate-one Poisson marked by uniform labels. By Poisson splitting each label process is independent rate1/n. Therefore the continuous first arrival/age Y_i=τ_{A_i}/n over each type is iid Exp(1); although A_i dependent, these continuous ages are independent.

We claim max_i |Y_i−A_i/n|→0 in probability. Take L=ceil(3 n log n); union bound P(max A_i>L)≤n(1−1/n)^L≤n e^{-L/n}→0. On the other event the error bound is n^{-1}max_{k≤L}|τ_k−k|, whose second moment≤4L/n²→0 by martingale maximal inequality. With W_d=exp(−sum_i β_i A_i/n), W_c=exp(−sum_i β_i Y_i), bounded total β and the 1-Lipschitz map exp(−x) on nonnegative reals give |W_d−W_c|→0 in probability and in L¹ by their boundedness by 1. Also for fixed t≥0 and L_n=floor(nt),
$$\left|\exp[-\sum_i\beta_i\min(A_i/n,L_n/n)]-\exp[-\sum_i\beta_i\min(Y_i,t)]\right|\to0\quad\text{in }L^1,$$
using min Lipschitz and |L_n/n−t|≤1/n. In particular
$$\pi_F=\mathbf E W_d=\prod_i(1+\beta_i)^{-1}+o(1),$$
$$u_{L_n}=\prod_i\frac{1+\beta_i e^{-(1+\beta_i)t}}{1+\beta_i}+o(1),$$
because E exp(−βY)=1/(1+β), E exp(−β min(Y,t))=(1+β e^{-(1+β)t})/(1+β) for Y exponential rate1.

To take product limits, split first K coordinates and tail. For every n≥K+1, β_{n,K+1}≤C/(K+1) by sorted order and bounded sum. Tail sum β converges for fixed K to A−sum_{i≤K}a_i. Taylor log(1+x)=x+O(x²) near zero gives sum of tail errors≤C'/(K+1). Thus log stationary product→−sum_i log(1+a_i)−a_0. Similarly f_t(x)=log[(1+x e^{-(1+x)t})/(1+x)] satisfies f_t(0)=0, f_t'(0)=e^-t−1 and bounded second derivative on a small fixed interval for fixed t. Tail sum f_t differs from (e^-t−1) tail sum x by O_t(1/(K+1)); pass n→infty then K→infty. This proves pi_F→π_*>0 and u_floor(nt)→u_*(t). In particular finite-burden stationary full mass need not be exp(−A); heavy types contribute the exact product of two-state probabilities.

## 4. Tilted startup limit and moments

Consider the two tilted laws on joint label and clock histories with densities W_d/E W_d and W_c/E W_c. Their total variation distance tends to zero by L¹ convergence and common positive normalization limit. Under continuous tilt the coordinates Y_i remain independent but are Exp(1+β_i). For fixed real x and n large, the exceedance probabilities above log n+x are
$$b_{n,i}=\exp[-(1+\beta_i)(\log n+x)].$$
Their sum tends to e^-x, because each ≤e^-x/n and the difference from n unweighted probabilities is at most
$$(e^{-x}/n)(\log n+x)\sum_i\beta_i\to0.$$
Also max b≤e^-x/n→0, so ∏(1−b_{n,i})→exp(−e^-x). Thus max Y_i−log n→Gumbel under continuous tilt. The uniform age error in §3 remains o_p(1) under either tilt, since each tilted Radon–Nikodym density uniformly bounded by constant; and the two laws have vanishing TV. Therefore max A_i/n−log n under discrete tilt, i.e. C*/n−log n, tends to same Gumbel.

For all moments, the ordinary uniform coupon cover C=sum of independent Geom(j/n) has uniform exponential moments of |C/n−log n| at some positive parameter. A direct proof: the log mgf of each Geom(d) centered has second derivative ≤C/d² for arguments |x|≤1/(4n) by denominator 1−(1−d)e^x≥d/2. Thus the log mgf of (C−E C)/n at |θ|≤1/4 is ≤C θ² sum j^{-2}, and E C/n−log n=H_n−log n bounded. Apply both signs. The tilted discrete law is dominated by 1/pi_F times original, uniformly bounded, so C*/n−log n has same type of uniform exponential-moment bound. This establishes UI of all powers.

## 5. Stationary waiting limit and uniform moments

In (4), uniform draws give missing probability≤n p_i=a_{n,i}, since denominator p_i+(1−p_i)/n=(1+(n−1)p_i)/n≥1/n. Also r_i≤1−1/n. Hence uniformly for bounded total burden
$$0\le u_t-\pi_F\le \left(\sum_i a_{n,i}\right)e^{-t/n}\le M e^{-t/n}.$$
From §3 and dominated Riemann sums, for real s>−1,
$$n^{-1}D(e^{-s/n})\to\int_0^\infty e^{-st}(u_*(t)-\pi_*)dt.$$
The bound on each interval is uniform in n along fixed s, and pi_F→π_*. Using (3) for s≥0 gives the limit transform π_* / [π_*+ s∫e^-st(u_*−π_*)]=π_*/[s∫e^-st u_*]. This is precisely first hitting time transform of the effective independent heavy/dust process starting in stationarity: its occupation probability at every t is π_*, use strong Markov at all-present first hit and integrate over t. For an infinite hit time use exp(−s∞)=0. The transform tends to one as s↓0 by integrability of u_*−π_* (which inherits ≤M e^-t from convergence), proving the effective hit finite a.s. Also possible all rates zero, Θ=0.

Uniform exponential moments on T_pi/n follow as in homogeneous result but independently: choose b∈(0,1/2) sufficiently small so that z=e^{b/n} satisfies (z−1)D(z)≤π_F/2 for large n, using D(z)≤C M n and positive lower bound for π_F. D analytic for |z|<exp(1/n) by uniform coupling bound. The denominator in (3) is positive on [1,z] since D's coefficients nonnegative and endpoint positive. The nonnegative-coefficient PGF for T_pi is already analytic around 1 for fixed n (prescribed success blocks). If its radius≤z, Pringsheim yields a positive real singularity contradicted by identity (3), which is analytic in neighborhoods along that interval. Hence E exp(b T_pi/n)≤2 uniformly. This gives convergence of every fixed moment, including E Theta via expansion of its transform. The independent factorization (1), C* limit from §4, and uniform exponential controls imply the full theorem.

## 6. Scope and checks

Exact finite formulas allow arbitrary positive sampling weights and heterogeneous survival q_i>0, including deterministic survival q_i=1; asymptotic theorem only uniform draws and bounded total rates along stated heavy/dust subsequences. Loss of newly acquired type included in age one. Conditional independence is in Poissonized continuous ages after tilt, not falsely assumed for discrete coupon ages. Heavy types' cumulative rate summability supports countable effective Markov chain; dust is independent immigration-death. Independent time convolution is a distributional consequence of first-hit renewal. Uniform moment bounds not inferred from weak convergence. No assertion of full unequal-weight or divergent heterogeneous phase diagram. The heterogeneous future direction in source is addressed precisely within these scopes; no additional named-open-problem count claimed.
