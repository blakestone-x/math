# The prime-square remainder cloud: exact Poisson law, squarefree conditioning, and two-scale shifted minima

January 1, 2027

## Abstract

In 1979 Erdős asked about representations \(n=ap^2+b\), \(a\ge1\), \(0\le b<p\), and introduced the smallest scaled remainder \(\varepsilon_n=\min_{p\le\sqrt n}(n\bmod p^2)/p\). Howe, Huffman, Kohlmeyer and Kruer (Hexagon 2611.00750v1, November 11, 2026) proved the negative answer to the representation question, with exceptional count of order \(X/\log X\). We address a distinct fine-scale question. On the natural scale \(1/\log\log n\), the positive scaled prime-square remainders converge as a marked point process to a homogeneous Poisson process with uniform doubly-logarithmic prime marks, independent of squarefreeness and every fixed prime-power congruence observation. The minimum therefore has an explicit atom at zero and an exponential conditional distribution on squarefree integers. We further prove an exact two-scale shifted law: for a uniform random shift up to \(\exp((\log X)^\theta)\), \(0<\theta<1\), the two clouds have independent low-prime components of intensity \(\theta\) and a common high-prime component of intensity \(1-\theta\). The conditional squarefree positive minima consequently have a Marshall–Olkin bivariate exponential law. For fixed shifts the positive clouds coincide asymptotically. We make no first claim on the original existence of exceptional integers or their fixed-threshold count.

## 1. Exact statements and source

Write \(r_p(m)=m\bmod p^2\in\{0,\dots,p^2-1\}\) and
\[
 \varepsilon_m=\min_{p^2\le m}\frac{r_p(m)}p,\qquad
 \varepsilon_m^+=\min_{\substack{p^2\le m\\r_p(m)>0}}\frac{r_p(m)}p.
\]
The empty positive minimum is \(+\infty\). Erdős' direct original source is *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, equation (8) and following paragraph, author PDF https://www.renyi.hu/~p_erdos/1979-23.pdf (PDF page 7, actual scan read). It explicitly introduces \(\varepsilon_m\), notes that it tends to zero for almost all integers, and asks whether there are infinitely many failures of representation with \(r_p(m)<p\). The printed further speculation \(\limsup\varepsilon_m=\infty\) cannot hold literally for that definition because the allowed prime \(2\) gives \(\varepsilon_m\le3/2\) for \(m\ge4\). We do not infer an unstated corrected conjecture. The related representation problem is Erdős #676, https://www.erdosproblems.com/676.

The exact current prior is W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, *Infinitely Many Exceptions to a Prime-Square Representation Problem of Erdős*, Hexagon 2611.00750v1, November 11, 2026, https://hexagonmath.org/pdf/2611.00750v1, actual Theorem 1.1 and Sections 2–4 directly read: it establishes \(\#\{X<n\le2X:\varepsilon_n\ge1\}\asymp X/\log X\). Their separated-prime blocks and averaged small sieve resolve a difficult fixed-threshold problem. This is a different regime from the fine, vanishing threshold below. Neither the representation counterexample nor its order is re-proved or claimed new here.

For \(m\) uniform on \((X,2X]\cap\mathbb Z\), put \(L=\log\log X\), and define the marked positive-remainder point measure
\[
 \Xi_X(m)=\sum_{\substack{p^2\le m,\ p\ge3\\r_p(m)>0}}
 \delta_{\left(Lr_p(m)/p,\ \log\log p/L\right)}. \tag{1}
\]
We restrict to \(p\ge3\) to keep its second coordinate nonnegative; prime 2 can never contribute on a bounded horizontal scale for large \(X\). The support in the second coordinate lies in \([0,1]\) for all large \(X\) when \(m\le3X\), since \(p\le\sqrt{3X}<X\). Write \(\Xi\) for a Poisson point process on \([0,\infty)\times[0,1]\) with intensity \(dt\,du\) (Lebesgue measure). Point-measure convergence is in distribution for the vague topology, or equivalently here by the joint counts of bounded disjoint rectangles with zero-intensity boundaries and tightness on compact sets.

