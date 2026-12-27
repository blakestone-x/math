# Pak–Panova–Vallejo Conjecture 8.7: random principal-hook columns are almost entirely zero, with the exact type-I exceptional fraction

Candidate theorem, independent mathematical and priority verification required. The exact type-I asymptotic is distinguished from the upper bound for actual character nonvanishing.

## 1. Source, prior, precise claim

Igor Pak, Greta Panova, Ernesto Vallejo, *Kronecker products, characters, partitions, and the tensor square conjectures*, Advances in Mathematics 288 (2016), 702–731, DOI https://doi.org/10.1016/j.aim.2015.11.002 . Actual publisher full text https://www.sciencedirect.com/science/article/pii/S0001870815004508 , §8.4 Conjecture 8.7; author final-numbered manuscript https://math.ucla.edu/~pak/papers/Saxl18.pdf#page=17 ; arXiv:1304.0738v2 (2013), https://arxiv.org/abs/1304.0738 . The conjecture asks whether the irreducible character of a uniformly random partition λ of n, evaluated at the principal-hook partition of an independent uniformly random self-conjugate partition μ of n, is zero with probability tending to one. The source heuristic compares largest hook lengths, and suggests continued removals. We instead use a single-step obstruction: overwhelmingly there is *no hook of exactly the required largest length*. No claim about the general Saxl tensor square conjecture or about random ordinary columns.

Source wording caveat: the actual publisher's Proposition 8.8 immediately following Conjecture 8.7 prints the assertion that the probability of zero is less than 1−ε, for a fixed positive ε, which literally contradicts Conjecture 8.7 and is also opposite to the preceding first-step argument's intended direction. Our theorem below contradicts that literal printed inequality. We do not assert an author-confirmed erratum or speculate beyond this text inconsistency.

Mandatory related prior: Sarah Peluse and Kannan Soundararajan, *Zeros in the character table of the symmetric group*, arXiv:2603.28510v1, March 30, 2026, https://arxiv.org/html/2603.28510v1 . Section 1 defines type-I zeros via the largest-part core test and Theorem 1 determines the type-I, type-II and type-III proportions asymptotically 2/log n for **two independent ordinary uniform partitions**; their Section 3 analyzes hooks. This is the precise pre-existing mechanism and a distinct ordinary-column ensemble. The inspected full current v1 contains no occurrence of self-conjugate partitions and does not state the principal-hook-column asymptotic below. Earlier Peluse–Soundararajan divisibility theorems (arXiv:2010.12410 and subsequent prime-power work, Algebra & Number Theory 19 (2025)) concern divisibility, not the present vanishing. Classical Han hook identities and Murnaghan–Nakayama are also explicitly prior. Our contribution is the sharp exceptional probability in the restricted self-conjugate ensemble and the consequent solution of the exact 2016 conjecture; it is an application of these prior mechanisms, not a new core criterion. Live repository exact source-ID, author-title and principal-hook random-character searches returned no matching theorem; direct current literature and author-paper searches found the source and the distinct 2026 paper. Indexed public AI registry search is not a guarantee of complete coverage. Priority remains provisional.

Notation: p(n) is the ordinary partition number, p(0)=1, p(m)=0 for m<0. Let λ be uniform ordinary of n and μ independently uniform self-conjugate of n (n large; the self-conjugate set is nonempty for every n≥3). Write μ̂ for the sequence of principal diagonal hook lengths of μ, a distinct-odd partition of n, and L=max μ̂. Put
α=π/√(6n), β=α/2=π/√(24n).
For an integer t≥1 let H_t(λ) be the number of cells in λ of hook length exactly t. A partition is a t-core if it has no removable rim t-hook, equivalently H_t=0 (also equivalent to having no hook length divisible by t).

Theorem:
P(H_L(λ)>0) ∼ 4 α log(1/α) ∼ (2π/√6) (log n)/√n.       (1)
In particular
P(χ^λ[μ̂]≠0) ≤ P(H_L(λ)>0)
≤ (2π/√6+o(1)) (log n)/√n.                              (2)
The zero proportion of type I in these random principal-hook columns is thus exactly 1−(2π/√6+o(1))log n/√n. Formula (2) proves the actual Conjecture 8.7. It does not claim that the actual nonzero probability is asymptotic to (1); other vanishing mechanisms may dominate the exceptional type-I entries.

## 2. Deterministic reduction and exact finite hook moments (prior)

Murnaghan–Nakayama permits evaluating an ordinary character χ^λ[ν] by first removing a rim hook of any chosen cycle size t of ν, summing signed smaller characters. If no rim t-hook is removable the sum is empty and the character is zero. In the usual bead-and-hole (beta-set) description of partitions, a removable rim t-hook is precisely an occupied position b with vacant position b−t, which is also the description of a cell whose hook length is t. This gives the t-core equivalences above and (2)'s event inclusion by taking t=L. It is important that having maximal hook *larger than* L is not sufficient to have a hook of exactly L. We use absence of the exact hook length.

