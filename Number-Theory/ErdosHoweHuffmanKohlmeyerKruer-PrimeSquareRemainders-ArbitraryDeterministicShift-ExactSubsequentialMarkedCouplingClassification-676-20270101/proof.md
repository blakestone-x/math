# Arbitrary deterministic shifts of the prime-square remainder cloud: exact classification by a residue-offset measure

January 1, 2027

## Abstract

The companion to Erdős #676 proves the marked Poisson law for fine positive prime-square remainders, including the synchronous limit for fixed shifts and a shared/independent transition for uniformly random shifts of prescribed doubly-logarithmic size. Here we classify the joint positive remainder clouds for **every deterministic shift sequence** \(a_X\), \(|a_X|\le X/2\), without any equidistribution assumption on the shifts. A single empirical measure of normalized signed prime-square residues of \(a_X\) parametrizes all subsequential joint limits. Finite residue offsets induce translated common Poisson points; offsets escaping to infinity induce independent Poisson points. The parameter is identifiable from the joint law, so convergence of the residue-offset measures is necessary and sufficient for convergence of the positive clouds. The exact zero-atom dependence is separately governed by profinite limits of the shifts, independent of the positive clouds. The theorem classifies all arising subsequences; it does not assert that every abstract candidate residue-offset measure is arithmetically realizable.

## 1. Notation and theorem

For \(m\ge1\), let \(r_p(m)=m\bmod p^2\in\{0,\ldots,p^2-1\}\). Let
\[
 L=\log\log X,\quad u_p=\frac{\log\log p}{L},\quad
 W=\exp(L^2),\quad Z=X^{1/L}.
\]
For \(m\in[X/2,3X]\) define the positive point cloud (excluding \(p=2\))
\[
 \Xi_X(m)=\sum_{\substack{p^2\le m,\ p\ge3 \\r_p(m)>0}}
 \delta_{(Lr_p(m)/p,\ u_p)}.
\]
Write \(\mathbb R_\infty=\mathbb R\cup\{\infty\}\) for the one-point compactification of the real line, so escape to either signed infinity gives the same limit point. This identification is appropriate because either kind of escape gives independent local remainder windows.

Let \(a_X\) be an arbitrary deterministic integer sequence with \(|a_X|\le X/2\). For each retained prime \(W<p\le Z\), let \(b_p(a_X)\) be the signed representative of \(a_X\bmod p^2\) in \((-p^2/2,p^2/2]\) (unique for the odd primes here), and put
\[
 \Delta_{p,X}=\frac{L b_p(a_X)}{p},\qquad
 \nu_X=\frac1L\sum_{W<p\le Z}\frac1p\delta_{(u_p,\Delta_{p,X})}.
 \tag{1}
\]
These are finite positive measures on the compact set \([0,1]\times\mathbb R_\infty\). Their total mass tends to one, and their first marginal tends to uniform Lebesgue measure on \([0,1]\) by Mertens. Thus every subsequence has a further weakly convergent subsequence, with a probability measure \(\nu\) having that first marginal.

Let \(n\) be uniform on \((X,2X]\cap\mathbb Z\). Write \(\nu_f\) for the restriction of \(\nu\) to \([0,1]\times\mathbb R\) and \(\nu_\infty(du)=\nu(du,\{\infty\})\). These two pieces need not themselves have uniform first marginals.

**Theorem A (all deterministic shifts).** If \(\nu_X\Rightarrow\nu\) along a subsequence, then on that subsequence
\[
 (\Xi_X(n),\Xi_X(n+a_X))\Rightarrow(\Xi_\nu^0,\Xi_\nu^1). \tag{2}
\]
The limiting pair has the following explicit construction.

* Take a Poisson random measure on \(\mathbb R\times[0,1]\times\mathbb R\) with intensity \(ds\,\nu_f(du,d\Delta)\). Each atom \((s,u,\Delta)\) contributes a point \((s,u)\) to coordinate 0 if \(s>0\), and a point \((s+\Delta,u)\) to coordinate 1 if \(s+\Delta>0\).
* Independently of this random measure, add to each coordinate an independent Poisson point process of intensity \(dt\,\nu_\infty(du)\) on \((0,\infty)\times[0,1]\).

