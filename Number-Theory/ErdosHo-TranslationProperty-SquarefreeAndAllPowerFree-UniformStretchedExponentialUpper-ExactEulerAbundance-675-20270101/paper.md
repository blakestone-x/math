# A square-root exponential upper bound for Erdős's squarefree translation problem, with exact uniform Euler-product abundance and general coprime sieves

## 1. Source and conclusions

Let \(B\subset\{2,3,\ldots\}\) be a pairwise coprime set of forbidden moduli, and write
\[
 {\cal A}_B=\{a\ge1:b\nmid a\ \text{for every }b\in B\}.
\]
For a positive integer \(N\), let \(T_B(N)\) be the least positive integer \(t\) for which
\[
 1_{{\cal A}_B}(a+t)=1_{{\cal A}_B}(a)\qquad(1\le a\le N).             \tag{1}
\]
P. Erdős, *Some unconventional problems in number theory*, Mathematics Magazine 52 (1979), 67–70, printed p. 69, §5 ("Translation Properties"), asks how to determine the least such translate for a set with the translation property, and in particular the order for the squarefree numbers. The actual primary page is https://www.renyi.hu/~p_erdos/1979-22.pdf#page=3 . The paper uses a possibly strict endpoint convention; (1) is the closed initial interval formulation in the modern catalogue, exchanging \(N\) and \(N+1\) if needed. This is Erdős Problem #675, part (c), https://www.erdosproblems.com/675 . Erdős already states existence for pairwise coprime forbidden moduli with \(\sum 1/b<\infty\). We do not claim that existence result as new.

Boon Suan Ho's April 2026 argument, rewritten with additional results in the directly inspected October 2026 manuscript *Squarefree translates and Erdős problem #675*, https://boonsuan.github.io/erdos675_squarefree.pdf , Theorems 1.1–1.2 and Proposition 1.3(ii), establishes
\[
 N^{25/72-o(1)}\le \log T_{\{p^2\}}(N)\ll N/\log N .
\]
The lower bound uses the least-squarefree-in-progressions result of Nunes, and the upper bound uses a sieve with all forbidden primes up to order \(N/\log N\) included in the translation modulus. That lower bound and the qualitative affirmative answer to Erdős's superpolynomial-growth question are prior. Our new result is the smaller upper scale, and a uniform relative counting asymptotic rather than only existence.

**Theorem 1 (general sparse coprime sieves).** Fix \(0<\alpha<1\), \(\beta\in\mathbb R\), and \(B\) as above with
\[
 \#\{b\in B:b\le x\}\ll_B x^\alpha(\log x)^{-\beta}\qquad(x\ge3).      \tag{2}
\]
Set
\[
 L=N^\alpha(\log N)^{-\beta},\quad J=L\log N,\quad
 M_N=\prod_{\substack{b\in B\\b\le N}} b,\quad
 s_N=|{\cal A}_B\cap[1,N]|,\quad
 V_N=\prod_{\substack{b\in B\\b>N}}\left(1-\frac{s_N}{b}\right).
\]
Empty products equal one. There is a constant \(C\), depending only on the fixed data, such that
\[
 \boxed{\quad \log T_B(N)\ll_B N^\alpha(\log N)^{1-\beta} .\quad}      \tag{3}
\]
More strongly, uniformly over integers \(K\ge \exp(CJ)\), as \(N\to\infty\),
\[
 \boxed{\quad
 \#\{1\le k\le K:kM_N\text{ satisfies (1)}\}
       =(1+o(1))K V_N .\quad}                                        \tag{4}
\]
In particular \(V_N\ge\exp(-O_B(L))>0\). The error in (4) is relative to the Euler-product mass even when that mass tends rapidly to zero.

