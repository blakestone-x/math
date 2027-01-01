# Tail-dominated entropy of dense thin B-free families: the critical index-one scale

## Statement

Let \(\mathcal B\subset\{2,3,\ldots\}\) be a pairwise coprime family with \(\sum_{b\in\mathcal B}b^{-1}<\infty\). Let \(B(N)\) count the moduli at most \(N\), and let
\[
 T_N=\sum_{b>N,\ b\in\mathcal B} b^{-1},\qquad
 d_\mathcal B=\prod_{b\in\mathcal B}(1-b^{-1})>0 .
\]
Use the independently uniform residue model for the stationary \(\mathcal B\)-free indicator as in Pouly [G]. Assume that, as \(N\to\infty\),
\[
 NT_N\to\infty,\qquad
 B(N)\log N=o\big(NT_N\log(1/T_N)\big).                       \tag{1}
\]
(The convergence \(T_N\to0\) is automatic.) Denote the law of the length-\(N\) word by \(p_N\), and its random word by \(W_N\).

**Theorem.** Under (1),
\[
 \frac{-\log p_N(W_N)}{NT_N\log(1/T_N)}
          \longrightarrow d_\mathcal B\qquad\text{in }L^1.    \tag{2}
\]
Consequently the Shannon block entropy and the logarithm of the minimum dictionary size carrying any fixed mass \(1-\delta\), \(0<\delta<1\), are both asymptotic to \(d_\mathcal B NT_N\log(1/T_N)\).

For example, suppose
\[
                       B(x)\sim c\,x/(\log x)^\beta,
               \qquad c>0,\quad\beta>1.                      \tag{3}
\]
Then the assumptions hold, and
\[
 \boxed{\displaystyle H(W_N)\sim d_\mathcal B c\,
             \frac{N\log\log N}{(\log N)^{\beta-1}}.}          \tag{4}
\]
The exact normalized information concentration (2) holds on this scale. This is the critical index one of the general regular-variation problem; it is not covered by Pouly [G]'s positive index \(\alpha<1\) theorem. There, moduli comparable with \(N\) have leading entropy and the visible-hit multiplicity matters. Here the tail moduli larger than \(N\) dominate and are all singleton layers. We treat (1), not every conceivable index-one thin counting function.

## Proof

### 1. Finite cutoff and ordinary natural word frequencies

Every fixed word law agrees with its ordinary integer translation frequency. The CRT gives this for a finite cutoff, and the omitted residue probabilities are bounded by \(N\sum_{b>R}1/b\). For deterministic translates \(a\le L\), additional rounding costs at most \(N B(L+N)/L\). Since the reciprocal sum converges, \(B(x)=o(x)\): indeed for any fixed \(R\), \(B(x)\le B(R)+x\sum_{b>R}b^{-1}\) for \(x\ge R\), so let \(x\to\infty\), then \(R\to\infty\). The rounding cost therefore vanishes with \(L\) for fixed \(N\). This proves the identification.

Let \(S\subset[N]\) be the sites surviving only moduli \(b\le N\). Its size satisfies
\[
                     |S|/N\longrightarrow d_\mathcal B
                                \quad\text{in }L^1.          \tag{5}
\]
For a fixed cutoff \(R\), the survivor indicator is periodic of period \(\prod_{b\le R}b\) and its density in one full period is exactly \(d_R=\prod_{b\le R}(1-1/b)\), independently of the actual residues by CRT. Its count in \([N]\), divided by \(N\), differs from \(d_R\) uniformly by at most the fixed period divided by \(N\). Additional moduli \(R<b\le N\) remove an expected fraction at most \(\sum_{b>R}1/b\) by a union bound at each site. Letting \(N\to\infty\) and then \(R\to\infty\) proves (5). We also have
\[
                           H(S)\le B(N)\log N,                \tag{6}
\]
since \(S\) is a function of the small-modulus residue vector; each entropy is \(\log b\le\log N\).

### 2. Exchangeable union of the tail labels

Condition on \(S\). Since \(b>N\), its raw residue hits at most one position of \([N]\), and each prescribed position occurs with probability \(1/b\). Thus its visible set \(V_b=R_b\cap S\) is empty, or a singleton with each location in \(S\) having probability \(1/b\). Such sets for distinct \(b>N\) are independent conditional on \(S\).

