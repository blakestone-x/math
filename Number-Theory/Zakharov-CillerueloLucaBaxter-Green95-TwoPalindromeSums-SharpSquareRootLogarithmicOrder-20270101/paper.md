# The sharp order of the number of sums of two palindromes in every base

Blake Stone — 1 January 2027

## Abstract

For each fixed integer base \(g\ge2\), let \(A_g(X)\) count the positive integers at most \(X\) representable as a sum of two positive base-\(g\) palindromes. We prove
\[
 A_g(X)\asymp_g \frac{X}{\sqrt{\log X}} .
\]
This closes the quantitative gap explicitly left open by Zakharov (2024), whose density-zero theorem answered Green's Problem 95 and the earlier question of Cilleruelo, Luca and Baxter (2018). The upper bound refines Zakharov's local digit-switch mechanism: just two shorter-palindrome digits are constrained, and a second-moment argument in independent blocks eliminates the logarithmic loss from spaced tests. The lower bound uses a complementary rigidity observation: any two different representations with the same prescribed lengths differing by \(d\) force a constant extreme-digit run of length at least \(d-1\) in the longer palindrome of each representation. This yields a positive fraction of uniquely represented pairs when \(d=\log_g n+O_g(1)\). No exact leading constant is asserted. Allowing zero as a palindrome has the same order.

## 1. Statement and source

Fix \(g\ge2\). Write \(P_n\) for the positive palindromes of exactly \(n\) base-\(g\) digits; digit positions start at zero at the units end. Thus
\[
 |P_n|=(g-1)g^{\lceil n/2\rceil-1},\qquad n\ge1.
\tag{1}
\]
The digits at positions \(0,\ldots,\lceil n/2\rceil-1\) are free, with the first uniform on \(\{1,\ldots,g-1\}\) and all others independently uniform on \(\{0,\ldots,g-1\}\) when sampling uniformly from \(P_n\). Other positions are their mirror images.

**Theorem 1.** For every fixed integer \(g\ge2\) there are constants \(0<c_g<C_g<\infty\) such that for every sufficiently large real \(X\),
\[
 c_g\frac{X}{\sqrt{\log X}}
 \le A_g(X)
 \le C_g\frac{X}{\sqrt{\log X}}.
\tag{2}
\]

Cilleruelo, Luca and Baxter's Theorem 1.3 gives \(A_g(X)\ge X\exp(-C_g\sqrt{\log X})\) for all fixed \(g\ge2\). Zakharov's Theorem 1 gives \(A_g(X)\ll_g X/(\log X)^c\) for some \(c>0\) and explicitly asks, immediately following the statement, to close the gap with that lower bound. The last line of Zakharov’s arXiv proof explicitly notes that its argument gives any exponent \(1/4-\varepsilon\) instead of the displayed \(0.1\). The present result concerns this quantitative question, not the density-zero question already settled by Zakharov.

## 2. A sparse two-length switch

For \(d\ge0\) set
\[
 D_d(z)=1-(g-1)\sum_{i=1}^d z^i+z^{d+1},
 \qquad E(z)=-1-z.
\]
The sum is empty at \(d=0\). The two exact identities
\[
 D_d(g)+E(g)=0,\qquad
 g^dD_d(1/g)+E(1/g)=0
\tag{3}
\]
follow from \(D_d(g)=g+1\) and \(D_d(1/g)=g^{-d}(1+1/g)\).

Take \(p\in P_n,q\in P_m\), \(m=n-d\ge1\). For any integer \(j\ge1\) with \(j+d+1\le\lfloor m/2\rfloor-1\), test the following digit conditions in the indicated free halves:
* the digits of \(p\) at \(j,j+d+1\) are at most \(g-2\);
* the \(d\) digits of \(p\) at \(j+1,\ldots,j+d\) are all \(g-1\);
* the two digits of \(q\) at \(j,j+1\) are at least 1.

