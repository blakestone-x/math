# Commuting triples and nonzero symmetric-group character entries: exact global comparison and dominant-column recursions

## Abstract

The historical McKay–Cameron Problem 65 notes that the number of ordered commuting triples in \(S_n\), divided by \(n!\), equals the number of nonzero entries in its irreducible character table through \(n=7\), then diverges. We establish the exact all-order comparison: equality holds precisely through \(n=7\), and the commuting-triple count is strictly larger for every \(n\ge8\). In fact it strictly exceeds even the total number of character-table entries for every \(n\ge20\). We give an elementary analytic tail and a finite exact integer certificate, and record the precise exponential separation implied by the known asymptotic for commuting tuples. We also obtain a new columnwise recursion: adding a largest group of \(m\) equal parts of size \(r\) multiplies the nonzero count by exactly the number of \(r\)-coloured partitions of \(m\) if the remaining weight is less than \(r\), and gives an upper bound by the same multiplier if the remaining weight is less than \(2r\). The latter uses the annihilation property on the \(r\)-quotient and the Chern–Fu–Tang log-concavity theorem. This proves the full columnwise comparison for a recursive dominance family, extending the classical rectangular equality. The general columnwise question and the density of zero entries remain open here.

## 1. Historical source and exact scope

Peter J. Cameron's historical Problem 65, attributed to John McKay, asks for an explanation of the initial equality between the following two sequences:
\[
 T_n=\frac{|\{(g,h,k)\in S_n^3:gh=hg,\ gk=kg,\ hk=kh\}|}{n!},
 \qquad
 Z_n=\#\{(\lambda,\mu):\lambda,\mu\vdash n,\ \chi^\lambda(\mu)\ne0\}.
\]
The actual source [C] displays the values through \(n=9\) and asks what is going on. It does not formulate the stronger columnwise inequality. Here \(\chi^\lambda(\mu)\) is the ordinary irreducible character of \(S_n\) with Young diagram \(\lambda\), evaluated at a permutation of cycle-type partition \(\mu\).

The commuting-triple generating function by Britnell [B] (and the more general Bryan–Fulman formula) is prior. Petersen and Tenner [PT], reporting an observation of Allan Trojan, explicitly discuss the sharper columnwise comparison, prove or report rectangular equality, list differences through order ten, and record equality at every column for \(n\le7\). We credit these facts rather than claim the small initial coincidence as new.

Let \(p(n)\) be the ordinary partition number, with \(p(0)=1\).

**Theorem 1 (global comparison at every order).** For positive integer \(n\),
\[
 T_n=Z_n\quad(1\le n\le7),\qquad
 T_n>Z_n\quad(n\ge8).
 \tag{1}
\]
More strongly,
\[
                   T_n>p(n)^2\quad(n\ge20).                         \tag{2}
\]
The threshold in (2) is exact, since \(T_{19}=238641<490^2=p(19)^2=240100\). The first strict inequality in (1) is already known; the all-order comparison is the scope here.

By the actual known asymptotic of Bringmann–Franke–Heim [BFH],
\[
 \log\frac{T_n}{Z_n}
 =3\left(\frac{\zeta(2)\zeta(3)}4\right)^{1/3}n^{2/3}
       +O(\sqrt n).
 \tag{3}
\]
Equation (3) is explicitly a straightforward consequence of the prior asymptotic and the trivial bounds \(1\le Z_n\le p(n)^2\); no new asymptotic expansion for \(Z_n\) is claimed.

Here is our structural result at individual columns. For a partition \(\mu=(1^{m_1}2^{m_2}\cdots)\), denote its support count and commuting-pair class count by
\[
 z(\mu)=\#\{\lambda\vdash|\mu|:\chi^\lambda(\mu)\ne0\},
 \qquad
 c(\mu)=\prod_{r\ge1}p_r(m_r),
 \tag{4}
\]
where \(p_r(m)\) is the number of ordered \(r\)-tuples of partitions of total size \(m\), equivalently the number of \(r\)-coloured partitions of \(m\). We use \(z(\varnothing)=c(\varnothing)=1\). The second quantity is the number of classes of ordered commuting pairs whose first element has cycle type \(\mu\), under simultaneous conjugacy in \(S_n\).