Write \(U=\bigcup_{b>N}V_b\), the sites removed by tail labels, and \(J=|U|\). Let \(L=\sum_{b>N}\mathbf1_{V_b\ne\emptyset}\) be the number of visible labels counted with multiplicity. Conditional on \(S\), \(L\) is a finite-mean sum of independent Bernoulli variables, with
\[
 \mathbb E(L\mid S)=|S|T_N,\qquad
 \operatorname{Var}(L\mid S)\le NT_N .
\]
For each site in \(S\), if it receives \(a\) labels, its contribution to \(L-J\) is \((a-1)_+\le\binom a2\). Conditional independence of the labels gives
\[
       \mathbb E(L-J\mid S)\le |S|\sum_{b<c,\ b,c>N}\frac1{bc}
                           \le NT_N^2/2.                     \tag{7}
\]
The expressions are valid for infinite tail families by monotone convergence; their expectation bounds show that \(L\) and all site counts are finite almost surely. From (5), (7), conditional variance and \(NT_N\to\infty\),
\[
 \mathbb E\left|J/(NT_N)-d_\mathcal B\right|
   \le (NT_N)^{-1/2}+T_N/2+
                      \mathbb E\big||S|/N-d_\mathcal B\big|
   \longrightarrow0.                                        \tag{8}
\]

The distribution of \(U\) given \(S=s\) is invariant under every permutation of \(s\). Indeed each singleton label has uniform site location in \(s\) conditional on being nonempty, and the labels are conditionally independent. This invariance is true for each finite truncation of the tail union and persists by almost sure convergence on the finite set space. Consequently, conditional on \(S=s,|U|=j\) whenever that pair has positive probability, \(U\) is exactly uniform over all \(j\)-subsets of \(s\). This gives the exact pointwise identity
\[
                   I(U\mid S)=I(J\mid S)+\log\binom{|S|}{J}. \tag{9}
\]
Here \(I(Z\mid D)\) denotes the realized negative log conditional probability. The first term is nonnegative and has expectation at most \(\log(N+1)\), because \(J\in\{0,\ldots,N\}\).

### 3. Exact normalized binomial information

Put \(a_N=NT_N\) and \(v_N=a_N\log(1/T_N)\). By (1), \(a_N\to\infty\), and \(T_N\to0\), so \(v_N\to\infty\). Moreover \(\log N=o(v_N)\): note that \(\log N=\log a_N+\log(1/T_N)\), hence divide by \(v_N\) and use \(\log a_N/a_N\to0\). Thus \(I(J\mid S)/v_N\to0\) in \(L^1\).

By (5), (8) and \(d_\mathcal B>0\), in probability
\[
        |S|/N\to d_\mathcal B,\qquad J/a_N\to d_\mathcal B.
\]
On events of probability tending to one, \(J>0\), \(|S|>0\), and
\(\log(|S|/J)=\log(1/T_N)+o_{\mathbb P}(1)\).
For integers \(1\le j\le n\), the elementary bounds
\[
              j\log(n/j)\le\log\binom nj\le j\log(en/j)
\]
follow respectively by writing \(\binom nj=\prod_{i=0}^{j-1}(n-i)/(j-i)\ge(n/j)^j\) and by \(j!\ge(j/e)^j\). For \(j=0\) take logarithm zero. They prove
\[
                   \frac{\log\binom{|S|}{J}}{v_N}
                      \longrightarrow d_\mathcal B
                                  \quad\text{in probability}.
\]
An expectation upper bound is uniform without any typical-event restriction. For \(J>0\),
\[
 \log\binom{|S|}{J}\le J\log(eN/J)
  =J\log(1/T_N)+J\log(a_N/J)+J
  \le J\log(1/T_N)+a_N/e+J ,
\]
using \(x\log(a_N/x)\le a_N/e\). The last bound holds also for \(J=0\). Divide by \(v_N\), take expectations and apply (8) to obtain upper limit at most \(d_\mathcal B\). For nonnegative random variables converging in probability to a nonnegative constant, convergence of means to that constant follows here from this upper bound and the elementary lower bound in probability; then convergence is in \(L^1\), since the negative part relative to the constant is bounded and tends to zero in probability. Combined with (9), this proves \(I(U\mid S)/v_N\to d_\mathcal B\) in \(L^1\).

### 4. Remove conditioning and compute the scale

The full observed survivor set is \(W_N=S\setminus U\), so \(I(W_N\mid S)=I(U\mid S)\) pointwise. The elementary likelihood-ratio comparison gives that \(I(W_N)-I(W_N\mid S)=\log(\Pr(W_N\mid S)/\Pr(W_N))\) has positive part at most \(I(S)\), and its negative part has mean at most one: the mean of the reciprocal probability ratio is at most one summing over the positive conditional support, by Markov this negative part has tail \(\le e^{-v}\). Therefore
\[
 \mathbb E|I(W_N)-I(U\mid S)|\le H(S)+1=o(v_N)
\]
by (6) and (1). This proves (2).

