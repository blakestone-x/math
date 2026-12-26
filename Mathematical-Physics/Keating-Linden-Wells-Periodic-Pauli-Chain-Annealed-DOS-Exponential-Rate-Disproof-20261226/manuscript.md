# An explicit 1/n annealed obstruction for the two nonintegrable Gaussian spin-chain ensembles

J. P. Keating, N. Linden and H. J. Wells, *Random matrices and quantum spin chains*, arXiv:1403.1114v2 §5.1, printed p13, final paragraph, propose the possibility that the average DOS of their periodic Gaussian ensembles H_n and H_n(local) converges to Gaussian on the exponentially small mean-level-spacing scale 2^{-n}, rather than the order-1/n scale seen in the open JW model. We disprove that possibility for both exact ensembles, including even a literal pointwise-at-all-x interpretation. We derive their explicit first distributional correction. This is separate from the quenched JW theorem, not a proof of an upper bound O(1/n) on Kolmogorov distance for general nonintegrable chains.

Priority provisional. Exact current source §4 (4.1), §5.1 directly checked. Conventional exact title/author and Pauli diagram Edgeworth searches retrieved the original papers, related Gaussian spin DOS CLTs and dissertation (arXiv:1410.1666; abstract describes numerically slow rate; full thesis inaccessible), and related disordered DOS corrections; no matching explicit exponential-rate disproof located. The Wick pairing and crossing-sign calculation are standard Pauli algebra and diagram techniques, familiar in quantum spin and SYK moment calculations; the elementary quantitative application and global characteristic estimate are given explicitly. No first-priority or external review claim.

## 1. General bounded-anticommutation-degree theorem

Let P_1,...,P_m be a finite family of Hermitian matrices acting on an arbitrary finite-dimensional Hilbert space, each a self-adjoint involution, such that every pair commutes or anticommutes. Let τ denote their normalized trace. For iid standard Gaussian g_j put H=m^{-1/2} sum_j g_j P_j. Let μ_m be its annealed DOS (a probability measure), ψ_m(t)=E τ exp(itH), F_m its cdf. Define

p_m=m^{-2} # {(i,j): P_iP_j=−P_jP_i}.

Assume each P_i anticommutes with at most D others, with D fixed. Self-pairs do not anticommute; ordered pairs are counted. Then for every integer k≥1,

E τ H^{2k}=(2k−1)!![1−p_m k(k−1)/3 + O_D(k^4/m²)],         (A)

with constants uniform in k,m. Odd moments vanish. For every fixed T>0,

ψ_m(t)= e^{−t²/2}[1−(p_m/12)t⁴]+O_{D,T}(m^{-2}),  |t|≤T. (B)

In addition,

|ψ_m(t)−e^{−t²/2}|≤C_D t²/m        for all real t.           (C)

If m p_m→d_*>0, then for every Schwartz test function f on R,

m [∫ f dμ_m−∫ f φ]=−(d_*/12)∫ f(x) H_4(x)φ(x) dx+o(1),     (D)

where H_4=x⁴−6x²+3 and φ is the standard normal density. Consequently, sup_x |F_m(x)−Φ(x)|≥c/m for all sufficiently large m. Even if interpreted pointwise, it is false that F_m(x)−Φ(x)=o(1/m) at every fixed x, provided each F_m is continuous (as in the exact two source ensembles). The latter is established below in a form that does not require a uniformity assumption on the hypothetical pointwise rate.

## 2. Wick signs and explicit first-order correction

By the joint Gaussian moment formula, E τ H^{2k} is the sum over all pairings π of the positions {1,...,2k}, assigning independent uniformly chosen labels from {1,...,m} to its k paired chords. For each chord the two corresponding matrices are identical. To reduce the product word to identity, commute the second occurrence of the first remaining chord through the intervening factors and cancel the two occurrences of that involution. Every fully nested intervening chord is crossed twice, so its sign squares to +1; every crossing chord is crossed exactly once, so contributes the commutation sign of its two labels. Inducting on the pair count proves the exact word identity (including repeated labels on distinct chords):

τ(word)=prod_{edges of crossing graph of π} (1−2 1{labels anticommute}).

Let C(π) count the crossings, and N_π count those crossings whose labels anticommute. Each crossing has probability p_m, so E N_π=C(π)p_m. For any two distinct crossing-graph edges, their anticommution events jointly have probability at most D²/m². If they involve four distinct chords, the events are independent and p_m≤D/m. If they share one chord label, condition on that common label; the two other independent labels each have conditional probability at most D/m. There is no repeated edge in a crossing graph. Therefore E[N_π(N_π−1)]≤C(π)(C(π)−1) D²/m². The deterministic inequality

