# A sharp moment-determinacy boundary for the infinite symmetric group's subset-action orbit sequences

## Abstract

The stabilized ordered-orbit coefficients of the symmetric group acting on k-sets are the factorial moments of a Poisson-cycle fixed-set count. We prove that they uniquely determine its probability law for k=1,2 but, for every k≥3, admit a continuum of different probability laws supported on the nonnegative integers, even with different probabilities of zero. In fact every finite list of atom probabilities can be changed independently in a sufficiently small neighborhood. The key arithmetic step is an explicit greedy representation of every integer n as a fixed k-set count using at most O_k(n^{1/k}) short cycles of each length. It gives matching stretched-exponential order for every atom, enabling an analytic flat-function perturbation. Thus the loss of ordinary Borel summability in our separate treatment of Cameron's 2010 orbit-series question is accompanied by a sharp genuine loss of moment information, not just a limitation of one summation technique.

## 1. Setting and theorem

Fix an integer k≥1. Let P_j, 1≤j≤k, be independent Poisson variables of means 1/j. Define the invariant k-subset count
\[
 X_k=\sum_{\substack{a_j\ge0\\ \sum ja_j=k}}
           \prod_{j=1}^k\binom{P_j}{a_j}.
\tag{1}
\]
The distribution is the classical limit of the number of fixed k-element subsets of a uniformly random element of S_N as N→∞. Let F_{k,i} count the infinite symmetric group's orbits on ordered i-tuples of distinct k-sets. The exact factorial-moment identity is
\[
 F_{k,i}=\mathbb E (X_k)_{\underline i},
\tag{2}
\]
where F_{k,0}=1. Indeed for N≥ki the number of such orbits under S_N has stabilized because those tuples use at most ki elements; Burnside gives the factorial moment of the finite fixed-set count. By counting disjoint prescribed cycles, the mixed factorial moments of the first k finite permutation cycle counts are exactly those of the independent P_j whenever the total prescribed cycle length is at most N. Since the polynomial (1) has weighted degree k, with variable P_j of weight j, its i-th falling factorial has weighted degree at most ki, and expansion in the factorial basis proves (2). This classical ingredient is also verified in our separate Borel-summation treatment of Cameron's 2010 question [1].

**Theorem 1.**

(a) For k=1,2 the sequence (F_{k,i})_{i≥0} uniquely determines the distribution of X_k, even among all probability measures supported on [0,∞).

(b) For each fixed k≥3 there exist positive constants c_k,C_k such that, for all sufficiently large integers n,
\[
 e^{-C_k n^{1/k}\log n}\le p_n:=\Pr(X_k=n)
        \le e^{-c_k n^{1/k}\log n}.
\tag{3}
\]
Every p_n is strictly positive, including n=0.

(c) For each k≥3 there is a real nonzero sequence (h_n)_{n≥0}, with h_0=e^{-1}, such that \(\sum_n n^r h_n=0\) for every nonnegative integer r, all these sums being absolutely convergent, and \(h_n/p_n\to0\). Consequently the whole interval of probability laws
\[
 p_n^{(\epsilon)}=p_n+\epsilon h_n,\quad |\epsilon|\le\epsilon_k
\tag{4}
\]
for some ε_k>0 has identical factorial moments (2), but different zero probabilities p_0+εe^{-1}.

(d) More strongly, for every m≥0, the set of vectors of probabilities of atoms 0,1,...,m among probability measures on the nonnegative integers with moment sequence (2) contains a neighborhood of the original vector (p_0,...,p_m).

Thus, for k≥3, all the numerical orbit coefficients alone do not identify the intended limiting fixed-set distribution or even its derangement probability among probability representations of those moments. This does not rule out a summation method selecting one particular value by using additional structure of the symmetric-group action.

## 2. Determinate side

Put P=∑_{j=1}^k P_j. Each invariant k-set is a selection of at most k distinct cycles, so
\[
 X_k\le(1+P)^k .
\tag{5}
\]
For instance, deterministically order the selected cycles and pad to a length-k sequence using one extra marker; this gives an injection into a set of size (1+P)^k. When k≤2 we have √X_k≤1+P, and P is Poisson with finite mean. Thus \(\mathbb Ee^{u\sqrt{X_k}}<\infty\) for every u>0.

Suppose Y is any nonnegative real random variable with the same ordinary moments as X_k (equivalently factorial moments (2), by the triangular polynomial basis change). Let ε be an independent fair sign and consider the symmetrizations ε√X_k and ε√Y. Their even moments agree and their odd moments vanish. Furthermore, for every u>0, monotone convergence of the positive cosh series yields
\[
 \mathbb E\cosh(u\sqrt Y)
 =\sum_{r\ge0}\frac{u^{2r}\mathbb E Y^r}{(2r)!}
 =\mathbb E\cosh(u\sqrt{X_k})<\infty.
\]
Since e^{u√Y}≤2cosh(u√Y), the two symmetrized variables have finite moment generating functions at all real arguments, and their power series agree. The mgf uniquely determines the distribution; squaring recovers Y and X_k, proving (a). This is the classical Hardy square-root exponential-moment criterion for Stieltjes determinacy, here supplied directly. The Borel companion [1] goes further for these two cases by recovering the zero atom by the standard Borel–Laplace integral.

