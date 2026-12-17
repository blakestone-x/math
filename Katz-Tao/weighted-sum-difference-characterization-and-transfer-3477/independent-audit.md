# Independent review: weighted sum–difference characterization and transfer

**2026-12-17. PASS, internal mathematical and integer-certificate review.** I reviewed the entire manuscript *Weighted difference correlations, affine slices and the small-sumset exponent* (SHA-256 `11b344ad489fa535513a92ed035567eae91ddc91b6957b9c7ecd6a4fa76a8478`) and the full Python checker (SHA-256 `b0b5ce6e7b7fcf2276a051123a056d27d301fb0789706935fc48b0c9424d2b69`). My independent exact numerical replay used a separate JavaScript BigInt calculation, not execution of the Python file.

## 1. Both equivalences

For positive weights and any fixed \(\rho>1\), write \(h=\rho-1\). All fiber sums over the actual difference alphabet are positive. Unit weights in the proposed inequality give the unweighted bound because each nonempty difference contributes at least one and each sum contributes one before exponentiation. This direction needs no upper restriction on \(h\).

Conversely a strict failure on two one-point alphabets is impossible. In every remaining case \(D\) is nonconstant under the chosen full-support law. I get
\[
 T+hR-\rho S=\log L-\rho\log W>0.
\]
In particular \(T-R>\rho(S-R)\). Given \(D\), the sum determines both digits in the integer model, so \(R=H(X+Y\mid D)\). The unique maximal-sum pair forces strict dependence of sum and difference. Therefore \(R<H(X+Y)\le S\), the final inequality being cross entropy against the normalized maxima. Both strict gaps persist under full-support rational approximation, and when the two alphabets and weights are identical the law can be kept symmetric. This last point is what allows a **single actual set** rather than two different slices having equal cardinalities.

For the fixed marginals, the product lower bound for the weights of a sum word uses only those marginals, not a prescribed joint type for every pair. The difference witnesses, in contrast, are restricted to the prescribed joint type. Conditioning on a difference word partitions its positions by the difference digit; multinomial coefficients in these blocks multiply, giving exactly \(J_m\), with log growth \(mR+o(m)\). This distinction prevents an underestimate of the full sumset.

Every such difference word contains a nonzero digit occurring a positive number \(k\le m<p\) of times. Given \(\ell d=0\), two distinct witnesses would fail the independence check only if \(x-x'=\alpha d\) modulo \(p\). Summation on that digit block gives \(0=\alpha e k\), forcing \(\alpha=0\). The digit bound then gives actual equality. The two witness tests thus have joint probability \(1/p^2\): one factor from the conditional form and one from the independent common offset. This does not need mutual independence for larger collections of witnesses.

The prime size works even when \(R=0\): \(\log p=mR+o(m)\) and \(1\ge J_m/p\ge1/[2(m+C+1)]\). The conditional second-moment lower bound is at least \(1/[4(m+C+1)]\). The sum count uses **only** conditioning on \(\ell d=0\), not conditioning on a hit: \(2a\) remains uniform. The rejection test costs at most half the preceding lower bound, with no independence assumption. Linear expectation over the difference words then gives one nonrejected sample with the claimed exponential cardinalities. The additive integer encoding must preserve the differences only; it cannot enlarge the sum projection. These arguments apply throughout \(\rho>1\), not just at the certificate exponent.

## 2. Independent certificate

I generated the alphabet independently as the integers from 0 through 80 omitting \(1,2,3,6,7,11\): these gaps follow by inspection below 12, and four consecutive members 12–15 plus closure under addition of 4 give the rest. I enumerated the pairwise sums and formed the difference fiber comparisons directly. For each nonnegative rational \(a/b\), my lower root routine used an initial estimate for the integer \(j\), corrected and certified solely by exact BigInt comparisons
\[
 j^s b^{398}\le P^s a^{398}<(j+1)^s b^{398}.
\]
No precision of the initial estimate is used as evidence. At \(P=10^{12}\) the scaled lower difference tilt and upper sum tilt are respectively 819720361191 and 855439294629. I obtained 75 digits and 155 distinct sum labels. Downward rounding of each \(z^{2a}\) and the correlation powers gives the lower integer 5467993169962; upward sum rounding gives 3797716734643. I verified exactly
\[
   5467993169962^{1457}P^{398}>3797716734643^{1855}.
\]
The original checker's rational floor and bisection operations have these same directed signs. The exponent comparison is strict and uses neither floating-point logarithms nor an asymptotic assumption about the numerical data.

## 3. Two-set transfer and scope

I checked [Kleinwaks, (2.2), (2.3), Theorem 2.2 and §3](https://hexagonmath.org/pdf/2610.00135v1#page=3). The upper direction is for the unrestricted pair exponent over integers, without a multiplicative constant, and the small-sumset definition indeed requires every \(K>1\). The multiscale bound in his Proposition 3.5 also retains fixed \(K\) before taking arbitrarily many scales.

For the reverse direction, taking powers preserves the exact cardinalities \(D_0^j,S_0^j\). A random form with a prime between \(D\) and \(2D\) loses fewer than \(D/2\) difference images in expectation by unordered collision counting. Each sum residue has at most two integer lifts in the range 0 through \(2p-2\); differences retain at least one lift. The interval in \(A\) costs at most \((L_0+1)p\) sums, and the translates cost at most \(2rS\le2p\). Their difference blocks are disjoint from each other, which is enough without any assumption on the interval's difference set. Because \(p/S\to\infty\), the lower bound is \(D^2/(4S)\) or better. For \(t=2-\log S_0/\log D_0\), one can take
\[
          c(K)=1/\big[4(2(L_0+3))^2\big]
\]
for all sufficiently large powers, since \(1<t<2\). Both sets grow. Taking the supremum gives precisely the stated transfer, not an assertion of attainment by a particular pair or equality of one-set and two-set exponents.

The listed comparisons match the [3a](https://teorth.github.io/optimizationproblems/constants/3a.html) and [3e](https://teorth.github.io/optimizationproblems/constants/3e.html) catalogue entries, including their descriptions of Olafson's alphabet, independent tilts and cyclic compression. [Mergen's own preprint abstract](https://www.gokhanmergen.com/agentic-information-theory/papers/sum-difference-entropy-extremals.html) confirms the cited related affine-hyperplane/type-class work on quasi-Sidon sets. No result from that work is required here. This is not certification of other submissions, an external referee report, a priority finding or a claim of numerical optimality.