When the conditions hold, add the coefficients of \(D_d\) to \(p\)'s tested digits and the coefficients of \(E\) to \(q\)'s tested digits, making the identical changes to their respective mirror positions. This keeps every digit in \(\{0,\ldots,g-1\}\), preserves both exact lengths since the leading and units digits are untouched, and maintains palindromicity. All low windows and their mirrors are disjoint within each palindrome; this follows from their restriction to positions strictly below \(\lfloor m/2\rfloor\), which is no greater than \(\lfloor n/2\rfloor\). The changes in the numbers are
\[
 \Delta p=g^jD_d(g)+g^{n-1-j}D_d(1/g),\qquad
 \Delta q=g^jE(g)+g^{m-1-j}E(1/g).
\]
Using \(n=m+d\), (3) gives \(\Delta p+\Delta q=0\).

We may perform any subset of such switches whose tested windows \([j,j+d+1]\) are disjoint. Their mirrors are also disjoint within each palindrome, and thus all switches remain valid independently of the other chosen switches. Different subsets produce different pairs, because the change at the first position \(j\) of any selected window is nonzero in \(p\), and no other selected window or its mirror meets that position. Consequently \(S\) such disjoint successful tests yield at least \(2^S\) ordered representations of the same integer in \(P_n\times P_m\). This remains true for \(d=0\).

## 3. Independent blocks at the rare-run scale

Under independent uniform \(p\in P_n,q\in P_m\), each eligible start has the same success probability
\[
 \eta_d=a_g g^{-d},\qquad a_g=((g-1)/g)^4>0.
\tag{4}
\]
Only the interior digits of the longer palindrome carry a probability decaying with \(d\).

Consider a block of
\[
 B_d=2g^d+d+2
\]
consecutive digit positions within the eligible free region \(\{1,\ldots,\lfloor m/2\rfloor-1\}\). Exactly \(M_d=2g^d+1\) possible start windows fit in the block. Let \(T\) count their successes. Its mean is \(M_d\eta_d\), between \(2a_g\) and \(3a_g\). The following uniform second-moment bound suffices:
\[
 {\mathbb E}T^2\le {\mathbb E}T+C_g({\mathbb E}T)^2.
\tag{5}
\]
Indeed, two starts separated by at least \(d+2\) use disjoint digits and are independent. If \(d\ge1\) and their separation lies in \(1,\ldots,d\), the first test forces the later starting digit of \(p\) to be \(g-1\), but the second test requires that digit to be at most \(g-2\); hence the two events are disjoint. For separation \(d+1\) when \(d\ge1\), only one tested endpoint of \(p\) is shared, and the \(q\)-digit tests do not overlap. The intersection probability is exactly \(\eta_d^2\,g/(g-1)\). For \(d=0\), the sole overlapping case is separation one, with one shared endpoint in each palindrome, giving probability \(\eta_0^2(g/(g-1))^2\). Thus all distinct pairs contribute at most \(C_g\eta_d^2\), establishing (5).

Cauchy–Schwarz applied to \(T{\bf1}_{T>0}\) gives
\[
 {\mathbb P}(T>0)\ge \frac{({\mathbb E}T)^2}{{\mathbb E}T^2}
 \ge b_g>0
\tag{6}
\]
with \(b_g\) independent of \(d,n,m\). Partition the eligible region into disjoint full blocks of \(B_d\) positions, discarding the remainder. Let their number be \(J\). The events of at least one successful test in each full block are independent, since both palindromes' free digits are independently sampled and blocks are disjoint. For every successful block choose its first successful start. These \(S\) chosen starts are pairwise disjoint within the two free regions.

