# Kátai's full-word equidistribution Conjecture 4 is false: a factorial ballot obstruction

Blake Stone — January 1, 2027

## Abstract

Conjecture 4 in Kátai's 2023 survey predicts asymptotically equal frequencies for every binary word with prescribed central multiplicity counts of the prime factors of consecutive integers. We disprove it for every sufficiently large sample bound and every fixed positive central-window width. In fact every nonempty central count class contains both an attained word and a forbidden word, and a whole reflected-ballot family is forbidden by the ordering of prime factors and the unit gap between the two integer products. For equal counts A=B≥2, at least the fraction 2/(A+1) of all words is impossible, independently of the sample bound. This is compatible with the earlier fixed-word normality and the companion fixed-word central limit theorem: the prediction that the *entire* sorted word, whose length grows, is equidistributed is much stronger and is false.

## 1. Exact source

I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, https://ac.inf.elte.hu/Vol_055_2023/doi/133_55.pdf , Section 3.3, p.138, Conjecture 4. For integers n≥2 sort the complete prime factors of n(n+1), including multiplicities, in nondecreasing order, and assign a zero to each factor of n and one to each factor of n+1. Since consecutive integers are coprime, the label is unambiguous and no inter-label tie is possible. Let h(n) be this binary word.

The source defines R_{A,B} as the set of integers with Ω(n)=A, Ω(n+1)=B, and T_{A,B} as all binary words of length A+B having exactly A zeros and B ones. Its fixed-central-width conjecture says the ratios of the frequencies of distinct such words in R_{A,B}∩[1,x] converge uniformly to one, under
\[
 \max(|A-\log\log x|,|B-\log\log x|)<c\sqrt{\log\log x}.
 \tag{1}
\]
The display's subscript under the supremum reads R_{A,B} although its Θ arguments are binary words; the preceding sentence specifies T_{A,B}, which is the interpretation here. The conjecture does not restrict to words already known arithmetically attainable. Our disproof uses a word with zero numerator and another with a strictly positive denominator, so does not rely on interpreting division by zero.

Define N_x(w)=#{2≤n≤x: h(n)=w}. This automatically restricts n to R_{A,B} whenever w∈T_{A,B}.

**Theorem.** For every A,B≥2, independently of x, there are forbidden words in T_{A,B}. If A≥B, every word in which each suffix has at least as many zeros as ones is forbidden; if B≥A, every word in which each suffix has at least as many ones as zeros is forbidden. Consequently the forbidden proportion is at least
\[
 \frac{|A-B|+1}{\max(A,B)+1}\quad(A\ne B),
 \qquad
 \frac{2}{A+1}\quad(A=B),
 \tag{2}
\]
relative to all of T_{A,B}. For every x having a nonempty class R_{A,B}∩[2,x], there are w_0,w_1 in T_{A,B} with w_0≠w_1, N_x(w_0)=0, N_x(w_1)>0, so the source's uniform ratio discrepancy is at least one on defined ratios in this class.

For each fixed c>0 and all sufficiently large x some nonempty count class satisfies (1), with A,B≥2. Thus Conjecture 4 is false even on the displayed central window and even considering only ratios with positive denominator.

## 2. Factor matching obstruction

Suppose A≥B and a word has at least as many zeros as ones in every suffix. Read it from right to left. Each encountered one can be matched to an as yet unmatched zero previously encountered: at that point the cumulative number of zeros read is at least the cumulative number of ones read, counting the new one, so an unmatched zero is available. This makes B disjoint (one,zero) pairs in which the zero is strictly later in the original ascending word. In the actual factorization, were this word realized, the prime attached to the zero in each pair belongs to n and exceeds the prime attached to the one, which belongs to n+1. Strictness holds because distinct labels cannot share a prime. Repeated factors carrying the same label cause no problem: match individual occurrences. The product of the paired zero prime factors is strictly greater than the product of *all* B one prime factors, namely n+1. Any unmatched zeros only multiply it by additional integer primes. This yields n>n+1, contradiction.

Suppose instead B≥A and each suffix has at least as many ones as zeros. The same greedy argument matches every zero to a distinct later one. Thus if the zero primes, with repetitions, are p_1,…,p_A, there are distinct paired one occurrences of primes q_i≥p_i+1. Here A≥2. Their product satisfies
\[
 \prod_{i=1}^A q_i\ \ge\ \prod_{i=1}^A(p_i+1)
     \ >\ \prod_{i=1}^A p_i+1=n+1 .
 \tag{3}
\]
The strict inequality follows by expanding the product: beyond the full product and the constant 1 it has positive terms, since A≥2. Unmatched one factors only increase the product, so n+1>n+1, contradiction. This rules out the second ballot family.