Each marginal is a Poisson process of intensity \(dt\,du\). The dependence of the two marginal clouds is precisely the distribution of finite normalized signed residue offsets.

Conversely, the law of the pair in (2) uniquely determines \(\nu\). Consequently the original joint positive cloud converges in distribution on the full sequence if and only if the measures \(\nu_X\) converge weakly. Its subsequential limit laws are exactly the images of the weak subsequential limits of (1) under this construction. We assert no independent existence theorem for arbitrary candidate \(\nu\).

**Theorem B (zero atoms and profinite shift).** If also \(a_X\) converges in the profinite integers \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\) to \(a\) along the subsequence, then (2) holds jointly with the two residues modulo any fixed integer \(Q\), and the two squarefree flags. The positive cloud pair is independent of these observations, whose exact limiting joint law is obtained from a Haar-uniform \(U\in\widehat{\mathbb Z}\): the residues are those of \(U,U+a\) and the respective flags indicate \(U\not\equiv0\bmod p^2\) for every p and \(U+a\not\equiv0\bmod p^2\) for every p. In particular the probability that both flags equal one is
\[
 \prod_p(1-\kappa_p(a)/p^2)>0,\qquad
 \kappa_p(a)=
 \begin{cases}1,&a\equiv0\pmod{p^2},\\2,&a\not\equiv0\pmod{p^2}.
 \end{cases} \tag{3}
\]
If the shifts do not have a full profinite limit, there is always a further subsequence with such a limit; we apply the classification along that subsequence. The positive cloud convergence itself needs only the residue-offset measure limit in Theorem A, not a profinite limit.

For \(\varepsilon_m^+=\min_{p^2\le m,\ r_p(m)>0}r_p(m)/p\), with minimum \(+\infty\) if the set is empty, the limiting positive pair \(E_0,E_1\) of \(L\varepsilon_n^+,L\varepsilon_{n+a_X}^+\) has joint survival
\[
 \Pr(E_0>s,E_1>t)=
 \exp\left[-s-t+
 \int_{[0,1]\times\mathbb R} \ell_{s,t}(\Delta)\,\nu_f(du,d\Delta)\right],
 \tag{4}
\]
where
\[
 \ell_{s,t}(\Delta)=|(0,s]\cap(-\Delta,t-\Delta]| =
 \left(\min(s,t-\Delta)-\max(0,-\Delta)\right)_+ . \tag{5}
\]
The formula also holds for the actual scaled minima conditional on both flags equal one, and the actual minima are zero in each nonsquarefree coordinate. Formula (4) contains the previous fully synchronous and independent/shared exponential laws as particular instances.

The original Erdős source is *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, Eq. (8) and following paragraph, author PDF https://www.renyi.hu/~p_erdos/1979-23.pdf. Howe–Huffman–Kohlmeyer–Kruer, Hexagon 2611.00750v1, November 11, 2026, actual Theorem 1.1, https://hexagonmath.org/pdf/2611.00750v1, already proves the negative representation question (#676) and the precise order of the fixed-threshold exception count. Our theorem addresses only fine positive remainder clouds and their shift-dependent coupling. It neither re-proves that earlier result nor asserts an all-integer remainder estimate. The preceding companion, credited in Section 6, gives fixed-shift and random-shift special cases. The present classification is the new deterministic arbitrary-shift result.

## 2. Negligible prime ranges and a shift-uniform Laplace expansion

We include the arithmetic estimates so that the classification does not rely on a hidden uniformity hypothesis concerning the shifts. For any fixed \(T>0\), any integer \(|a|\le X/2\), and any prime \(p\le\sqrt{3X}\), a point with \(0<Lr_p(n+a)/p\le T\) has probability at most
\[
 \left(\frac1{p^2}+\frac1X\right)(Tp/L+1).
 \tag{6}
\]
This counts residue classes on an interval of \(X\) integers, uniformly in its translation. The number of positive classes is zero if \(p<L/T\), a fact used when estimating the \(+1\) term. For noninteger \(X\) the same bound with universal harmless constants follows by rounding; we take \(X\) integer below. For \(p>Z\) or \(p\le W\) (with \(p\ge3\)) the sum of the expectations in (6) is \(o_T(1)\), uniformly in the shift:

