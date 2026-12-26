# Four Mallows monotonicity questions and strict parity inequality: exact bilateral q-product

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `5411c600781a4a143e09168854cbea6a73cbe666b0656371fc6e3f1fa606ba20`. Source published §10; Gnedin–Olshanski displacement identity and classical q-binomial/eta identities are prior. Distinct application gives the four exact curves and parity gap; no claim of full §10.


**Internally audited exact solution of the strict inequality and all four monotonicity problems explicitly left open in He–Müller–Verstraeten (HMV), Random Structures Algorithms 63(4), 1054–1099 (2023), DOI10.1002/rsa.21169, §10 printed p1098, arXiv:2201.11610v2 PDF page index39.** One q-binomial summation proves all four. This is a companion to the triangular-array near-one small-cycle paper, not a separate research-program count. No claim to resolve every additional centered-fluctuation or fixed-q odd-count distribution question in §10.

## 1. Exact results

For 0<a<1 let Σ_a be the balanced bi-infinite Mallows permutation of Z with parameter a and D_a=Σ_a(0). Define (u;a)_∞=∏_{j≥0}(1-u a^j). Then its bilateral probability generating function is
\[
 \boxed{E z^{D_a}=\frac{(a;a)_\infty^2}{(az;a)_\infty(a/z;a)_\infty},\qquad a<|z|<1/a.} \tag{1}
\]
Equivalently it is the difference S_a−S'_a of two independent copies of a sum of independent geometric variables:
\[
 S_a=\sum_{j=1}^{\infty}G_j,\qquad
 \mathbb P(G_j=n)=(1-a^j)(a^j)^n,\quad n\ge0.
\]
The series finite a.s. since Σ a^j/(1-a^j)<∞. This is also the difference of the numbers of parts in two independent Boltzmann-a integer partitions (classical independent multiplicity representation).

In HMV notation, m_1(q) denotes the fixed-q limiting normalized mean number of fixed points for ordinary q∈(0,1), while μ_2(q) is the fixed-q limiting normalized mean number of 2-cycles for q>1. Their known Theorems1.4–1.6 identify
\[
 m_1(q)=\mathbb P(D_q=0),\quad
 \mu_2(q)=\tfrac12\sum_{d\in\mathbb Z}\mathbb P(D_{1/q}=d)^2,\quad
 c_o(q)=\mathbb P(D_{1/q}\text{ even}),\quad
 c_e(q)=\mathbb P(D_{1/q}\text{ odd}).
\]
Their Eq(2) defines c_o using r(i)=−i and c_e using ρ(i)=1−i. This convention and Theorem1.6 are the intended ones; §8.1 proof text has the names interchanged, but the elementary displacement sums below independently confirm the definitions.

Our factorization implies for every q>1,
\[
 \boxed{c_o(q)-c_e(q)=\prod_{j=1}^\infty
       \left(\frac{1-q^{-j}}{1+q^{-j}}\right)^2>0.} \tag{2}
\]
Thus c_o(q)>1/2>c_e(q) strictly over their complete asked range. Also c_o strictly increases and c_e strictly decreases on (1,∞), m_1 strictly decreases on (0,1), and μ_2 strictly increases on (1,∞). These are all four monotonicity questions from their §10 and the strict parity inequality itself, without any asymptotic restriction.

Additionally for every fixed integer modulus m≥2, the displacement residue 0 is strictly most likely under D_a modulo m and its probability strictly decreases with a∈(0,1). This includes the parity result as the m=2 special case. Near a=e^{-δ}↑1 the parity bias is exponentially small, with exact leading equivalent
\[
 c_o-c_e\sim \frac{4\pi}{\delta}\exp(-\pi^2/(2\delta)).
 \tag{3}
\]
All claims here concern fixed-bias infinite-model constants as in HMV, not finite-n monotonicity of every cycle count and not stochastic ordering of the entire permutation.

## 2. Proof of generating-function factorization

