# The all-dimensional typical primitive-point density law for the Erdős–Chalk–Moser lattice boxes

Blake Stone — January 1, 2027

## Abstract

In the closing footnote of his 1958 Chalk–Moser coprimality paper, Erdős credits Moser with the independent uniform density theorem and its higher-dimensional analogue. Extending our two-dimensional exact adversarial density profile to every fixed dimension \(d\ge2\), we give the complete typical phase for the fraction of primitive points in lattice boxes whose first starting coordinate \(x\) is sampled in natural density and whose other \(d-1\) coordinates are arbitrary integers at least \(x\). If the common side is \(k\) and \(k^{d-1}/\log\log x\to c\), the complete interval of asymptotically attainable densities is
\[
 \left[\mathbf E(V_d-1/c)_+,\,\zeta(d)^{-1}\right],
 \qquad
 V_d=\prod_p(1-p^{-(d-1)})^{B_p},
 \quad \Pr(B_p=1)=1/p
\]
with independent Bernoulli indicators. The minimum profile is valid simultaneously for all side lengths \(k\). The exact typical scale for the appearance of a primitive point is \((\log\log x)^{1/(d-1)}\), and the uniform density conclusion holds exactly when the side is large compared with this scale. We also identify its onset constant and the analogous rectangular-box profile. We do not settle the all-first-coordinates worst-case growth rate.

## 1. Historical source and precise statement

The actual rendered [primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf#page=4), printed p.8 of P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin 1(1) (1958), pp.5–8, DOI [10.4153/CMB-1958-002-9](https://doi.org/10.4153/CMB-1958-002-9), ends with the footnote that L. Moser independently obtained the theorem and its generalization to an \(m\)-dimensional lattice. The theorem on printed pp.7–8 is the asymptotic \(6k^2/\pi^2\) coprime pairs in a two-coordinate square starting at \((x,y)\), uniformly over \(y>x>0\), if \(k/(\log x/\log\log x)\to\infty\). It also discusses necessary worst-case growth, of at least square-root order there. Our previous manuscript [2] determines the entire typical-first-coordinate two-dimensional density profile, including all attainable densities, and leaves the worst-case question open. The present extension treats the corresponding density model and existence scale in every fixed dimension. We explicitly credit the historical higher-dimensional antecedent and do not ascribe the exact typical phase to it without evidence.

Fix \(d\ge2\), put \(r=d-1\), and let positive integers \(a,b_1,\ldots,b_r\) be the side lengths in a box. Set \(B=\prod_{j=1}^r b_j\). For positive integer \(x\) and arbitrary \(\mathbf y=(y_1,\ldots,y_r)\in\mathbb Z^r\) with \(y_j\ge x\), define
\[
 N_{a,\mathbf b}(x,\mathbf y)=
 \#\{(i,j_1,\ldots,j_r):0\le i<a,\ 0\le j_\ell<b_\ell,\
       \gcd(x+i,y_1+j_1,\ldots,y_r+j_r)=1\},
\]
\[
 \mathcal S_{a,\mathbf b}(x)
 =\{N_{a,\mathbf b}(x,\mathbf y)/(aB):\mathbf y\in\mathbb Z^r,\ y_j\ge x\}.
\tag{1}
\]
This is a finite nonempty set. We use \(\mathcal S_k^{(d)}(x)\) for the cube of side \(k\), and \(m_k^{(d)}(x)=\min\mathcal S_k^{(d)}(x)\). The gcd means simultaneous primitivity, not pairwise coprimality. The coordinates of \(\mathbf y\) may be independently arbitrarily large.

Let \(B_p\), indexed by primes, be independent Bernoulli random variables with success probability \(1/p\). Define
\[
 V_d=\prod_p(1-p^{-r})^{B_p},\qquad
 \mu_d=\mathbf E V_d=1/\zeta(d),\qquad
 F_d(c)=\mathbf E(V_d-c^{-1})_+ \quad(c>0),\qquad F_d(0)=0.
\tag{2}
\]
The product is strictly positive almost surely; for \(r\ge2\) it is bounded below by the positive deterministic product over all primes. We use \(d_H\) for Hausdorff distance of nonempty compact subsets of \(\mathbb R\).