**Theorem 1.** As \(X\to\infty\), \(\Xi_X(m)\Rightarrow\Xi\), jointly and independently of the residue of \(m\) modulo any fixed integer \(Q\). More generally it converges independently of the squarefree flag \(\mathsf{SF}(m)=1_{\{m\text{ squarefree}\}}\), jointly with any fixed modulus residue. The latter residue and flag are allowed their exact arithmetic dependence. Consequently
\[
 L\varepsilon_m^+\Rightarrow \mathrm{Exp}(1),\qquad
 L\varepsilon_m\Rightarrow (1-\zeta(2)^{-1})\delta_0+
                \zeta(2)^{-1}\mathrm{Exp}(1). \tag{2}
\]
Conditional on squarefreeness, in any fixed progression where squarefreeness has positive density, the latter law is \(\mathrm{Exp}(1)\). Given any fixed number of the smallest positive remainders, their ordered values tend to the successive arrival times of a rate-one Poisson process, with independent uniform \([0,1]\) doubly-logarithmic prime marks. The same holds after conditioning on the squarefree flag if the conditioning event has positive probability. One may replace \(L\) in the scaling and marks by \(\log\log m\).

**Theorem 2 (fixed shifts).** For a fixed nonzero integer \(a\), the pair \((\Xi_X(m),\Xi_X(m+a))\) converges to \((\Xi,\Xi)\), independently of the exact limiting squarefree pair and every fixed congruence observation. For each prime let \(\nu_p(a)=1\) if \(p^2\mid a\), and \(2\) otherwise. Both squarefree flags equal one with limiting probability \(\prod_p(1-\nu_p(a)/p^2)>0\); conditional on both squarefree, \((L\varepsilon_m,L\varepsilon_{m+a})\Rightarrow(E,E)\) with \(E\sim\mathrm{Exp}(1)\). In general the zero/nonzero flag pair has its usual local arithmetic distribution, independent of the common positive cloud.

**Theorem 3 (random-shift two-scale law).** Fix \(0<\theta<1\), let \(H=\lfloor\exp((\log X)^\theta)\rfloor\), and choose \(m\) uniform on \((X,2X]\) and \(a\) independently uniform on \(1,\dots,H\). Let \(\Xi_0,\Xi_1,\Xi_c\) be three independent Poisson processes with respective intensities \(dt\,du\) on \([0,\infty)\times[0,\theta)\), the same low region for \(\Xi_1\), and the high region \([0,\infty)\times(\theta,1]\) for \(\Xi_c\). Then
\[
 (\Xi_X(m),\Xi_X(m+a))\Rightarrow(\Xi_0+\Xi_c,\Xi_1+\Xi_c). \tag{3}
\]
This convergence is joint with both residues modulo every fixed \(Q\), and with the two squarefree flags, and the limiting cloud triple is independent of all these arithmetic observations. The residue pair is uniform modulo \(Q\) in the limit; both squarefree flags are independent with common probability \(\zeta(2)^{-1}\) (though the flags are not each independent of their own residues modulo \(Q\)). In particular conditional on both squarefree, the two scaled minima tend to a bivariate law with survival function
\[
 \Pr(E_0>s,E_1>t)=
 \exp[-\theta(s+t)-(1-\theta)\max(s,t)]\quad (s,t\ge0). \tag{4}
\]
This is a Marshall–Olkin exponential distribution, obtained by competing independent low-prime and common high-prime arrival clocks. Conditional on any fixed positive-density congruence and squarefree observation, the same positive-minima law holds; the actual minima are zero in their respective non-squarefree coordinates.

These are natural-density/dyadic sampling limits, not pointwise estimates for unusually large remainders.

## 2. Uniform local counts and negligible discarded prime scales