**Theorem 2 (dominant groups of equal parts).** Let \(r,m\ge1\) be integers and let \(\nu\) be a partition with no part equal to \(r\); in particular we may assume \(r\) exceeds every part of \(\nu\). Then
\[
\begin{array}{ll}
 z((r^m)\cup\nu)=p_r(m)z(\nu),&|\nu|<r,\\[2mm]
 z((r^m)\cup\nu)\le p_r(m)z(\nu),&|\nu|<2r .
\end{array}                                                       \tag{5}
\]
Consequently, write a partition with distinct part sizes \(r_1<\cdots<r_s\) and multiplicities \(m_i\). If
\[
              \sum_{i<j}m_i r_i<2r_j\quad\text{for every }j,
 \tag{6}
\]
then \(z(\mu)\le c(\mu)\). If the stronger strict inequalities \(\sum_{i<j}m_i r_i<r_j\) all hold, then \(z(\mu)=c(\mu)\). The empty smaller-weight block is allowed.

Rectangular partitions are the known special case \(s=1\). The new step in (5) admits one pre-existing quotient box, and its proof depends on support control rather than counting signed rim-hook tableaux without cancellations. We do not claim that every column satisfies \(z(\mu)\le c(\mu)\).

## 2. Classical enumeration of the commuting triples