**Theorem 1.** For \(X\) sufficiently large sample \(x\) uniformly among integers in \((X,2X]\), with \(L=\log\log X\) and \(K=L^{1/r}\). Except with probability \(O_d(L^{-1/4})\), one has simultaneously
\[
 \sup_{k\ge1}|m_k^{(d)}(x)-F_d(k^r/L)|
                 =O_d((\log L)^{-r}).
\tag{3}
\]
For any fixed \(\delta>0\), except with probability of the same order, 
\[
 \sup_{k\ge\delta K}
 d_H\left(\mathcal S_k^{(d)}(x),[F_d(k^r/L),\mu_d]\right)
             =O_{d,\delta}((\log L)^{-r}).
\tag{4}
\]
More generally, for each fixed \(0<\delta<C<\infty\), simultaneously for all boxes with
\(\delta K\le a,b_1,\ldots,b_r\le CK\), except with the same exceptional probability,
\[
 d_H\left(\mathcal S_{a,\mathbf b}(x),[F_d(B/L),\mu_d]\right)
                 =O_{d,\delta,C}((\log L)^{-r}).
\tag{5}
\]
Thus the cross-sectional volume \(B\) of the adversarial coordinates determines the leading profile, independent of the first-coordinate height in this regime. The assertions hold in natural-density probability with \(L\) replaced by \(\log\log x\).

**Theorem 2.** Let \(f_d(x)\) be the least \(k\ge1\) such that every \(\mathbf y\) as above yields at least one primitive point in the cube. Then
\[
 \frac{f_d(x)}{(\log\log x)^{1/r}}\longrightarrow1
       \quad\text{in natural density}.
\tag{6}
\]
For any \(k=k(x)\) with positive integer values,
\[
 \sup_{\mathbf y:\,y_j\ge x}\left|N_{k,(k,\ldots,k)}(x,\mathbf y)/k^d-\mu_d\right|\longrightarrow0
 \quad\Longleftrightarrow\quad
 k(x)/(\log\log x)^{1/r}\longrightarrow\infty
\tag{7}
\]
in natural density. No restriction is imposed on the growth of the chosen side lengths. The profile is zero exactly for \(c\le1\), continuous and strictly increasing for \(c>1\), with
\[
 F_d(c)\sim \frac{r e^{-\gamma}(c-1)}{\log(1/(c-1))}\quad(c\downarrow1),
 \qquad F_d(c)=\mu_d-c^{-1}+o(c^{-1})\quad(c\to\infty).
\tag{8}
\]
For each fixed \(0<\rho<\mu_d\), the least side \(h_{d,\rho}(x)\) guaranteeing primitive-point density at least \(\rho\) for every \(\mathbf y\) obeys
\[
 h_{d,\rho}(x)/(\log\log x)^{1/r}\longrightarrow c_\rho^{1/r},
 \qquad F_d(c_\rho)=\rho,\ c_\rho>1
\tag{9}
\]
in natural density. Here (9) is not a claim of monotonicity of the normalized finite minimum.

## 2. Exact conditional count spectrum in any finite box

Put \(q=\max(a,b_1,\ldots,b_r)\), \(P_q=\prod_{p\le q}p\). Fix all small-prime residue classes \(\mathbf u=(u_1,\ldots,u_r)\bmod P_q\) for \(\mathbf y\). For row \(i\), define its surviving column tuples
\[
 \mathcal C_i(\mathbf u)=
 \{(j_1,\ldots,j_r):0\le j_\ell<b_\ell,\ 
      \text{no }p\le q\text{ divides }x+i\text{ and all }u_\ell+j_\ell\},
 \qquad C_i=|\mathcal C_i|,\quad D_i=\omega_{>q}(x+i).
\tag{10}
\]
If \(q=1\), the empty primorial is interpreted as 1. We claim that, conditional on this complete residue assignment, the numerators in (1) are exactly the consecutive integers
\[
 \left[\sum_{i<a}(C_i-D_i)_+,\,\sum_{i<a}C_i\right].
\tag{11}
\]
Indeed a prime \(p>q\) divides at most one first-coordinate row number, and for any choice of the \(r\) starting coordinates it eliminates at most one column tuple there: each residue \(-y_\ell\bmod p\) hits at most one of \(0,\ldots,b_\ell-1\). Therefore each row loses at most \(\min(C_i,D_i)\) previously surviving cells.