Take \(X\) sufficiently large, \(L=\log\log X\), and \(m\) uniform on the indicated integer interval. We may use \(X\) integer; real \(X\) differs by \(O(1)\) endpoints. Let \(T>0\) be fixed. For any integer \(b\) with \(|b|\le H\) where \(H=X^{o(1)}\) (including fixed shifts), and a prime \(p\le\sqrt{3X}\), the probability
\[
 0< Lr_p(m+b)/p\le T
\]
is at most
\[
 \left(\frac1{p^2}+\frac1X\right)\left(\frac{Tp}{L}+1\right). \tag{5}
\]
Indeed the event consists of at most \(Tp/L+1\) residue classes modulo \(p^2\) and each has count \(X/p^2+O(1)\) on the shifted interval, uniformly in the shift. Its occurrence with the additional constraint \(p^2\le m+b\) is only smaller.

Let
\[
 Z=X^{1/L},\qquad W=\exp(L^2),
\]
so \(\log\log Z=L-\log L\) and \(\log\log W=2\log L\). Both tend to infinity, \(W<Z<\sqrt X\) eventually. Summing (5) for \(Z<p\le\sqrt{3X}\) shows that the expected number of positive points with first coordinate at most \(T\) from these primes is \(o(1)\), uniformly in the shift. Specifically the main sum \(T L^{-1}\sum_{Z<p\le\sqrt{3X}}1/p=O_T(\log L/L)\) by Mertens; \(\sum_{p>Z}p^{-2}=o(1)\); \((T/(LX))\sum_{p\le\sqrt{3X}}p=O(T/(L\log X))\) by the prime counting bound; and \(\pi(\sqrt{3X})/X=o(1)\). For \(p\le W\) the reciprocal sum contributes \(O_T(\log L/L)\), but the crude \(+1\) term in (5) would give an unwanted constant. Use instead that a positive residue cannot contribute at all for \(p<L/T\); summing \(1/p^2\) only above \(L/T\) gives \(o(1)\), while the rounding terms \(p/X\) and \(1/X\) are negligible. Thus these low primes also contribute \(o(1)\). In particular deleting all points outside
\[
 W<p\le Z \tag{6}
\]
changes the point process on any fixed compact horizontal range with probability \(o(1)\), uniformly in the allowed shifts. On (6), the inequality \(p^2\le m+b\) holds automatically for large \(X\), since \(Z^2=X^{2/L}=o(X)\).

For an interval \(I=(s,t]\subset[0,T]\), let \(R_p(I)\) be the positive integer residue set \(r\) with \(Lr/p\in I\), and let \(\rho_p(I)=|R_p(I)|/p^2\). The choice of open or closed endpoints causes at most one residue per endpoint. Uniformly for \(p>W\) and fixed bounded \(I\) we have
\[
 \rho_p(I)=\frac{|I|}{Lp}+O(p^{-2}). \tag{7}
\]
The interval lies entirely within the allowed positive residues modulo \(p^2\) eventually. For a rectangle \(A=I\times J\) with \(J\) an interval in \([0,1]\), attach the deterministic prime mark condition \(u_p=\log\log p/L\in J\); define \(\rho_p(A)=1_{\{u_p\in J\}}\rho_p(I)\). On any retained set with marks from a fixed subinterval of \([0,1]\), Mertens gives
\[
 \sum_p \rho_p(A)\longrightarrow |I|\,|J\cap\text{retained mark region}|,\qquad
 \max_p\rho_p(A)\to0,\qquad \sum_p\rho_p(A)^2\to0. \tag{8}
\]
For example a positive fixed mark bound \(u\) corresponds to \(p=\exp((\log X)^u)\); its reciprocal sum has main value \(uL+O(1)\). The limits also apply at zero and one by deleting (6), whose mark endpoints converge to zero and one. Uniformly bounded total reciprocal weight after dividing by \(L\), and the summable error from \(p>W\), justify (8) for all the fixed rectangles used below.

## 3. CRT and marked Poisson convergence

