# Buffer-invariant consecutive loss counts in critical M/GI/1/n: exact classification

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `353cbe692af703af9042df5bfed277ad51691ad0641356f2461b2d958fcdddbb`. No external review or settled priority. The source’s separate n=0 expression ρ P(A≥k) is neither the customer-weighted reward nor the normalized burst ratio; at critical exponential service k=1 it gives 1/2 rather than E L=1. This is a mathematical source discrepancy, not an accepted erratum.

Internally audited mathematical proof; comprehensive priority remains provisional. Primary V. M. Abramov, Takács' asymptotic theorem and its applications: A survey, arXiv:0712.2480, Acta Appl. Math.109 (2010),609–651, §3 printed pp9–10 Eq(3.1)–(3.6), explicit open question on constancy of expected k-consecutive losses across capacities at critical load. The source defines customers belonging to runs of k or more consecutive losses, not merely the numbers of such runs. Its displayed ratio (3.3) instead uses tail probabilities of a loss run without length weighting; the source's exponential-service value 2^{-(k−1)} corresponds to an unweighted burst fraction. We separate both definitions. Abramov's related paper arXiv:math/0506033v6, p2, states that such constancy generally fails and exponential case holds, citing this very survey ([15]); we credit this prior observation, not claim that general failure is previously unknown. Classical total expected loss EL_n=1 under critical M/GI/1/n is prior (Abramov 1997, Righter 1999, Wolff 2002). Pacheco–Ribeiro 2006/2008 study probability of existence of a k-loss run within a busy period, distinct from our customer-weighted statistic. Peköz–Righter–Xia J.Appl.Prob.40 (2003),242–249 concerns characterization of total-loss constancy in GI/M/1/n, distinct. Conventional author/title/consecutive-loss characterization searches and exact repo source ID found no exact service-law classification below; specialist priority not settled. No accepted erratum claimed.

## 1. Main theorem

Fix Poisson arrival rate λ>0, iid nonnegative service times S, independent of arrivals, with λ E S=1. The queue is work conserving and holds at most n waiting plus one in service, n≥0. A busy period starts with one arrival to an empty system and ends when the system empties. Define L_{n,k} as the total number of lost customers in that busy period belonging to maximal consecutive-loss runs of length at least k, for integers k≥1. Invariance refers to E L_{n,k} independent of n≥0.

The following are equivalent:
(i) E L_{n,2} is invariant;
(ii) E L_{n,k} is invariant for every k≥1;
(iii) for some 1/2≤r<1, the service law has atom 2−1/r at zero and, with remaining probability (1−r)/r, an exponential service of rate λ(1−r)/r.

In particular if P(S=0)=0, the sole law is exponential of rate λ. In the invariant family
\[
 E L_{n,k}=r^{k-1}[k(1-r)+r]\quad(n\ge0,k\ge1).
\]
At r=1/2 this is (k+1)/2^k, not the unweighted geometric burst tail r^{k−1}. Deterministic service S=1/λ yields E L_{0,2}=1−1/e and E L_{1,2}=1/2, explicitly unequal.

More broadly for every separately fixed k≥2 there is an exact finite-root parameterization of all invariant service laws (Section 4). It includes positivity conditions for a finite exponential sum and does not claim the same simple three-way equivalence for every individual k>2.

## 2. Correct busy-period reward and generating identity
Let A denote the number of arrivals during a service; π_i=P(A=i)=E[e^{-λS}(λS)^i/i!], Π(z)=E z^A, E A=1. In particular π_i>0 for all i≥0 because P(S>0)>0 and S is finite a.s. Counts A at successive service starts are iid by the strong Markov property of the independent Poisson arrival process and iid new service duration. For n≥1, at each service start the total number j in the system is between 1 and n: after the last departure at most n remain, and the initial service starts with one. The next service-state transition (or empty) is j→min(j+A,n+1)−1. The number lost during this service is (A−h)_+, h=n+1−j. All such losses form one run if positive; two different services cannot contribute to the same run because each departure frees at least one slot, so some accepted customer must precede the next loss. This holds also with intervening services having no arrivals or zero duration. With probability one Poisson arrivals do not coincide with positive-duration service completion; immediate zero-duration completions are processed at start. The n=0 busy period consists of one service, with every arrival during it lost.

The busy period's number N of services is integrable: n (or n+1) consecutive zero-arrival services force absorption within that block, uniformly positive probability π_0^{n+1}. Thus expected service visits and losses are finite (E A finite and service-start event measurable before the next iid count). Summing the exact queue changes j_{i+1}−j_i=A_i−1−L_i from initial1 to empty0 gives total losses L=1+sum_{i=1}^N(A_i−1). Taking expectations by Tonelli of each nonnegative sum and independence of A_i from {N≥i} yields E L=1. This reproduces the standard prior identity.