Conversely select a desired number \(e_i\le\min(C_i,D_i)\) of distinct cells in that row, assign them different primes \(p>q\) dividing the row, and for each assigned tuple \(\mathbf j\) require \(y_\ell\equiv-j_\ell\bmod p\) in every coordinate. For an unused such prime require, for example, \(y_1\bmod p\) to avoid all \(b_1\) residues \(-j_1\); there is an available residue since \(p>b_1\). The other coordinates may be chosen arbitrarily for that prime. The primes used in different rows are disjoint, and none divides \(P_q\). Apply the ordinary finite CRT separately in each coordinate to obtain all these simultaneous assignments. Every coordinate can be raised independently to be at least \(x\) by adding multiples of the full modulus. Thus exactly the selected cells disappear. Varying each integer \(e_i\) over its entire interval gives every integer sum in (11). This proves the conditional spectrum, including periodic attainment; overlap of covers by small primes was already taken into account in the definition of the survivors.

## 3. Deterministic approximation of the interval

For \(2\le z\le q\), write
\[
 v_{d,z}(n)=\prod_{\substack{p\le z\\p\mid n}}(1-p^{-r}),\qquad
 V_{d,z}=\prod_{p\le z}(1-p^{-r})^{B_p},\qquad
 P_z=\prod_{p\le z}p.
\]
In (10) retain only primes at most \(z\), and denote the new survivor count by \(C_i^{(z)}\ge C_i\). For every fixed row and every residue assignment \(\mathbf u\),
\[
 |C_i^{(z)}/B-v_{d,z}(x+i)|\le \sum_{\ell=1}^r P_z/b_\ell .
\tag{12}
\]
To see this, sample the vector \(\mathbf j\) uniformly among all column tuples. Each component reduced modulo \(P_z\) differs in total variation from uniform by at most \(P_z/b_\ell\), from counts in full periods and a final incomplete period. The product laws differ in total variation by at most the sum of their component bounds, as follows by replacing the coordinates one at a time and using the triangle inequality. With independent uniform residues, CRT across primes and coordinates gives probability \(p^{-r}\) for the forbidden all-coordinate residue at each prime dividing the row; these events are independent across primes. The mean survival probability is exactly \(v_{d,z}(x+i)\), proving (12).

For every measurable \(G:[0,1]\to[0,1]\), one-dimensional period averaging in \(i\) gives
\[
 \left|\frac1a\sum_{i<a}G(v_{d,z}(x+i))-\mathbf E G(V_{d,z})\right|\le P_z/a.
\tag{13}
\]
This uses the same CRT independent residue indicators in a complete period.

Write \(a_0=a\) and \(a_j=b_j\) for \(1\le j\le r\). A prime \(z<p\le q\) covers at most \(\prod_{j=0}^r(a_j/p+1)\) cells in the entire box. Hence
\[
 0\le \frac1{aB}\sum_{i<a}(C_i^{(z)}-C_i)
 \le E(z):=\sum_{z<p\le q}\prod_{j=0}^r(1/p+1/a_j).
\tag{14}
\]
For a cube this is at most \(2^d\sum_{p>z}p^{-d}\ll_d z^{-r}\), since \(1/k\le1/p\) whenever \(p\le k=q\). More generally if \(a_j\in[\delta K,CK]\), then \(1/a_j\le(C/\delta)/q\le(C/\delta)/p\), and (14) is \(O_{d,\delta,C}(z^{-r})\). All bounds are deterministic and uniform over \(\mathbf u\).

By \(\sum_p \mathbf E(B_p p^{-r})=\sum_p p^{-d}<\infty\), almost surely \(V_d\) exists and is positive. Moreover,
\[
 \mathbf E(V_{d,z}-V_d)\le\sum_{p>z}p^{-d}\ll_d z^{-r},\qquad
 \mathbf E V_d=\prod_p(1-p^{-d})=\mu_d
\tag{15}
\]
by finite-product expectation, the elementary \(1-\prod(1-t_j)\le\sum t_j\), and bounded convergence. 