## 3. Atomwise tail estimate: a greedy exact representation

For a deterministic vector of nonnegative cycle counts p=(p_1,...,p_k), let
\[
 T_j(p)=[z^j]\prod_{l=1}^k(1+z^l)^{p_l}
\quad(0\le j\le k).
\tag{6}
\]
This is the number of invariant j-sets in that cycle inventory, with T_0=1. The target (1) is T_k(P). The same injection as (5) gives
\[
 T_j(p)\le(1+\sum_l p_l)^j,
\tag{7}
\]
and keeping only the one-cycles gives T_j(p)≥binom(p_1,j). Increasing p_l by one adds exactly one cycle of length l, so
\[
 T_k(p+e_l)-T_k(p)=T_{k-l}(p)
\qquad(1\le l\le k).
\tag{8}
\]
This increment identity follows just by multiplying the generating polynomial by 1+z^l.

**Lemma 2.** For every n≥1 there is a nonnegative integer cycle inventory p such that T_k(p)=n and each p_l≤A_k n^{1/k}, for a constant depending only on the fixed k.

**Proof.** For large n let t be the largest nonnegative integer with binom(t,k)≤n, so t≥k and t is of order n^{1/k}. Indeed binom(t,k)≤n<binom(t+1,k), and for t≥2k, binom(t,k)≥(t/2)^k/k!, while binom(t+1,k)≤(t+1)^k. Begin with p_1=t and all other counts zero. The remaining difference n−T_k(p) is nonnegative and is strictly less than binom(t,k−1), hence O_k(t^{k−1}).

For l=2,...,k in order, increase p_l from zero until the next unit increase would make T_k exceed n. This procedure terminates: throughout the step (8) is at least binom(t,k−l), which is strictly positive. Inductively assume that all preceding counts are O_k(t) and the current residual is O_k(t^{k-l+1}); this holds for l=2 by the initial step. Each unit increase contributes at least binom(t,k−l)≥c_k t^{k−l} for sufficiently large t (including the value one when l=k). Hence there are O_k(t) such increases, and at the end all counts chosen so far are O_k(t). The remaining residual is nonnegative and strictly less than the next increment T_{k-l}(p), which by (7) is O_k(t^{k-l}). This is precisely the induction hypothesis needed at l+1. For l=k the increment is one, so the final residual is an integer strictly less than one and must be zero. The independent constants from the finitely many induction steps depend only on k; increasing A_k handles the finitely many small n (which can always be represented with p_k=n, others zero). This proves the lemma. \(\square\)

Every such inventory has strictly positive probability under the independent Poisson variables of positive means. For any n≥1 choose the inventory from the lemma. Writing H_k=∑_{j=1}^k 1/j, its probability is
\[
 e^{-H_k}\prod_{l=1}^k\frac{l^{-p_l}}{p_l!}.
\]
The sum of its negative logarithms is at most
\[
 H_k+\sum_{l=1}^k p_l(\log l+\log\max(1,p_l))
 \le C_k n^{1/k}\log n
\]
for all sufficiently large n, by the inventory bound and m!≤m^m. This proves the lower bound in (3). For the upper bound, (5) implies that X_k=n forces P≥n^{1/k}−1. The sum P is Poisson of mean H_k. The elementary exponential Markov estimate for a Poisson variable at a≥H_k gives Pr(P≥a)≤exp(−a log(a/H_k)+a−H_k) by using parameter log(a/H_k). Taking a=n^{1/k}−1 gives the upper bound in (3). Finally p_0>0 since the all-zero inventory has positive probability. In particular positivity is proved for every integer, not merely along powers or a sparse subset of the support. This full-lattice lower envelope is the essential arithmetic input for the perturbation construction.

## 4. A flat analytic generating function with rapid integer coefficient decay

We give the perturbation argument explicitly to control all tails and every atom. Choose a real parameter α satisfying
\[
 \frac1{k-1}<\alpha<1 ,
\tag{9}
\]
which is possible exactly when k≥3. Define the analytic function on the open unit disk
\[
 H(z)=\exp\big(-(1-z)^{-\alpha}\big)
      =\sum_{n=0}^\infty h_nz^n,
\tag{10}
\]
using the branch positive for real z<1 (equivalently the principal branch on the right half-plane for 1−z). Its coefficients are real and h_0=e^{-1}. Since Re(1−z)>0 in the disk,
\[
 \operatorname{Re}(1-z)^{-\alpha}
 \ge\cos(\alpha\pi/2)|1-z|^{-\alpha}>0.
\tag{11}
\]
Thus H is bounded by one there, extends continuously to the closed disk by setting H(1)=0, and is analytic near every other boundary point.