**Corollary 2 (all power-free patterns).** Fix an integer \(r\ge2\), and let \(T_r(N)\) be the first translate reproducing the initial membership pattern of the \(r\)-free positive integers (those divisible by no \(p^r\)). Then
\[
                         \log T_r(N)\ll_r N^{1/r}.                  \tag{5}
\]
Put \(y=N^{1/r}\) and \(M_{r,N}=\prod_{p\le y}p^r\). Uniformly for integers \(K\ge \exp(C_r y)\), the proportion of \(1\le k\le K\) for which \(M_{r,N}k\) is an admissible translate has logarithm
\[
 -(\mathfrak c_r+o(1))\,\frac{N^{1/r}}{\log N},
 \qquad
 \mathfrak c_r
 = r\int_1^\infty -\log(1-\zeta(r)^{-1}u^{-r})\,du
 =r\sum_{\ell\ge1}\frac{\zeta(r)^{-\ell}}{\ell(r\ell-1)}.              \tag{6}
\]
The logarithm is real because the count is positive for all sufficiently large \(N\) at these \(K\). In particular the squarefree case improves the upper scale from \(N/\log N\) to \(\sqrt N\), in the logarithm of the least translate. The corresponding lower order is not claimed without additional input. The sum-of-two-squares and prescribed prime partition questions of #675 are not treated.

The proof of (4) is a growing but low-total-mass Bonferroni sieve. One first preserves every initially forbidden position using the exact small-modulus product, then sieves the remaining initial positive positions. A naive union bound on all omitted moduli loses a factor of order \(L\). A conditional upper sieve for each larger forbidden modulus removes that loss without increasing the leading exponential scale.

## 2. Preliminary bounds and the exact congruence problem

For a nonempty \(B\), let \(b_0=\min B\). All sufficiently large \(N\) satisfy \(s_N\le N-\lfloor N/b_0\rfloor\le \rho N\) for a fixed \(\rho<1\), for instance \(\rho=1-1/(2b_0)\). The case \(B=\varnothing\) is immediate. The hypotheses and dyadic summation give, for large \(x\),
\[
 \sum_{\substack{b\in B\\b>x}}\frac1b
       \ll_B x^{\alpha-1}(\log x)^{-\beta}.                          \tag{7}
\]
Indeed the \(j\)-th dyadic interval contributes
\(O(2^{-(1-\alpha)j}x^{\alpha-1}(\log(2^j x))^{-\beta})\), whose sum is bounded by a fixed multiple of the asserted right side for every fixed real \(\beta\), because any factor growing polynomially in \(j+1\) is summable against the geometric decay. Also
\[
 \log M_N\le \#(B\cap[1,N])\log N=O_B(J).                            \tag{8}
\]
In particular \(J=o(N)\), \(L\to\infty\), \(\log N=o(J)\), and \(\sum_{b\in B}1/b<\infty\).

Let \({\cal S}_N={\cal A}_B\cap[1,N]\). Every \(a\in[1,N]\setminus{\cal S}_N\) has some \(b\in B\) dividing \(a\); then \(b\le a\le N\), so \(b\mid M_N\), preserving the nonmembership under every translate \(M_N k\). Every \(a\in{\cal S}_N\) remains indivisible by the small moduli \(b\le N\), for the same reason. It follows that a positive multiple \(M_N k\) satisfies (1) if and only if, for every \(b\in B\) with \(b>N\),
\[
                   M_N k+a\not\equiv0\pmod b\quad(a\in{\cal S}_N).    \tag{9}
\]
Here \(\gcd(M_N,b)=1\) by pairwise coprimality. Thus for a given \(b>N\) the excluded residues of \(k\bmod b\) form a set \({\cal R}_b=-M_N^{-1}{\cal S}_N\bmod b\) of exactly \(s_N\) distinct residues, because \(b>N\) and the \(a\)'s are distinct in \([1,N]\). Write \(\omega_b=s_N/b\). These local fractions satisfy \(0\le\omega_b\le\rho<1\), and
\[
 \Lambda=\sum_{b>N}\omega_b\ll_B L,\qquad
 \prod_{b>N}(1-\omega_b)\ge
      \exp\left(-\frac{\Lambda}{1-\rho}\right)\ge e^{-D L}            \tag{10}
\]
for a fixed \(D>0\). The first assertion follows from (7); the second uses \(-\log(1-u)\le u/(1-\rho)\) for \(0\le u\le\rho\). This proves positivity of the infinite product and the uniform lower mass bound.

