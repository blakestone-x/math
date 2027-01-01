# Distinct divisor counts in consecutive integers: a quantitative near-linear logarithmic lower bound

Blake Stone — January 1, 2027

## 1. The historical question and the result

Let \(\tau(n)\) count positive divisors and
\[
 F(X)=\max\{H\in\mathbb N:\ \exists n\ge0,\ n+H\le X,\ 
              \tau(n+1),\ldots,\tau(n+H)\text{ pairwise distinct}\}.
\]
Erdős and Mirsky [1, Theorem V] proved \(F(X)\gg \sqrt{\log X}/\log\log X\). In his later survey [2, p.66, §I.1], Erdős said the method could yield a lower bound \(c(\log X)^{1-\varepsilon}\), for each fixed positive \(\varepsilon\), but would not reach \(c\log X/\log\log X\), and conjectured a power-of-logarithm order. This is the longest-run question now indexed as Erdős Problem 945. We establish an explicit near-linear logarithmic lower bound, not the conjectural power-of-logarithm upper bound and not the first claim of exponent \(1-o(1)\).

**Theorem 1.** There is an absolute \(c>0\) such that for all sufficiently large real \(X\),
\[
 \boxed{\ F(X)\ge
       c\,\frac{\log X}{(\log\log X)^3\log\log\log X}.\ }
 \tag{1}
\]
In fact the distinguishing signatures of the \(\tau(n+i)\) may be prescribed arbitrarily in advance: for \(H\) positions and \(m\) chosen distinct primes at least five, the \(m\)-vector of prime valuations of each divisor count, reduced modulo a fixed integer \(r\ge2\), can be prescribed. The construction simultaneously controls all unwanted prime factors of the underlying integers, and gives an explicit quantitative bound stated next. The construction generalizes the classical CRT device of Erdős–Mirsky: instead of using one different prime divisor of the divisor count for every position, encode position labels as short vectors modulo \(r\).

**Theorem 2 (arbitrary signatures).** Let \(H\ge2\) and \(r\ge2\) be integers and \(q_1,\ldots,q_m\) be distinct primes at least five (\(m\ge1\)). Fix an arbitrary array \(\sigma_{ij}\in\mathbb Z/r\mathbb Z\), \(1\le i\le H,\ 1\le j\le m\). There is an integer \(n>0\) such that
\[
 v_{q_j}(\tau(n+i))\equiv \sigma_{ij}\pmod r
       \quad(1\le i\le H,\ 1\le j\le m)
\]
and, with absolute constants,
\[
 \log(n+H)\le C\left[H+rH\left(\sum_{j=1}^m q_j\right)
                                  \log(2rHm)\right].
 \tag{2}
\]
For every sufficiently large \(H\), the construction supplies at least half of the first \(L\) positive representatives of a single arithmetic progression modulo \(L\) with these same signatures (where \(L\) is specified in the proof). The small-\(H\) case can be obtained by enlarging the progression length by an absolute factor; no uniform density outside that progression is asserted.

## 2. Prescribing the small-prime factors and separating the positions

Write \(v_\ell(a)\) for the exponent of prime \(\ell\) in the positive integer \(a\). For each prime \(\ell\le H\) put
\[
 b_\ell=1+\left\lfloor\frac{\log H}{\log\ell}\right\rfloor,\qquad
 L_0=\prod_{\ell\le H}\ell^{b_\ell}.
\]
(Equivalently \(b_\ell\) is the least positive integer with \(\ell^{b_\ell}>H\), so integer powers can be used in the implementation.) Impose \(n\equiv0\pmod{L_0}\). Then, for every \(1\le i\le H\),
\[
 v_\ell(n+i)=v_\ell(i)\qquad(\ell\le H),
 \tag{3}
\]
because \(v_\ell(i)<b_\ell\). The product of all prime powers in \(n+i\) with primes at most \(H\) is exactly \(i\).