* The main term from \(Tp/(Lp^2)\) sums to \(O_T(\log L/L)\) over each discarded range. This follows from \(\log\log Z=L-\log L,\ \log\log W=2\log L\), and Mertens up to \(\sqrt{3X}\).
* The reciprocal-square term for small primes is summed only over \(p\ge L/T\) because the event requires a positive residue; it is \(O_T(1/L)\). The large prime reciprocal-square tail is \(o(1)\).
* The floor errors are bounded by \(T/(LX)\sum_{p\le\sqrt{3X}}p+\pi(\sqrt{3X})/X=o(1)\), using the prime counting upper bound.

Therefore deleting all primes outside \(W<p\le Z\) changes either cloud on a bounded horizontal range with probability \(o(1)\), uniformly in \(a\), and the retained primes automatically satisfy \(p^2\le n+a\) because \(n+a\ge X/2\) and \(Z^2=X^{2/L}\). The same deletion estimate applies to the unshifted cloud. The total number of points in a fixed compact rectangle in either full cloud has uniformly bounded expectation, by the same estimates on the retained range and Mertens.

Fix continuous nonnegative functions \(f_0,f_1\) compactly supported on \([0,\infty)\times[0,1]\), with support contained in first coordinates \(0\le s\le T\). Extend each function by zero for \(s\le0\) when it appears as a real-line profile; its value at zero is irrelevant to the continuum integral. We do not count zero residues as positive points. Define a periodic function of \(r\bmod p^2\) by
\[
 B_{p,X}(r)=1-\exp\left[-f_0(Lr/p,u_p)1_{\{r>0\}}-
 f_1(Lr'/p,u_p)1_{\{r'>0\}}\right],\qquad
 r'=(r+a_X)\bmod p^2,
 \tag{7}
