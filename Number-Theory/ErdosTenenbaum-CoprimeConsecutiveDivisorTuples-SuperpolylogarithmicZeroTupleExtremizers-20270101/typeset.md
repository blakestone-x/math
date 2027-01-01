# Super-polylogarithmic divisor counts with no coprime consecutive triples
Blake Stone — 1 January 2027

## Abstract
Erdős and Tenenbaum (1989, p. 289, (1.14)) asked for the size of \(F_r(x)=\max\{\tau(n):n\le x,\ f_r(n)\le1\}\), where \(f_r(n)\) counts pairwise relatively prime \(r\)-tuples of consecutive divisors. They recorded a logarithmic lower bound. For every fixed \(r\ge3\) we prove the much stronger
\[
 \liminf_{x\to\infty}\frac{\log F_r(x)}{\sqrt{\log x}}
 \ \ge\ \sqrt{\frac{38\log2}{99}} .
\]
The same lower bound holds even with \(f_r(n)=0\) for all \(r\ge3\) simultaneously. The construction combines logarithmically separated integer parts of prime logs, superincreasing fractional perturbations, and one power of two. Every pair of distinct coprime odd divisors is protected by intervening divisors that prevent it belonging to a pairwise-coprime consecutive triple. No matching upper bound is claimed.

## 1. Historical source
Let \(1=d_1<\cdots<d_{\tau(n)}=n\) be the distinct positive divisors of \(n\). For \(r\ge2\), put
\[
 f_r(n)=\#\{i\in[1,\tau(n)-r+1]:
          \gcd(d_j,d_k)=1\text{ for all } i\le j<k<i+r\}.
\]
P. Erdős and G. Tenenbaum, *Sur les fonctions arithmétiques liées aux diviseurs consécutifs*, J. Number Theory 31 (1989), 285–311, derive this definition and ask on printed p.289 for precise estimation of
\[
 F_r(x)=\max\{\tau(n):n\le x,\ f_r(n)\le1\},\quad r\ge3.
\]
The displayed source definition does not restrict to squarefree \(n\); we independently checked the rendered page as well as the formula in the text. Their Theorem 5 gives examples with arbitrarily many distinct prime factors such that \(f_3(n)=1\) and \(f_r(n)=0\) for \(r\ge4\), by a squarefree lexicographically ordered construction. Their stated lower bound following that theorem is \(F_r(x)>\log x/\log4\) for \(x\ge16\). This is distinct from the upper/maximal-order problems for \(f_2\) itself, which we do not address.

There is a simple improvement not to be confused with our new construction: using \(r-1\) fixed distinct primes, all with exponents comparable to \(\log x\), gives \(F_r(x)\gg_r(\log x)^{r-1}\). Indeed every pairwise coprime family of \(r\) divisors greater than 1 would use at least \(r\) distinct primes, so only a tuple starting at 1 can contribute. Thus the novelty is a super-polylogarithmic lower bound, not the mere quadratic improvement obtained by fixed-factor exponents.

Primary source direct author PDF: https://tenenb.perso.math.cnrs.fr/PPP/div-consec.pdf, printed pp.289–290, Theorem 5 and Eq. (1.14), and §6. The displayed definition \(F_r(x)\) and the inequality \(f_r(n)\le1\) were checked on the actual rendered p.289.

## 2. A finite protection lemma
All logarithms are natural unless the base is indicated. Fix a positive integer k. Suppose there exist distinct odd primes \(p_1,\ldots,p_k\) with
\[
 \log_2 p_i=j_i+\delta_i,\quad
 M<j_1<\cdots<j_k\le2M,\quad j_i\in\mathbb Z,\quad
 0<\delta_i,\quad
 \delta_i>\sum_{\ell<i}\delta_\ell,\quad
 \sum_{i=1}^k\delta_i<1,                              \tag{2}
\]
where \(M\ge2\). Let \(E=\max_i j_i\) and
\[
 n=2^E m,\qquad m=\prod_{i=1}^k p_i .
\]
For \(S\subseteq\{1,\ldots,k\}\), write \(d_S=\prod_{i\in S}p_i\), \(w(S)=\sum_{i\in S}j_i\) and \(\Delta(S)=\sum_{i\in S}\delta_i\). The odd divisors of n are exactly these \(d_S\), and \(\log_2 d_S=w(S)+\Delta(S)\) with \(0\le\Delta(S)<1\).

LEMMA 1. Under (2), \(f_3(n)=0\), hence \(f_r(n)=0\) for every \(r\ge3\).

