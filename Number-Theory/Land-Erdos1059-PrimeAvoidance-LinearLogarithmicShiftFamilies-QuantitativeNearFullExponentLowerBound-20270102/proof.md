# Quantitative prime avoidance for linearly logarithmic families of shifts

Blake Stone — January 2, 2027

## Abstract

Johan Land's September 2026 manuscript established existence of a prime avoiding any prescribed set of o(log X) shifts in [1,X], in the sense that all shifted values in (X,3X] are composite. In particular it answered the infinitude question of Erdős problem #1059; an independent December 22 review accepted its proof. We retain Land's weighted truncated-product and primitive-character argument, but choose its length depending on the number of shifts and use its mass quantitatively. There is an absolute c>0 such that every set of at most c log X distinct nonzero signed integer shifts in [-X,X] has at least
\[
\frac{c' X}{\log X}\exp[-C(k+\sqrt{\log X})]
\]
avoiding primes in (2X,3X], for absolute constants c',C>0. The result holds uniformly over the shift set, also inside any subinterval of (2X,3X] of length at least X/(log X)^40 with X in the numerator replaced by its length. In particular, for each sufficiently large m the number of primes in (2m!,3m!] with every smaller factorial difference and corresponding sum composite is at least (m!/log(m!)) exp(−O(m)). No positive-density or first infinitude claim is made.

## 1. Statement and prior scope

All logs here are natural. For real X large let H={h_1,…,h_k}⊂([-X,X]∩Z)\{0} have distinct signed shifts. An avoiding prime is a prime p∈(2X,3X] for which every p−h_i is composite.

**Theorem.** There are absolute constants c,c_0,C>0 and X_0 such that, for every X≥X_0, every H as above with 1≤k≤c log X, and every real interval I⊂(2X,3X] of length U≥X/(log X)^40,
\[
\#\{p\in I:p\text{ prime and }p-h\text{ composite for all }h\in H\}
\ge \frac{c_0 U}{\log X}\exp[-C(k+\sqrt{\log X})]. \tag{1}
\]
For example one can take c=10^{-9}, C=3·10^6, c_0=1/4 with an unspecified sufficiently large absolute threshold. This explicit conservative choice is not optimized.

This gives at least X^{1-o(1)} avoiding primes in the full interval for every prescribed k=o(log X) family, and a positive power count even for every k≤c log X. For H={±1!,…,±m!}, choose X=m! and k=2m; Stirling gives k=o(log X) and √log X=o(m). The interval (2m!,3m!] lies below (m+1)! for m≥3. Each p−h>X≥2, so the literal compositeness convention (excluding 1) holds, giving
\[
\#\{2m!<p\le3m!:p\text{ prime, every }p\pm j!
\text{ with }j!<p\text{ composite}\}
\gg \frac{m!}{\log(m!)}\exp(-O(m)). \tag{2}
\]
Thus the cumulative count up to T is at least (T/log T) exp(−O(log T/log log T)), for all large T: take the largest m with 3m!≤T, then T<3(m+1)! and m!=\Omega(T/(m+1)), the factor m+1 absorbed into exp(O(m)).

Land's actual Theorem 1 and Corollary 1 [L], manuscript dated September 5, 2026, revised immutable file (9 pages), give an avoiding prime for any list of k≤K(X)=o(log X) distinct shifts in [1,X], and for every sufficiently large m a witness prime in (2m!,3m!]. We directly read §§2–5 of that manuscript, not merely the abstract. The independent Plasma review dated December 22 [R] records full proof acceptance on the stated analytic inputs. Its theorem has k=o(log X) and only existence; we explicitly do not re-claim either. Land credits the truncated-product coefficients to OpenAI's *Improved long gaps between primes* [O], §4. We fully credit his complete unit-group calculation and primitive-character transfer. Below we reproduce the mathematical estimates with new parameters and uniform constants, so that the quantitative change is explicit. The separate current aiXiv2701.00752 manuscript [S] establishes sharp factorial-shift singular series and a conditional Poisson law, not an unconditional linear-log shift count. Guirous's preceding factorial empirical/heuristic work is also distinct. The August 5 Aakash Gurung *Factorial-difference composites with no small prime factors* manuscript is also reported on the present #1059 library page, but counts integers with no small prime factors rather than actual prime anchors. No novelty is claimed for PNT, Mertens estimates, Vaughan's mean value theorem, or the original weighting scheme.