Use Gnedin–Olshanski, *The two-sided infinite extension of the Mallows model for random permutations*, Adv. Appl. Math. 48 (2012) 615–639, Theorem5.1, arXiv:1103.1498; quoted verbatim as a mathematical identity in HMV Lemma2.2(vii). Their result for balanced Σ_a is
\[
 p_d:=P(D_a=d)=(1-a)(a;a)_\infty
 \sum_{\substack{r,l\ge0\\r-l=d}}
 \frac{a^{rl+r+l}}{(a;a)_r(a;a)_l},
 \qquad (a;a)_r=\prod_{j=1}^{r}(1-a^j).
\]
Let a<|z|<1/a. All bilateral summations below absolutely converge: denominators bounded below by positive (a;a)_∞; a^{rl}≤1; the remaining magnitudes are geometric in r,l with ratios |az| and |a/z| less than one. Thus sum in either order:
\[
 \begin{aligned}
 E z^{D_a}
 &=(1-a)(a;a)_\infty\sum_{r\ge0}
 \frac{(az)^r}{(a;a)_r}
 \sum_{l\ge0}\frac{(a^{r+1}/z)^l}{(a;a)_l}\\
 &=(1-a)(a;a)_\infty\sum_{r\ge0}
 \frac{(az)^r}{(a;a)_r(a^{r+1}/z;a)_\infty}\\
 &=\frac{(1-a)(a;a)_\infty}{(a/z;a)_\infty}
 \sum_{r\ge0}\frac{(a/z;a)_r(az)^r}{(a;a)_r}\\
 &=\frac{(1-a)(a;a)_\infty(a^2;a)_\infty}
 {(a/z;a)_\infty(az;a)_\infty}
 =\frac{(a;a)_\infty^2}{(a/z;a)_\infty(az;a)_\infty}.
 \end{aligned}
\]
First summation uses Euler's reciprocal q-product series and last the classical q-binomial theorem
Σ_{r≥0}(u;a)_r v^r/(a;a)_r=(uv;a)_∞/(v;a)_∞ for |v|<1. These are standard, e.g. NIST DLMF 17.5.2 and 17.5.4, https://dlmf.nist.gov/17.5; not new identities of this note. The final equality uses (1−a)(a²;a)_∞=(a;a)_∞. Independent geometric pgfs now give precisely (1) for S_a−S'_a, so Fourier uniqueness on the unit circle proves the distributional representation. This also gives a straightforward real-probability alternative interpretation of strict Fourier positivity.

## 3. Proof of all four HMV monotonicities

For real t write the characteristic function from (1)
\[
 \phi_a(t)=E e^{itD_a}=\prod_{j\ge1}
 \frac{(1-a^j)^2}{1-2a^j\cos t+a^{2j}}
 =\prod_{j\ge1}\left(1+\frac{2a^j(1-\cos t)}{(1-a^j)^2}\right)^{-1}.
\]
Every product strictly positive for fixed a<1: the sum of excess ratios over sufficiently large j converges, finite prefix positive. If t∉2πZ, each factor strictly decreases in a, since r/(1−r)^2 strictly increases in r∈(0,1). For a_2>a_1, compare even just the first factor strictly and all other factors nonincreasing, then pass to the positive limits. Hence
\[
 0<\phi_{a_2}(t)<\phi_{a_1}(t)\quad(t\notin2πZ).
\]
At t∈2πZ both equal one.

Now Fourier inversion gives
\[
 m_1(q)=\frac1{2\pi}\int_{-\pi}^{\pi}\phi_q(t)\,dt
\]
for q<1 by HMV Theorem1.4(i). Strict monotonicity follows by integrating the strict inequality almost everywhere. Parseval (or the probability that two independent D variables coincide) gives by HMV Theorem1.5(i),
\[
 \mu_2(q)=\frac1{4\pi}\int_{-\pi}^{\pi}\phi_{1/q}(t)^2\,dt,\quad q>1.
\]
Thus μ_2 strictly increases in q since the underlying a=1/q decreases. Both use only prior HMV cycle-coefficient identifications; no new proof of their fixed-q CLTs needed.

For c_o,c_e, stationary integer translation of Σ_a gives
E C_1(r∘Σ_a)=Σ_{i∈Z}P(Σ_a(i)=−i)=Σ_i P(D_a=−2i)=P(D_a even).
Similarly E C_1(ρ∘Σ_a)=P(D_a odd); Tonelli justifies sums. This confirms the original Eq(2)/Theorem1.6 notation directly. Their sum equals one and difference φ_a(π) positive. Putting t=π in (1) or the displayed product proves (2). The same strict factor comparison gives c_o strictly increasing and c_e strictly decreasing in q>1. This proves the exact four monotonicity questions and strict inequality; source proof's swapped labels in §8.1 do not change the theorem.

