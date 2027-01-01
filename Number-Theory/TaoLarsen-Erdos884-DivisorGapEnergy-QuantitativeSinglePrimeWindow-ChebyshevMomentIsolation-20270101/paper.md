# One short prime window suffices for the Erdős divisor-gap ratio: a quantitative single-scale refinement of Tao and Larsen

Blake Stone — January 1, 2027

## Abstract

For the increasing divisors \(d_1<\cdots<d_{\tau(n)}\) of \(n\), let \(S(n)=\sum_i(d_{i+1}-d_i)^{-1}\) and \(T(n)=\sum_{i<j}(d_j-d_i)^{-1}\). Tao (September 2025) conditionally disproved Erdős's bounded-ratio conjecture, and Larsen (March 2026) proved the unconditional disproof by stacking many separated prime windows. We prove a quantitative single-window version: for every sufficiently large real \(X\), there is a squarefree \(n\) with \(K=\lfloor c\log X\rfloor\) prime factors in one interval inside \([X,2X+O(\log^2 X)]\) of length \(O(\log^2 X)\), with prime spacing \(\gg\log X\), such that \(S(n)\asymp1\), \(T(n)\asymp\log\log n\). In fact all reciprocal pair energy outside the prime-divisor layer is \(o(1)\). The argument closes the growing-window polynomial-collision obstacle identified in Tao's §3 by an elementary Chebyshev moment-isolation bound; a direct summation also controls *all* constant-gap pairs. The unconditional negative answer itself is due to Larsen, not this work.

## 1. Statement and relation to the prior proofs

Use natural logarithms and implicit absolute constants. For a finite set \(A\) of distinct real numbers, let \(S(A)\) be the sum of reciprocal positive gaps between consecutive points in increasing order and \(T(A)\) the sum of reciprocal positive gaps over all unordered pairs. Write \(S(n)=S(\operatorname{div}(n))\) and \(T(n)=T(\operatorname{div}(n))\).

Tao [T, Theorem 1.1] conditionally proves the unboundedness of \(T(n)/(1+S(n))\), the negative answer to Erdős Problem #884, assuming the qualitative Hardy–Littlewood prime tuples conjecture. Larsen [L, Theorem 1.1] establishes the unconditional negative answer by combining products of primes on different scales. His one-scale Proposition 2.1 uses \(K\asymp\log\log t\), with the coefficient-domination condition \((2H)^K=o(t)\), where \(H\) is the width of the prime window. Such a small prime window yields a good ratio between pair and consecutive sums but inadequate absolute pair energy; his multiscale stacking supplies the missing mass.

Tao's §3 explicitly considers growing \(K\) and a single window \(H\), and notes the difficulty obtaining uniform bounds on nonconstant differences of the product polynomials as \(K\) approaches a large multiple of \(\log t/\log\log t\). Our method handles those differences deterministically by bounding the order of a signed moment cancellation using only the width and spacing of the underlying real points. This permits a prime window with \(K\) of order \(\log t\), making all the required reciprocal energy within one scale.