For completeness the classical bivariate exact enumerator is
Σ_λ z^{H_t(λ)} q^{|λ|}=P(q) ∏_{j≥1}(1+(z−1)q^{tj})^t,
P(q)=∏_{j≥1}(1−q^j)^(−1).                           (3)
See Guo-Niu Han, *The Nekrasov-Okounkov hook length formula: refinement, elementary proof, extension and applications*, Ann. Inst. Fourier 60 (2010), 1–29, DOI https://doi.org/10.5802/aif.2515 ; arXiv:0805.1398, Theorem 1.4 (arXiv:0805.1398) and subsequent expositions. This formula counts exactly t, not all multiple-of-t hooks. It follows directly from the classical t-core/t-quotient bijection: a partition is encoded by its core and t quotient partitions with total size |core|+t times the sum of quotient sizes. Hook cells of length exactly t correspond to cells of length 1 on the t quotient runners (an occupied position and the immediately preceding hole on its residue runner). The number of length-1 hook cells of an ordinary quotient partition is the number of distinct occupied part sizes, since such cells are precisely its outer row corners. For any one quotient, the distinct-size generating function is
∏_{j≥1}(1+z q^{tj}/(1−q^{tj})) = P(q^t)∏_{j≥1}(1+(z−1)q^{tj}).
Multiply the t quotient factors by the core generating function and use the ordinary core/quotient factorization at z=1. This proves (3), and fixes the exact count without relying on a fixed-t asymptotic.

Differentiating formally once and twice at z=1 yields
E H_t(λ) = t Σ_{j≥1} p(n−jt)/p(n),                   (4)
E[H_t(λ)(H_t(λ)−1)]
= [q^n]P(q){t²(Σ_{j≥1}q^{tj})²−t Σ_{j≥1}q^{2tj}}/p(n)
≤ t² Σ_{j,l≥1} p(n−(j+l)t)/p(n).                    (5)
All sums truncate at n. Dropping the second, coefficientwise nonnegative term gives the inequality. These identities hold for every t, including t varying with n. We do not invoke a fixed-t limit theorem where t grows.

We record useful uniform bounds from the classical Hardy–Ramanujan partition asymptotic p(m)∼ exp(π√(2m/3))/(4√3 m) (for positive m→∞). For 0≤u≤n/2,
p(n−u)/p(n)≤C exp(−α u).
Indeed the prefactor ratio is bounded uniformly and √n−√(n−u)≥u/(2√n). For n/2<u≤n the ratio is at most C n exp(−c√n), by the same asymptotic as a global upper and lower bound, treating small residual m separately. Moreover when u=O(α^(−1) log(1/α)),
p(n−u)/p(n)=exp(−α u)(1+o(1))                      (6)
uniformly, by a Taylor expansion with quadratic error O(u²/n^(3/2))=o(1) and prefactor ratio tending to one. It follows from (4)–(5), for any t≥1 and n large, that
E H_t≤C t e^(−αt)/(1−e^(−αt)) + C n^3 e^(−c√n),
E H_t(H_t−1)≤C t² e^(−2αt)/(1−e^(−αt))² + C n^5 e^(−c√n).     (7)
The polynomial remainder bounds count at most n or n² summands, each prefactor t or t² ≤n,n² and each large-u ratio ≤C n e^(−c√n); for t>n all hook counts vanish. For t in a central extreme window 2α^(−1)(log(1/α)+O(1)), (4),(6),(7) give
E H_t = t e^(−αt)(1+o(1))                           (8)
uniformly for every fixed bound in the O(1). Terms j≥2 are exponentially smaller relative to the first term there, with the large-u remainder also negligible.

## 3. Exact odd-distinct grand-canonical law and a local limit lemma

The classical diagonal-hook bijection sends self-conjugate Young diagrams to partitions into distinct positive odd parts (write each diagonal arm length a_i and reconstruct the symmetric diagram from the strict descending a_i; principal hook lengths 2a_i+1). Thus μ̂ is uniform among distinct odd partitions of n. Consider independent Bernoulli variables X_j for positive odd j, with
r_j=P(X_j=1)=1/(1+e^(βj)),   N=Σ_{j odd}j X_j,
and largest selected part L_β (zero if none). Their selected finite subset (almost surely finite) has probability proportional to e^(−β total). Conditional on N=n it is exactly uniform over distinct odd partitions of n, so conditional L_β has law L.