Proof. Any pairwise coprime triple consists of at most one even divisor and therefore at least two odd divisors. Let \(d_S<d_T\) be any two distinct coprime odd divisors, so \(S\cap T=\varnothing\); necessarily \(T\ne\varnothing\). We show that they cannot both belong to a pairwise coprime consecutive triple in the full divisor list.

First suppose \(|T|\ge2\). Let \(i=\min T\), and set
\[
 u=2^{j_i}d_{T\setminus\{i\}}.
\]
This is indeed a divisor of n, since \(j_i\le E\). Moreover
\[
 \log_2 u=w(T)+\Delta(T\setminus\{i\})
           <w(T)+\Delta(T)=\log_2 d_T.
\]
The same expression is strictly greater than \(\log_2 d_S\). If \(w(S)<w(T)\) this follows from the integer parts, since \(\Delta(S)<1\). If \(w(S)=w(T)\), the strict inequality \(d_S<d_T\) means \(\Delta(S)<\Delta(T)\). Superincrease of the \(\delta_i\) implies that this comparison of two distinct subset sums is determined by the largest index in their symmetric difference. As S and T are disjoint, this largest index belongs to T. It is not the removed index i, since \(|T|\ge2\). Thus the largest differing index between S and \(T\setminus\{i\}\) still belongs to the latter, and superincrease gives \(\Delta(S)<\Delta(T\setminus\{i\})\). The case \(w(S)>w(T)\) is impossible since the integer parts determine the order whenever they differ. We have proved
\[
 d_S<u<d_T,\qquad
 \gcd(u,d_T)=d_{T\setminus\{i\}}>1.                    \tag{3}
\]
If the two odd divisors lay in a consecutive triple, every intervening divisor would have to be another member of that triple. Then (3) would contradict pairwise coprimality. This covers both adjacent and one-intervening possibilities, without any assumption about the rest of the full divisor list.

Now suppose \(|T|=1\), say \(T=\{t\}\). Since every j_i>M and \(j_t\le2M\), any subset with at least two indices has integer weight >2M and cannot precede \(d_T\). Therefore S is empty or consists of a single index s<t (because the j_i are strictly increasing). If S is empty, \(d_S=1\), and distinct divisors 2 and 4 lie strictly between 1 and \(d_T\) since \(j_t\ge M+1\ge3\) and \(E\ge3\). They cannot both belong to a triple of consecutive divisors containing the two odd endpoints. If S={s}, then
\[
 \log_2(d_T/d_S)=j_t-j_s+\delta_t-\delta_s>1,
\]
since \(j_t-j_s\ge1\) and \(\delta_t>\delta_s\) by superincrease. Thus \(d_S<2d_S<d_T\) with \(2d_S\mid n\) and \(\gcd(d_S,2d_S)>1\), again excluding a pairwise coprime consecutive triple containing both endpoints.

All possible coprime odd pairs are excluded. As any pairwise coprime triple must contain such a pair, \(f_3(n)=0\). Any \(r\ge3\) pairwise coprime consecutive tuple contains a pairwise coprime consecutive triple, so \(f_r(n)=0\) for all such r. \(\square\)

## 3. Realizing the fractional logarithms with primes

We use the classical unconditional theorem of R. C. Baker, G. Harman and J. Pintz (2001) that every sufficiently large x has a prime in \([x-x^{0.525},x]\). We do not assert any new prime gap result.

Fix real \(\gamma>40/19=1/(1-0.525)\). Choose a real \(\lambda>2\) so close to 2 that
\[
 \log_2\lambda <(1-0.525)\gamma.
\]
Choose \(\eta>0\) small enough that \(1+\eta<\lambda-1\), and a positive constant \(a\) small enough that
\[
 (1+\eta)a\,\frac{\lambda}{\lambda-1}<1 .
\]
For large k put \(M=\lceil\gamma k\rceil\) and \(j_i=M+i\) for \(1\le i\le k\). Since \(\gamma>2\), all \(j_i\le2M\). We require a prime in the open real interval
\[
 \left(2^{j_i+a\lambda^{i-k}},
       2^{j_i+(1+\eta)a\lambda^{i-k}}\right).         \tag{4}
\]
These intervals are disjoint, since their logarithmic fractional parts are less than 1 and the integer parts are distinct. In particular the primes will be distinct and odd.