## 2. Choice of parameters and coefficient estimates

Write x=log X. Set M=10^6, and choose
\[
z=x^{100},\quad \log D=M(k+\sqrt x),\quad
\log y=\frac{\log D}{(\log x)^5},\quad
\beta=1/\log y,\quad u=\beta\log D=(\log x)^5. \tag{3}
\]
For k≤10^{-9}x, we have log D≤x/100 eventually, and log D≥√x. Consequently z<y<X and log y≥√x/(log x)^5, uniformly in k. All statements below are uniform in the allowed k and shifts, with eventual thresholds independent of them.

Exclude all primes dividing the positive integer
\[
\Delta=\prod_i |h_i|\prod_{i<j}|h_i-h_j| .
\]
Since log Δ≤(k+binom(k,2))log(2X)=O(x³), the omitted total reciprocal mass among q>z is at most O(x³/(z log z))=o(1). Let P be the squarefree product of primes z<q≤y not dividing Δ; write q|P only for these primes. The shifts mod q are nonzero and distinct. For squarefree d|P put
\[
\rho(d)=\prod_{q|d}(q-2)^{-1},\quad \rho(1)=1,\qquad
B=\sum_{d|P,d>1}\frac{\rho(d)}{\log d}.
\]
Define coefficients a(1)=1, a(d)=−1/(B log d) for d>1, and
\[
A_\gamma=\sum_{d|P}a(d)^2\rho(d)d^\gamma,\quad A=A_0. \tag{4}
\]
We show, eventually,
\[
1/20000\le B\le 1,\quad A\ge1,\quad |a(d)|\le1,\quad
\sum a(d)\rho(d)=0, \tag{5}
\]
\[
A_\gamma\le A+200000\gamma \quad (0\le\gamma\le2\beta),\qquad
\sum_{d|P,\ q|d}|a(d)|\rho(d)\le4/q. \tag{6}
\]
Also |a(d)|≤|a(e)| when e|d, and the absolute tilted sum over d>1 satisfies
\[
\sum_{d|P,d>1}|a(d)|\rho(d)d^\gamma\le9 \qquad(0\le\gamma\le2\beta). \tag{7}
\]

*Proof.* First allow every prime in (z,y], forming P_0, and use weights 1/φ(d). Let M_0(v)=∑_{d|P_0,d≤v}1/φ(d). Mertens' product estimate gives, uniformly z≤v≤y,
\[
M_0(v)\le 2\log v/\log z ,
\]
since summing over all divisors supported on primes ≤v multiplies (1−1/q)^{-1}. For v≥y the same upper bound with v replaced by y holds. For z^{128}≤v≤y set w=v^{1/8}. Give the divisors of ∏_{z<q≤w}q weights proportional to 1/φ(d). The total unnormalized weight is at least (1/2)log w/log z by Mertens; the probability of including q equals 1/q exactly, so the expected log d is ∑_{z<q≤w} log q/q≤2 log w for all large z by the standard prime Mertens weighted sum. Markov implies log d≤log v with probability at least 3/4. Thus M_0(v)≥(3/64)log v/log z and M_0(v)−1≥(1/32)log v/log z in that range. Uniformity of the Mertens constants follows since both endpoints are ≥z→∞.