For use in this transfer we give a short lattice LLT for this odd-index Bernoulli sum and its central truncations. The normalization β=π/√(24n) gives
E N = β^(−2)/2 ∫_0^∞ x/(1+e^x)dx + O(β^(−1))
= π²/(24β²)+O(β^(−1))=n+O(β^(−1)),
Var N ∼ v β^(−3),   v=(1/2)∫_0^∞ x² e^x/(1+e^x)² dx>0.
These are midpoint Riemann sum estimates (the continuous integrands and derivatives are integrable; the mean error bound follows from bounded integral of the derivative), with ∫ x/(1+e^x)dx=π²/12 by alternating geometric expansion. The sum of the third absolute central moments of j X_j is O(β^(−4)) since E|X_j−r_j|³≤C r_j(1−r_j)≤C e^(−βj) and the cubic weighted geometric sum has that order. Hence the Lyapunov ratio O(β^(1/2)) tends to zero. For any fixed x∈R and integer truncation
l_x=floor(β^(−1)(log(1/(2β))+x)),
set N_≤l=Σ_{j odd≤l} j X_j. The removed tail has mean O(β^(−1)log(1/β)) and variance O(β^(−2)log²(1/β)), by geometric tail sums and e^(−β l_x)=Θ(β). The mean shift is o(β^(−3/2)), variance shift o(β^(−3)), and the same Lyapunov bound holds. Thus both full and central-truncated sums have the same Gaussian scale and the standardized deviation of n from their means tends to zero. Weak CLT alone is not enough for the conditioning, so we establish the Fourier local bound explicitly.

Let M=floor(1/(4β)), and use the first M odd variables. Their probabilities r_j(1−r_j) are uniformly bounded below by a positive constant because β j≤1/2. Therefore the modulus of the characteristic function of either full N, or any truncated sum including these variables, is at most
exp[−c Σ_{r=1}^{M} sin²((2r−1)t/2)],    |t|≤π.       (9)
This follows by squaring each Bernoulli characteristic modulus, 1−4r_j(1−r_j)sin²(jt/2), and multiplying. There is a numerical c'>0 with
Σ_{r=1}^{M} sin²((2r−1)t/2) ≥ c' min(M³ t²,M)        (10)
uniformly for |t|≤π and large M. To see this, for |t|≤1/(2M) use sin y comparable to y. For 1/(2M)<|t|≤C0/M for fixed large C0, retain only the first floor(M/(4C0)) terms so their angles still small; their sum is ≥c_{C0}M³t²≥c_{C0}M. In the interval C0/M≤|t|≤π−C0/M use
Σ sin²((2r−1)t/2)=M/2−sin(2Mt)/(4 sin t).
As |sin t|≥2 dist(t,{0,±π})/π, a large constant C0 makes the right side ≥M/4. Finally for |t|≥π−C0/M the initial floor(M/(4C0)) sine squares equal cosine squares at the small angle ((2r−1)(π−|t|)/2), giving a constant lower bound per term. This also handles parity; there is no second undamped peak at π because all the indices here are odd and their occupation indicators are not parity-fixed. Thus (9)–(10) prove the uniform Fourier estimate of a genuine span-one lattice law.

Fourier inversion now yields for every integer a and every such truncation,
P(N_≤l=a)≤C β^(3/2),
by integrating (9) over [−π,π] (and the same for N). In the full and central l_x cases we have the more precise local limits
P(N=n)∼(2π v β^(−3))^(−1/2),
P(N_≤l_x=n)∼(2π v β^(−3))^(−1/2).                  (11)
Indeed scale t by β^(3/2). Pointwise convergence of the centered characteristic function to the normal characteristic function follows from the just-established Lyapunov CLT. The mean offset of n is negligible on that scale. The bound (9)–(10) supplies an integrable Gaussian upper on the central |t|=O(β) interval, and outside it the integral is O(e^(−c/β)); after division by β^(3/2), dominated convergence gives (11). More explicitly, in the rescaled variable u=t/β^(3/2), on |t|≤c0β the bound is e^(−c u²); on the rest it is e^(−c/β), integrated over a rescaled interval of length O(β^(−3/2)). This proves (11) without a separate restricted partition asymptotic or monotonicity assumptions for coefficients.

## 4. Gumbel edge, all positive moments of transformed maximum

Independence of odd Bernoulli variables gives
P(L_β≤l)=∏_{j odd>l}(1−r_j).
For l=l_x as above,
Σ_{j odd>l} r_j ∼ e^(−βl)/(2β)→e^(−x),   Σ_{j odd>l}r_j²=O(β)→0.
Odd parity changes the geometric sum only by e^(O(β)). Hence the unconditional probability tends to exp(−e^(−x)). Conditional on N=n,
P(L≤l)=P(L_β≤l)×P(N_≤l=n)/P(N=n)
because tail absence is independent of the head sum. By (11) the ratio tends to one in the central window. We have proved
β L−log(1/(2β)) ⇒ G,    P(G≤x)=exp(−e^(−x)).
Define W=e^(−β L)/(2β)=e^(−β L)/α. Then W⇒E, a mean-one exponential variable.