|(-1)^N−(1−2N)|≤2 N(N−1) for integers N≥0

holds exactly at 0,1 and bounds the first-order parity error for all larger N. Hence the averaged sign for π equals 1−2 C(π)p_m+O_D(k⁴/m²), using C(π)≤k(k−1)/2.

In a uniform pairing of 2k positions, each quadruple of ordered endpoints defines one potential crossing (first with third and second with fourth), with probability 1/[(2k−1)(2k−3)] for k≥2. The expected crossing count is therefore

binom(2k,4)/[(2k−1)(2k−3)] = k(k−1)/6.

At k=1 it is zero. Summing signs over all (2k−1)!! pairings proves (A).

The same exact sign formula bounds all even moments by (2k−1)!!, since each sign has absolute value one and the moment is nonnegative. Thus moment series for the characteristic function can be integrated termwise: the sum of expected absolute even power terms is exp(t²/2), and odd moments vanish, so the cosine expansion is absolutely integrable; annealed μ_m is symmetric by g→−g. Using z=−t²/2,

sum_{k≥0} z^k/k!=e^z,  sum_{k≥0}k(k−1) z^k/k!=z² e^z.

The error series from (A) is O_{D,T}(m^{-2}) uniformly on |t|≤T because ∑ k⁴ (T²/2)^k/k! converges. Therefore the signed first correction is −p_m t⁴ exp(−t²/2)/12, proving (B).

## 3. Global polynomial characteristic estimate

We prove (C) independently by Gaussian integration by parts and Duhamel expansion; this allows compact-frequency statement (B) to test every Schwartz function, not only band-limited tests.

Differentiating ψ and applying Gaussian integration by parts in g_i (differentiation of the matrix exponential by its Duhamel integral) gives

ψ'_m(t)=−(t/m)∑_{i=1}^m∫_0^1 E τ[P_i e^{i(1−u)tH} P_i e^{iutH}]du
       =−(t/m)∑_i∫_0^1 E τ[e^{i(1−u)t(H+D_i)} e^{iutH}]du,   (E)

where D_i=P_i H P_i−H=−2m^{-1/2} sum_{j anticommutes with i} g_j P_j. All differentiations/IBPs are justified by finite sums, Gaussian integrability, and bounded unitary products and their first derivatives (each derivative bounded by |t|/sqrt(m)).

Write a=(1−u)t and b=ut, a+b=t. For real a, the Duhamel formula and its iterated form yield

e^{ia(H+D_i)}=e^{iaH}+i∫_0^a e^{i(a−v)H}D_i e^{ivH}dv+R,
||R||≤(|a|²/2)||D_i||².

This norm bound follows by substituting one further Duhamel difference and bounding unitary factors by one; for negative a use absolute-length integrals. Multiplying by e^{ibH} and taking normalized trace, cyclicity makes the first integral exactly i a τ[D_i e^{itH}]. Another Gaussian integration by parts, now over the at most D anticommuting labels, gives

|E τ D_i e^{itH}|
≤(2/sqrt(m))∑_{j anti i}|E g_j τ P_j e^{itH}|
≤2 |t| D/m.

Each derivative of τ P_j e^{itH} has magnitude at most |t|/sqrt(m), since its Duhamel integrand consists of products of unitaries (including P_j). Also E||D_i||²≤4D²/m, by the elementary bound on the squared sum of ≤D Gaussian magnitudes. Thus

|E τ e^{ia(H+D_i)}e^{ibH}−ψ_m(t)|≤C_D t²/m

uniformly over u∈[0,1] and real t. Equation (E) gives |ψ'_m(t)+t ψ_m(t)|≤C_D |t|³/m. Solving this scalar inhomogeneous equation, using ψ_m(0)=1, for t≥0 yields

|ψ_m(t)−e^{−t²/2}|≤(C_D/m)∫_0^t v³ e^{−(t²−v²)/2}dv≤C_D t²/m.

The last inequality uses v²≤t² and ∫_0^t v e^{−(t²−v²)/2}dv≤1. Negative t follows by symmetry. This proves (C).

## 4. Distributional correction and uniform/pointwise consequences

Under m p_m→d_*, (B) implies pointwise convergence of m(ψ_m−e^{−t²/2}) to −d_* t⁴ e^{−t²/2}/12. For any Schwartz f, its Fourier transform is Schwartz, and (C) supplies an integrable dominating bound C t² |hat f(t)| in the Fourier inversion expression for m times its expectation difference. Dominated convergence proves (D), because H_4 φ has Fourier transform t⁴ e^{−t²/2} under the usual characteristic-function convention.