\]
where \(r,r'\) in (7) are representatives in \(\{0,\ldots,p^2-1\}\). We have \(0\le B_{p,X}\le1\), and it vanishes except when one of the two scaled positive residues is in \([0,T]\). Let \(\bar B_{p,X}=p^{-2}\sum_{r\bmod p^2} B_{p,X}(r)\). Uniformly in \(a_X\),
\[
 \bar B_{p,X}\ll_T \frac1{Lp}+\frac1{p^2},\qquad
 \sum_{W<p\le Z}\bar B_{p,X}=O_T(1),\qquad
 \max_{W<p\le Z}\bar B_{p,X}=o(1).
 \tag{8}
\]
The first bound counts at most \(2(Tp/L+1)\) nonzero terms; Mertens and \(W\to\infty\) then give the rest.

For the retained pair of clouds the Laplace functional is exactly the expectation over \(n\) of \(\prod_{W<p\le Z}(1-B_{p,X}(n\bmod p^2))\). We prove its uniform arithmetic factorization:
\[
 {\bf E}_{n}\prod_{W<p\le Z}(1-B_{p,X}(n))
     =\exp\left(-\sum_{W<p\le Z}\bar B_{p,X}\right)+o(1).
 \tag{9}
\]
Here and below the periodic notation \(B_{p,X}(n)\) is shorthand for evaluation at the least nonnegative residue. The error in (9) is uniform over every integer \(|a_X|\le X/2\), for fixed test functions. It also holds with a fixed congruence \(n\equiv b\bmod Q\) inserted in the expectation, the main term then multiplied by \(1/Q\).

To prove it, use the elementary Bonferroni inequalities for products \(1-B_p\) with \(0\le B_p\le1\): truncating the elementary symmetric alternating expansion at even and odd orders gives upper and lower bounds. These inequalities follow directly from the usual inclusion-exclusion inequalities applied to auxiliary independent Bernoulli events with conditional probabilities \(B_p\), or by the polynomial form of the same identities. For any fixed order \(r\), each product of \(r\) distinct \(B_p(n)\) has CRT period \(d=\prod p^2\le Z^{2r}\); its average on \(n\)'s interval differs from the product of the uniform residue averages by at most \(d/X\), since the product is bounded by one. Summing over at most \(Z^r\) tuples gives an error \(O_r(Z^{3r}/X)=o(1)\). With the fixed residue \(n\bmod Q\), the retained primes are coprime to \(Q\) for large \(X\); the analogous main term is divided by \(Q\), with \(O_Q(d/X)\) error. Thus each fixed-order Bonferroni sum has its independent-residue counterpart as asymptotic main term uniformly in the shift. The gap between upper and lower truncations of that counterpart is bounded by \((\sum_p\bar B_{p,X})^{K+1}/(K+1)!\) at consecutive orders \(K,K+1\). By (8), this can be made arbitrarily small by taking fixed \(K\) sufficiently large, then \(X\to\infty\). It follows that the expectation differs by \(o(1)\) from \(\prod_p(1-\bar B_{p,X})\), or from \(1/Q\) times that product for the congruence version. By (8), \(\sum_p \bar B_{p,X}^2=o(1)\); expanding the logarithm converts the product to (9). No assumption of independent actual residues over the full growing prime set is made.

## 3. Exact continuum limit of the one-prime factor

For \(u\in[0,1]\), \(\Delta\in\mathbb R\), define
\[
 J_f(u,\Delta)=
 \int_{\mathbb R}\left(1-\exp[-f_0(s,u)-f_1(s+\Delta,u)]\right)\,ds, \tag{10}
\]
where the zero extensions specified above are used. At \(\Delta=\infty\) define
\[
 J_f(u,\infty)=
 \int_0^\infty(1-e^{-f_0(s,u)})\,ds+
 \int_0^\infty(1-e^{-f_1(s,u)})\,ds. \tag{11}
\]
The function \(J_f\) is continuous and bounded on the compact space \([0,1]\times\mathbb R_\infty\). Indeed each extended profile is in \(L^1(\mathbb R)\), uniformly continuous in the parameter \(u\) in \(L^1\) by uniform continuity of the original compactly supported functions and the fixed extension boundary. Translations are continuous in \(L^1\); the map \(g\mapsto1-e^{-g}\) is 1-Lipschitz on nonnegative inputs. Thus (10) varies continuously in both variables at finite \(\Delta\). For \(|\Delta|>2T\) the two supports are disjoint and (10) equals (11) exactly, proving continuity at the compactified infinity point. The potential discontinuity at \(s=0\) of the zero-extended functions has no effect on \(L^1\) continuity.

We claim the following uniform Riemann-sum approximation:
\[
 \bar B_{p,X}=\frac{J_f(u_p,\Delta_{p,X})+e_{p,X}}{Lp},
 \qquad \sup_{W<p\le Z,\ |a_X|\le X/2}|e_{p,X}|\longrightarrow0.
 \tag{12}
\]
Here the natural circle coordinate for the residues is \(s=Lr/p\) modulo circumference \(Lp\), on the lattice of spacing \(h=L/p\). The shifted residue corresponds to adding \(\Delta_{p,X}\) modulo this circumference. Since \(p>W\), we have \(h\to0\) uniformly and \(Lp\to\infty\) uniformly. If \(|\Delta_{p,X}|\le2T\), unwrap the circle near zero with signed real coordinates. Both contributing intervals lie inside \([-2T,3T]\) there; for all large \(X\) no outside portion can contribute. The periodic sum of (7) is then an ordinary lattice Riemann sum for the integrand in (10). We explicitly give each zero boundary residue weight zero in its own profile, as (7) requires; this may alter at most two lattice points and costs \(O(h)\) after multiplication by h. Uniformity in \(\Delta,u\) follows by splitting the integration domain at the translated interval endpoints (at most four). Away from the few endpoint-containing lattice cells, the difference between a profile at two points less than \(h\) apart is bounded by the common modulus of continuity of \(f_0,f_1\) on their compact original domains, or is zero if both points lie outside that support. The Lipschitz exponential transformation preserves this bound. Endpoint cells have total length \(O(h)\). The total integral length is bounded by \(5T\), so the Riemann-sum error tends to zero uniformly.

If \(|\Delta_{p,X}|>2T\), the two contributing arcs of length at most \(T\) are disjoint on the circle: its circumference is greater than \(8T\), and the chosen signed displacement has magnitude at most half that circumference. In that case the sum separates exactly into an unshifted sum of \(1-e^{-f_0}\) and a shifted sum of \(1-e^{-f_1}\). The latter is an ordinary cyclic permutation of residue representatives, so each sum is independent of the offset. The same uniform Riemann approximation gives the separated integral (11), which equals (10) in this case. Finally \(p^{-2}/h=1/(Lp)\), giving exactly (12).

By (1), (12) and the bounded total weight in (1),
\[
 \sum_{W<p\le Z}\bar B_{p,X}
      =\int J_f\,d\nu_X+o(1),
 \tag{13}
\]
uniformly over the shift. This is the entire dependence on \(a_X\) in the asymptotic Laplace exponent.

## 4. Limit law, identifiability and survival

Combining (9),(13) and the discarded-point bound in Section 2 gives
\[
 \mathbb E\exp\left[-\int f_0\,d\Xi_X(n)
                    -\int f_1\,d\Xi_X(n+a_X)\right]
    =\exp\left(-\int J_f\,d\nu_X\right)+o(1).
 \tag{14}
\]
The error is uniform in \(a_X\) in the stipulated range; the same formula with prefactor \(1/Q\) holds after inserting a fixed \(n\bmod Q\) condition. Along \(\nu_X\Rightarrow\nu\), continuity of \(J_f\) gives the limiting right side \(\exp(-\int J_f\,d\nu)\). This is the Laplace functional of the explicit construction in Theorem A by the elementary exponential formula for Poisson random measures, applied respectively to the finite-offset and infinite-offset intensities. For example the finite-offset points contribute exponent \(\int J_f(u,\Delta)\nu_f(du,d\Delta)\); the infinite-offset points give (11) integrated against \(\nu_\infty\).

The construction is locally finite in each coordinate: for any bounded horizontal interval the expected number of projected points is its length times the mass of the relevant mark set under the first marginal of \(\nu\), finite. For coordinate 0 this follows directly by integrating \(ds\); for coordinate 1 integrate \(s+\Delta\), a translation of \(ds\). The mapping property of Poisson measures gives the stated marginal Poisson law because their total projected intensity is \(dt\,du\). The coordinate marginals have no atoms at a fixed horizontal boundary or fixed mark boundary. The uniformly bounded expected compact counts from Section 2 and convergence (14) for all compactly supported continuous test pairs imply joint vague convergence, by the standard Laplace-functional characterization of point process convergence. Alternatively compact count tightness followed by approximation of step functions on finite partitions identifies all subsequential count-vector distributions from (14); uniqueness of the Laplace transform of each finite count vector suffices. This proves (2).

**Identifiability.** Let \(N_0,N_1\) be the limiting random point measures. For Borel sets \(A,B\subset(0,\infty)\times[0,1]\) with bounded first-coordinate supports, the cross-covariance of their counts is exactly
\[
 \operatorname{Cov}(N_0(A),N_1(B))
 =\int_{\mathbb R}\int_{[0,1]\times\mathbb R}
       1_{\{(s,u)\in A,\ (s+\Delta,u)\in B\}}\,
           \nu_f(du,d\Delta)\,ds.
 \tag{15}
\]
This follows either from Poisson covariance of indicator integrals, or by splitting the joint moment into contributions of the same Poisson atom versus distinct atoms; the independent infinite-offset components contribute no cross-covariance. These covariances are finite because the marginal counts have finite second moments.

The joint law therefore determines the locally finite cross-covariance measure \(\Gamma\) on the product of the two point spaces: its values on bounded product rectangles in (15) determine the Borel measure by uniqueness of measures on generating rectangles and a countable compact exhaustion. The measure is nonnegative by its construction. To recover \(\nu_f\) explicitly, fix \(M>0\) and \(A_0>M+1\). For any Borel \(C\subset[0,1]\times[-M,M]\), restrict \(\Gamma\) to pairs \(((s,u),(t,v))\) with \(A_0<s\le A_0+1\) and \((u,t-s)\in C\). This set automatically has \(t>0\) on the support because \(t=s+\Delta\), \(|\Delta|\le M\); it lies in bounded first-coordinate ranges. Under (15) its measure is
\[
 \int 1_{\{(u,\Delta)\in C\}}\nu_f(du,d\Delta)
       \int_{A_0}^{A_0+1}ds=\nu_f(C).
\]
Consequently the law determines the restriction of \(\nu_f\) to each compact displacement range, hence all of \(\nu_f\) by exhaustion. The infinite part is determined by subtracting the first marginal of \(\nu_f\) from the known first marginal \(du\) of \(\nu\). This proves injectivity of the parameter-to-law map. Distinguishing the signs of infinite escape would be impossible, which is why (1) uses the one-point compactification.

The full-sequence criterion follows rigorously. The measures \(\nu_X\) are relatively compact with limiting total masses one. If the positive-cloud pair converges, every convergent subsequence of \(\nu_X\) must yield the same cloud law by (14); injectivity forces all such \(\nu\)'s to agree. A relatively compact sequence in this metrizable weak topology with a unique cluster point converges. Conversely if \(\nu_X\) converges, (14) already proves pair convergence. The same argument identifies exactly all subsequential pair laws. No converse realization of candidate abstract \(\nu\) is needed.

For positive minima, the pair law has no point at a fixed first-coordinate threshold, and marginal first arrival times are finite and strictly positive almost surely with exponential rate one. The event of no marginal points before \(s,t\) in their respective coordinates corresponds in the common finite-offset intensity to excluding the union of two intervals in the variable \(s'\): \((0,s]\) or \((-\Delta,t-\Delta]\). Their union has length \(s+t-\ell_{s,t}(\Delta)\). Infinite-offset components independently contribute \(s+t\) times their total parameter mass. The combined negative logarithm of the no-point probability is thus \(s+t-\int\ell_{s,t}\,d\nu_f\). This proves (4), with (5) by elementary interval intersection. It also shows explicitly how finite translated offsets modify the minimum coupling; the five lines of the formula include arbitrary asymmetric displacement measures.

## 5. Joint arithmetic flags

The uniform congruence version of (14) shows independence of the cloud limit from the limiting residues in any fixed modulus. If \(a_X\to a\) profinitely, then for any fixed \(Q\) the residue \(a_X\bmod Q\) is eventually constant \(a\bmod Q\). A residue pair \((n,n+a_X)\bmod Q\) is therefore entirely specified by the corresponding residue of \(n\), uniform in the limit. Conditional on each compatible residue pair the Laplace functional main term is unchanged after division by \(1/Q+O(1/X)\). This gives joint independence and the exact residue distribution.

Take a fixed integer \(U\) and let \(Q_U=\prod_{p\le U} p^2\). The conditions of avoiding square divisors through \(U\) for \(n,n+a_X\) are joint residue observations modulo \(Q_U\). The probability that either coordinate has a square divisor at a prime \(p>U\) is bounded by
\[
 O\left(\sum_{p>U}p^{-2}+\frac{\pi(\sqrt{3X})}{X}\right)
 =O(U^{-1})+o(1)
 \tag{16}
\]
uniformly in \(|a_X|\le X/2\), by counting the single zero class modulo \(p^2\) in the shifted interval and a union bound. This remains sufficient conditional on any other fixed congruence observation of positive density after division by that fixed probability. Send \(X\to\infty\) first at fixed \(U\), then \(U\to\infty\). This proves joint convergence with the true squarefree flags and independence of the clouds. The limiting flags have exactly the distribution from a Haar-uniform profinite residue \(U'\) and its shift by \(a\). In particular the number of forbidden classes modulo each \(p^2\) for simultaneous squarefreeness is one if \(a\equiv0\bmod p^2\), two otherwise. Independent prime coordinates yield (3), positive as the losses are summable and individual factors never vanish.

For an actual integer \(m\ge4\), its minimum including zero residues is zero precisely when it is nonsquarefree; otherwise it equals the positive-remainder minimum, with the irrelevant \(p=2\) positive term tending to infinity after scaling. Thus joint flag convergence and the positive-arrival result (4) give the asserted actual-minima description. Conditional on both squarefree, all clouds and their positive minima retain (4) because of independence and positive conditioning probability (3). This proves Theorem B.

## 6. Exact scope and compatibility with the preceding companion

For a fixed shift, every retained \(p>W\) has \(\Delta_{p,X}=La/p\to0\) uniformly. Hence \(\nu_X\Rightarrow du\,\delta_0\), and the present result gives precisely the synchronous positive cloud. For the preceding companion's random shifts \(a\) uniform on \(1,\dots,H\), \(H=\lfloor\exp((\log X)^\theta)\rfloor\), fixed \(0<\theta<1\), the parameter converges **in probability** to
\[
 \nu(du,d\Delta)=1_{(0,\theta)}(u)\,du\,\delta_\infty(d\Delta)
                     +1_{(\theta,1)}(u)\,du\,\delta_0(d\Delta).
 \tag{17}
\]
Here is an independent short check, provided to clarify the exact relation to that result. Delete the middle primes \(H^{1/L}<p\le H^2\), whose total reciprocal weight divided by \(L\) is \(o(1)\). At high primes \(p>H^2\), \(|\Delta_{p,X}|\le LH/p\le L/H=o(1)\) for every shift. At low primes \(p\le H^{1/L}\), for every fixed \(R>0\), the probability of \(|\Delta_{p,X}|\le R\) is bounded by
\[
 \left(p^{-2}+H^{-1}\right)(2Rp/L+2).
\]
Multiply by \(1/(Lp)\) and sum \(W<p\le H^{1/L}\). The reciprocal-square and reciprocal-cube sums are negligible, and the remaining terms are \(O_R(H^{1/L}/(HL^2)+H^{1/L}/(HLW))=o(1)\), even by crude integer counting. Thus for every compact finite-displacement range the random low-prime parameter puts expected mass \(o(1)\) there. Markov's inequality and uniform continuity of any fixed test function on the compactification show that the low part tends in probability to mass at infinity, with first-marginal region \((0,\theta)\) by Mertens. This proves (17). Equation (14) is uniform in the shift, so averaging it also reproduces the random-shift conclusion, and (4) specializes to \(\exp[-\theta(s+t)-(1-\theta)\max(s,t)]\). The previous result on arithmetic flag pairs under random shifts separately uses uniformity of the shift modulo fixed moduli. We do not claim these two special cases as new; (17) simply verifies compatibility of the complete deterministic parameter formulation with them.

The exact new structural statement is identification and classification for arbitrary deterministic shifts, not a proposed value of \(\nu_X\) for any difficult specific arithmetical choice or an unrestricted realizability theorem. It does not require a shift to be slowly varying, logarithmic or random. No all-integer representation theorem or asymptotic exception-count theorem is claimed.

References:
- P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, Eq. (8) and following paragraph, https://www.renyi.hu/~p_erdos/1979-23.pdf.
- W. Howe, G. Huffman, J. Kohlmeyer, L. Kruer, *Infinitely Many Exceptions to a Prime-Square Representation Problem of Erdős*, Hexagon 2611.00750v1, November 11, 2026, https://hexagonmath.org/pdf/2611.00750v1, actual Thm1.1. Exact negative representation/exception order is prior.
- Accompanying January 1, 2027 manuscript, *The prime-square remainder cloud: exact Poisson law, squarefree conditioning, and two-scale shifted minima*, with its fixed and uniformly random shift theorems. The publication anchor will be pinned after release. The elementary marginal CRT argument in the companion is a direct antecedent of the shift-uniform factorization used here.

Final independent receipt: root, discovery and comb each cold HARD on the full 26,543-byte mathematical core, especially the shift-uniform Bonferroni Laplace transfer, signed-circle offset approximations, covariance identification, and joint profinite flags. Live WRS 14,045 and AIRR 5,298 broad prime-square remainder/residue/representation/#676 aliases no matching deterministic-shift classification; current targeted sources only the explicitly credited Howe–Huffman–Kohlmeyer–Kruer t=1 count and adjacent fixed-threshold work. Root canonical tree d707036 prior check found no match. The originating companion pin is pending public release, to be added editorially. No arbitrary residue-offset attainability claim.

Immutable preceding marked-cloud paper: https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Number-Theory/ErdosHoweHuffmanKohlmeyerKruer-PrimeSquareRemainders-ExactMarkedPoissonCloud-SquarefreeAndTwoScaleShiftedMinima-676-20270101/paper.pdf .