We need uniform integrability, not merely weak Gumbel convergence. Whenever l contains the first M odd indices, the head Fourier upper bound and denominator lower bound in (11) yield
P(L≤l)≤C exp[−c β^(−1)e^(−β l)],
using r_j≥(1/2)e^(−β j) and the geometric odd tail for the unconditional absence probability. This is uniform in all such l, not just central ones. For smaller l use monotonicity and the bound at l0=2M to get ≤C e^(−c/β). With W≤(2β)^(−1) and parity/floor adjustments absorbed in constants, these imply
P(W≥w)≤C e^(−c' w)    for all w≥0
uniformly for n large. For example, when the threshold l(w)=β^(−1)log(1/(2β w)) is at least 2M, the preceding bound is precisely exponential in w; if it is smaller, e^(−c/β)≤e^(−2c w) for w≤1/(2β). If the threshold is negative the event is impossible. Consequently all fixed positive moments of W converge to the exponential moments, and W^r |log W| is uniformly integrable for each r>0 (near zero it is bounded, and at infinity exponential tails dominate). In particular E W²→2.

A further useful elementary consequence is that for any fixed δ∈(0,1), the event L<(1+δ)α^(−1)log(1/α) has superpolynomially small probability: on this event W≥α^((1+δ)/2−1)=α^(-(1−δ)/2). The bound just proved gives exp(−c α^(-(1−δ)/2)). This rigorously explains the large-hook first-step mechanism even without using the sharp constant next.

## 5. Averaged hook moments and exact type-I exceptional probability

Express the central quantity in terms of W:
L e^(−α L) = 2α W² [log(1/α)−log W].
It follows from the moment convergence and logarithmic UI that
E[L e^(−α L)] ∼ 4 α log(1/α).                       (12)
In fact the negative logarithm contribution is O(α), while E W²→2.

We claim that the same asymptotic holds for E H_L(λ), averaging independently over λ and L. Fix compact constants 0<δ1<R1<∞ and restrict to δ1≤W≤R1. Then L=2α^(−1)(log(1/α)−log W) lies in a central window of the form for (8); thus uniformly E_λ H_L=L e^(−α L)(1+o(1)). For the complement, discard first the very rare event L<(3/2)α^(−1)log(1/α) (superpolynomially small probability from section 4), with H_L≤n. On all remaining L the denominator 1−e^(−α L) is uniformly bounded away from zero, so (7) bounds E_λ H_L by C L e^(−α L) plus an exponentially small remainder. The representation in terms of W and the moment/log UI show that the contribution to E H_L/(α log(1/α)) from W outside [δ1,R1] is bounded by a constant times the corresponding tail of E W² plus a term tending to zero. In particular letting δ1↓0, R1→∞ makes it vanish. Combining with (12) proves
E H_L(λ)∼4α log(1/α).                               (13)

Similarly (7) and the same rare-low-L discard (now H_L(H_L−1)≤n²) gives
E[H_L(H_L−1)] = O(α² log²(1/α)) = o(α log(1/α)).
Indeed L² e^(−2α L)=4 α² W^4[log(1/α)−log W]^2, whose expectation is O(α² log²(1/α)) by the exponential tail and boundedness near zero of W^4 log²W. All large-u remainders are negligible. For any nonnegative integer-valued X, E X−E[X(X−1)]/2≤P(X>0)≤E X: the left inequality holds pointwise from the first Bonferroni pair. Apply to X=H_L; (13) and the second factorial bound prove (1). Since α=π/√(6n), 4α log(1/α)=(2π/√6+o(1))log n/√n. This completes the theorem and the named conjecture's proof under the stated uniform independent interpretation.

## 6. Scope and significance

The type-I criterion, hook product and ordinary partition asymptotic are established mathematics; the exact coefficient arises from the distinct-odd extreme scale, twice the usual exponential parameter's reciprocal for ordinary partitions, and the first two exact t-hook moments valid at the growing t. This yields an explicit rate for character vanishing and an exact asymptotic for the sufficient one-step obstruction. It does not determine how many exceptional noncore pairs have nonzero character, does not prove the random ordinary-column Conjecture 8.9, and does not settle Open Problem 8.6 about Kronecker positivity for self-conjugate tensor squares. The latter cannot be inferred from the failure of a sufficient character test. No external claim of priority, author-confirmed erratum, or expert acceptance is made.