Choose a fixed smooth compactly supported nonzero f with ∫ f H_4 φ≠0, e.g. f≥0 supported where H_4 φ has strict fixed sign. Integration by parts against the cdf difference gives

|∫ f dμ_m−∫ f φ|≤ ||F_m−Φ||_∞ ∫ |f'|.

The exact nonzero 1/m limiting coefficient from (D) proves the asserted uniform lower bound.

For the literal pointwise assertion, suppose for contradiction m(F_m(x)−Φ(x))→0 for every x and all F_m continuous. The sets
E_j={x∈R: sup_m m|F_m(x)−Φ(x)|≤j}
are closed and cover R. By the Baire category theorem some E_j contains an open interval I. On I the sequence m(F_m−Φ) is uniformly bounded and converges pointwise to zero. Choose a nonnegative C_c^∞ test f supported in a subinterval of I where H_4φ has one strict sign (its only zeros are the finite roots of H_4). Then dominated convergence gives

m[∫f dμ_m−∫f φ]=−∫ f'(x) m(F_m(x)−Φ(x)) dx→0,

contradicting (D). Thus an o(1/m) pointwise rate cannot hold at every x; in particular an O(2^{-n}) pointwise bound for all x (with arbitrary location-dependent constants) is impossible in the source models where m is proportional to n. We do not assert an exact pointwise limit at each x from this argument, only distributional correction and a necessary order-1/n obstruction at least somewhere.

## 5. Exact periodic source ensembles

For n≥3, the original basic periodic chain has m=9n Pauli strings P_j^{ab}=σ_j^a σ_{j+1}^b, a,b∈{1,2,3}, cyclic indices. The source takes independent Gaussian coefficients with variance 1/(9n), exactly our normalization. All nonidentity Pauli matrices anticommute when distinct on a site; Pauli strings anticommute iff the number of overlapping sites with different nonidentity factors is odd. For any fixed two-site string, four other strings on its same bond anticommute (exactly one factor differs), six on each of its two neighboring bonds anticommute (shared site differs, other factor arbitrary). All other bonds commute. Thus each string has exactly 16 anticommuting partners (valid including n=3 cyclic bonds, sharing just one site). Hence p_m=16/(9n).

The source's local-term extension H_n(local) adds all three onsite Pauli strings per site, with variance 1/(12n) for all 12n independent coefficients. A two-site string has its preceding 16 anticommuting two-site partners and four onsite partners (two distinct axes at each endpoint), total 20. An onsite string has two other onsite axes on its site and six two-site partners on each adjacent bond, total 14. Consequently the ordered anticommution pair count is 9n·20+3n·14=222n, and p_m=222n/(12n)²=37/(24n). The maximum degree is ≤20.

Both annealed cdf functions are continuous. To see this, the coefficient Gaussian vector has a radius with a continuous density independent of its uniform direction. For a fixed nonzero direction, eigenvalues of H scale linearly with this radius; the conditional law of each nonzero eigenvalue is atomless. The polynomial det(sum g_j P_j) is not identically zero because choosing one g_j=1 and all others zero yields an invertible involution. The zero set of a nonzero real polynomial has Lebesgue measure zero, hence determinant is nonzero almost surely under Gaussian coefficients, and directions yielding a zero eigenvalue have sphere measure zero by radial independence. Thus the annealed law has no atoms, including at zero.

Writing ψ_n,ψ_n^{local} for the exact source annealed characteristic functions, their corrections are respectively

ψ_n(t)=e^{−t²/2}[1−(4/(27n)) t⁴]+O_T(n^{-2}),
ψ_n^{local}(t)=e^{−t²/2}[1−(37/(288n)) t⁴]+O_T(n^{-2})

uniformly on compact t. Their distributional density correction via Schwartz tests is respectively −4 H_4φ/27 and −37 H_4φ/288 after multiplying the difference by n. The global characteristic bounds and both CDF lower conclusions apply. This directly excludes the conjectural exponential Gaussianization scale in the original source. The two ensembles may still have random-matrix local spacing statistics; that separate spectral-statistics question is untouched. No exact O(1/n) Kolmogorov upper bound or full uniform Edgeworth expansion for these general noncommuting ensembles is claimed.

This is an explicit annealed counterexample to the proposed rates, not a statement about per-sample normalization or about all quantum Hamiltonians.