For an elementary example in every class A≥B use the word 1^B0^A, and for B≥A use 0^A1^B. Neither requires a density calculation. In the actual source's central regions A,B grow, so A≥2 holds automatically.

## 3. Counting the forbidden fraction

For A≥B the reflected-ballot principle gives exactly
\[
 {A+B\choose B}-{A+B\choose B-1}
 = {A+B\choose B}\frac{A-B+1}{A+1}
 \tag{4}
\]
words with every suffix having at least as many zeros as ones. To see this directly, reverse the word, interpret zero as a +1 step and one as −1, and start at height zero. Among all paths with A up-steps, B down-steps, the paths ever visiting −1 are in bijection with paths having A+1 up-steps and B−1 down-steps: reflect the prefix through its first hit of −1. The inverse reflects the prefix through the first hit of +1, which exists in the reflected path by its strictly positive endpoint. Hence the bad count is binom(A+B,B−1) and (4) follows. Interchange labels for B≥A. If A=B, the two forbidden ballot families are disjoint: the last symbol is a single zero or a single one, and cannot satisfy both suffix inequalities. Thus their fractions add to 2/(A+1), proving (2).

These are lower bounds on the forbidden proportion, not a claim that all other words are realizable.

## 4. Central classes exist, and the conjectural ratio fails

The companion *Gaussian fluctuations of prime-factor words: Kátai's 2023 Conjectures 2 and 3* proves joint Gaussian fluctuations for any fixed finite list of words. Taking the two singleton words 0 and 1 in the integer model gives joint Erdős–Kac convergence
\[
 \left(\frac{\Omega(n)-L}{\sqrt L},\
        \frac{\Omega(n+1)-L}{\sqrt L}\right)
       \Longrightarrow N(0,I_2),
 \qquad L=\log\log x ,
 \tag{5}
\]
for uniformly sampled n∈[2,x]. This is also the classical two-shift joint Erdős–Kac result, not a new claim of singleton Gaussian fluctuations. To see (5) immediately from the companion's expression, the one-letter fair indicator covariance matrix Γ has diagonal 1/4 and off-diagonal −1/4, and p=(1/2,1/2). Then 2(Γ+pp^T)=I_2. Counts of the two one-letter words equal the two multiplicities exactly, or differ by at most one in the source's omitted-first-window convention. The latter has no effect on the limit.

For every fixed c>0 the Gaussian law gives strictly positive probability to (−c,c)^2, and zero boundary mass. Hence (5) implies that for all sufficiently large x a positive fraction of sampled integers have A=Ω(n), B=Ω(n+1) satisfying (1). In particular at least one such pair (A,B) has a nonempty sample class and A,B≥2 for sufficiently large x. No exact two-dimensional *local limit* theorem or parity correlation is needed, since we select a class rather than preassign it.

Choose an observed word w_1 in that class. By the obstruction proved above there is w_0∈T_{A,B} with N_x(w_0)=0. Necessarily w_0≠w_1 and
\[
 \left|\frac{N_x(w_0)}{N_x(w_1)}-1\right|=1.
\]
Because the denominator is positive, this term is a completely defined member of the ratio comparison requested in the source. The uniform supremum therefore cannot tend to zero. Indeed it is at least one for all sufficiently large x on central classes, as claimed.

The same argument disproves a version requiring such uniform ratios for any nonempty exact count class satisfying the central window. It does not attempt to disprove a weaker modified prediction restricted to a preidentified set of attainable words only, or determine their distribution. It is also consistent with the earlier fixed-word normality theorem, which does not claim uniformity over exponentially many complete words of increasing length. We make no analogous claim for odd prime-neighbor words after factors 2 are stripped; their product-gap comparison has different constraints.

## 5. Sources and exact scope

- I. Kátai, Some old and new problems on arithmetical functions, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, §3.3 Conjecture 4 (primary above). The count and label definitions are taken exactly from §3.2.
- J.-M. De Koninck and I. Kátai, Creating Normal Numbers Using the Prime Divisors of Consecutive Integers, Uniform Distribution Theory 18 (2023), DOI 10.2478/udt-2023-0010, preceding word normality theorem, direct antecedent for the setting.
- Classical reflection principle and joint Erdős–Kac theorem; the companion fluctuation proof establishes the needed singleton case anew as a special case of its multiword result, not as a priority claim.

Targeted current and historical searches for a Conjecture 4 disproof or ordered-prime-factor ballot obstruction did not return an exact prior; the elementary reflection principle itself is classical, as is joint central existence. The distinct assertion is the incompatibility of the uniform complete-word prediction with an elementary prime-factor matching obstruction. The exact source/prior gate for this companion remains subject to independent review.