A finite subset \(E\) of pairwise coprime moduli \(b>N\) specifies exactly \(s_N^{|E|}\) excluded residue combinations modulo \(\prod_{b\in E}b\), by the Chinese remainder theorem. Therefore the number of \(1\le k\le K\) simultaneously falling in \({\cal R}_b\bmod b\) for all \(b\in E\) is
\[
 K\prod_{b\in E}\omega_b+O(s_N^{|E|}).                               \tag{11}
\]
This rounding error is absolute, uniformly in \(K\) and the moduli, and an error of one per individual congruence class suffices. No independence assumption about random integers is made beyond exact CRT enumeration.

## 3. Relative sieve on moderately large moduli

Choose once and for all a real \(A>2/(1-\alpha)\), and put \(z=N^A\). Let \(B_0=B\cap(N,z]\), \(V_0=\prod_{b\in B_0}(1-\omega_b)\). From (7),
\[
 \sum_{\substack{b\in B\\b>z}}\omega_b
        =O_B(N z^{\alpha-1}(\log z)^{-\beta})=o(1),
 \qquad V_0/V_N=1+o(1).                                              \tag{12}
\]
The latter follows by applying the logarithmic inequality in (10) to the omitted tail.

We give the complete truncation argument, including its dependence on the growing number of sieved moduli. For an even integer \(R\ge2\), the upper inclusion-exclusion truncation of order \(R\) bounds the indicator of avoiding every event from above, while the order \(R-1\) truncation bounds it from below. Pointwise, if exactly \(h\) of the events occur, the partial alternating sum of the \(\binom hj\) counts is 1 when \(h=0\), 0 when \(0<h\le R\), and \((-1)^R\binom{h-1}{R}\) when \(h>R\). This verifies the asserted directions, including all cases with fewer available events. Under the formal product distribution having independent event probabilities \(\omega_b\), the two truncated expectations bracket \(V_0\), with separation
\[
 \sum_{\substack{E\subseteq B_0\\|E|=R}}\prod_{b\in E}\omega_b
       \le \frac{\Lambda^R}{R!}\le(e\Lambda/R)^R.                    \tag{13}
\]
The factorial bound \(R!\ge(R/e)^R\) follows from integrating \(\log t\), and the first inequality expands \(\Lambda^R\), retaining all \(R!\) orderings of each set of distinct indices.

Fix \(D_1\) so that \(\Lambda\le D_1 L\) eventually. Choose \(R=2\lceil C_1 L\rceil\), with \(C_1\) large enough (relative to \(D,D_1\) in (10)) that the last expression in (13) is at most \(e^{-(D+2)L}\) for all sufficiently large \(N\). Such a fixed \(C_1\) exists because \(R\log(R/(e D_1 L))\) exceeds any fixed multiple of \(L\) once the multiplier is large. In view of \(V_0\ge V_N\ge e^{-DL}\), (13) is \(o(V_0)\), uniformly in the particular event probabilities.

The sum of the absolute errors from (11) in either truncation is at most
\[
  \sum_{j=0}^{R}\binom{|B_0|}{j}s_N^j
      \le (R+1)(1+|B_0|N)^R
      \le \exp(C_2 J),                                               \tag{14}
\]
for a fixed \(C_2\). The last bound uses \(|B_0|\le z=N^A\) (integer distinct moduli), \(R=O_B(L)\), and \(\log R=O_B(\log N)=o(J)\). There is no restriction that the CRT product of a selected tuple must be below \(K\); (11) includes the rounding error even for larger products, and (14) accounts for all of them.

Let \(G_0(K)\) count \(1\le k\le K\) avoiding every \({\cal R}_b\) for \(b\in B_0\). Applying the truncation inequalities and (11)–(14),
\[
 G_0(K)=K V_0+O(K e^{-(D+2)L})+O(e^{C_2J}).                         \tag{15}
\]
We will take \(K\ge e^{CJ}\) with \(C\) sufficiently large. Then both errors are \(o(KV_0)\), uniformly over all such \(K\).

