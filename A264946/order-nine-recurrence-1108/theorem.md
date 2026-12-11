# A264946: exact verification of the Kauers–Koutschan order-nine recurrence

**Theorem.** The order-nine, degree-thirteen recurrence printed in [R. H. Hardin's A264946 canonical entry](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A264/A264946.seq), attributed to Manuel Kauers and Christoph Koutschan on 2023-03-06, holds for every n≥1. This resolves the literal recurrence left open in [batch 1107](https://github.com/blakestone-x/math/blob/376f2f7546f7e694d5ff433746637a347a5f6fa9/A264945/rectangular-asymptotics-1107/theorem.md). No minimal-order or priority assertion. This is a symbolic identity certificate, not a long guess from initial terms. The [2023 paper §3.4](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf#page=15) explains the original conjecture and transfer-matrix context.

## Compress the row transfer to two pullbacks

For e_i the elementary symmetric functions of the three variables, write R_k for the weighted enumerator of one length-k row. The classical [Smirnov-word generating function](https://algo.inria.fr/flajolet/Publications/AnaCombi1to9.pdf#page=199) is
sum R_k s^k = (1+e₁s+e₂s²+e₃s³)/(1−e₂s²−2e₃s³).
It follows by replacing ordinary-word runs by maximal Smirnov letters, or by summing the three last-letter row recursions. R_k^3 counts three independent labelled rows before the balancing restriction. Set the third variable to (xy)^−1, so e₃=1 and the constant term in x,y selects exactly the balanced arrays, because total degree is 3k before substitution. Divide by six, since every color occurs for k≥1. Thus F(t)=sum_(k≥1) a(k)t^k is (1/6) times CT of S(t)=sum_(k≥1) R_k^3 t^k after the substitution.

The three row-transfer eigenvalues λ have characteristic polynomial λ³−e₂λ−2 under this specialization. The cube of a scalar transfer matrix sequence is a linear functional on its third symmetric power, whose eigenvalues are the ten unordered degree-three products (powers with repeats) of the three λs. This is valid without diagonalizability by a polynomial identity, or by generic diagonalization. Set Q=e₂³ and u=t+2t². The characteristic denominator for S(t) is
D(t,Q)=(1−2t)[(1−2t)³−Qt²][(1+2u)³−Qu²].
Indeed the three pure cubes have elementary symmetrics (6,12−Q,8), since the original eigenvalues sum to zero and have product 2. For each fixed λᵢ, the two mixed products λᵢ²λⱼ and λᵢ²λₖ contribute the factor 1+λᵢ³(t+2t²): their sum is −λᵢ³ and their product is 2λᵢ³. Multiplying over i gives the stated sextic factor. The last eigenvalue is their triple product 2. Consequently N=D·S has degree at most ten in t. It is obtained from R₁³,…,R₁₀³ by multiplication with D and truncation, without a large transfer determinant.

Set w₁=t²/(1−2t)³ and w₂=u²/(1+2u)³. Then D=D₀(1−w₁Q)(1−w₂Q), where D₀=(1−2t)^4(1+2u)^3. The numerator is degree at most three in e₁, because D is independent of e₁ and each Rₖ is at most linear in e₁ by the one-row formula. Group each monomial e₁^a e₂^b by a and residue of b modulo three. Only b≡a mod 3 can contribute a constant term, including after multiplication by any power of Q, because e₂=x^−1+y^−1+xy while e₁=x+y+(xy)^−1. For r=a mod 3, the CT of e₁^a e₂^r/(1−wQ) has the following four expressions, in order a=0,1,2,3:
- A(w)
- 9A(w)−6B(w)
- [3A(w)−B(w)−2]/w
- 27A(w)−15B(w)−12J(w).

Here c_m=(3m)!/(m!)³, A=Σ c_m w^m, B=Σ c_m w^m/(m+1), J=Σ c_m w^m/(m+2). To verify the four formulas directly, expand e₁^a and e₂^b by multinomials: for an e₁ triple of exponents i_j summing to a, the e₂ exponents to cancel are i_j+(b−a)/3. Omit negative exponents. The a=3, b=0 case gives six, agreeing with the constant 27−15−6. For an extra Q^s, subtract the first s Taylor terms from the kernel and multiply by w^(−s). The resulting power series has its m-th coefficient equal to the old (m+s)-th coefficient. Use partial fractions with coefficients w₁/(w₁−w₂) and w₂/(w₂−w₁), and divide by 6D₀. These manipulations can use Laurent series; the original series is a power series.

The hypergeometric equation is (w(1−27w)A′)′=6A, as follows immediately from c_(m+1)/c_m=3(3m+1)(3m+2)/(m+1)². Integrating gives B=(1−27w)A′/6. Integrating once more with a factor w and integrating by parts gives
J=[(1−27w)A′−(1−27w)A/w+B/w]/60.
Hence F is a rational linear combination of 1,A(w₁),A′(w₁),A(w₂),A′(w₂), with primes meaning w-derivatives. This is the five-dimensional differential system used by the checker. It does not assume linear independence of these functions.

## Exact recurrence certificate

Write the canonical recurrence as Σ_(j=0)^9 P_j(n) a(n+j)=0, and let θ=t d/dt. Its generating-series statement is
Σ_j t^(9−j) P_j(θ−j) F(t) = Σ_j t^(9−j) Σ_(k=1)^j P_j(k−j) a(k)t^k.
The right side only uses the nine actual initial balanced counts, computed by the same multinomial formula (not guessed from the recurrence). The checker uses the hypergeometric equation and chain rule for θ acting on the five basis entries. It chooses a polynomial common denominator L of degree 56 for their starting rational coefficients and differential connection. If a coefficient vector for θ^i F is N/L^(i+1), advance via the numerator formula θ(N)L−(i+1)N θ(L), plus the corresponding polynomial connection multiplication. This involves only exact polynomial arithmetic over the integers. After putting every term over L^14 and subtracting the boundary, **all five polynomial numerators are identically zero**. This proves the recurrence without relying on asymptotic matching, sampled evaluations, or any bound on the number of initial coefficients.

## Replay and source comparison

Run `node verify.cjs` using Node 18 or later. The bundled [coefficient data](recurrence.json) lists the coefficients of P₀ through P₉ in ascending powers of n, as decimal strings. To recheck the canonical transcription, save the [OEIS source](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A264/A264946.seq) locally and run `node verify.cjs A264946.seq`. The source is parsed as arithmetic, never executed. The checked source was OEIS revision #19, Git blob `2cc22a3af4e480872d324cfff558f6564283419c`, SHA-256 `4e0d6a1d11d598a0cf9c1cd5fc4164e4e04fe03ecf95289f4f5d17a7bbf20634`.

The Node checker reports five zero residuals and gives the right-hand side coefficients at degrees 0 through 7: 0, −7198829568, −5883494400, 9182638080, 25007431680, −1897904590848, 61497673703424, −53612599541760. [An independent SymPy implementation](verify_sympy.py) uses a least common denominator and independently verifies the same five zero polynomial identities. Run `python verify_sympy.py recurrence.json` with SymPy 1.14. [The structural audit](audit.py) independently extracts the recurrence from the source, verifies the ten-eigenproduct denominator by polynomial expansion and the four constant-term kernels by rational function identities, and matches all 20 canonical terms by literal last-symbol dynamic programming. Run `python audit.py A264946.seq recurrence.json`. The small-width comparisons are not the proof.

For m=4 the same row-transfer idea reduces 256 ordered-column states to dimension 35 via the fourth symmetric power (weak compositions of four rows among four current symbols). That is a practical route for A264947 but not a claimed recurrence for it. The two-pullback factorization above is for m=3.