Consider finitely many pairwise disjoint bounded rectangles \(A_j\). The joint factorial moment with total order \(r\) of their counts in the truncated process (6) is a sum over assignments of \(r\) labelled points to distinct primes, with each label required to lie in its rectangle. A single prime can contribute to at most one rectangle and one point, so only distinct primes occur in this expansion. For an assignment \(p_1,\dots,p_r\), the joint event requires \(m\) to lie in a Cartesian product of specified residue classes, with CRT modulus \(d=\prod_i p_i^2\). Its probability is
\[
 \prod_i\rho_{p_i}(A_{j(i)})+O(d/X). \tag{9}
\]
The coarse error \(O(d/X)\) bounds the number of possible residue classes times the per-class rounding error \(O(1/X)\). Because \(p_i\le Z=X^{1/L}\), the sum of all these errors over at most \(Z^r\) assignments is \(O_r(Z^{3r}/X)=o(1)\). If we also impose a fixed congruence \(m\equiv b\bmod Q\), all retained primes are coprime to \(Q\) eventually; the main term is divided by \(Q\), with \(O_Q(d/X)\) rounding error. Finite unions of congruences are handled the same way.

By (8), the main sum in (9) converges to the product of the limiting intensity powers of the rectangles: summing over all assignments gives that product, and the omitted collisions of prime labels cost \(o(1)\) by the vanishing squared masses and bounded total masses. Hence joint factorial moments converge to those of mutually independent Poisson counts. These determine the distribution. For completeness, ordinary moments are finite sums of factorial moments. Uniform boundedness of the moments of each higher fixed order gives tightness and uniform integrability at lower orders; any subsequential law has the same moments as the independent Poisson vector, whose joint mgf is finite in a neighborhood of zero (indeed everywhere). Thus the full vector converges. The same is true conditional on any fixed congruence of positive limiting probability, with identical limiting moments.

The neglected-prime estimate shows that the untruncated process has the same count-vector limits. Bounds on expected counts on compact rectangles follow from (5),(8); together with the count-vector convergence on finite rectangle partitions, they yield vague convergence to the Poisson measure. Equivalently approximate a compactly supported continuous nonnegative test function by rectangle-step functions with uniform error, using the uniform compact count bound to control the Laplace functional error. This proves Theorem 1 for the cloud and finite congruences.

Squarefreeness is a limit of finite congruence observations. Uniformly for shifts \(|b|\le H=X^{o(1)}\),
\[
 \Pr(\exists p>U:\ p^2\mid m+b,\ p^2\le m+b)
 \ll \sum_{p>U}p^{-2}+\frac{\pi(\sqrt{3X})}{X}\ll U^{-1}+o(1). \tag{10}
\]
Indeed count each residue class zero directly and use a union bound. For fixed \(U\), the condition of no square divisor among primes at most \(U\) is a union of classes modulo their squared product. The preceding independence with residues therefore gives independence with this truncated flag. Let \(X\to\infty\) at fixed \(U\), then \(U\to\infty\) in (10). This gives joint convergence and independence with the true flag and any fixed \(Q\); the squarefree probability is \(\prod_p(1-p^{-2})=1/\zeta(2)\). Conditional on a fixed congruence of positive density, (10) remains sufficient after division by the fixed congruence probability, and the same argument applies conditional on squarefreeness whenever the event has positive limiting probability.

For each fixed \(t\ge0\), the event \(L\varepsilon_m^+>t\) means the point measure has no point of first coordinate in \((0,t]\) (prime 2 is irrelevant for large \(X\)). The limiting probability is \(e^{-t}\). The squarefree flag distinguishes whether \(\varepsilon_m=0\) or equals \(\varepsilon_m^+\); this proves (2). The distribution at zero itself is correctly the nonsquarefree mass; convergence in distribution is asserted, not a continuous CDF at that atom. The first \(j\) arrivals and their marks follow from the ordinary continuous mapping on point measures when the limiting first coordinates are positive, finite and distinct, as holds almost surely for any fixed \(j\). To remove a horizontal truncation \(T\), take \(T\to\infty\) after the point-measure limit; the Poisson count in \([0,T]\times[0,1]\) tends to infinity in probability. Independent uniform marks and gamma arrival times are the standard restriction/factorization properties of intensity \(dt\,du\). Finally \(\log\log m=L+O(1/\log X)\) uniformly on the dyad, so the scaling change tends uniformly to one on bounded point regions; continuous tests and compact count tightness justify the alternative normalization.