Partial summation, equivalently 1/log d=∫_d^∞ dv/[v(log v)^2], gives
\[
B_\phi:=\sum_{d|P_0,d>1}\frac1{\phi(d)\log d}
\ge \frac{1}{32\log z}\log\frac{\log y}{128\log z}
\ge\frac1{9600}
\]
eventually: the logarithm on the right is at least (log x)/3 by (3). Also
\[
B_\phi\le\frac{2}{\log z}
\left(1+\log\frac{\log y}{\log z}\right)<1/10
\]
eventually, since log z=100 log x and log y≤x. To compare the two normalizers uniformly use the exact squarefree expansion
\[
\rho(d)=\sum_{ef=d}\frac{H(e)}{\phi(f)},\qquad H(e)=\prod_{q|e}\frac1{(q-1)(q-2)}.
\]
Here ef=d is automatically coprime. The product ∑_{e|P_0}H(e)=1+O(1/z). For f>1 use log(ef)≥log f, and for f=1,e>1 use log e≥log z. Thus the full-ρ normalizer B_0 obeys
\[
B_\phi\le B_0\le(1+O(1/z))B_\phi+O(1/(z\log z)).
\]
Removing a prime q>z from P_0 changes the normalizer by at most ρ(q)(1/log z+B_0), by writing d=qe and applying log(qe)≥log e for e>1. Summing over omitted primes gives o(1). These estimates yield the stated lower and upper B bounds, uniformly. Equations (5) and the divisibility monotonicity follow directly for large z from the coefficient definition.

For (7) put U_γ=∑_{d|P}ρ(d)d^γ=∏_{q|P}(1+q^γ/(q−2)). Its un-tilted value U_0≤3 log y/log z eventually, because the local ratio to (1−1/q)^{-1} is 1+O(q^{-2}). For γ≤2β, q^γ−1≤e² γ log q; moreover ∑_{q≤y,q>z} log q/(q−2)≤4 log y eventually. Hence U_γ≤3e^{64} log y/log z. The particular numerical constant is deliberately loose. Split (7) at d=y: terms 1<d≤y contribute at most e² since ∑_{d>1}|a(d)|ρ(d)=1 exactly. The remaining terms contribute at most U_γ/(B log y)≤60000 e^{64}/log z, which tends to zero. Since e²+1<9, (7) follows with an absolute threshold.

Now 0≤d^γ−1≤γ d^γ log d and |a(d)|log d=1/B for d>1, giving A_γ−A≤(γ/B)∑_{d>1}|a(d)|ρ(d)d^γ≤180000 γ, hence (6)'s first bound. For its second bound write d=qe; the e=1 contribution to the inner sum is |a(q)|≤1, and log(qe)≥log e for e>1 gives total ≤2ρ(q)≤4/q. ∎

The only new numerical role of these estimates is the explicit coefficient 200000 in (6), obtained with the uniform lower bound B≥1/20000. In particular
\[
C_1 k\beta\le (C_1/M)u=u/5,quad C_1=200000, \tag{8}
\]
including when k is a fixed small positive multiple of x, not little-o of it.

## 3. Weighted unit-group estimates

The following reproduces Land's Gram-matrix and truncated-product mechanism with the parameter (3); we include the details to expose its uniformity. Expectations are over the independent uniform nonzero residue coordinates in G=(Z/PZ)^*. Define
\[
\psi_{i,q}(n)=\frac{1-(q-1)1_{n\equiv h_i\bmod q}}{q-2},\qquad
\psi_{i,d}=\prod_{q|d}\psi_{i,q},\quad \psi_{i,1}=1.
\]
Then ψ equals −1 at its distinguished residue and ρ(q) elsewhere. Its mean is zero, Eψ_{i,q}²=ρ(q), and Eψ_{i,q}ψ_{j,q}=−ρ(q)² for i≠j. These are direct finite averages, since the distinguished residues differ.