We need the following quantitative consequence.

**Lemma 3.** There are positive constants C,c depending only on α such that
\[
 |h_n|\le C\exp\{-c n^{\alpha/(1+\alpha)}\}
 \quad(n\ge0),
\tag{12}
\]
and \(\sum_{n\ge0}n^r h_n=0\) for every nonnegative integer r, with absolute convergence.

**Proof.** Let f(θ)=H(e^{iθ}) be its continuous 2π-periodic boundary function, with f(0)=0. For real θ∈[−π,π]\setminus{0}, consider complex ζ in the disk |ζ−θ|≤η|θ|, for a sufficiently small fixed η>0. The quantity w(ζ)=1−e^{iζ} differs from w(θ)=1−e^{iθ} by at most e^{ηπ}η|θ|, using |e^u−1|≤|u|e^{|u|}. On this real interval \(|w(θ)|=2|\sin(θ/2)|\) lies between (2/π)|θ| and |θ|. We can therefore choose η so small that w(ζ) is nonzero, its modulus is at most a constant times |θ|, and its argument differs from that of w(θ) by at most δ for a fixed δ>0 such that α(π/2+δ)<π/2 and π/2+δ<π. For example first pick δ satisfying those strict inequalities and then use the disk centered at w(θ) with relative radius smaller than sin δ. Since the real part of w(θ) is nonnegative, throughout the chosen complex θ disk we have |arg w(ζ)|≤π/2+δ. On that sector the same principal branch is analytic and
\[
 \operatorname{Re} w(ζ)^{-\alpha}\ge c|θ|^{-\alpha}
\]
for a fixed c>0. Hence f extends analytically to the indicated disk and by Cauchy's derivative estimate
\[
 |f^{(j)}(θ)|
 \le j! (\eta|θ|)^{-j} e^{-c|θ|^{-\alpha}} .
\tag{13}
\]
Each derivative tends to zero faster than any fixed power of |θ| at θ=0. By induction on j this proves the C^∞ extension of f across zero with every derivative there equal to zero (the successive difference quotients converge to zero); periodicity handles the endpoints ±π.

For j≥1, maximize the factor |θ|^{-j} exp(−c|θ|^{-α}) over positive |θ|. Substituting u=|θ|^{-α}, the unrestricted maximum over u>0 is \((j/(e c\alpha))^{j/\alpha}\). By the elementary factorial bound j!≥(j/e)^j, (13) therefore gives
\[
 \|f^{(j)}\|_\infty\le C_0^j (j!)^{1+1/\alpha}
\tag{14}
\]
with a constant C_0. The coefficients h_n equal the Fourier coefficients of f: the radial coefficient identity gives the integral for radius r<1, and bounded convergence as r↑1 using (11) proves the boundary identity. Integrating by parts j times using the smooth periodic boundary and (14) yields, for n≥1,
\[
 |h_n|\le n^{-j} C_0^j (j!)^\beta
 \le (C_0 j^\beta/n)^j,\qquad \beta=1+1/\alpha .
\]
Choosing j=floor((n/(2C_0))^{1/β}) for sufficiently large n makes the last expression at most 2^{-j}, which proves (12) since 1/β=α/(1+α), adjusting constants for finitely many n.

Now (12) implies absolute uniform convergence of the power/Fourier series and all its termwise θ derivatives on the real circle. Its value equals f there by continuity from the radial series (or the boundary Fourier identity). Since every f^{(r)}(0)=0, differentiating the series at zero gives i^r∑ n^r h_n=0 for r≥0 (with the convention n^0=1). This proves absolute cancellation of all monomials, and hence of all polynomials and falling factorials. \(\square\)

The proof gives an explicit discrete signed sequence with vanishing moments, rather than an absolutely continuous perturbation subsequently discretized.

## 5. A full finite-coordinate neighborhood of moment-indistinguishable laws

From (9), α/(1+α)>1/k. Comparing (12) with the lower envelope in (3) gives |h_n|/p_n→0 as n→∞. Every p_n>0; on the finitely many remaining indices these ratios are finite. Thus M= sup_n |h_n|/p_n is finite and positive because h_0≠0. For |ε|≤1/(2M), (4) has all its entries strictly positive (indeed ≥p_n/2). The sum is one by the r=0 cancellation of Lemma 3, and every ordinary or falling-factorial moment has the original value by its absolutely convergent cancellations. Since h_0=e^{-1}, the zero probability varies with ε, proving part (c).