## 4. Fixed shifts and their squarefree flags

Let \(a\) be fixed. On the common retained prime set (6), if \(m\) and \(m+a\) cross a residue seam modulo \(p^2\), the two residues can differ by nearly \(p^2\). The probability that this happens for ANY retained prime is
\[
 \ll \sum_{p>W}\left(\frac{|a|+1}{p^2}+\frac{|a|+1}{X}\right)=o(1), \tag{11}
\]
where the sum in the second term is through \(Z\). This bound follows from at most \(|a|+1\) seam-adjacent residue classes at each p. Include in the same estimate the cases where one residue is zero and the other positive. Off those events both positive scaled remainders at each retained prime differ by at most \(L|a|/W=o(1)\). They have the same mark \(u_p\). For compactly supported continuous tests, the difference of their sums tends to zero in probability: uniform continuity controls each matched point, the number of points in a slightly larger compact set is tight by (5), and outside it neither test is nonzero. Thus the pair converges to the common cloud.

The joint cloud is independent of each finite pair of residue observations because these are determined by \(m\bmod Q\) for a fixed shift; conditional on a compatible residue pair the same law holds. The extension to the true squarefree pair uses (10) for each coordinate, and the density that both are squarefree equals the CRT product \(\prod_p(1-\nu_p(a)/p^2)\), where the two forbidden residues are \(0,-a\) and coincide exactly when \(p^2\mid a\). This product is positive since each factor is positive even at \(p=2\) and its losses are summable. The flag pair can have dependence, which is retained. Applying the positive-minimum conclusion proves Theorem 2.

## 5. Random shifts: independent low and synchronous high primes

Fix \(0<\theta<1\) and the random \(a\in[1,H]\). Define two additional scales
\[
 Y=H^{1/L},\qquad V=H^2.
\]
For large \(X\), \(W<Y<V<Z\): their log magnitudes have leading powers \((\log X)^\theta/L\), \(2(\log X)^\theta\), and \((\log X)/L\), respectively, which give the stated strict comparisons. Moreover \(\log\log Y/L\to\theta\) and \(\log\log V/L\to\theta\). The intermediate range \(Y<p\le V\) has reciprocal mass \(O(\log L)\), so (5) proves that the expected number of its points in bounded horizontal ranges is \(O_T(\log L/L)+o(1)\) for either coordinate uniformly in the shift. We may therefore delete that range. Call \(W<p\le Y\) the low primes and \(V<p\le Z\) the high primes.

For high primes the analogue of (11), conditional on any \(a\le H\), gives seam or zero mismatch probability
\[
 \ll \sum_{V<p\le Z}\left(\frac{H+1}{p^2}+\frac{H+1}{X}\right)
 \ll H/V + HZ/X+o(1)=o(1). \tag{12}
\]
Off these events both scaled positive remainders differ by at most \(LH/V=o(1)\). The compact count tightness argument of Section 4 proves that the two high-prime clouds asymptotically coincide, uniformly in \(a\). We may use only the high cloud of \(m\), calling it the common component.

It remains to establish the joint law of three retained components: low primes of \(m\), low primes of \(m+a\), and high primes of \(m\). Take finite families of disjoint rectangles within each component (they need not be disjoint across different components). Expand their joint factorial moments of total order \(r\). Within each component prime labels are distinct as before. Low labels across the two different low components MAY coincide; the proof accounts for these coincidences rather than assuming independent residue observations. No low prime coincides with a high prime.