For j distinct coordinate labels let R_j be all ordered j-tuples of pairwise coprime divisors of P with product ≤D. For j=0 use the empty tuple. Put
\[
R(n)=\sum_{(d_1,\ldots,d_k)\in R_k}\prod_i a(d_i)\psi_{i,d_i}(n).
\]
Consider any polynomial F=∑_{\mathbf d∈R_j}c(\mathbf d)∏_iψ_{i,d_i} with |c(\mathbf d)|≤∏_i|a(d_i)|. Two tuples in the second moment can have nonzero pairing only if their products m are identical, because a prime in just one has mean zero. For fixed common m, the normalized Gram matrix (dividing by ρ(m)) is a tensor product over q|m of j by j matrices with diagonal 1 and off-diagonal −ρ(q), indexed by which coordinate contains q. (If j=0 the assertion is scalar.) Its row sum of absolute values is at most
\[
\prod_{q|m}(1+(j-1)\rho(q))\le\exp(2 k\log D/z)=1+O(k\log D/z).
\]
Hence by 2|ab|≤a²+b² the quadratic form equals its diagonal sum times 1+O(k log D/z), and the absolute pairing sum is at most the same factor. For the special polynomial R, the unrestricted diagonal sum is A^k. Removing tuples whose product exceeds D costs at most D^{−β}A_β^k≤A^k exp(−u+C_1kβ), by (6) and A≥1. Removing tuples with a prime shared by two coordinates loses O(k² A^k/z): normalize each coordinate by A, then apply (6), a(d)^2≤|a(d)| and ∑_{q>z}1/q²≤O(1/z). Thus (8), the Gram estimate and k≤x imply
\[
E R^2=(1+o(1))A^k \tag{9}
\]
uniformly.

If a shift h_i is uncovered, namely (n−h_i,P)=1, then ψ_{i,d}(n)=ρ(d) for every d. Summing the ith tuple component exactly expresses R(n) as the polynomial R_i(n) over the other j=k−1 coordinates with coefficients
\[
\epsilon(m)\prod_{l\ne i}a(d_l),\quad
\epsilon(m)=\sum_{d|P,\ d≤D/m,\ (d,m)=1} a(d)\rho(d),
\quad m=\prod_{l\ne i}d_l.
\]
By ∑aρ=0 and a(d)<0 for d>1, this equals the absolute mass of excluded terms, and 0≤ε(m)≤1. The tail d>D/m is bounded by (7) times (m/D)^β; the exclusion for sharing a prime with m is bounded by ∑_{q|m}4/q≤4 logD/z, using (6). Thus ε(m)≪(m/D)^β+logD/z. The Gram bound and unrestricted tilted sums give
\[
E R_i^2\ll D^{-2\beta}A_{2\beta}^{k-1}
 +(\log D/z)^2 A^{k-1}
\ll A^k\big(e^{-u}+(\log D/z)^2\big), \tag{10}
\]
where 2C_1kβ≤2u/5 by (8). The coefficient majorant of F applies to R_i because ε≤1. Pointwise
\[
R(n)^2 1_{(n-h_i,P)=1}\le R_i(n)^2, \tag{11}
\]
since on the event the two values are exactly equal and otherwise the left is zero. This again does not require R or R_i to be nonnegative.

## 4. Prime averaging