Write \(r(s)=\#\{(p,q)\in P_n\times P_m:p+q=s\}\). Summing reciprocal multiplicities exactly counts the sumset. By Section 2,
\[
 \begin{split}
 |P_n+P_m|
 &=\sum_{(p,q)\in P_n\times P_m}\frac1{r(p+q)}\\
 &\le |P_n||P_m|\,{\mathbb E}[2^{-S}]
 \le |P_n||P_m|(1-b_g/2)^J.
 \end{split}
\tag{7}
\]
The last inequality uses the product of the independent block expectations.

For \(n\ge16\) and \(d\le n/2\), the eligible free region has length \(\lfloor m/2\rfloor-1\ge n/8\). Also \(B_d\le5g^d\) for all \(d\ge0\): \(d\le g^d\) and \(2\le2g^d\). Hence \(J\ge n/(40g^d)-1\), including the case of zero blocks. Equation (7) implies
\[
 |P_n+P_{n-d}|\le C_g |P_n||P_{n-d}|
 \exp(-c_g n g^{-d}).
\tag{8}
\]
For \(d>n/2\), the same inequality holds with enlarged \(C_g\) by the trivial product bound, because \(n g^{-d}\le n g^{-n/2}\) is uniformly bounded. Enlarge constants again for finitely many \(n<16\). Thus (8) holds for every \(n\ge1\) and \(0\le d<n\).

## 4. Upper bound

By (1), \(|P_n||P_{n-d}|\le g^{n+1-d/2}\). From (8),
\[
 \sum_{d=0}^{n-1}|P_n+P_{n-d}|
 \le C_g g^n\sum_{d\ge0}g^{-d/2}\exp(-c_g n g^{-d})
 \le C'_g\frac{g^n}{\sqrt n}.
\tag{9}
\]
For completeness let \(D=\lfloor\log_g n\rfloor\), so \(1\le n g^{-D}<g\). For \(d\ge D\) the sum in (9) is at most \(\sum_{d\ge D}g^{-d/2}\le C_g/\sqrt n\). For \(d<D\), write \(d=D-h\) with \(h\ge1\); each term is at most \(g^{-D/2}g^{h/2}\exp(-c_g g^h)\). The latter series over \(h\ge1\) converges to a constant independent of \(n\), proving (9).

Every positive palindrome summand in an integer at most \(g^k-1\) has at most \(k\) digits. We can order the summands by length and sum (9) over \(n\le k\):
\[
 A_g(g^k-1)\le C_g\sum_{n=1}^k\frac{g^n}{\sqrt n}
 \le C'_g\frac{g^k}{\sqrt k}.
\tag{10}
\]
For the last inequality, split at \(k/2\): the terms \(n\le k/2\) sum to \(O_g(g^{k/2})\), whereas the remaining terms have \(n^{-1/2}\le\sqrt{2/k}\) and a geometric sum. Given arbitrary large \(X\), choose \(k=\lceil\log_g(X+1)\rceil\), so \(X\le g^k-1\), \(g^k\le g(X+1)\) and \(k\asymp_g\log X\). This gives the upper bound in (2).

## 5. Collision rigidity and the lower bound

A separate observation gives a matching lower bound without probability estimates on the distribution of the sums.

**Lemma 2 (necessary extreme-digit run).** Suppose \(n>m=n-d\ge1,\ d\ge2\). If two distinct pairs \((p,q),(p',q')\in P_n\times P_m\) satisfy \(p+q=p'+q'\), then the base-\(g\) digit string of each of \(p,p'\) contains a run of at least \(d-1\) successive digits all equal to \(0\) or all equal to \(g-1\).

**Proof.** Let
\[
 P(z)=\sum_{i=0}^{n-1}(p'_i-p_i)z^i,\qquad
 Q(z)=\sum_{i=0}^{m-1}(q'_i-q_i)z^i.
\]
Both are nonzero: a zero polynomial for one palindrome forces equality of that number and hence of the other. The exact sum equality is \(P(g)+Q(g)=0\). Palindromicity implies
\[
 P(z)=z^{n-1}P(1/z),\qquad Q(z)=z^{m-1}Q(1/z),
\]
and therefore
\[
 g^d P(1/g)+Q(1/g)=0 .
\tag{11}
\]

Each nonzero coefficient of either polynomial has absolute value between 1 and \(g-1\). The least index \(j\) of a nonzero coefficient in the two polynomials must be attained by both. Otherwise, the equality \(P(g)+Q(g)=0\), divided by \(g^j\) and reduced mod \(g\), would give a single nonzero integer of absolute value at most \(g-1\) congruent to zero. This is impossible.

Interchanging the two representations if needed, write \(u_i=p'_{j+i}-p_{j+i}\) with \(u_0\ge1\), and extend coefficients by zero beyond the end of the string. Put \(v_i=q'_{j+i}-q_{j+i}\) similarly. By (11) and the finite geometric digit bound,
\[
 \left|\sum_{i\ge0}u_i g^{-i}\right|
 =g^{-d}\left|\sum_{i\ge0}v_i g^{-i}\right|
 < g^{1-d}.
\tag{12}
\]
Here the strict bound uses \(|v_i|\le g-1\) and finite support, since the infinite geometric bound is \(g\).

On the other hand the first nonzero \(u_0\) is positive, and
\[
 \sum_{i\ge0}u_i g^{-i}
 =(u_0-1)+\sum_{i\ge1}(u_i+g-1)g^{-i}
\tag{13}
\]
because \(\sum_{i\ge1}(g-1)g^{-i}=1\). All terms on the right are nonnegative. Since \(d\ge2\), (12) forces \(u_0=1\); moreover, if any \(u_i>-(g-1)\) for \(1\le i\le d-1\), (13) is at least \(g^{-i}\ge g^{1-d}\), a contradiction. Thus
\[
 u_1=\cdots=u_{d-1}=-(g-1).
\]
These indices are necessarily inside the longer digit string, since the zero continuation would not satisfy the displayed equality. The corresponding original digits of \(p\) are all \(g-1\) and those of \(p'\) all zero. Reversing the initial interchange gives the stated conclusion for both. \(\square\)

Now take \(n\) large, let \(d=\lceil\log_g n\rceil+C\) where \(C\ge2\) is a base-dependent integer to be chosen, and set \(m=n-d\). Set \(\ell=d-1\). Under the uniform law on \(P_n\), call \(p\) good if its entire digit string has no window of length \(\ell\) containing only zeros or only \(g-1\)'s. We show that at least half of \(P_n\) is good for a sufficiently large fixed \(C\).

A window entirely on one side of the midpoint (including the center digit of odd \(n\) if desired) contains \(\ell\) distinct free coordinates. Each assigned extreme digit has probability \(1/g\) except possibly the units/leading coordinate, which has probability at most \(1/(g-1)\). Thus the probability of either forbidden constant window is at most \(2g^{-\ell}g/(g-1)\). There are at most \(n\) such windows. The remaining windows near the midpoint number at most \(2\ell+2\), and every window of length \(\ell\) contains at least \(\lceil\ell/2\rceil\) distinct free coordinates, since a free coordinate has at most two digit positions. Their forbidden-event probability is at most \(2g^{-\lceil\ell/2\rceil}g/(g-1)\). A union bound gives
\[
 {\mathbb P}(p\text{ is not good})
 \le C'_g[n g^{-\ell}+(\ell+1)g^{-\ell/2}].
\tag{14}
\]
Because \(\ell\ge\log_g n+C-1\), the first term can be made at most \(1/4\) by choosing \(C\) sufficiently large independent of \(n\); the second term tends to zero as \(n\to\infty\). Consequently the good set has size at least \(|P_n|/2\) for all sufficiently large \(n\).

By Lemma 2, every pair \((p,q)\) with \(p\) good and \(q\in P_m\) is the unique representation of its sum among all ordered pairs in \(P_n\times P_m\). In particular the map of good pairs to their sums is injective. We need not exclude other representations whose lengths differ from these prescribed lengths. Distinct values within this one family already give
\[
 |P_n+P_m|\ge \frac12|P_n||P_m|
 \ge c_g g^{n-d/2}
 \ge c'_g\frac{g^n}{\sqrt n},
\tag{15}
\]
where (1) and \(d\le\log_g n+C+1\) were used. Since both summands are positive and less than \(g^n\), every such sum is less than \(2g^n\).

For arbitrary sufficiently large real \(X\), choose \(n=\lfloor\log_g(X/2)\rfloor\), so \(2g^n\le X\), \(g^n>X/(2g)\) and \(n\asymp_g\log X\). Equation (15) then yields the lower bound in (2). This completes the theorem.

## 6. Interpretation and prior scope

The fixed-length estimate (8) and its matching lower bound in the critical separation window \(d=\log_g n+O_g(1)\) identify the scale controlling the answer: a collision must start with a rare extreme run, while one such run is sufficient to generate a local collision whenever the few boundary digit conditions hold. The longer palindrome must pay a probability of order \(g^{-d}\) for that run; the count of available pairs pays \(g^{-d/2}\). The transition of the first quantity times \(n\) through order one leads to the exponent \(1/2\). The proof avoids dependence on a limiting distribution of the sums and works unchanged in binary and ternary bases.

If zero is admitted as a palindrome, the extra possible values are single positive palindromes. Their count is \(O_g(\sqrt X)\) by (1) and a geometric sum, negligible relative to (2). No exact leading constant or asymptotic equivalence beyond two-sided comparability is established.

Zakharov's method of local switches, independent free-half tests and multiplicity bounds is explicitly credited. The new upper-bound change is to allow arbitrary compatible interior digits of the shorter palindrome (only its first two tested digits matter), and to use a rare-run-scale second moment rather than tests spaced by one full length. The new lower-bound mechanism is the first-differing-digit rigidity, which is independent of any sufficient switch pattern.

## Exact finite diagnostic

The accompanying standalone `TwoPalindromeSharpOrderDiagnostic.py` (Python standard library only) exhaustively tests ordered pairs for bases 2, 3, 4 and 5 up to digit lengths 16, 10, 8 and 6 respectively, including every prescribed length gap, the necessary extreme-run lemma, the multiplicity bound and the actual reflected switches for all subsets of tested disjoint starts. It also tests integer versions of both switch identities for bases 2 through 12 and gaps 0 through 40. The exact replay output is:

```
integer switch identities: 902
ordered pairs: 509086
colliding pairs with length gap >= 2: 38772
pairs admitting tested disjoint switches: 71400
PASS
```

These are finite checks, not a substitute for the uniform proofs above.

## References

1. J. Cilleruelo, F. Luca and L. Baxter, *Every positive integer is a sum of three palindromes*, Math. Comp. 87 (2018), 3023–3055. Theorem 1.3 and its lower-bound proof. Preprint https://arxiv.org/abs/1602.06208 (v2, 2017).
2. D. Zakharov, *Most integers are not a sum of two palindromes*, Math. Proc. Cambridge Philos. Soc. 177 (2024), 363–366. Theorem 1, explicit open quantitative gap following that statement, local-switch equations (4)–(6) and Proposition 1. Preprint https://arxiv.org/abs/2402.10808 (v1, February 16, 2024). Journal https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/most-integers-are-not-a-sum-of-two-palindromes/04F4C52344E324B8C3920751CF091071 .
3. B. Green, *Open problems*, 2024, Problem 95 (positive density question). The previously settled density question and earlier comparison bounds are indexed at https://lefttosolve.com/p/Green95 and https://solveopenproblems.com/p/green-95 .

Research scope screen: direct source PDFs, current author and targeted theorem searches, own-repository author/title/semantic search, and raw WRS (14,045 entries) and AIRR (5,189 entries) metadata search as of January 1, 2027 returned the classical bounds and unrelated results, no matching sharp order. Independent internal mathematical audits of the complete proof passed.