Fix one assignment of labels and condition first on the integer shift \(a\). For every high prime the required residue condition at \(m\) is exactly \(R_p(I)\). For a low prime occurring once, the required residue condition at \(m\) is \(R_p(I)\) or its translate by \(-a\bmod p^2\), so its class count is independent of the shift. For a low prime occurring in both components, with respective sets \(R_p^0,R_p^1\), the residue condition at \(m\) is the intersection \(R_p^0\cap(R_p^1-a)\). Its conditional density is
\[
 c_p(a)=\frac{|R_p^0\cap(R_p^1-a)|}{p^2}. \tag{13}
\]
CRT over all DISTINCT assigned primes gives the arithmetic mean in \(m\) equal to the product of these densities, plus a total rounding error \(O_r(Z^{2r}/X)\) for this assignment, uniformly in the shift. Summing over at most \(Z^r\) assignments costs \(O_r(Z^{3r}/X)=o(1)\). This step is unchanged if we impose either or both of the fixed congruences for \(m,m+a\) modulo \(Q\); after conditioning on \(a\), these constraints are either inconsistent (zero) or give one residue class for \(m\), contributing \(1/Q\) and an \(O_Q(Z^{2r}/X)\) error. It is enough to consider individual compatible residue pairs of the two observations, and finite unions subsequently.

Average the main term over \(a\). For a low prime occurring in both components, its intersection density has average exactly
\[
 \frac1{p^2}\sum_{a\bmod p^2}c_p(a)
       =\frac{|R_p^0|\,|R_p^1|}{p^4}
       =\rho_p(I_0)\rho_p(I_1). \tag{14}
\]
For distinct such primes the functions in (13) have coprime periods. Let \(D_a\) be the product of their squared moduli (empty product 1), so \(D_a\le Y^{2r}\). The periodic product of the intersection densities is in \([0,1]\). Its mean over \(1,\dots,H\) differs from its CRT product mean by at most \(O(D_a/H)\), by counting complete periods and one incomplete period. If a fixed residue condition \(a\equiv c\bmod Q\) is imposed, use the combined modulus \(QD_a\), with main mean divided by \(Q\) and error \(O_Q(D_a/H)\). In the absence of shared low primes, the product is constant and the same assertions hold.

Crucially, the error in this shift average must not be summed over the unweighted number of high-prime choices. For every fixed arrangement of low labels (at most \(Y^r\) choices), the densities from all high labels factor out of the shift average and are products of \(\rho_p(A)\). Summing these nonnegative products over distinct high assignments is \(O_{r,T}(1)\) by the bounded total masses in (8), even if we enlarge to all assignments. The factors from singly occurring low primes are \(\le1\) and can be discarded in this error estimate. Thus the total shift-average error is
\[
 O_{r,T,Q}(Y^{3r}/H)=o(1), \tag{15}
\]
since \(Y=H^{1/L}\). This weighted accounting is necessary because \(Z\) can be much larger than every fixed power of \(H\).

After (14), the main terms are products of the individual densities of all labelled points, INCLUDING two distinct factors when the two low labels coincide numerically. By (8) restricted to low and high regions, the sums of individual densities tend to rectangle volumes cut at mark \(\theta\). The within-component distinct-prime constraints discard a total \(o(1)\) from the fully unrestricted product, since a collision costs a sum of products of two densities at the same prime, bounded by the vanishing maximal density times bounded sum. The permitted cross-component low collisions already contribute exactly the corresponding product and need not be removed. Consequently the joint factorial moments converge to the independent Poisson factorial moments for the three components. Imposing a residue pair modulo \(Q\) introduces exactly the main factor \(1/Q^2\): \(m\) is constrained to the first residue, \(a\) to the difference of the required residues. The preceding error estimates hold uniformly for this fixed choice. Thus the triple is independent of both residues, whose limiting joint law is uniform.