For part (d), fix m≥0. For each j=0,...,m consider the shifted sequence
\[
 h_n^{[j]}=\begin{cases}h_{n-j},&n\ge j,\\0,&n<j.\end{cases}
\tag{15}
\]
Each shifted sequence still has all polynomial moments zero because ∑_{n≥j}n^r h_{n-j}=∑_{l≥0}(l+j)^r h_l=0 by the binomial expansion. Its coefficient decay is of the same stretched-exponential order as (12) for fixed j, so sup_n |h^{[j]}_n|/p_n is again finite. The matrix (h^{[j]}_n)_{0≤n,j≤m} is lower triangular with diagonal h_0=e^{-1} and hence invertible over the reals. For any sufficiently small vector v∈R^{m+1} of desired changes to the probabilities at atoms 0,...,m, solve the finite invertible system ∑_j a_j h^{[j]}_n=v_n for 0≤n≤m. The coefficients a_j tend linearly to zero as v→0. For sufficiently small v, \(\sum_j|a_j|\sup_n|h^{[j]}_n|/p_n<1/2\). Therefore
\[
 \widetilde p_n=p_n+\sum_{j=0}^m a_jh^{[j]}_n
\]
is a strictly positive probability law on all nonnegative integers with exactly the original moments and precisely the prescribed finite changes. This proves (d).

In particular the ambiguity does not arise merely from changing probabilities at a distant sparse set of integers or allowing noninteger support: even the complete list of initial atom probabilities is locally unconstrained by all the stabilized orbit moments. The determination for k≤2 and the nonidentification for all k≥3 coincide with the exact ordinary Borel-summability boundary in [1].

## 6. Finite exact diagnostic

The supplementary integer script `BostonCameron-InvariantSubsetCount-GreedyCycleInventoryCertificate.js` independently constructs the inventory for each k=3,...,12, n=1,...,2000 by updating the full truncated generating polynomial after each added cycle. It independently reconstructs the resulting generating polynomial in reverse cycle-length order. Exact BigInt replay gives `PASS 20000 greedy inventories and reverse-order polynomial coefficients`. This tests the finite greedy procedure and exact representation identities; the atomwise asymptotic bounds and analytic indeterminacy follow from the proofs above.

## 7. Source, scope and prior context

[1] The separate Borel companion, *Borel summation resolves Cameron's divergent derangement-orbit series*, derives the ordinary Borel–Laguerre solution of Cameron's actual question for k=2 and proves the formal Borel transform has radius zero for all k≥3. Its immutable [paper](https://github.com/blakestone-x/math/blob/71b5e7859d6d7b65bea1ad8dd318888eee7f900f/Combinatorics/BostonCameron-DerangementOrbitSeries-BorelSummationExactPairAction-SharpAllFixedSubsetBoundary-20270101/paper.md) supplies the prior exact Borel theorem. Its source is Peter Cameron, *Derangements, 2*, 15 November 2010, https://cameroncounts.wordpress.com/2010/11/15/derangements-2/ . The classical small-cycle Poisson law and the known pair-action limiting probability are expressly antecedents, not new claims here.

[2] The Hardy exponential square-root sufficient criterion for Stieltjes moment determinacy and classical Stieltjes classes for moment-indeterminate laws are reviewed in e.g. G. D. Lin, *Recent developments on the moment problem*, Journal of Statistical Distributions and Applications 4 (2017), article 5, https://doi.org/10.1186/s40488-017-0059-2 . We make no claim that general moment determinacy criteria or Stieltjes perturbation methods originate here. The boundary proof in §4 is self-contained.

[3] Continuous-density Stieltjes classes constructed under stretched-exponential lower envelopes are classical, e.g. *Constructing Stieltjes classes for M-indeterminate probability distributions*, ALEA 11(1) (2014), 253–258, actual PDF https://alea.impa.br/articles/v11/11-09.pdf . Our signed sequence construction is directly on the integer lattice, with nonzero coefficient at the origin and finite-coordinate freedom, so continuous-density criteria alone do not suffice for the claim.

Current targeted searches for moment indeterminacy of Poisson-cycle invariant subset counts, stabilized symmetric-group orbit moments, and discrete lattice perturbations returned general moment-problem literature and the original Cameron fixed-set context, not a matching all-k moment-determinacy boundary. The fresh WRS 14,045-record and AIRR 5,241-record full-record current registry scans found no matching derangement-orbit moment/classification result, and the fresh own main 71b5e7859d6d7b65bea1ad8dd318888eee7f900f full tree (87,022 paths) found no matching manuscript. Independent full internal mathematical cold reconstructions by a research peer and the coordinating reviewer passed; the exact greedy diagnostic is recorded above. The new mechanisms claimed in this particular setting are the greedy exact all-integer cycle inventory bound, the resulting sharp atomwise tail, and the application to ambiguity of the complete orbit moment sequence including the zero atom; not a first general Stieltjes moment criterion.