## 4. Remove all remaining forbidden moduli without losing the scale

The count (15) does not yet exclude any modulus greater than \(z\). It is essential to use the sieve condition again for moderately larger moduli rather than applying an unconditional union bound to them; the main surviving mass may be exponentially smaller than the probability of encountering one of these moduli.

Fix \(\delta=1/4\); since \(K\ge e^{CJ}\) and \(J/\log N=L\to\infty\), for all sufficiently large \(N\), \(K^\delta>z\). Given \(b\in B\cap(z,K^\delta]\), let \(H_b(K)\) count \(k\in[1,K]\) that avoid all \(B_0\) excluded residues but fall in \({\cal R}_b\bmod b\). The modulus \(b\) is coprime to every member of \(B_0\). Multiplying the even-order upper Bonferroni bound by the indicator of this added event and applying CRT (11) to \(E\cup\{b\}\), the resulting expected-product main term is exactly \(\omega_b\) times the order-\(R\) truncation for \(V_0\). Its additive rounding error is at most \(s_N e^{C_2J}\le N e^{C_2 J}\). Hence
\[
 H_b(K)\le K\omega_b(V_0+e^{-(D+2)L})+N e^{C_2J}.                   \tag{16}
\]
In particular this estimate does not require the individual progression length \(K/b\) to tend to infinity at a separately imposed uniform rate; the rounded global count is directly bounded.

Summing (16) over all \(b\in B\cap(z,K^\delta]\), the first term is \(o(KV_0)\) by (12) and \(e^{-(D+2)L}=o(V_0)\). The number of such moduli is at most \(K^\delta\), so the second contribution divided by \(KV_0\) is bounded by
\[
 \exp\big(\log N+C_2J+DL-(1-\delta)\log K\big)=o(1)                  \tag{17}
\]
whenever \(C\) is a sufficiently large fixed constant. This is a uniform bound even if \(K\) is larger than the threshold by an arbitrarily large factor.

For the very large moduli \(b>K^\delta\), now use the crude unconditional union bound, which is adequate at this scale. No \(b>M_NK+N\) can divide any \(M_Nk+a\) with \(k\le K,a\le N\), since all these integers are positive. For each remaining \(b\), its \(s_N\) excluded residue classes each contribute at most \(K/b+1\) integers. Thus the total number of integers \(k\) excluded by some very large modulus is at most
\[
 N K\sum_{\substack{b\in B\\b>K^\delta}}\frac1b
       +N\,\#(B\cap[1,M_NK+N]).                                    \tag{18}
\]
The first term divided by \(KV_0\) is
\[
 O_B\big(N e^{DL} K^{-\delta(1-\alpha)}(\log K)^{-\beta}\big)=o(1)
\]
uniformly on the same range, by (7), since \(\log K\ge CJ\) and \(L=o(J)\). For the second term, fix \(\eta\in(0,1-\alpha)\); by (2) the counting function is \(O_{B,\eta}(x^{\alpha+\eta})\), since a power outweighs any fixed logarithmic factor. From \(M_NK\ge K\ge N\) for large \(N\), set \(D_2>0\) so that \(\log M_N\le D_2J\) by (8). Dividing the second term by \(KV_0\) gives at most a fixed multiple of
\[
 \exp\big(\log N+DL+(\alpha+\eta)D_2J
                              -(1-\alpha-\eta)\log K\big)=o(1)      \tag{19}
\]
after increasing \(C\) if necessary. All constants are independent of \(N,K\).