For general m≥2,
\[
 P(D_a\equiv r\bmod m)=\frac1m\sum_{\ell=0}^{m-1}
 \phi_a(2π\ell/m)e^{-2π i \ell r/m}.
\]
By symmetry this equals the corresponding cosine sum. Every φ term positive, all cosines≤1. For any nonzero residue r modulo m, the ℓ=1 cosine is strictly less than one, so residue zero strictly most likely; at r=0 each nontrivial Fourier term strictly decreases with a.

## 4. Exact parity-gap asymptotics

Put a=e^{-δ}. Since (-a;a)_∞=(a²;a²)_∞/(a;a)_∞,
\[
 c_o-c_e=\left((a;a)_\infty^2/(a^2;a^2)_\infty\right)^2.
\]
The standard Dedekind eta modular transformation (e.g. NIST DLMF §23.18, https://dlmf.nist.gov/23.18, transformation of η) gives for δ>0
\[
 (e^{-\delta};e^{-\delta})_\infty
 =\sqrt{2π/\delta}\exp(-π^2/(6\delta)+\delta/24)
 (e^{-4π^2/\delta};e^{-4π^2/\delta})_\infty.
\]
It follows simply by defining η(iδ/(2π))=e^{-δ/24}(e^{-δ};e^{-δ})_∞, using η(-1/τ)=√(-iτ)η(τ) on the positive imaginary axis, and substituting the product on the other side. Apply this at δ and 2δ. The quotient in parentheses is
\[
 2\sqrt{\pi/\delta}\ e^{-\pi^2/(4\delta)}
 \frac{(e^{-4\pi^2/\delta};e^{-4\pi^2/\delta})_\infty^2}
 {(e^{-2\pi^2/\delta};e^{-2\pi^2/\delta})_\infty}.
\]
The last ratio tends to one (indeed error O(e^{-2π²/δ})), since each product differs from one by at most the sum of its geometric tail. Squaring yields (3), including its exact prefactor. The exponential collapse explains why the fixed-q parity gap becomes extremely hard to see numerically near the uniform point. It is a gap between the two parity-limit means c_o,c_e; do not identify it with a finite-n parity correction without additional uniform estimates.

## 5. Sources and scope

- HMV exact original source arXiv:2201.11610v2, https://arxiv.org/pdf/2201.11610v2, §10 PDF index39 leaves c_o>1/2>c_e open; published 2023 article https://pure.rug.nl/ws/portalfiles/portal/830821669/Random_Struct_Algorithms_-_2023_-_He_-_Cycles_in_Mallows_random_permutations_1_.pdf §10 printed p1098 explicitly asks strict monotonicity of c_o,c_e,m_1,μ_2 in addition to the inequality. The same article Theorems1.4–1.6 and Lemma2.2 supply all cycle/displacement identities used here. No claim to newly establish those known results.
- Gnedin–Olshanski arXiv:1103.1498, Theorem5.1, balanced displacement law explicitly credited. Classical q-binomial and modular eta identities explicitly credited. The contribution is their exact application/factorization resolving the named open inequalities/monotonicities, not a new special-function identity.
- Current conventional prior searches for author/source + parity/strict monotonicity and displacement q-Pochhammer product located the original open source and the 2026 blocking ASEP displacement formulas of Adams–Balázs–Jay, ALEA23 DOI10.30757/ALEA.v23-15, without matching resolved HMV four-monotonicity theorem. Exact repository source search before the current program returned only the distinct JSS fixed-point forest papers. Prior search provisional; no first-priority or independent-review claim.
- Companion exact triangular-array near-one theorem 20520B SHA145a54d56bc14918363d0286c8bdfe17755a93d5f12e8c5c9d173d6e39bc0aca independently treats mesoscopic fixed-small-cycle counts with n|log q|→∞ using finite deletion/local logistic density. It does not enter the short argument here; these results complement rather than duplicate it. No full centered-fluctuation CLT assertion.