For each n≥1, let x_j^{(n)} be expected number of service starts in state j during one busy period (including initial). Exactly one terminal transition to 0 occurs, only from j=1 with A=0; hence x_1^{(n)}π_0=1. For j<n, incoming untruncated transitions to j give
\[
 x_j^{(n)}-{\bf1}_{j=1}=\sum_{i=1}^{j+1}x_i^{(n)}\pi_{j+1-i}.
\]
Since π_0>0, this recurrence identifies every x_j^{(n)}, j≤n, as an initial segment of a common sequence x_j independent of n. In formal power series, set X(z)=sum_{j≥1}x_j z^{j−1}. The recurrence valid for all j in the common sequence implies
\[
 z(X(z)-1)=X(z)\Pi(z)-1,\quad X(z)=\frac{1-z}{\Pi(z)-z}.
\tag{2}
\]
No analytic convergence of X beyond a neighborhood of 0 is needed; X(0)=1/π_0 nonzero.

For h≥0 define F_h=E(A−h)_+, and G_{h,k}=E[(A−h)1_{A−h≥k}]. These are the actual customer-weighted service rewards. F_0=1 and F_h↓0 by dominated convergence. Exact busy-period identities are
\[
 E L_{0,k}=G_{0,k},\qquad E L_{n,k}=\sum_{j=1}^n x_j G_{n+1-j,k}\quad(n\ge1),
\tag{3}
\]
by conditioning at each service start; each customer belongs to exactly one service's loss run. In particular the same expression with G replaced by F equals 1, for all n≥1. This differs from weighting only whether the run occurs: that would give P(A≥h+k), rather than its size multiplied by this indicator.

Fix k≥2 and set C=G_{0,k}. Because all π_i strictly positive and E A=1, 0<C<1. Invariance for all n≥0 is equivalent to
\[
 G_{h,k}=C F_h\quad\text{for all }h\ge0.
\tag{4}
\]
Indeed (4) implies (3) and E L_n=1. Conversely constant expectations yield sum_{j=1}^n x_j (G_{n+1-j,k}−C F_{n+1-j})=0 for every n≥1. Since x_1>0, induction on n (or invertibility of X as a formal series) gives (4) for h≥1; h=0 already holds by definition of C and F_0=1.

The elementary relation P(A≥h+k)=F_{h+k−1}−F_{h+k} and splitting the reward at h+k−1 imply
\[
 G_{h,k}=k F_{h+k-1}-(k-1)F_{h+k}.
\tag{5}
\]
This is the exact recurrence controlling all capacity-invariant classes.

## 3. Complete two-loss classification and all-k equivalence
At k=2, (4)–(5) give F_{h+2}−2F_{h+1}+C F_h=0. Its roots are r=1−sqrt(1−C)∈(0,1) and R=1+sqrt(1−C)>1. Because F_h→0 and F_0=1, necessarily F_h=r^h. Then for i≥1,
\[
 \pi_i=F_{i-1}-2F_i+F_{i+1}=(1-r)^2r^{i-1},\qquad \pi_0=F_1=r.
\]
The π_0 identity follows E A=1 and F_1=E A−P(A≥1). The resulting PGF, evaluated at z=1−s/λ, is
\[
 E e^{-sS}=\Pi(1-s/\lambda)=
 2-1/r+\frac{(1-r)/r\ \cdot\lambda(1-r)/r}{s+\lambda(1-r)/r}\quad(s\ge0).
\tag{6}
\]
Initially the sum evaluation holds near s=0 with z∈(0,1); analytic continuation of the rational expression and Laplace transform on s>0 yields it everywhere (its only finite pole is negative). Taking s→∞ gives P(S=0)=2−1/r≥0, so r≥1/2. Laplace-transform uniqueness gives exactly the stated atom/exponential mixture.

Conversely the mixture with r∈[1/2,1) is a probability law with mean 1/λ and has these π_i and F_h=r^h by direct integration. Then (5) gives G_{h,k}=r^{k−1}[k(1−r)+r]F_h, so (4) holds for every k, and (3) gives the formula. The deterministic-service example: A has Poisson(1) law, so E L_{0,2}=1−π_1=1−e^-1. For n=1 there is only service state j=1, x_1=1/π_0; singleton losses occur iff A=2, hence E L_{1,2}=1−π_2/π_0=1/2. This also directly resolves the generic noninvariance part of the source question, without claiming priority over prior general observation.

For the alternative unweighted statistic, let B_{n,k} count maximal loss runs of length≥k and define E B_{n,k}/E B_{n,1}, a burst-based tail fraction. It is computed by (3) with G replaced by P(A≥h+k), and the denominator by P(A≥h+1). The same triangular induction proves invariance of this ratio at k=2 over all n iff P(A≥h+2)=r P(A≥h+1) for all h≥0. This forces geometric positive-arrival tail; E A=1 gives exactly π_0=r, π_i=(1−r)^2 r^{i−1} as above, hence precisely the same service family. Its unweighted burst fraction is r^{k−1} for every k. Thus the source exponential number 2^{-(k−1)} is correct for this burst fraction, but not for its stated customer count. In particular at n=0 in exponential service the only run length is geometric on {0,1,...} with mean1, and the actual customer count in runs≥k is directly sum_{i≥k}i2^{-i-1}=(k+1)/2^k. This distinction does not require any claim about the authors' implementation or alternate unstated convention.