**Theorem 1 (quantitative single-window construction).** There exist absolute constants \(c,C,c_1,C_1>0\) such that, for every sufficiently large real \(X\), there are \(K=\lfloor c\log X\rfloor\) distinct primes
\[
X\le p_1<\cdots<p_K\le 2X,\qquad
p_K-p_1\le C(\log X)^2,\qquad
p_{i+1}-p_i\ge c_1\log X.
\tag{1}
\]
Writing \(P=\{p_1,\ldots,p_K\}\) and \(n=\prod_{i=1}^Kp_i\), we have
\[
 T(n)-T(P)=o(1),\qquad S(n)-S(P)=o(1),
\tag{2}
\]
and
\[
 c_1\le S(n)\le C_1,\qquad
 c_1\log\log n\le T(n)\le C_1\log\log n
\tag{3}
\]
after adjusting the absolute constants. In particular \(T(n)/(1+S(n))\asymp\log\log n\) on this family. Moreover, with a possibly smaller absolute \(c'>0\), for every sufficiently large \(Y\),
\[
 \max_{2\le n\le Y}\frac{T(n)}{1+S(n)}
 \ge c'\log\log Y .
\tag{4}
\]
No optimal universal upper order for this last maximum is asserted.

The proof is unconditional and does not require a single prime tuple with predetermined offsets. The substantive addition to [T,L] is the quantitative one-window result and the negligible contribution of *all* nonprime divisor pairs.

## 2. A spacing-based Chebyshev moment lemma

**Lemma 2.** Let \(A,B\) be two different equally sized subsets of a set of \(K\) distinct real points in \([0,H]\) with pairwise separation at least \(g>0\). Let \(D=\max(2,H/g)\). There exists
\[
 1\le j\le 1+\left\lceil\frac{\sqrt D}{2}\log(8K)\right\rceil
\tag{5}
\]
such that \(\sum_{a\in A}a^j\ne\sum_{b\in B}b^j\).

**Proof.** Cancel the common points. Put a sign \(+1\) on the remaining points of \(A\) and \(-1\) on those of \(B\). Translate their first (leftmost) point to zero and divide coordinates by \(g\). The resulting signed points consist of zero and at most \(K-1\) other points in \([1,D]\), all with coefficients \(\pm1\); the coefficient at zero has absolute value one. (The number of points is at most \(K\) because both sets are subsets of the same support.) Vanishing of moments of all orders through \(m\) on the original set implies vanishing of the integral of every polynomial of degree at most \(m\) on the transformed signed measure, since affine variable changes preserve degree.

Let \(T_m\) denote the Chebyshev polynomial of the first kind, here unrelated to the gap functional \(T\). Define
\[
 q_m(x)=
 \frac{T_m((D+1-2x)/(D-1))}
      {T_m((D+1)/(D-1))}.
\]
It satisfies \(q_m(0)=1\) and \(|q_m(x)|\le1/T_m((D+1)/(D-1))\) for \(1\le x\le D\). For \(u\ge1\), \(T_m(u)=\cosh(m\,\operatorname{arcosh}u)\). The identity
\(\operatorname{arcosh}((D+1)/(D-1))=2\operatorname{arctanh}(1/\sqrt D)\ge2/\sqrt D\)
gives
\[
 \sup_{1\le x\le D}|q_m(x)|\le2e^{-2m/\sqrt D}.
\]
Choose \(m=\left\lceil(\sqrt D/2)\log(8K)\right\rceil\). Then the combined absolute contribution of points other than zero is at most \(1/4\), while the contribution at zero has absolute value one. The signed integral is nonzero, contradicting vanishing of every moment through \(m\). The zeroth moment is zero because the two sets have equal sizes. This proves (5) (with the displayed harmless extra one). \(\square\)

This is a real-spacing bound: the locations need not be integral for the moment isolation itself. Integrality will enter only when bounding the first nonzero coefficient of a product-polynomial difference away from zero.

## 3. Prime selection and uniform polynomial-gap reduction

Fix, for definiteness, \(c=1/10\) in the definition of \(K\). We use Tao [T, Lemma 2.1], which gives, for all sufficiently large \(X\), a set of \(\gg X/\log X\) primes in \([X,2X]\) separated by \(\gg\log X\). This follows by the prime number theorem and the standard upper-bound sieve for pairs of primes: deleting all primes with another prime within \(c_0\log X\) removes only \(O(c_0 X/\log X)\) primes, by the bounded mean of the two-prime singular series; choosing small fixed \(c_0>0\) leaves the required set. No lower bound for prime counts in a predetermined logarithmic-length interval is needed.

Partition \([X,2X]\) into intervals of length at most \(H_0=C(\log X)^2\), with \(C\) a sufficiently large absolute constant. By pigeonhole some interval contains at least \(K\) good primes. Choose any \(K\) of these, and let \(t\) be the largest selected prime. Set \(h_i=t-p_i\) and reorder these offsets increasingly. They are distinct integers in \([0,H]\), where \(H=p_K-p_1\le H_0\); they have pairwise spacing at least \(g=c_0\log X\). We have
\[
 t\asymp X,\qquad K\asymp\log t,\qquad
 H/g=O(\log t),\qquad H=O((\log t)^2).
\tag{6}
\]
All constants in this proof are fixed independently of \(X\).

Every divisor of \(n\) is \(P_A(t)=\prod_{h\in A}(t-h)\) for a subset \(A\) of the \(K\) offsets, with \(P_\varnothing=1\). If \(|A|\ne|B|\), then the divisor values differ by at least \(t/2\) for all sufficiently large \(t\). Indeed for \(0\le k<K\),
\[
 (t-H)^{k+1}\ge t^{k+1}(1-(k+1)H/t)\ge \tfrac34 t^{k+1},
\]
whereas every degree-\(k\) value is at most \(t^k\); the asserted separation follows, including \(k=0\).

Now consider distinct \(A,B\) of common size \(k\ge1\). Let \(j\) be the index of the first unequal power sum of their offsets. By Lemma 2,
\[
 j=O\bigl(\sqrt{\log t}\log\log t\bigr).
\tag{7}
\]
By Newton's identities, the first unequal elementary symmetric coefficient has exactly index \(j\): inductively the lower coefficients coincide, and the identity relating the degree-\(j\) power sum to \(j\) times the degree-\(j\) elementary symmetric function has all other terms already equal. This index is at most \(k\), since equality through \(k\) would give identical monic degree-\(k\) product polynomials and identical offset sets.

Write
\[
 P_A(t)-P_B(t)=t^{k-j}\left(b_j+\sum_{\ell=j+1}^{k}b_\ell t^{-(\ell-j)}\right)
\]
where \(b_j\) is a nonzero integer, so \(|b_j|\ge1\). For every \(\ell\), \(|b_\ell|\le2\binom{k}{\ell} H^\ell\le2(KH)^\ell\). Consequently the absolute size of the error in the parentheses is bounded uniformly by
\[
 2(KH)^j \sum_{s\ge1}(KH/t)^s
 \le 4(KH)^{j+1}/t=o(1).
\tag{8}
\]
The last inequality follows from (6),(7), because
\[
 (j+1)\log(KH)=O\!\left(\sqrt{\log t}(\log\log t)^2\right)=o(\log t).
\]
This is the decisive uniform coefficient domination for growing \(K\); it is based on the first differing coefficient, not the maximum of all \(K\) possible coefficient sizes. If \(j<k\), then \(|P_A(t)-P_B(t)|\ge t/2\) for all sufficiently large \(t\). If \(j=k\), the product polynomials differ by a nonzero constant. Thus all mixed-layer and same-layer nonconstant differences contribute at most
\[
 O(4^K/t)=o(1)
\tag{9}
\]
even to the *all-pairs* reciprocal energy. Here \(K=\lfloor (\log X)/10\rfloor\), so \(4^K/t\le X^{(\log4)/10-1}\to0\). This explicitly bypasses the entropy concern in [T, §3].

## 4. All constant-difference pairs in higher layers

It remains to estimate pairs of distinct sets \(A=\{a_1<\cdots<a_k\}\), \(B=\{b_1<\cdots<b_k\}\), \(k\ge2\), whose product polynomials differ by a constant. Orient the unordered pair so \(P_A-P_B=\ell>0\). Tao [T, Lemma 2.2] gives
\[
 b_k>a_k,\qquad
 \ell\ge(b_k-a_k)\prod_{i<k}(a_k-a_i).
\tag{10}
\]
For completeness the two polynomials have equal derivative; by strict real-root interlacing its largest root lies below both largest roots. On the interval above this derivative root the polynomials are increasing and convex. Evaluating \(P_A\) at \(b_k\) and \(a_k\) gives difference \(\ell\); convexity and the derivative \(P_A'(a_k)=\prod_{i<k}(a_k-a_i)\) yield exactly (10).

The new feature here is that we sum **all** such pairs, not only consecutive gaps. Fix \(A\). For any proposed largest offset \(b_k>a_k\) there is at most one \(B\) satisfying the constant-difference condition: necessarily \(\ell=P_A(b_k)\), and therefore the polynomial \(P_B=P_A-\ell\) and its root set are determined. Hence
\[
 \sum_{B: P_A-P_B\text{ positive constant}} \frac1\ell
 \le \frac1{\prod_{i<k}(a_k-a_i)}
          \sum_{h>a_k}\frac1{h-a_k}
 \le \frac{L_K}{g\,\prod_{i<k}(a_k-a_i)},
\tag{11}
\]
where \(L_K=\sum_{j=1}^K1/j\) and the \(h\)-sum is over the selected offsets. The spacing assumption gives the last bound directly.

Likewise for each fixed largest offset \(a_k\), the sum over all choices of the remaining \(k-1\) smaller offsets satisfies
\[
 \sum_{a_1<\cdots<a_{k-1}<a_k}\prod_{i<k}\frac1{a_k-a_i}
 \le \frac1{(k-1)!}\left(\sum_{h<a_k}\frac1{a_k-h}\right)^{k-1}
 \le \frac{(L_K/g)^{k-1}}{(k-1)!}.
\tag{12}
\]
This follows by expanding the unrestricted power on the right: each product from a distinct subset occurs \((k-1)!\) times, with all remaining terms nonnegative. Summing (11) over the at most \(K\) choices of the largest offset and then over all \(k\ge2\), (12) gives an all-pairs bound
\[
 K\frac{L_K}{g}\left(\exp(L_K/g)-1\right)
 =O\left(\frac{K L_K^2}{g^2}\right)
 =O\left(\frac{(\log\log t)^2}{\log t}\right)
 =o(1).
\tag{13}
\]
In contrast, the degree-one constant differences are precisely the prime-divisor layer and are not counted in (13).

Combining (9) and (13) proves \(T(n)-T(P)=o(1)\). All selected primes are consecutive as a block of the ordered divisor list: the only lower divisor is 1, and every divisor with at least two prime factors is at least \((t-H)^2>t\). Consequently \(S(n)-S(P)\ge0\), and its summands form a subset of the pairs estimated in \(T(n)-T(P)\). It is \(o(1)\) as well. This establishes (2).

## 5. Quantitative conclusion

Let \(p_1<\cdots<p_K\) be arranged increasingly and note their span is \(H\). Their adjacent reciprocal sum satisfies
\[
 \frac{(K-1)^2}{H}\le S(P)\le\frac{K-1}{g}.
\tag{14}
\]
The lower bound is the harmonic-mean inequality, and the upper uses spacing. Since \(K\asymp\log t\), \(H=O((\log t)^2)\), \(g\gg\log t\), this implies \(S(P)\asymp1\).

For all pairs at rank lag \(r\), telescoping the successive gaps gives
\[
 \sum_{i=1}^{K-r}(p_{i+r}-p_i)\le rH,
 \qquad
 \sum_{i=1}^{K-r}\frac1{p_{i+r}-p_i}\ge\frac{(K-r)^2}{rH}.
\]
The second follows by Cauchy–Schwarz. Summing over \(1\le r\le\lfloor K/2\rfloor\) gives \(T(P)\gg(K^2/H)\log K\gg\log K\). An upper bound is
\[
 T(P)\le \sum_{r=1}^{K-1}\frac{K-r}{rg}\le K L_K/g=O(\log K).
\]
Therefore \(T(P)\asymp\log K\). Finally \(\log n=\sum \log p_i=K\log X+O(K)=c(\log X)^2+O(\log X)\), so \(\log\log n=2\log\log X+O(1)\) and \(\log K=\log\log X+O(1)\). Together with (2) and (14), this proves (3). For (4), given large \(Y\), choose \(X=\exp(\sqrt{\log Y/(2c)})\). The construction guarantees \(\log n=\tfrac12\log Y+O(\sqrt{\log Y})\); in particular \(n\le Y\) for all sufficiently large \(Y\) and \(\log\log n\asymp\log\log Y\). This proves (4).

The construction has no multiscale stacking and no appeal to unproved prime tuple predictions. The Chebyshev lemma changes the admissible size of the prime cluster from a logarithm of a logarithm to order \(\log t\) while preserving all required divisor-gap estimates. This gives the displayed quantitative refinement of the already solved Erdős problem.

## References and verification scope

[T] Terence Tao, *On the sum of reciprocals of gaps between divisors*, manuscript dated September 9, 2025, https://terrytao.wordpress.com/wp-content/uploads/2025/09/erdos-884.pdf. Theorem 1.1 (conditional disproof), Lemma 2.1 (separated primes), Lemma 2.2 (constant-polynomial gap), and §3 (growing-tuple entropy obstruction) are used and credited explicitly.

[L] Daniel Larsen, *A question of Erdős on reciprocals of gaps between divisors*, March 2026, https://github.com/Larsen-Daniel/Erdos-884/blob/main/884.pdf (actual PDF https://raw.githubusercontent.com/Larsen-Daniel/Erdos-884/main/884.pdf). Theorem 1.1 is the first unconditional disproof being used here; Proposition 2.1 and the subsequent multiscale construction are distinct from the single-window theorem. Larsen's proof also has a reported later Lean formalization; see https://github.com/honicky/erdos884.

The literal original conjecture and exact prior disproofs are not claimed as new. Current primary and registry searches identify Larsen's unconditional solution; his actual PDF was read. Broad own-repository, raw WRS (14,045 records) and AIRR (5,189 records), and current searches found no exact single-window quantitative construction with \(K\asymp\log t\) and the full all-pairs remainder (2). This is a scoped prior search, not a claim of exhaustive priority certainty. Two independent cold mathematical reviews completed; both reconstructed the proof without finding a gap.