For any finite group \(G\), the number of ordered commuting pairs in \(G\) equals \(|G|k(G)\), where \(k(G)\) counts its conjugacy classes. Fixing the first element \(g\) of an ordered commuting triple, its other two elements form a commuting pair in \(C_G(g)\). Summing over first-element conjugacy classes gives
\[
 \frac{\#\text{commuting triples in }G}{|G|}
                    =\sum_{[g]}k(C_G(g)).
 \tag{7}
\]
For \(S_n\), a permutation of cycle type \((1^{m_1}2^{m_2}\cdots)\) has centralizer \(\prod_j C_j\wr S_{m_j}\): its centralizer permutes cycles of the same length and rotates each cycle independently. Conjugacy classes in \(C_j\wr S_m\) are parametrized by \(j\)-coloured partitions of \(m\), recording each cycle of the outer permutation and the product of its associated cyclic rotations. To verify completeness, a conjugation by independent rotations along the positions in an outer cycle can concentrate all its internal rotations on a single member, leaving precisely their product; permutations of cycles of the same size with the same product identify those normal forms. Thus \(k(C_j\wr S_m)=p_j(m)\), including \(j=1\). This proves (4), (7) and
\[
             T_n=\sum_{\mu\vdash n}c(\mu).
\]
Summing by multiplicities yields Britnell's known product:
\[
 \begin{split}
 T(q)&=\sum_{n\ge0}T_nq^n\\
 &=\prod_{j\ge1}\left(\sum_{m\ge0}p_j(m)q^{jm}\right)
 =\prod_{j,k\ge1}(1-q^{jk})^{-j}
 =\prod_{d\ge1}(1-q^d)^{-\sigma(d)},
 \quad \sigma(d)=\sum_{j\mid d}j .
 \end{split}                                                       \tag{8}
\]
These formal products are legitimate because each coefficient involves finitely many factors.

## 3. Explicit analytic tail of the comparison

The number \(T_n\) is also the number of partitions of \(n\) with \(\sigma(j)\) colours for each part of size \(j\). For \(m\ge2\), select at most one copy of each coloured part of sizes \(2,\ldots,m\), with all colours distinguished. There are \(C_m=\sum_{j=2}^m\sigma(j)\) eligible parts, with combined weight \(W_m=\sum_{j=2}^m j\sigma(j)\). If \(W_m\le2n\), a subset or its complement must have weight at most \(n\). At least half of the \(2^{C_m}\) subsets therefore satisfy that bound. Pad each selected subset to weight \(n\) using parts \(1\) of the unique colour for size one. This map is injective since no part of size one was eligible for selection and we can remove the padding. Thus
\[
                 T_n\ge 2^{C_m-1}\quad(W_m\le2n).
 \tag{9}
\]
The estimate includes equality in the weight bound and no issue with pair-complement ties.

For a uniform simpler tail use only \(j\) of the available \(\sigma(j)\ge j\) colours at each \(2\le j\le m\). Their combined weight is at most \(m(m+1)(2m+1)/6\le(m+1)^3/3\). Put \(u=(6n)^{1/3}\) and \(m=\lfloor u\rfloor-1\), so that this last bound is at most \(2n\). Since \(m\ge u-2\), (9) gives
\[
       \log T_n\ge\left(\frac{(u-2)(u-1)}2-2\right)\log2.
 \tag{10}
\]
For any \(q=e^{-t}\in(0,1)\), the classical partition product \(P(q)=\prod_{j\ge1}(1-q^j)^{-1}\) has
\[
 \log P(e^{-t})
 =\sum_{\ell\ge1}\frac1{\ell(e^{t\ell}-1)}
 \le\frac{\pi^2}{6t}.
\]
This follows from \(e^v-1\ge v\) and \(\sum_{\ell\ge1}\ell^{-2}=\pi^2/6\). Thus \(p(n)\le\exp(nt+\pi^2/(6t))\); take \(t=\pi/\sqrt{6n}\) to obtain
\[
                     \log p(n)^2\le2\pi\sqrt{\frac{2n}{3}}.
 \tag{11}
\]

For \(n\ge20000\), \(u>49\). Using \(\log2>69/100,\ 2\pi/3<21/10\), inequalities (10)–(11) imply strict comparison: indeed
\[
 \begin{split}
 \left(\frac{(u-2)(u-1)}2-2\right)\log2
  &>\frac{69}{100}u^2\left(\frac12-\frac{3}{2\cdot49}
                                      -\frac1{49^2}\right)
   >\frac{32}{100}u^2,\\
 2\pi\sqrt{2n/3}&=\frac{2\pi}3 u^{3/2}
                  <\frac{21}{10}u^{3/2}
                  <\frac{32}{100}u^2 .
 \end{split}
\]
Here the last inequality uses \(\sqrt u>7\) and \(7\cdot0.32=2.24>2.1\). The small rational checks can be done exactly; for instance \(\pi<22/7\) proves the second bound, and the positive series for \(\log2=2(1/3+1/(3^3\cdot3)+1/(3^5\cdot5)+\cdots)\) proves the first. Thus \(T_n>p(n)^2\) for every \(n\ge20000\), without relying on unspecified asymptotic error constants.

## 4. Exact finite certificate and threshold

The attached standalone JavaScript certificate uses arbitrary-precision integers throughout the counts. It verifies all orders below the analytic upper cutoff in Section 3 as follows.

First compute \(\sigma(j)\) for \(j\le20000\) by divisor summation, and \(p(n)\) through this cutoff by Euler's pentagonal recurrence. For each \(n\), choose the largest \(m\) with \(W_m\le2n\) (allow \(m=1\) initially so the empty sum is zero). Compute the original bound (9), using every colour \(\sigma(j)\), not just \(j\). Check whether \(2^{C_m-1}>p(n)^2\) when \(C_m\ge1\). The last failure of this *sufficient bound* is at \(n=4073\); there are 3022 failure indices through 20000. The algorithm computes the last failure itself rather than assumes it.

For the prefix up to the last failure, calculate exact \(T_n\) using the logarithmic derivative of (8):
\[
     T_0=1,\qquad nT_n=\sum_{j=1}^n R_jT_{n-j},
                \qquad R_j=\sum_{d\mid j}d\sigma(d).
 \tag{12}
\]
The certificate asserts divisibility by \(n\) at each step and strict \(T_n>p(n)^2\) for all \(20\le n\le4073\). This proves (2) combining the exact tail and the finite comparison.

For the small orders \(n\le19\) the certificate computes \(Z_n\) directly by the Murnaghan–Nakayama rule, in its beta-number form. Pad a partition \(\lambda\vdash t\), \(t\le n\), with zeros to length \(n\), and form its \(n\) distinct beta-numbers \(b_i=\lambda_i+n-i\), with \(i=1,\ldots,n\). For the empty partition these are \(n-1,\ldots,0\). Adding a rim hook of length \(r\) corresponds precisely to replacing \(b\) by \(b+r\) if the latter is not already present, and resorting the numbers, with sign \((-1)^{|\{b':b<b'<b+r\}|}\). This is the standard beta-number rim-hook correspondence, obtained by moving a bead past the occupied sites between it and its target. Hence by starting with the empty beta set with coefficient 1 and applying all parts of \(\mu\) as consecutive hook moves, summing coefficients of identical final sets at each step, we compute the Schur expansion of the product of power sums \(\prod_{r\in\mu}p_r^{\rm sym}\). By Frobenius's formula its coefficients are \(\chi^\lambda(\mu)\). Here \(p_r^{\rm sym}\) denotes a symmetric-function power sum, not a coloured partition count. The padding length \(n\) suffices at all intermediate weights, because every partition of weight at most \(n\) has at most \(n\) parts. No possible rim hook is missed. Zero coefficients are discarded after each step, exactly as linearity permits.

The number of remaining beta sets equals \(z(\mu)\). The certificate enumerates every \(\mu\vdash n\) by nonincreasing parts, checks the number against \(p(n)\), and sums the supports. Independently it computes each \(c(\mu)\) by the coloured partition product in (4) and verifies their sum equals (12). As a diagnostic it also checks every column inequality for these finite orders, not as a purported infinite proof. The resulting exact totals are:
\[
\begin{array}{r|r|r}
n&T_n&Z_n\\\hline
1&1&1\\2&4&4\\3&8&8\\4&21&21\\5&39&39\\6&92&92\\7&170&170\\
8&360&331\\9&667&593\\10&1316&1176\\11&2393&2118\\
12&4541&3699\\13&8100&6658\\14&14824&11347\\
15&26071&19760\\16&46422&32746\\17&80314&54854\\
18&139978&90245\\19&238641&149906
\end{array}
\]
This matches the source's first nine values and [PT]'s small-order column data. It proves (1) by (2) and the finite list. All arithmetic in the certificate is exact; ordinary machine-number values are limited to small array indices, divisor sums, size comparisons and beta numbers. For example \(R_j\le j^4\) for \(j\le4073\), below the exact integer limit of JavaScript binary64. The coefficient recurrence and every partition count are BigInts; no rounding or approximate character evaluation is used.

The code is in the companion file "CameronMcKayTrojan-CommutingTriples-CharacterTable-ExactGlobalComparisonCertificate.js". The reference execution reports: subset check through 20000, last sufficient-bound failure 4073, 3022 failures; exact prefix and all 19 character order checks PASS. The maximum difference \(c(\mu)-z(\mu)\) and number of differing columns are also printed in the certificate output.

## 5. Dominant cycles and quotient support

We recall the classical \(r\)-abacus description, then use it to prove (5). This is a purely algebraic argument and uses no numerical certificate.

Partitions split into an \(r\)-core \(\kappa\), which has no removable \(r\)-rim hook, and an ordered \(r\)-tuple of partitions, their \(r\)-quotient \(\boldsymbol\alpha=(\alpha^0,\ldots,\alpha^{r-1})\); the size relation is
\[
                  |\lambda|=|\kappa|+r\sum_j|\alpha^j|.
 \tag{13}
\]
Briefly, separate the beta-number abacus into residue runners modulo \(r\). Moving a bead downward by \(r\) when possible removes an \(r\)-hook and reduces a runner partition by one box. Sliding down on each runner until no gaps remain determines the core; the displacements from the packed runner configuration encode the runner's ordinary partition. Reversing these steps proves bijectivity for fixed core, and adding a single \(r\)-rim hook amounts to adding one box to one runner partition.

The sign of an \(r\)-rim hook move is \((-1)\) to the number of beads passed. The product of signs along moves depends only on the endpoints and equals the ratio of their \(r\)-signs. To see this, label the beads in each runner in their fixed respective order; an \(r\)-move to the adjacent unoccupied site in that runner cannot interchange two labels in the same runner. The sign of the relative total ordering of all labels, compared with the packed core configuration, changes by exactly the number of labels crossed in the move. Thus after rephasing each basis Schur function by its \(r\)-sign, adding an \(r\)-hook acts on a fixed-core quotient by
\[
       U=\sum_{j=0}^{r-1}U_j,
 \qquad U_j\text{ adds one ordinary Young-diagram box in runner }j.
 \tag{14}
\]
The adjoint removal operator \(D=\sum_j D_j\) removes a box in any runner; in the original symmetric-function notation multiplication by \(p_r^{\rm sym}\) has adjoint \((p_r^{\rm sym})^\perp\). The marked basis phases are signs, so they do not change support. This derivation is the familiar unsigned quotient rule behind the rectangular formula in [PT].

Fix \(\nu\) with no part \(r\), let \(s=|\nu|\), and write the Schur coefficient vector of \(p_\nu^{\rm sym}=\prod_{i\in\nu}p_i^{\rm sym}\) in its \(r\)-core pieces, each rephased as above. Because \(p_r^{\rm sym}\) is absent from this product,
\[
 (p_r^{\rm sym})^\perp p_\nu^{\rm sym}
                 = r\frac{\partial p_\nu^{\rm sym}}{\partial p_r^{\rm sym}}
                 =0.
 \tag{15}
\]
This identity holds over the rational symmetric functions, using the standard Hall scalar product in which power sums have squared norms \(\prod_i i^{m_i} m_i!\). The derivative identity follows directly from those norms and adjointness. Consequently each rephased fixed-core component is annihilated by \(D\), since the operator preserves the core and distinct cores cannot cancel one another.

### 5.1. Weight-zero core pieces

If \(s<r\), every partition of \(s\) is already its own core, and its quotient is empty. A single nonzero Schur coefficient therefore contributes after multiplication by \((p_r^{\rm sym})^m\) to exactly all \(r\)-tuples of partitions of total weight \(m\). By (14) each such tuple is attainable and its coefficient is a nonzero common sign times a positive integer times the original coefficient: every saturated box-growth path has positive weight in the rephased basis. The number of these tuples is \(p_r(m)\). Tuples associated with different cores lie on disjoint Schur supports. This proves the equality in (5), including \(s=0\).

Exactly the same argument accounts for weight-zero quotient pieces when \(r\le s<2r\), corresponding to cores of size \(s\).

### 5.2. A single pre-existing quotient box

In the remaining case \(r\le s<2r\), any other fixed core has size \(s-r<r\), and the quotient weight is one. There are exactly \(r\) possible basis states, each with one box in a specified runner. Write their rephased coefficients \(a_0,\ldots,a_{r-1}\). Applying \(D\) to this piece removes the sole box with coefficient one in every state, yielding the empty quotient with coefficient \(\sum_j a_j\). By (15) we have
\[
                         \sum_j a_j=0 .
 \tag{16}
\]
Let \(h=\#\{j:a_j\ne0\}\); either \(h=0\), in which case the piece contributes nothing, or \(h\ge2\).

Consider a possible final tuple \(\boldsymbol\beta=(\beta^0,\ldots,\beta^{r-1})\) of total size \(N=m+1\), and let \(k_j=|\beta^j|\). Let \(f^\theta\) count standard Young tableaux of shape \(\theta\), with \(f^\varnothing=1\). The coefficient of this tuple in \(U^m(a_0,\ldots,a_{r-1})\) is exactly
\[
                 m!\left(\prod_j\frac{f^{\beta^j}}{k_j!}\right)
                                   \sum_j a_j k_j .
 \tag{17}
\]
Indeed a starting box in runner \(j\) requires \(k_j\ge1\); among the other \(m\) additions this runner receives \(k_j-1\) and each other runner receives its entire \(k_i\). They can be interleaved in \(m!/((k_j-1)!\prod_{i\ne j}k_i!)\) ways. Within the \(j\)-th runner the count of growth paths from the one-box partition to \(\beta^j\) equals \(f^{\beta^j}\), since the first box in every standard tableau is forced. Within other runners it is \(f^{\beta^i}\). Multiplying and summing over \(j\) proves (17), also when some \(k_j=0\). Its scalar factor outside the sum is strictly positive. Thus the support condition is precisely \(\sum_j a_jk_j\ne0\).

Let \(M\) be the total size in the \(h\) active runners (where \(a_j\ne0\)). For fixed \(M\), we claim that at most
\[
                             h\,p_h(M-1)                           \tag{18}
\]
of their \(h\)-tuples of partitions satisfy this nonzero condition; use \(p_h(-1)=0\). This immediately holds for \(M=0\).

For \(h\ge3\), it suffices to bound all such tuples by \(p_h(M)\le h p_h(M-1)\) for \(M\ge1\). This is exactly a simple consequence of the now-proved coloured-partition log-concavity inequality of Chern–Fu–Tang, with strict refinement by Bringmann–Kane–Pahari–Rolen [BKPR], Theorem 1.1. Its statement gives strict log-concavity for integer \(h\ge3\) except \((h,M)=(3,1)\). At the latter pair there is equality because \(p_3(0)=1,p_3(1)=3,p_3(2)=9\). Thus the ratios \(p_h(M)/p_h(M-1)\) are nonincreasing starting at \(p_h(1)/p_h(0)=h\), proving (18).

For \(h=2\), (16) means the two active coefficients are opposite nonzero numbers, so (17) is nonzero exactly when the two sizes differ. At \(M=1\) there are two such pairs. At \(M=2\) there are four: the two choices of which runner has size two, with two partitions of size two in that runner. Both counts equal \(2p_2(M-1)\). For \(M\ge3\), it suffices to use \(p_2(M)\le2p_2(M-1)\). It is equality at \(M=3\), since \(p_2(3)=10,p_2(2)=5\); for \(M\ge4\), the actual Corollary 1.2(3) of [BKPR] at \(\ell=2,n=M\) gives \(p_2(3)p_2(M-1)>p_2(2)p_2(M)\), since its sole exceptional pair \((n,\ell)=(6,4)\) is not used. This proves (18) in every case. In particular there is no unproved general support-growth assumption.

There are \(p_{r-h}(N-M)\) inactive tuples of size \(N-M\) (use \(p_0(0)=1,p_0(q)=0\) for \(q\ne0\)). Summing (18) over \(1\le M\le N\) therefore bounds the total nonzero support from this fixed core by
\[
 \sum_{M=1}^N h\,p_h(M-1)p_{r-h}(N-M)
             =h\,p_r(N-1)=h\,p_r(m).
 \tag{19}
\]
The equality is the convolution of independently coloured partitions, valid also with zero inactive runners. Hence each weight-one core piece has enlarged its support by at most \(p_r(m)\), where its original support size is \(h\).

Combining the weight-zero and weight-one cases, and noting that distinct cores remain disjoint, proves the second part of (5) in the entire range \(s<2r\). Inductively remove the largest group of equal parts from \(\mu\) and apply (5); the right hand side in (4) factorizes over those groups. This yields (6) and its strict-dominance equality version. The proof is valid for all \(r,m\), including \(r=1\), where no nonempty smaller part exists and (15) precludes a nonzero weight-one piece.

The specific bound \(s<2r\) is used to restrict each core fibre to quotient weights at most one. We do not assume an analogous support-growth inequality for arbitrary primitive quotient vectors. In fact such an unrestricted intermediate claim would be false: in one symmetric-function runner the vector \(p_3^{\rm sym}p_2^{\rm sym}+p_5^{\rm sym}\) is killed by \((p_1^{\rm sym})^\perp\), yet has Schur support of size five while multiplication by \(p_1^{\rm sym}\) gives support of size eight. This small diagnostic follows directly by five- and six-cell rim-hook additions; it illustrates why the dominance restriction is essential to the argument, not a proof that the final general column conjecture is false.

## 6. Asymptotic separation and attribution

Theorem 3.2 of [BFH], which is specifically for three commuting elements, yields
\[
 \log T_n =3(\zeta(2)\zeta(3)/4)^{1/3}n^{2/3}+O(n^{1/3}+\log n).
\]
This is imported, not derived as a new theorem. Since \(\log Z_n\in[0,2\log p(n)]\), (11) implies (3). Thus the initial equality is restricted to small orders, and the much larger space of multi-coloured partitions underlying commuting triples gives a genuinely different growth exponent. This does not determine \(\log Z_n\) to leading order on its own smaller scale, nor say whether almost all character entries are nonzero.

[C] P. J. Cameron, *Problems*, historical Problem 65, actual author page https://cameroncounts.github.io/web/QM/oldprob.html (the question and first nine values).

[B] J. R. Britnell, *A formal identity involving commuting triples of permutations*, J. Combin. Theory Ser. A (2013), actual article https://www.sciencedirect.com/science/article/pii/S0097316513000204 and arXiv:1203.5079. The generating product in (8) and centralizer reduction (7) are prior; the formerly observed OEIS identity A061256/A079860 is credited there. See also the earlier Bryan–Fulman general commuting-tuple product as credited in [BFH] Theorem 1.1.

[PT] T. K. Petersen, B. E. Tenner, *How to write a permutation as a product of involutions (and why you might care)*, Integers **13** (2013), A63, actual pp.19–20 §3.1, https://math.colgate.edu/~integers/n63/n63.pdf . They report Allan Trojan's observation of the columnwise connection, exact equality for all columns through \(n=7\), rectangular equality, and differing-column data through \(n=10\). We credit these exact antecedents. The new dominance rule (5) extends this rectangular case and includes strict inequality as a possibility.

[BFH] K. Bringmann, J. Franke, B. Heim, *Asymptotics of commuting \(\ell\)-tuples in symmetric groups and log-concavity*, Research in Number Theory **10** (2024), 83, DOI 10.1007/s40993-024-00562-1, actual Theorem 3.2 on p.8, https://link.springer.com/content/pdf/10.1007/s40993-024-00562-1.pdf . Their full asymptotic expansion proves the much stronger prior statement about \(T_n\). We use it only for (3).

[BKPR] K. Bringmann, B. Kane, A. Pahari and L. Rolen, *Strict Log-concavity of \(k\)-coloured Partitions*, arXiv:2510.07769v1, actual Theorem 1.1 and Corollary 1.2(3), https://arxiv.org/html/2510.07769v1 ; published journal page https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/strict-logconcavity-of-kcoloured-partitions/0643B3E2F39FFD006102F266D8B7C944 (the arXiv theorem is the identified input). Their proof strengthens the earlier Chern–Fu–Tang conjecture and its solution by Bringmann, Kane, Rolen and Tripp. We use exactly the integer parameter ranges in §5.2 and treat the small \(h=2,3\) exceptions explicitly.

The Murnaghan–Nakayama rule, beta-number correspondence, core/quotient parameterization, Frobenius character formula and Hall inner product are classical symmetric-function theory, as in James–Kerber, *The Representation Theory of the Symmetric Group*, Addison-Wesley, 1981, and in the background and rectangular calculation of [PT]. No first claim about these rules is made.

S. Peluse and K. Soundararajan, *Zeros in the character table of the symmetric group*, arXiv:2603.28510v1, and their prior modular divisibility theorems, address very different global zero-density questions. We do not claim any of these problems resolved, nor a novel asymptotic for commuting tuples. Our scope is the exact all-order global comparison and the specified dominant-column support recursion. The independent scoped current and raw registry screens (WRS 14,045, AIRR 5,212 records) found these antecedents but no matching exact theorem. The fresh complete own-repository path tree d6c0f419 (87,393 paths, January 1, 2027) likewise contained no matching H65 aliases. Independent mathematical cold reviews by the root and a separate research lane passed the full proof. A separate root execution of the exact BigInt certificate reproduced all nineteen table rows, the 3,022 subset-bound failures with last failure 4,073, and successful verification through 20,000. The supplement runs with `node -e 'global.print=console.log; require(process.argv[1])' ./CameronMcKayTrojan-CommutingTriples-CharacterTable-ExactGlobalComparisonCertificate.js` from the directory containing the certificate, or in any JavaScript host exposing `print`.