The avoiders counted by \(G_0(K)\) but failing (9) must be counted in the union from (16) or (18). Both counts are \(o(KV_0)\) by (17)–(19). Conversely every true avoider contributes to \(G_0(K)\). Thus (15) and (12) give
\[
 \#\{k\le K:M_Nk\text{ satisfies (1)}\}
      =(1+o(1))K V_0=(1+o(1))K V_N
\]
uniformly, proving (4). Because \(K V_N\ge\exp(CJ-DL)\to\infty\), at \(K=\lceil e^{CJ}\rceil\) a positive admissible translate exists for all sufficiently large \(N\). Equations (8) and (4) yield \(T_B(N)\le M_N\lceil e^{CJ}\rceil\), hence (3). For the finitely many remaining \(N\) existence follows by monotonicity from a sufficiently large admissible translated block; changing the implied constant handles those \(N\ge3\).

The same asymptotic implies \((1+o(1))KV_N\) admissible multipliers in \((K,2K]\) at the same scale, by subtracting the uniform estimates for \(2K\) and \(K\). This is a uniform relative abundance statement at stretched-exponential sample size, not only the fixed-\(N\) natural-density limit obtainable from classical CRT truncation.

## 5. Specialization to \(r\)-free integers and the exact logarithmic abundance coefficient