The same moment determination, compact count tightness and continuous test arguments as in Section 3 yield point measure convergence of the retained triple to the independent components stated in Theorem 3. Restore the intermediate and extreme prime ranges by their expected-count bounds, and identify the two high clouds by (12). This proves (3). Squarefree independence follows by taking \(Q\) to include the prime-square moduli up to a fixed \(U\), then using (10) and sending \(U\to\infty\). For the random shift the two residues modulo any such product are independently uniform; hence the two limiting squarefree flags are independent. Jointly with some other fixed congruence observation, their exact finite-prime arithmetic dependence is retained. Independence from the cloud triple continues to hold.

Finally under both squarefree flags, the smallest points in the independent low processes have respective exponential rate \(\theta\) in their first coordinates, and the smallest point in the common high process has exponential rate \(1-\theta\). Their minima with the common one are the two limiting scaled minima. The probability that the first exceeds \(s\) and second exceeds \(t\) is the product of the three no-point probabilities: in the low regions up to \(s\), up to \(t\), and common high region up to \(\max(s,t)\). This is exactly (4). Conditional on positive probability residue/flag combinations the positive clouds retain the same law. At nonsquarefree coordinates the actual minimum is zero. This completes Theorem 3.

## 6. Consequences, distinctions, and reference scope

The scale of the typical positive minimum is \((\log\log n)^{-1}\), and its minimizing prime is not located at a deterministic single scale: the normalized doubly-logarithmic mark tends to the uniform distribution. The first \(j\) positive minima have the joint law of ordered point arrivals, not independent exponentials as unordered values (the successive spacings are independent exponentials). The fixed-shift result shows that the fine positive minima of adjacent integers are almost perfectly coupled on this scale, even though their zero atoms depend on the finite square divisibility observations. The mesoscopic random shifts resolve this coupling exactly, with common intensity decreasing linearly in the doubly-logarithmic shift exponent. The one-dimensional conditional law is the same at every allowed mark scale and survives finite progression conditioning.

Our method uses uniform finite CRT and summable rounding errors, not the fixed-threshold exception argument of Howe–Huffman–Kohlmeyer–Kruer. The theorem at \(t=1\) there concerns a tail whose scaled threshold tends to infinity; convergence at fixed scaled \(t\) here cannot recover that tail. We do not claim an asymptotic for fixed-threshold exceptional counts or an all-integer bound. We also do not claim deterministic two-scale shift laws for arbitrary growing shifts; random uniform shifts are essential in (14)–(15).

References:
- P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, Eq. (8) and following paragraph. Direct scan https://www.renyi.hu/~p_erdos/1979-23.pdf PDF p. 7. Also *Some Unconventional Problems in Number Theory*, Mathematics Magazine 52 (1979), pp. 67–70, alternate source for the representation question, https://www.renyi.hu/~p_erdos/1979-22.pdf.
- W. Howe, G. Huffman, J. Kohlmeyer, L. Kruer, *Infinitely Many Exceptions to a Prime-Square Representation Problem of Erdős*, Hexagon 2611.00750v1, November 11, 2026, https://hexagonmath.org/pdf/2611.00750v1 . Actual Theorem 1.1 and full Sections 2–4 directly retrieved. Exact original negative answer and X/log X count are their antecedent, not a contribution here.
- Classical Mertens prime reciprocal asymptotic, prime counting upper bound, finite CRT, and elementary moment characterization of Poisson distributions are the only analytic and probabilistic inputs.

Independent root, discovery and comb each returned cold HARD on the complete 26,779-byte mathematical core, including the weighted high-label shift error, zero-residue exclusion, and finite-prime squarefree conditioning. Exact current searches retrieved the actual 1979 p. 77 primary and Howe–Huffman–Kohlmeyer–Kruer fixed-threshold theorem, with earlier entropy-sieve work but no matching fine remainder cloud or shifted law. Live WRS 14,045 and AIRR 5,295 broad prime-square remainder/residue/representation/#676 aliases no matching record; complete canonical own tree d707036 (root independently screened broad PrimeSquareRemainders and Erdős #676) no matching packet. This is not an exhaustive priority claim. Final frozen.