We reproduce Land's primitive-character bound with its exact uniform normalization; changing D has only reduced its maximum size. For F as above on j coordinates, every character of G is induced by a unique primitive character of conductor r|P. A coefficient of F² is zero if r>D² because each tuple pair involves only primes dividing the union of its two products, itself ≤D². Nonprincipal r>1 have r>z. For a nonprincipal local character χ_q at q|r with v_i=χ_q(h_i), direct averaging gives
\[
E(\psi_{i,q}\chi_q)=-\rho(q)v_i,\quad
E(\psi_{i,q}^2\chi_q)=\frac{q-3}{(q-2)^2}v_i,quad
E(\psi_{i,q}\psi_{l,q}\chi_q)=-\rho(q)^2(v_i+v_l)\ (i\ne l).
\]
Every such factor has magnitude at most 2/q. For a tuple pair, each q|r occurs in one coordinate on one side, or in one coordinate on both sides; there are at most j²+2j≤3k² assignments, and if absent on both sides its local mean is zero. Delete every prime dividing r from each tuple. The original pair is uniquely recovered from the reduced pair and the local assignments at all these primes. Its absolute coefficient product is bounded by the reduced product of |a| factors using divisibility monotonicity in (5), and the reduced products still satisfy the cutoff ≤D. Dropping original cutoff constraints while summing the deleted assignments costs at most ∏_{q|r}(6k²/q). Outside r, nonzero factors require the reduced products equal. The absolute normalized Gram argument of §3 bounds their full pairing sum by 2A^j eventually. Consequently every nonprincipal Fourier coefficient obeys
\[
|b_F(r,\chi)|\le2 A^j \prod_{q|r}\frac{6k^2}{q}
\le 2A^j r^{-9/10}, \tag{12}
\]
since k≤x and q>x^{100}; q^{1/10}≥6k² eventually. Complex conjugation conventions of Fourier coefficients are immaterial to the estimate; one may use E(F²\bar\chi).

Use the classical primitive-character Vaughan mean-value bound [V, Theorem1.2], in the form (as in Land)
\[
\sum_{r≤Q}\sum_{\chi\bmod r}^{*}
\max_{t≤3X}\left|\sum_{n≤t}\Lambda(n)\chi(n)\right|
\ll (X+X^{5/6}Q+X^{1/2}Q^2)(\log X)^4 \quad(1≤Q≤X^{1/50}).
\]
The omitted term X^{2/3}Q^{3/2} is bounded by the geometric mean of the latter two terms; the source has weight r/φ(r)≥1. Prime-power removal contributes O(Q²√X(log X)^2), absorbed in the same estimate. Taking a difference of two prefixes gives for every interval I⊂(2X,3X] and Q≤D²≤X^{1/50}
\[
\sum_{r≤Q}\sum_{\chi\bmod r}^{*}
\left|\sum_{p∈I}\chi(p)\log p\right|\ll X x^4.
\]
The characters can be evaluated at these primes, as p>y. Fourier expansion, (12), and dyadic conductor blocks starting at z produce the uniform estimate
\[
\sum_{p∈I}(\log p)F(p)^2
=\left(\sum_{p∈I}\log p\right) E F^2+O(A^j X x^{-86}), \tag{13}
\]
because the dyadic sum of r^{-9/10} is O(z^{-9/10})=O(x^{-90}). All constants may be taken absolute independently of I and shifts. The use of a maximum over prefix lengths here makes the interval arbitrary, not just full (2X,3X].

## 5. Quantified mass and count

For U≥X/x^40, the strong prime number theorem gives ∑_{p∈I}log p=(1+o(1))U uniformly, by subtracting two endpoint estimates with error O(X exp(−c√log X)). Insert (9) into (13) with j=k; X x^{-86}=o(U), so
\[
\sum_{p∈I}(\log p)R(p)^2=(1+o(1))U A^k .
\]
By (10), (11) and (13) with j=k−1, the corresponding weighted mass summed over all uncovered-shift events is at most
\[
\ll k A^k \big[U(e^{-u}+(\log D/z)^2)+Xx^{-86}\big]=o(U A^k).
\]
Indeed k≤x, u=(log x)^5, logD≤x, z=x^{100}, and X/U≤x^40. Therefore the weight of primes with all shifts covered is ≥(1/2)U A^k eventually.

It remains to turn this weight into a cardinality. The total number of R_k tuples is at most ∑_{m≤D}k^{ω(m)}, restricting m to products of primes >z. Such m obey k^{ω(m)}≤m^{1/100}, because k≤x and every factor q>z=x^{100}. Also |a(d)|≤1 and |ψ_{i,q}(n)|≤1 for every unit n. Thus |R(p)|≤D^{101/100} for all counted primes. Since A≥1 and log p≤2log X eventually, the avoiding cardinality is bounded below by
\[
\frac{U}{4\log X}D^{-202/100}
=\frac{U}{4\log X}\exp[-2.02 M(k+\sqrt x)] .
\]
Every covered signed difference lies in (X,4X] while its divisor q≤y<X, hence genuinely composite. This proves (1) with the advertised c,C,c_0. The proofs of (2) and its cumulative consequence were given in §1. Neither a positive limiting density nor a lower bound with the guessed constant e^{-e^γ} follows: the count still loses a subpower factor. The endpoint regime k≈c log X is a uniform quantitative extension of Land's stated little-o assumption; the proof does not give arbitrary multiples of log X or a sharp threshold.