Let \(A_\mathbf u,Z_\mathbf u\) denote the two endpoints in (11) divided by \(aB\). The positive-part Lipschitz inequality, (12)–(15), and use of \(G(t)=(t-U/B)_+\) in (13) give for every \(U>0\)
\[
 \begin{split}
 |A_\mathbf u-F_d(B/U)|
 &\le P_z(1/a+\textstyle\sum_\ell1/b_\ell)+E(z)+O_d(z^{-r})
       +(aB)^{-1}\sum_{i<a}|D_i-U|,\\
 |Z_\mathbf u-\mu_d|
 &\le P_z(1/a+\textstyle\sum_\ell1/b_\ell)+E(z)+O_d(z^{-r}).
 \end{split}
\tag{16}
\]
These errors are uniform over small-prime residues and their optimization. At least one such conditional interval with complete grid mesh \(1/(aB)\) occurs, and all such endpoints obey the same estimates. Consequently the Hausdorff distance between the full set and the interval in (16) is bounded by the largest error plus the mesh size. This derives the entire feasible-density interval, not just existence of a minimizer.

## 4. All lengths and the exact onset scale

We recall the arithmetic estimates from our two-dimensional companion [2], with their arguments, to make explicit that no new hypothesis on integers in short intervals or independent shifts is needed. For \(L=\log\log X\),
\[
 \sum_{n\le3X+3}|\omega(n)-L|\ll X\sqrt L .
\tag{17}
\]
Truncate at primes \(\le X^{1/10}\), whose count has mean \(L+O(1)\) by Mertens. Comparing the centered second moment to independent Bernoulli prime indicators costs \(O(X^{2/10}/X)\) by expansion and counting residue classes, and the independent variance is \(O(L)\). There are at most 11 further prime divisors of each integer under consideration. Cauchy–Schwarz yields (17).

For any nonnegative weights \(w_n\), among \(x\in(X,2X]\) the number for which some positive integer \(a\le X\) has \(a^{-1}\sum_{i<a}w_{x+i}>T\) is at most \(\sum_{n\le3X+3}w_n/T\). Take the smallest remaining offending start and its witnessing interval, remove all offending starts inside that interval, and continue; intervals are disjoint, and their combined length is at least the number of offending starts and at most total weight divided by \(T\). Applying this to \(w_n=|\omega(n)-L|\) and \(T=L^{3/4}\) shows that except for \(O(XL^{-1/4})\) first coordinates,
\[
 \frac1a\sum_{i<a}|\omega(x+i)-L|\le L^{3/4}
                     \quad\text{for every integer }1\le a\le X.
\tag{18}
\]
Every row interval also satisfies the deterministic estimate
\[
 \frac1a\sum_{i<a}\omega_{\le q}(x+i)
        \le\sum_{p\le q}1/p+\pi(q)/a.
\tag{19}
\]
This is just the bound \(a/p+1\) for multiples. For cubes \(k\le X\) with \(a=k,B=k^r,q=k\), (18)–(19) imply
\[
 (k^{r+1})^{-1}\sum_{i<k}|D_i-L|
       \ll (L^{3/4}+\log\log(3k)+1)/k^r.
\tag{20}
\]
For \(k>X\), use \(x+k\le3k\), \(\sum_{n\le3k}\omega(n)\ll k\log\log(3k)\) by counting prime multiples, to get the deterministic bound \(O((L+\log\log(3k))/k^r)\) in place of the right side of (20). Both bounds tend uniformly to zero over \(k\ge\delta L^{1/r}\), at rate \(O_{d,\delta}(L^{-1/4}+\log\log(3L)/L)\), since \(t\mapsto\log\log(3t)/t^r\) is eventually decreasing. For boxes in (5) with \(U=L\), (18)–(19) give the same rate with constants also depending on \(C\): here \(q/a\le C/\delta\) and \(B\asymp_{\delta,C,d} L\).

Choose \(z=c_d\log L\) with \(c_d>0\) sufficiently small that Chebyshev's bound gives \(P_z\le L^{1/(4r)}\). For \(k\ge\delta L^{1/r}\) the cutoff \(z\le k\) holds eventually, and the periodic errors in (16) are \(O_{d,\delta}(L^{-3/(4r)})\). The medium and product tail errors are \(O_{d,\delta}((\log L)^{-r})\). These dominate the smaller errors (20) and mesh \(1/k^d\) for every fixed \(d\), giving (4) and (5). They also give (3) on this range.