## 4. Exact classification for any separately prescribed fixed k≥2
Choose C∈(0,1). Let Z_C be the roots ζ of
\[
 k\zeta^{k-1}-(k-1)\zeta^k=C
\]
with |\zeta|<1 and Re(1/\zeta)>1. These roots are nonzero and simple: derivative of the left is k(k−1)ζ^{k−2}(1−ζ), and neither zero nor one solves the equation. On |ζ|=1, |ζ^{k−1}(k−(k−1)ζ)|≥1>C, hence by Rouché precisely k−1 roots lie inside the unit disk, and the remaining root lies outside at the unique real point in (1,k/(k−1)), as the real polynomial decreases there from 1 to zero. There is one positive inner root and all other inner roots have strictly smaller modulus: on the positive interval (0,1) the function is strictly increasing from 0 to 1; for any root inside, C≥|\zeta|^{k−1}[k−(k−1)|\zeta|] with strict inequality unless ζ is positive real. This last fact is not needed for the parameterization.

For ζ∈Z_C put a_ζ=λ(1/ζ−1), which has strictly positive real part. Choose coefficients d_ζ complex with conjugate symmetry (real for real roots), sum d_ζ=1. Define
\[
 p=1-\sum_{\zeta\in Z_C}d_\zeta a_\zeta/\lambda,\quad
 f(t)=\lambda^{-1}\sum_{\zeta\in Z_C}d_\zeta a_\zeta^2 e^{-a_\zeta t},\quad t>0.
\tag{7}
\]
The exact invariant service class at this k consists of all such choices (over C∈(0,1)) for which p≥0 and the real exponential sum f(t)≥0 for t>0; service law is p δ_0+f(t)dt. For strictly positive service, require p=0. This finite-dimensional root parameterization is a necessary and sufficient classification including arbitrary signed/conjugate exponential coefficients, not an assertion that checking nonnegativity of every such exponential sum has a simple closed algebraic test.

Proof of necessity: The recurrence (4)–(5) is a constant-coefficient order-k homogeneous recurrence with simple roots. Therefore F_h=sum d_ζ ζ^h over all roots, with real conjugate symmetry. Since F_h→0 the sole outer root coefficient vanishes, and F_0=1 gives sum d=1. For m≥1, π_m=F_{m−1}−2F_m+F_{m+1}=sum d(1−ζ)^2 ζ^{m−1}. Also π_0=F_1. Hence for all z initially near 0,
\[
 \Pi(z)=\sum d_\zeta(2-1/\zeta)+
 \sum\frac{d_\zeta(1-\zeta)^2}{\zeta(1-\zeta z)}.
\]
Under z=1−s/λ this is p+sum d a²/[λ(s+a)], with p=1−sum d a/λ using sum d=1. Each nonzero coefficient has a genuine distinct simple pole at s=−a. But Π(1−s/λ)=E exp(−sS) extends analytically to Re s>0 and continuously, bounded in modulus by one, on Re s≥0. The equality in an interval of positive real s forces analytic equality on the right half-plane minus the finitely many candidate poles; every pole there is impossible, and a boundary pole is impossible by boundedness approaching from the right. Thus every nonzero coefficient satisfies Re a>0 and lies in Z_C. The remaining rational Laplace transform is that of the finite signed real measure p δ_0+f(t)dt in (7); Laplace uniqueness identifies the probability law, forcing atom and density nonnegative. Since f is continuous, a.e. nonnegativity implies pointwise nonnegativity. This proves necessity.

For sufficiency, such p and f integrate to total mass one and mean 1/λ by elementary complex exponential integration with Re a>0 and sum d=1. Thus they define a valid service law. Direct mixed-Poisson integration for m≥1 gives π_m=sum d (1−ζ)^2 ζ^{m−1}, as |ζ|<1. Summing (m−h) over m≥h+1 yields F_h=sum d ζ^h, by the geometric derivative sum. Hence (5) gives C F_h for every h, proving invariance by (4). This classification specializes to the two-root calculation when k=2.

## Scope
Only customer-weighted consecutive-loss counts and the separately defined expected-burst ratio are treated; probability of at least one long burst in a busy period is a different statistic and not claimed. No comparison of finite arrival or service models beyond the stated iid Poisson-input queue, no renewal process with general interarrival, no batch arrivals, no accepted corrigendum. The moment identity, loss runs during single services, and standard Markov reward/PGF techniques are classical; candidate contribution is exact all-capacity rigidity and the finite-root classification, including the correction of customer-versus-burst weighting. Priority remains provisional and independent mathematical audits required.