Let \(B=\{p^r:p\text{ prime}\}\), \(r\ge2\) fixed. These moduli are pairwise coprime, and the prime number theorem (or Chebyshev's bound for the upper estimate) gives
\[
 |B\cap[1,x]|=\pi(x^{1/r})=O_r(x^{1/r}/\log x).
\]
Thus \(\alpha=1/r,\beta=1\), so \(J=N^{1/r}\) and (3) is (5). Precisely \(M_N=\prod_{p\le y} p^r\), \(y=N^{1/r}\). The elementary \(r\)-free count from Möbius inversion,
\[
 s_N=\sum_{d\le N^{1/r}}\mu(d)\lfloor N/d^r\rfloor
       =N/\zeta(r)+O_r(N^{1/r}),
\]
follows by swapping the divisor sum for \(1_{r\text{-free}}\), extending the absolutely convergent series \(\sum\mu(d)/d^r=1/\zeta(r)\), and bounding the floor errors by \(N^{1/r}\). Write \(\kappa_N=s_N/N\) and \(\kappa=\zeta(r)^{-1}\in(0,1)\). Then
\[
 -\log V_N=\sum_{p>y} F_N(p/y),\qquad
 F_N(u)=-\log(1-\kappa_N u^{-r}) .
\]
Since \(\kappa_N\to\kappa<1\), for large \(N\) all \(F_N(u)\) are positive and uniformly bounded by a fixed multiple of \(u^{-r}\) on \(u\ge1\), and \(F_N\to F=-\log(1-\kappa u^{-r})\) uniformly on every compact interval. For each fixed \(A_0>1\), the prime number theorem and Riemann sums show
\[
 \frac{\log y}{y}\sum_{y<p\le A_0 y}F_N(p/y)\longrightarrow
                                     \int_1^{A_0}F(u)\,du .
\]
For clarity, the normalized counting measure has interval mass \((\log y/y)(\pi(vy)-\pi(uy))\to v-u\) for fixed \(1\le u<v\le A_0\), and its total mass is bounded. Uniform convergence to the continuous \(F\) gives the integral. The tail beyond \(A_0 y\) is bounded uniformly after normalization by
\[
 O_r\left(\frac{\log y}{y}\, y^r
                      \sum_{p>A_0y}p^{-r}\right)
       = O_r(A_0^{1-r}),
\]
using \(\sum_{p>x}p^{-r}\ll_r x^{1-r}/\log x\) from Chebyshev and dyadic summation. This tends to zero as \(A_0\to\infty\). Therefore
\[
 -\log V_N=\left(\int_1^\infty -\log(1-\kappa u^{-r})\,du+o(1)\right)
                                                 \frac y{\log y}.
\]
As \(\log y=(\log N)/r\), this is (6) for the Euler product. Expanding \(-\log(1-\kappa u^{-r})=\sum_{\ell\ge1}\kappa^\ell u^{-r\ell}/\ell\) and using monotone convergence gives the exact positive, finite series for the coefficient. Applying (4), the logarithm of the actual proportion differs from \(\log V_N\) by \(o(1)\), uniformly for the stated \(K\); since \(N^{1/r}/\log N\to\infty\), (6) follows for the actual proportion.

One may keep the relative form itself, not just its logarithm: the count in (4) divided by \(K\) is asymptotic to the exact product \(\prod_{p>N^{1/r}}(1-s_N/p^r)\) over genuinely retained positions. The coefficient in (6) quantifies that product at the first known square-root-exponential upper scale for the squarefree pattern.

## 6. General power-free lower comparison and conditional exponent

This section is an elementary generalization of Ho's local obstruction, included to state honest two-sided scales. It is not used in the upper proof and is weaker in the squarefree case than Ho's unconditional Nunes-based exponent.

For fixed \(r\ge2\), the least \(r\)-free integer in a reduced residue class modulo \(q\ge2\) is
\[
 \ll_r (q/\log q)^{r/(r-1)}.                                         \tag{20}
\]
Indeed for \(\gcd(a,q)=1\), every \(m\equiv a\bmod q\) is coprime to \(q\), so a prime obstruction \(p^r\mid m\) requires \(p\nmid q\). There are \(X/q+O(1)\) candidates \(m\le X\). For each \(p\nmid q,p\le X^{1/r}\), CRT implies at most \(X/(q p^r)+1\) are divisible by \(p^r\). Since \(\sum_p p^{-r}\le\sum_{m\ge2}m^{-2}<1\), the union bound leaves at least
\[
 c X/q-O(1)-\pi(X^{1/r})
       \ge c X/q-O_r(1+X^{1/r}/\log X)
\]
for some \(c>0\), using Chebyshev for the last term. For \(X=C'(q/\log q)^{r/(r-1)}\) with \(C'\) sufficiently large depending only on \(r\), the ratio \((X/q)/(X^{1/r}/\log X)=X^{1-1/r}\log X/q\) is bounded below by a large constant uniformly for all large \(q\); this follows by substituting \(X\), which gives \(C'^{1-1/r}(\log X/\log q)\). Include finitely many smaller moduli by increasing the constant, using the same union bound as \(X\to\infty\) for a fixed \(q\). This proves (20).

Suppose \(t\) is an admissible translate and \(p^r\nmid t\). Write \(v=v_p(t)\in\{0,\ldots,r-1\}\), \(t=p^v u\) with \(p\nmid u\). Apply (20) with \(q=p^{r-v}\) and the reduced class \(-u\bmod q\) to find an \(r\)-free \(m\) coprime to \(p\) in that class. Then \(a=p^v m\) is \(r\)-free, while \(p^r\mid a+t\). The upper bound in (20) gives
\[
 a\ll_r p^v(p^{r-v}/\log p)^{r/(r-1)}
    \ll_r p^{r^2/(r-1)}(\log p)^{-r/(r-1)}.                         \tag{21}
\]
Thus every \(p\le c_r N^{(r-1)/r^2}(\log N)^{1/r}\) must satisfy \(p^r\mid t\) for sufficiently small fixed \(c_r>0\) and all sufficiently large \(N\). To justify this bound for the entire prime range, the right-hand side of (21) is increasing for all sufficiently large real \(p\); at the displayed upper endpoint substituting \(\log p\sim (r-1)\log N/r^2\) gives a constant times \(c_r^{r^2/(r-1)}N\), made at most \(N\). The finitely many smaller primes are forced for large \(N\) using one witness per nonzero residue class. Multiplying these prime powers and applying the prime number theorem yields
\[
 \log T_r(N)\gg_r N^{(r-1)/r^2}(\log N)^{1/r}.                       \tag{22}
\]
For \(r=2\), Ho's \(25/72\) exponent is substantially stronger and is our lower comparison; (22) is only the elementary all-\(r\) extension with a minor logarithmic gain.

If the conjectural least-\(r\)-free-in-a-reduced-class bound \(O_{r,\varepsilon}(q^{1+\varepsilon})\) holds for all prime-power moduli \(q=p^j\) with \(1\le j\le r\), then the same local argument gives \(a\ll p^{r(1+\varepsilon)}\), so every \(p\le N^c\) is forced for each fixed \(c<1/r\) and sufficiently large \(N\). Together with (5) this would give
\[
                    \log T_r(N)=N^{1/r+o(1)}.                      \tag{23}
\]
This is conditional and not asserted as an established progression estimate. In the squarefree case Ho already observed that such a conjectural progression bound would give the lower exponent \(1/2\); the new upper bound makes that exponent sufficient on both sides.

## 7. Exact prior scope and references

1. P. Erdős, *Some unconventional problems in number theory*, Mathematics Magazine 52 (1979), 67–70, §5 p.69, https://www.renyi.hu/~p_erdos/1979-22.pdf#page=3 , DOI 10.1080/0025570X.1979.11976756. Actual page image inspected. States qualitative translation property for squarefree numbers and coprime sieves, asks least-translate growth, and expects stretched-exponential lower in the squarefree case.
2. T. F. Bloom, Erdős Problem #675, https://www.erdosproblems.com/675 . Current catalogue formulation in the Plasma AI reconstruction https://erdosproblems.ai/wiki/problems/integer_sequences/E0675 (updated December 21, 2026) records the other parts and Ho's lower result, but not the present upper order or abundance.
3. B. S. Ho, April 2026 lower-bound note, and October 2026 rewritten *Squarefree translates and Erdős problem #675*, https://boonsuan.github.io/erdos675_squarefree.pdf . Actual nine-page PDF read, especially printed p.2 Proposition 1.3(ii) and pp.5–6 proof: explicit upper \(\log T(N)\ll N/\log N\) via small-prime product at threshold \(N/\log N\) and direct union. Theorem 1.1 lower \(N^{25/72-o(1)}\le\log T(N)\) via Nunes, local prime-power argument §3, and elementary lower Theorem 1.2 all credited. The manuscript credits original proof to Ho/GPT-5.4 Pro and additional upper-bound refinement to Claude Opus 5.5. We do not claim first proof of the qualitative lower question.
4. L. Mirsky, *Arithmetical pattern problems relating to divisibility by rth powers*, Proc. London Math. Soc. (2) 50 (1948–49), 497–508, DOI https://doi.org/10.1112/plms/s2-50.7.497 (publisher metadata dates the volume 1948; some bibliographies cite 1949). Classical finite pattern counts and the fixed-pattern Euler product, not a first density formula claim. The estimates (11)–(19) explicitly prove the uniform growing-pattern relative asymptotic used here.
5. PNT, Chebyshev's bound, the Chinese remainder theorem and elementary Bonferroni inequalities are standard inputs; no unproved prime distribution hypothesis is used in (3)–(6) or (22).

Current targeted exact searches (1 January 2027) for squarefree translate upper bound at square-root scale, k-free analogue, Erdős #675, Ho's revised manuscript, and general coprime-modulus recurrence located the weaker Ho N/log N upper, not an exact match. Live full raw WRS index 14,045 entries and AIRR catalogue 5,274 entries at 19:50 UTC were screened by squarefree/power-free translation, recurrence, pattern and #675 aliases; the only raw near hit was an unrelated lattice-fiber log-concavity paper. Own full tree snapshot eb5c31656669bfc3b37b270164eb635f4e40481a (87,629 paths) had no exact alias; the numeric 675 hits were unrelated filenames. Root additionally refreshes its full own tree before release. Independent full cold mathematical reconstructions by root, combinatorics and discovery reviewers all returned HARD on the 22,883-byte mathematical manuscript: congruence preservation and CRT residue counts, relative growing-order Bonferroni error, conditional medium-modulus upper and K-dependent rounding, finite very-large modulus bound and uniform exponent, exact PNT logarithmic coefficient and elementary lower comparison. Subsequent change is bibliographic metadata and this receipt only. This is a substantial quantitative refinement of a 1979 question, not a first solution or proof of the sharp unconditional lower scale.