For each pair \((i,j)\) let \(d_{ij}\in\{0,\ldots,r-1\}\) represent the difference
\[
 \sigma_{ij}-v_{q_j}(\tau(i))\pmod r .
 \tag{4}
\]
Choose \(D=\sum_{i,j}d_{ij}\le(r-1)Hm\) pairwise distinct base primes \(p_{ijt}>H\), one for each \(1\le t\le d_{ij}\). Choose the smallest \(D\) such primes. There are no base primes when \(D=0\). The prime number theorem, or the standard elementary Chebyshev bounds for primes, imply
\[
 p_{ijt}\le C_1(2rHm)\log(2rHm),\quad
 \log p_{ijt}\le C_2\log(2rHm).
 \tag{5}
\]
Indeed the index of the largest chosen prime does not exceed \(\pi(H)+D\le H+(r-1)Hm\le rHm\); the standard bound \(p_k\le C k\log(2k)\) gives (5).

For every such prime impose the single congruence
\[
 n+i\equiv p_{ijt}^{\,q_j-1}\pmod {p_{ijt}^{\,q_j}}.
 \tag{6}
\]
Consequently \(v_{p_{ijt}}(n+i)=q_j-1\) exactly. For every other position \(i'\ne i\), the prime \(p_{ijt}\) does not divide \(n+i'\): their difference \(i'-i\) is nonzero of magnitude \(<H<p_{ijt}\).

All moduli in (3),(6) are pairwise coprime when split into prime powers, so the Chinese remainder theorem yields a unique residue \(n_0\) modulo
\[
 L=L_0\prod_{i,j,t}p_{ijt}^{q_j}.
 \tag{7}
\]
We take \(1\le n_0\le L\) and consider the first \(N\) positive representatives \(n=n_0+sL\), \(0\le s<N\). For every such representative,
\[
 n+i=i\cdot\prod_{j,t}p_{ijt}^{q_j-1}\cdot R_i ,
 \tag{8}
\]
where \(R_i\) is a positive integer coprime to \(L\). The factor \(i\) and the displayed base-prime product are coprime. Every prime divisor of \(R_i\) is \(>H\) and does not divide \(L\). The choice of \(n\) within the progression will ensure that all \(R_i\) are cube-free, not necessarily squarefree.

## 3. Simultaneous cube-free residuals by a finite union estimate

Equip \(s\in\{0,\ldots,N-1\}\) with uniform probability. For any prime \(p\nmid L\) and any position \(i\),
\[
 \Pr\{p^3\mid n+i\}\le p^{-3}+N^{-1}.
 \tag{9}
\]
Multiplication by \(L\) is invertible modulo \(p^3\), so at most \(\lfloor N/p^3\rfloor+1\) values of \(s\) satisfy the congruence. A possible prime cubed divisor satisfies \(p^3\le LN+H\). A union bound over \(H\) positions and such primes, with \(p>H\), gives
\[
 \Pr\{\exists i,\ p>H,\ p\nmid L:\ p^3\mid n+i\}
 \le H\sum_{k>H}k^{-3}
      +\frac{H(LN+H)^{1/3}}{N}
 \le \frac{1}{2H}+\frac{H(LN+H)^{1/3}}{N}.
 \tag{10}
\]
The first inequality deliberately replaces primes by all integers in the first term and counts at most \((LN+H)^{1/3}\) choices in the second. It requires neither independence nor a sieve theorem.

Take \(N=L\). Since \(L\ge L_0\) and every integer \(i\le H\) divides \(L_0\), the elementary estimate \(\log L_0\gg H\) holds for large \(H\). For example \(L_0\) is divisible by the product of all primes at most \(H\), whose logarithm is \(\vartheta(H)\gg H\) by Chebyshev. Thus \(H\le L\) and the second error in (10) is at most \(2H L^{-1/3}\to0\) as \(H\to\infty\), uniformly in \(r,m\) and the prescribed array. For all sufficiently large \(H\), at least half the \(s\)'s have every \(R_i\) cube-free. For the finitely many smaller \(H\ge2\), choose \(N=\lceil A L\rceil\) for a sufficiently large absolute \(A\). In (10), \(L\ge H\), and \(H\) ranges over only a finite set. The second term then tends uniformly to zero as \(A\) increases; the first is at most \(1/4\). Thus some positive progression representative always has all residuals cube-free. In either case \(n+H\le A' L^2\) for an absolute \(A'\).

For a cube-free positive integer \(R_i\), its divisor count is of the form \(2^u3^v\), since every prime exponent is one or two. The multiplicativity of \(\tau\) on the pairwise coprime factors in (8) gives
\[
 \tau(n+i)=\tau(i)
               \prod_{j=1}^m q_j^{d_{ij}}\cdot2^{u_i}3^{v_i}.
 \tag{11}
\]
All the \(q_j\)'s are at least five, hence no \(q_j\)-valuation is contributed by the residual divisor count. Equation (4) proves the specified signatures. It is important, in particular, that (6) prescribes the exact prime exponent rather than just divisibility by a prime power, and that the small-prime product is exactly \(i\); these rule out two possible sources of spurious label factors. The residual bound only needs exclusion of **cubes** outside the modulus.

## 4. Quantitative modulus cost and the longest run

The logarithm of the small-prime modulus satisfies
\[
 \log L_0
  \le \sum_{\ell\le H}\log\ell+\sum_{\ell^a\le H}\log\ell
  =\vartheta(H)+\psi(H)\ll H,
 \tag{12}
\]
using elementary Chebyshev bounds for the two functions. From (5),(7),
\[
 \begin{split}
 \log L
 &=\log L_0+\sum_{i,j,t}q_j\log p_{ijt}\\
 &\le C_3 H+C_2 (r-1)H
             \left(\sum_{j=1}^m q_j\right)\log(2rHm).
 \end{split}
\]
With \(n+H\le A' L^2\), this proves (2).

Now use \(r=2,\ m=\lceil\log_2 H\rceil\). Prescribe different binary vectors from \(\{0,1\}^m\) at all \(H\) positions (for example the binary expansions of \(0,\ldots,H-1\) padded by leading zeros). Choose the first \(m\) primes at least five. Then
\[
 \sum_{j=1}^m q_j\ll m^2\log(2m)
\]
by the standard prime-index bound, so
\[
 n+H\le
  \exp\{C_4 H(\log(2H))^3\log\log(4H)\}.
 \tag{13}
\]
Different binary signatures force different positive integers \(\tau(n+i)\) by unique prime factorization, regardless of their uncontrolled valuations at two and three. Thus there is a distinct-divisor-count run of length \(H\) below the right-hand side of (13), for every integer \(H\ge2\).

For large real \(X\), let \(Y=\log X\) and choose
\[
 H=\left\lfloor c_0\,\frac{Y}{(\log Y)^3\log\log Y}\right\rfloor.
\]
This tends to infinity. For all sufficiently large \(X\), \(\log(2H)\le2\log Y\) and \(\log\log(4H)\le2\log\log Y\). With \(c_0<1/(16C_4)\), the exponent in (13) is at most \(Y\), hence \(n+H\le X\). Absorbing the floor into the absolute lower constant proves (1). This is an all-large-\(X\) result, not a limsup claim. In particular the bound is larger than \((\log X)^{1-\varepsilon}\) by a factor tending to infinity for every fixed \(\varepsilon>0\).

## 5. A matching cost obstruction for disjoint large-prime labels

The log-log losses in (13) reflect a genuine capacity limit of this particular coding mechanism. They are not claimed to be a limit on \(F(X)\) itself. We state the model precisely to exclude an inference to other constructions.

Suppose for each position \(i\) one prescribes finitely many exact base-prime valuations \(v_p(n+i)=e_{i,p}\ge1\) with \(p>H\), using distinct primes for different positions, along with the deterministic small-prime part \(i\) as in (3). Let
\[
 M_i=\prod_p p^{e_{i,p}},\qquad
 L_{\rm forced}=\prod_{i,p}p^{e_{i,p}+1}.
\]
These are the forced parts and the modulus for prescribing those exact valuations by a single residue class at each prime. The controlled divisor-count label at position \(i\) is the prime-to-six part of \(\tau(i)\tau(M_i)\), or any function of that part (for example the residue signatures of Theorem 2). Require that the \(H\) controlled labels are distinct, independently of any residual factors beyond two and three. This condition is exactly what our proof uses, but does not characterize every possible run of distinct divisor counts.

**Theorem 3 (coding-model cost).** Every such system of distinct controlled labels satisfies, for all sufficiently large \(H\),
\[
 \log L_{\rm forced}\ge
      c_5 H(\log H)^3\log\log H.
 \tag{14}
\]
Thus the modulus cost in (13) has the correct order within this model. Composite exponents \(e_{i,p}+1\), repeated valuations of the label primes, or arbitrary prime-to-six label products in place of binary vectors do not improve its order.

To prove this, put \(w(a)=\sum_{q\ {\rm prime}}q\,v_q(a)\), with \(w(1)=0\). Let \(D(W)\) be the number of all positive integers of weight at most \(W\); unique factorization identifies them with partitions into prime parts of total weight at most \(W\). We need only the following elementary upper estimate, not a sharp prime-partition asymptotic:
\[
 \log D(W)\ll \sqrt{W/\log W}\qquad (W\ge3).
 \tag{15}
\]
For \(0<t<1/4\), summing the geometric series for each prime yields
\[
 D(W)\le e^{tW}\prod_q(1-e^{-tq})^{-1}.
\]
The product is absolutely convergent. Let \(Y=1/t>4\). For \(q\le Y\), \(1-e^{-q/Y}\ge q/(2Y)\), and the logarithm of that portion of the product is bounded by
\[
 \pi(Y)\log 2+\sum_{q\le Y}\log(Y/q)
     =\pi(Y)\log 2+\int_2^Y\frac{\pi(u)}{u}\,du
     \ll Y/\log Y .
\]
For the last inequality use \(\pi(u)\ll u/\log u\) and split the integral at \(\sqrt Y\). For \(q>Y\), the bound \(-\log(1-e^{-q/Y})\le C e^{-q/Y}\) holds. Splitting primes into \(jY<q\le(j+1)Y\) for integers \(j\ge1\), and bounding the number in each such interval by \(\pi((j+1)Y)\ll (j+1)Y/\log Y\), gives the same \(O(Y/\log Y)\) bound on the logarithm. Taking \(t=(W\log W)^{-1/2}\) for large \(W\) proves (15), with an adjusted constant over bounded \(W\).

Set \(W=c_6(\log H)^2\log\log H\) with a sufficiently small absolute \(c_6>0\). By (15), \(D(W)\le\sqrt H\) for large \(H\): indeed \(\log W\ge\log\log H\) eventually and the constant multiplying \(\sqrt{c_6}\log H\) can be made less than \(1/2\). Therefore any \(H\) pairwise distinct positive integer labels \(\lambda_i\) satisfy
\[
 \sum_{i=1}^H w(\lambda_i)\ge (H-\sqrt H)W
       \gg H(\log H)^2\log\log H.
 \tag{16}
\]
If the controlled labels are a function of the prime-to-six parts of \(\tau(i)\tau(M_i)\), their distinctness implies that those underlying positive integers are themselves distinct. Take \(\lambda_i\) to be these prime-to-six parts. The weight is additive under multiplication and nonincreasing under removal of prime factors. Moreover \(w(a)\le a\) for every positive integer \(a\): a product of at least two integers \(\ge2\) is no smaller than their sum, by induction from \(xy\ge x+y\) for \(x,y\ge2\); apply this to the prime factors with multiplicities (the one-factor and empty cases are immediate). Hence
\[
 \begin{split}
 w(\lambda_i)
 &\le w(\tau(i))+w(\tau(M_i))\\
 &\le \sum_{\ell^a\parallel i}(a+1)+\sum_p(e_{i,p}+1)\\
 &\le 2\log_2 H+\sum_p(e_{i,p}+1).
 \end{split}
\]
The last inequality follows from \(\sum_{\ell^a\parallel i}a\le\log_2 i\), since \(\ell\ge2\), and \(a+1\le2a\). Summing this inequality and using (16) shows \(\sum_{i,p}(e_{i,p}+1)\gg H(\log H)^2\log\log H\). Since every base prime exceeds \(H\),
\[
 \log L_{\rm forced}=\sum_{i,p}(e_{i,p}+1)\log p
    \ge(\log H)\sum_{i,p}(e_{i,p}+1),
\]
which gives (14). The proof is purely a label-capacity bound. It says nothing about the possible unusually small positive representative of a particular residue class, or about constructions allowing labels to be distinguished through the otherwise uncontrolled residual factors.

## 6. Source comparison and exact limitations

The classical proof of [1, §11, pp.269–270] uses separate base and distinguishing primes for each position, forces one specific prime factor of the divisor count by a prime-power congruence, and excludes large powers of the other primes along the chosen progression. We use exactly this CRT-and-union-bound idea as an antecedent, not a new elementary prime-factor mechanism. The change is a vector code containing only \(O(\log H)\) distinguishing primes, together with exact precompensation of the known small-prime factors and simultaneous cubefree residuals. This yields an explicit poly(iterated-logarithm) loss in the lower bound and arbitrary prescribed residue signatures. The exponent \(1-o(1)\) by itself was already anticipated by Erdős in [2].

The current problem record still lists the logarithmic-power upper bound as open, and does not supply this quantitative lower rate. The almost-all-block result [3] controls a different quantifier: it bounds the proportion of long intervals with many distinct prime signatures, and is not a worst-case lower construction. It is compatible with the rare arithmetic progressions here. We do not claim that (1) is sharp or that the conjectured polylogarithmic *upper* bound has been established. Section 5 proves sharp modulus cost only for the stated disjoint-large-prime controlled-label model, not for arbitrary CRT constructions or the least starting integer. Nor is this a result about consecutive equal divisor counts (#946), or about arbitrary orderings of the values \(\tau(n+i)\) rather than residue signatures.

## References

[1] P. Erdős and L. Mirsky, *The distribution of values of the divisor function d(n)*, Proc. London Math. Soc. (3) 2 (1952), 257–271, DOI 10.1112/plms/s3-2.1.257. Actual author's archive PDF https://www.renyi.hu/~p_erdos/1952-12.pdf, printed p.258 Theorem V and §11 printed pp.269–270. Original question, lower bound and CRT method credited.

[2] P. Erdős, *Some problems and results in number theory*, Number theory and combinatorics, Japan 1984 (Tokyo, Okayama and Kyoto, 1984), pp.65–87, World Scientific, Singapore, 1985. Actual PDF https://users.renyi.hu/~p_erdos/1985-32.pdf, printed p.66 §I.1, explicitly states the proved lower bound, the further \((\log X)^{1-\varepsilon}\) rate anticipated by the classical method, and its stated inability to reach \(\log X/\log\log X\).

[3] *Erdős Problem #945: Almost All Long Blocks Have Linearly Many Disjoint Equal-Divisor-Count Pairs: Erdős Problem #945: An Almost-All Bound for Repeated Prime Signatures*, aiXiv 2612.00980, December 2, 2026, https://aixiv.online/abs/2612.00980. Abstract states the distinct almost-all growing-block upper-frequency estimate; no worst-case construction like (1) is asserted there.

[4] Current problem record https://www.erdosproblems.com/945; exact statements and prior commentary independently accessible at https://erdosproblems.ai/wiki/problems/divisors/E0945 and https://trough.jackmccarthy.org/roadmap/formal-conjectures/erdos-problems/900-999/part-03/index.html. The latter records the original lower theorem and open polylog upper.

Priority scope: primary historical sources [1,2] directly inspected; current searches of problem number, authors and consecutive distinct divisor-count lower constructions found the original result, the anticipated exponent \(1-o(1)\), and distinct recent almost-all upper estimates, not the explicit rate (1) or arbitrary prescribed residue-array theorem (2). Broad own repository source-name, problem-ID, distinct-count search and nontruncated Number-Theory category tree (2,493 paths) returned no matching paper; raw WRS14,045 and AIRR5,181 records gave no relevant matches under Mirsky/945/divisor-count semantic patterns. This is a scoped quantitative advance with classical method credit, not a claim of full solution or absolute priority. The full argument, including the restricted coding-model cost theorem, has passed an independent claim-only reconstruction; the scope and historical antecedents were checked separately.