For tiny cubes, put \(k_0=\lfloor(L/2)^{1/r}\rfloor\). Except for probability \(O_d(L^{-1})\), every row \(x+i\) with \(0\le i<k_0\) has at least \(k_0^r\) distinct primes greater than \(k_0\). Indeed compare the centered fourth moment of the prime count truncated at \(X^{1/10}\) over the dyadic interval of \(x\) to the independent Bernoulli model. Every monomial after expansion is a congruence indicator with error \(O(1/X)\) including repeated primes; at most \(16X^{4/10}\) terms occur, so the total error is \(o(1)\). The independent fourth moment is \(O(L^2)\): singleton indices vanish and the only surviving patterns are a quadruple or two pairs. The truncated mean is \(L+O(1)\), at most 11 primes lie above the truncation, and removing primes \(\le k_0\) loses at most \(\pi(k_0)=o(L)\) by Chebyshev (since \(k_0\le L\)). Thus the failure probability for any row is \(O(L^{-2})\) by Markov, and summation over \(k_0\le L\) proves the simultaneous statement. Formula (11) now gives zero minimum for \(k_0\) and hence for every smaller initial cube by restricting the same witness \(\mathbf y\). Since \(F_d(k^r/L)=0\) there, this proves the rest of (3), taking for example \(\delta=1/4\) for the larger lengths.

For any \(0<\epsilon<1\) the identical fourth-moment argument with \(k_-=\lfloor((1-\epsilon)L)^{1/r}\rfloor\) shows that \(m_{k_-}^{(d)}(x)=0\) outside \(O_{d,\epsilon}(L^{-1})\) probability. Here the gap to the centered prime count is \(\epsilon L+o(L)\); the same Markov and union estimates hold with an \(\epsilon\)-dependent constant. On the other hand at \(k_+=\lceil((1+\epsilon)L)^{1/r}\rceil\) the limit \(F_d(1+\epsilon)>0\), as proved in Section 5, and (3) implies a positive minimum for this cube. The existence property is monotone in side length, or simply restrict the zero witness for all smaller cubes and use the positive witness size for an upper bound. This yields (6) on the dyadic sampling scale.

The passage from \(L\) to \(\log\log x\) is uniform because \(\log\log x=L+O(1/\log X)\) for \(X<x\le2X\); the two profiles differ by at most \(|L-\log\log x|/k^r\) (and by \(|L-\log\log x|/B\) for boxes). For the uniform lower cutoffs replace \(\delta\) by \(\delta/2\) if needed. Sum descending dyadic intervals below a given large endpoint, treating finitely many initial values as negligible, to obtain the natural-density forms of (3)–(6). No all-\(x\) assertion is made.

## 5. Profile asymptotics and inversion

Put \(W_d=1-V_d\). For \(s\downarrow0\), the event \(W_d<s\) requires every \(B_p=0\) with \(p\le s^{-1/r}\), because one such prime would force \(W_d\ge p^{-r}\ge s\). Conversely, condition on that absence event. The remaining Bernoulli indicators are independent and unchanged, so
\[
 \mathbf E[W_d\mid B_p=0\ (p\le s^{-1/r})]
 \le \sum_{p>s^{-1/r}}p^{-d}\ll_d \frac{s}{\log(1/s)} .
\tag{21}
\]
The bound follows by dyadic summation using \(\pi(t)\ll t/\log t\). Hence the conditional probability of \(W_d<s\) is \(1-O_d(1/\log(1/s))\) by Markov. Mertens's product theorem yields
\[
 \Pr(W_d<s)\sim\prod_{p\le s^{-1/r}}(1-1/p)
     \sim \frac{r e^{-\gamma}}{\log(1/s)} .
\tag{22}
\]
In particular \(\Pr(V_d>u)>0\) for every \(u<1\). The positive part in (2) thus shows \(F_d(c)=0\) exactly on \(0\le c\le1\), and continuity and strict monotonicity for \(c>1\). For \(s=1-1/c\downarrow0\),
\[
 F_d(c)=\mathbf E(s-W_d)_+=\int_0^s\Pr(W_d<t)\,dt
   \sim \frac{r e^{-\gamma}s}{\log(1/s)},
\]
by (22), using the substitution \(t=su\) and dominated convergence after normalizing by \(s/\log(1/s)\). This is the onset formula in (8). At infinity
\(F_d(c)=\mu_d-c^{-1}+\mathbf E(c^{-1}-V_d)_+=\mu_d-c^{-1}+o(c^{-1})\)
because \(V_d>0\) almost surely. If \(d\ge3\), the stronger exact statement \(F_d(c)=\mu_d-c^{-1}\) for \(c\ge\zeta(d-1)\) follows from the deterministic lower bound \(V_d\ge1/\zeta(d-1)\).