## References and exact prior

[L] Johan Land, *A proposed solution to Erdős Problem 1059: Prime avoidance for a sparse set of shifts*, September 5, 2026, revised primary manuscript https://github.com/beetree/math_erdos_1059/blob/fc55de6105bbfc6108e8e40aa784950d54c7c079/erdos_1059_full_proof.pdf . Actual pp.1–7 read directly. Theorem1, Corollary1 and Lemmas1–4 establish the mechanism used here; we modify parameters, quantify constants, and extract counts, not assert a new existence mechanism.

[R] Independent Plasma/Erdős Problems December 22 2026 review and exact source library, https://erdosproblems.ai/wiki/library/primes/land_2026_proposed_solution_erdos_problem_1059_prime_avoidance_sparse_set_shifts and evidence/verify/whole_claim therein. The review accepts the written proof on its analytic inputs, not an assertion of journal peer review. Current main #1059 source statement and historical attribution https://erdosproblems.ai/problems/1059 .

[O] OpenAI, *Improved long gaps between primes*, public mathematics release, §4 (truncated product and reciprocal-logarithm coefficients). As cited in actual [L]; the present proof uses Land's complete primitive-character adaptation.

[V] Amir Akbary and Kyle Hambrook, *A variant of the Bombieri–Vinogradov theorem with explicit constants and applications*, arXiv:1309.2730v2, Theorem1.2. https://arxiv.org/abs/1309.2730 . Classical analytic input in [L], The actual immutable v2 PDF, p. 2 Theorem 1.2, was directly read: its upper bound is c_0(4X+2X^{1/2}Q²+6X^{2/3}Q^{3/2}+5X^{5/6}Q)(log X)^{7/2}, with r/φ(r) conductor weights and a maximum over prefix lengths. This gives exactly the weaker bound used in §4; no claim of a new prime distribution theorem.

[S] *Singular Series for Factorial Shifts: Uniform asymptotics and a conditional Poisson law*, aiXiv2701.00752, indexed January 2 2027, https://aixiv.online/abs/2701.00752 . Actual abstract and indexed pp1,3,5 distinguish conditional Poisson and uniform singular-series estimates, not actual linear-log arbitrary-shift count. Earlier Guirous, *Erdős primes up to 10^12, a Poisson law for p−k!, and two companion constants*, DOI10.5281/zenodo.24659144, Nov29 2026, as credited there. We do not assert new Poisson or first #1059 existence.

Independent mathematical cold checks: Director/root and comb both HARD on the 18,636-byte unsigned mathematical core; discovery independently checked the full signed version HARD; the Director also independently checked the signed extension (absolute Δ factors bounded by 2X and every covered shifted value in (X,4X]). Fresh direct registry screening at 07:28 UTC January 2 2027: WRS 14,045 records and AIRR 5,360 records, no exact match for quantitative #1059/linear-logarithmic prescribed-shift counts; current direct sources [L], [R], [S] checked, including the conditional opposite-sign factorial scope. No independent peer review or exhaustive priority claim.

Director's independent current repository gate at immutable 748cdeae5082d10ded26aba19b5029b1b70f37b1 found no earlier genuine PrimeAvoidance, #1059, FactorialShift or Land-1059 paths; unrelated Erdős-132 numeric filenames were excluded. Fresh direct exact query at 07:34 confirmed [L] and [S], no separate unconditional quantitative signed-shift count surfaced.