Now suppose (3). Partial summation gives
\[
 T_N=-B(N)/N+\int_N^\infty B(x)x^{-2}\,dx
       \sim \frac{c}{\beta-1}(\log N)^{1-\beta}.
\]
The first term is negligible compared with the integral, and the asymptotic in the integral follows by bounding its integrand between \((1\pm o(1))c/(x(\log x)^\beta)\) uniformly for \(x\ge N\). Hence
\(\log(1/T_N)\sim(\beta-1)\log\log N\), \(NT_N\to\infty\), and
\[
 v_N\sim c N\log\log N/(\log N)^{\beta-1},\qquad
 B(N)\log N=O(N/(\log N)^{\beta-1})=o(v_N).
\]
This checks (1) and proves (4) by taking expectations of (2).

For completeness, convergence in probability in (2) gives typical mass tending to one to the words with \(e^{-(d_\mathcal B+\eta)v_N}\le p_N(w)\le e^{-(d_\mathcal B-\eta)v_N}\). Their cardinality is at most \(e^{(d_\mathcal B+\eta)v_N}\), while any dictionary of \(D\) words has mass at most \(D e^{-(d_\mathcal B-\eta)v_N}+o(1)\). This gives the claimed dictionary asymptotic as \(\eta\downarrow0\); it also bounds below the first occurrence of a typical word at scale \(\exp((d_\mathcal B-o(1))v_N)\), in precisely the lower-density mass sense of [G]. No matching recurrence upper bound is claimed.

Examples of (3) may be obtained by thinning primes: for large \(x\), the target fraction \(c(\log x)^{1-\beta}\) tends to zero. More concretely choose prime indices \(n_k=\lfloor c^{-1}k(\log k)^{\beta-1}\rfloor\) for sufficiently large \(k\). The sequence has increasing gaps eventually (its real defining function has derivative tending to infinity), so these give distinct primes. Its inverse count satisfies \(\#\{k:n_k\le z\}\sim c z/(\log z)^{\beta-1}\), by substituting the proposed inverse and monotonicity. Thus the prime number theorem gives selected prime count \(\sim c\pi(x)/(\log\pi(x))^{\beta-1}\sim c x/(\log x)^\beta\), and the family is automatically pairwise coprime and thin.

## Scope and antecedents

[G] B. Pouly, *How often do early blocks of the Möbius function recur?*, Hexagon 2612.02439v1, December 15, 2026, [original PDF](https://hexagonmath.org/pdf/2612.02439v1), [Zenodo DOI 10.5281/zenodo.25249576](https://doi.org/10.5281/zenodo.25249576), Theorem 7.1 pp.11–14, Eqs. (7.1)–(7.2). Exact general regular-variation entropy coefficient, almost-sure and L1 information convergence plus stretched-exponential deviations for index \(0<\alpha<1\), with the classical Mirsky finite word laws and all entropy-rate sources explicitly credited there. Actual primary source consulted in full for this theorem, and the author's distinct closely related *Admissible sets in short intervals and extremal sums of the Möbius function*, Hexagon 2612.02420v1, also assumes 0<α<1. The tail-dominated result here is outside that index range, not a separate first zero-entropy-rate assertion. The present tail-dominated index-one criterion falls outside the explicit index restriction of Pouly's stronger general work; classical Cellarosi–Sinai and el Abdalaoui–Lemańczyk–de la Rue concern zero entropy rate, while Gorodetsky–Mangerel–Rodgers concerns scalar count statistics at indices below one. Current searches of index-one B-free information growth and exact tail-dominated entropy, including Pouly's related source directly, identified no matching result under (1). Local raw/own broad gates and independent reviewer receipts are to be recorded before release.

## Final independent and prior review, January 1, 2027

Exact 11,370-byte mathematical and attribution source independently cold reviewed HARD by root, discovery, and comb: singleton exchangeability, distinct-hit concentration, uniform binomial information and outside likelihood estimates. No mathematical changes after these reviews. The exact primary antecedent Pouly, Hexagon 2612.02439v1, Theorem 7.1, and adjacent 2612.02420v1 were directly checked, as above; the stronger entropy theorem is credited in published amended base commit ad582dc0a2da83bf4a4fbbceabf747dd7999c6da. Live WRS 14,045 and AIRR 5,277 full records, 20:28 UTC, broad Mirsky, B-free, power-free, entropy, first-occurrence, first-appearance, return-time and dictionary semantic search no matching exact result. Current targeted exact queries and primary scope checks found no matching theorem; this is scoped, not an exhaustive first-priority claim. Fresh complete own main tree 46c6b722107590b5b92cee0103f13284ebc25bda: only corrected entropy base and unrelated first occurrence papers, no overlapping residual scope. Final gate GREEN. 