For each fixed \(x\) the minimum density tends to \(\mu_d\) as \(k\to\infty\). Indeed (16) for fixed \(z\) and cube gives the upper and lower endpoints approaching \(\mu_d\) after first sending \(k\) and then \(z\) to infinity: equivalently replace the positive part by the survivor count with loss at most \(k^{-d}\sum_{n\le x+k}\omega(n)=o(1)\). This ensures finiteness of both threshold functions. The strict monotonicity and endpoint values of the limit profile give the unique \(c_\rho\) in (9). Using the simultaneous estimate (3), all \(k\) with \(k^r/L\le c_\rho-\epsilon\) eventually have \(m_k^{(d)}<\rho\) on the good set, while \(k=\lceil((c_\rho+\epsilon)L)^{1/r}\rceil\) satisfies \(m_k^{(d)}>\rho\). The least guarantee side is trapped between these bounds, even though the normalized finite counts need not be monotone. This proves (9).

Finally (7) follows exactly from (3)–(4). If the right side holds, the profile tends to \(\mu_d\) and the full attainable set has that limit by (4) in density. Conversely if the left side holds, the minimum tends to \(\mu_d\); (3) then forces \(F_d(k^r/L)\to\mu_d\), which is possible only if \(k^r/L\to\infty\) in density, since \(F_d(C)<\mu_d\) for every finite \(C\). The simultaneity in side lengths is what permits a choice depending arbitrarily on \(x\).

## 6. Scope and sources

[1] P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin 1(1) (1958), pp.5–8, DOI [10.4153/CMB-1958-002-9](https://doi.org/10.4153/CMB-1958-002-9), [actual publisher PDF printed p.8 and footnote](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf#page=4), [author archive](https://www.renyi.hu/~p_erdos/1958-06.pdf). Both the CRT construction and small/medium/large prime sieve, and Moser's independently obtained higher-dimensional lattice theorem, are antecedents explicitly credited.

[2] B. Stone, *The complete typical density profile for the Chalk–Moser coprime rectangle*, Jan.1, 2027. Two-dimensional exact conditional count spectrum and simultaneous typical density law, independently audited. We adapt its elementary moment and maximal proof in Section 4; for \(d=2\) the present results are those already obtained there. The same earlier existence trilogy proves the printed erroneous two-dimensional normal order assertion false and determines the much finer second, third and Gumbel fluctuations in dimension two, none of which is claimed anew here.

The additional contribution is the all-dimensional critical scale and distribution of attainable densities, with the exact residue optimization and conditional row capacity in every dimension. The random product is a classical-type multiplicative distribution, and is not claimed as a novel arithmetic law by itself. The original universal all-\(x\) problem is explicitly outside our conclusion. Current exact searches for the 1958 lattice footnote, multidimensional primitive lattice boxes, arbitrary second coordinates, and normal-order minimum density identify the original and separate Diophantine approximation and visible-lattice questions but no matching profile. Final scoped prior and independent audits pending.

Final source and verification receipt. The exact two-dimensional parent [2] is now published at immutable main commit a7823c0a2c603f823e78f3275efa5cdce67cca91: https://github.com/blakestone-x/math/blob/a7823c0a2c603f823e78f3275efa5cdce67cca91/Number-Theory/ErdosChalkMoser-CoprimeRectangle-CompleteWorstSecondCoordinateDensityProfile-ExactAttainableSpectrum-1958-20270101/paper.pdf . The actual rendered 1958 p.8 footnote was visually checked (not just OCR) and credits Moser's independent multidimensional generalization. Fresh live WRS full-index 14,045 and AIRR 5,298 title/abstract records at 23:21 UTC yielded no matching scope. Direct current searches of primitive lattice boxes with adversarial other coordinates and the original footnote returned only the original and unrelated sources. The complete canonical own tree at 72cb5ab4 was independently checked by root using broad all-dimensional aliases, with no matching earlier packet beyond the cited two-dimensional parent. Independent comb and discovery reviewers and root each cold-reconstructed every mathematical claim of the exact 21,319-byte draft and reported no gap. Frozen.