Here is the uniform existence check. The lower endpoint is \(X_i\ge2^{\gamma k}\). Its ratio to the upper endpoint tends uniformly to numbers bounded away from infinity; indeed the multiplicative interval width is
\[
 X_i(2^{\eta a\lambda^{i-k}}-1)
 \ge (\log 2)\eta a\,X_i\,\lambda^{i-k}.
\]
Consequently the ratio of interval width to \(X_i^{0.525}\) is at least
\[
 (\log 2)\eta a\,2^{0.475\gamma k}\lambda^{1-k},
\]
which tends to infinity uniformly in \(1\le i\le k\), by choice of λ. Upper and lower endpoints differ by at most a fixed multiplicative constant, so the same assertion holds with either endpoint or their midpoint in place of \(X_i\). Apply Baker–Harman–Pintz at the midpoint: for all k sufficiently large its prime-containing interval lies strictly within (4), uniformly for every i. Thus there are primes \(p_i\) with
\[
 a\lambda^{i-k}<\delta_i:=\log_2 p_i-j_i
       <(1+\eta)a\lambda^{i-k}.
\]
For each i, \(\sum_{\ell<i}\delta_\ell<(1+\eta)a\lambda^{i-k}/(\lambda-1)<a\lambda^{i-k}<\delta_i\); their total is at most \((1+\eta)a\lambda/(\lambda-1)<1\). This proves every condition of (2).

For the resulting \(n_k=2^{E}m\), \(E=M+k\), one has exactly
\[
 \tau(n_k)=(E+1)2^k,\qquad
 \log_2 n_k=E+kM+\frac{k(k+1)}2+\sum_i\delta_i
            =(\gamma+\tfrac12)k^2+O_\gamma(k).        \tag{5}
\]
All implied bounds are uniform over the prime choices, since the fractional sum is bounded by 1. Lemma 1 gives \(f_r(n_k)=0\) simultaneously for all \(r\ge3\).

For clarity, the passage to every sufficiently large x does not assume the n_k are monotonically ordered. Fix any \(\zeta>0\), choose \(k=\lfloor\sqrt{\log_2 x/(\gamma+1/2+\zeta)}\rfloor\), and apply the existence construction at that k. For all sufficiently large x, (5) ensures \(n_k\le x\), and
\[
 \log F_r(x)\ge\log \tau(n_k)\ge k\log 2.
\]
It follows that
\[
 \liminf_{x\to\infty}\frac{\log F_r(x)}{\sqrt{\log x}}
 \ge \sqrt{\frac{\log2}{\gamma+1/2+\zeta}}.
\]
Let \(\zeta\downarrow0\), and then \(\gamma\downarrow40/19\). The resulting constant is \(\sqrt{38\log2/99}\), proving the theorem in the abstract. The same proof applies to the stricter maximum with \(f_r(n)=0\), since the constructed \(n_k\) all satisfy this.

## 4. Scope and references
This is a lower bound for the literal \(F_r\) in the 1989 source, not an asymptotic evaluation or a matching upper bound, and it is not a result for squarefree integers because the construction has one repeated prime. The 1989 source's lexicographic squarefree construction is explicitly credited; the new mechanism is the use of integer/fractional prime-log separation and a power-of-two correction that inserts a divisor sharing an endpoint's odd factors between any potentially dangerous pair. We make no claim to the maximal-order results on the coprime *pair* count \(f_2\), including recent work on Erdős #1100.

- P. Erdős and G. Tenenbaum, Sur les fonctions arithmétiques liées aux diviseurs consécutifs, J. Number Theory 31 (1989), 285–311, DOI 10.1016/0022-314X(89)90075-9, primary https://tenenb.perso.math.cnrs.fr/PPP/div-consec.pdf, p.289 Theorem 5, Eq. (1.14), and §6.
- R. C. Baker, G. Harman and J. Pintz, The difference between consecutive primes II, Proc. London Math. Soc. 83 (2001), 532–562, actual Theorem 1, p.532, unconditional exponent 0.525, https://doi.org/10.1112/plms/83.3.532; direct full PDF https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf.
- Erdős Problems #1100, https://erdosproblems.ai/wiki/problems/divisors/E1100, concerns distinct adjacent *pair* extrema; the primary source's \(F_r\) question considered here is not that pair problem.

Primary exact formula and page rendered confirmed. Raw WRS 14,045 entries and AIRR 5,212 metadata searched for coprime consecutive/adjacent divisors, triple, f_r and Erdős–Tenenbaum, no precise comparable result (AIRR unrelated sphenic triplets only). Current exact searches for the \(F_r\) question, consecutive coprime divisor tuples/triples and source theorem yielded the original paper and adjacent pair work; no direct super-polylogarithmic \(F_r\) construction located. Fresh director untruncated own tree a990d973, 86,496 paths, returned no matching path. Independent Discovery, Combinatorics and Director cold-reconstructed the 11,342-byte mathematical manuscript, including the exact pair-protection lemma, midpoint prime-interval estimate and all-x constant; all passed. Final additions are source/audit metadata only.
