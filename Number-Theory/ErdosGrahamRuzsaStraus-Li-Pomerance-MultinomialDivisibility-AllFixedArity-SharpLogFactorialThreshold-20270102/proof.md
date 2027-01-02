# The universal fixed-arity binomial-versus-multinomial divisibility threshold

## Abstract

For a fixed number \(r\ge2\) of independent macroscopic summands \(a_1,\ldots,a_r\), let \(T=\sum_i a_i\) and \(B_r=T!/\prod_i a_i!\). We determine the sharp typical scale of the first \(k\) for which \(\binom Tk\) fails to divide \(B_r\): its logarithm is \(\sqrt{\log(r!)\log T}+O_r(\log\log T)\). In particular for every constant \(c<\sqrt{\log(r!)}\) almost every macroscopic \(r\)-split simultaneously has divisibility for all \(k\le\exp(c\sqrt{\log T})\), and for every \(c>\sqrt{\log(r!)}\) almost every such split fails at the prescribed integer \(k=\lfloor\exp(c\sqrt{\log T})\rfloor\). The \(r=2\) case is our preceding result extending Erdős Problem 728 and Sothanaphan–Pomerance's explicit sharp-constant question. The new feature is the exact all-arity constant \(\log(r!)\), which arises from the volume of the no-carry simplex for independent base-\(p\) digits. We retain all prime-power valuations and all smaller \(k\), and generalize the moving-prime Fourier argument to the \(r\)-dimensional simplex with an additional prime-dependent first-digit cut. No claim is made for arity growing with the input, equal summands, or a sharp second-order centering.

## 1. Statements

Fix \(r\ge2\) and let the \(a_i\) be independently uniform in \(\{1,\ldots,X\}\). Write
\[
 T=\sum_{i=1}^{r}a_i,\qquad B_r=\binom{T}{a_1,\ldots,a_r}
       =\frac{T!}{\prod_{i=1}^r a_i!},\qquad
 F_r=\min\{1\le k\le T:\binom Tk\nmid B_r\}.
\]
If this last set is empty put \(F_r=T+1\). Set \(\lambda_r=\log(r!)\).

**Theorem.** There exists a constant \(C_r>0\), depending only on the fixed arity, such that
\[
 \Pr\left(\left|\log F_r-\sqrt{\lambda_r\log T}\right|
                          >C_r\log\log T\right)
                       =O_r((\log X)^{-1/2}).                 \tag{1}
\]
In particular for each fixed \(c>\sqrt{\lambda_r}\) the prescribed coefficient \(\binom T{\lfloor e^{c\sqrt{\log T}}\rfloor}\) fails to divide \(B_r\) with probability \(1-O_{r,c}((\log X)^{-1/2})\). The assertion of prescribed failure also holds at a gap with logarithm \(\sqrt{\lambda_r\log T}+C'_r\log\log T+O(1)\) for a sufficiently large constant \(C'_r\).

All conclusions remain valid when the vector \((a_1,\ldots,a_r)/X\) is uniform over the integer points in any fixed bounded Jordan-measurable positive-volume subset of \((0,\infty)^r\). Also if \(T\) is uniform in \([X,2X]\cap\mathbb Z\) and the \(r\)-split is sampled uniformly from the compositions with each \(a_i\ge\epsilon T\), \(0<\epsilon<1/r\) fixed, the same exceptional proportion bound holds. In particular for a natural-density-one set of target integers T the exceptional fraction of such uniform compositions tends to zero. No assertion is made for every composition of such targets.

For \(r=2\) this is the full-row theorem of [F, P], already obtained separately. The new statement for every fixed \(r\ge3\) extends the probability law for the meaningful factorial comparison in the direction \(a_1!\cdots a_r!\mid (T-k)!k!\), equivalent to \(\binom Tk\mid B_r\), and its first failure. It is not the unrestricted \(\#729,\#401,\#400\) existence or exact optimum problem. The all-arity constant is not \((r-1)\log2\): the no-carry set is an \(r\)-dimensional simplex, not a product of independent binary conditions.

## 2. Multinomial valuations and digit counts

For a prime \(p\) and each positive integer \(j\),
\[
 C_{p,j}=\left\lfloor\frac{T}{p^j}\right\rfloor
        -\sum_{i=1}^r\left\lfloor\frac{a_i}{p^j}\right\rfloor
        =\left\lfloor\sum_{i=1}^r \{a_i/p^j\}\right\rfloor
                                \in\{0,\ldots,r-1\}.            \tag{2}
\]
Legendre gives \(V_p:=v_p(B_r)=\sum_{j\ge1}C_{p,j}\). In particular every carry is nonnegative. If the \(r\) base-\(p\) digits at position \(j-1\) sum to at least p, they force \(C_{p,j}\ge1\) regardless of all other digits. For \(D=\lfloor\log X/\log p\rfloor\), uniform independent residues modulo \(p^D\) give \(D\) independent forced-positive indicators with Bernoulli parameter
\[
 q_{p,r}=1-\nu_{p,r},\qquad
 \nu_{p,r}=\frac{\binom{p+r-1}{r}}{p^r}
     =\frac1{r!}\prod_{i=0}^{r-1}(1+i/p).                     \tag{3}
\]
The exact count of weak nonnegative digit compositions of sum ≤p−1 is \(\binom{p+r-1}{r}\) by stars and bars; no digit can exceed p−1 when the sum is ≤p−1. This proves (3). For \(p\ge2\), the product decreases with \(p\); \(\nu_{p,r}\in[1/r!,(r+1)/2^r]\subset[1/r!,3/4]\). Thus \(q_{p,r}\ge1/4\), \(q_{p,r}/(1-q_{p,r})\le r!\), and
\[
 \nu_{p,r}=(r!)^{-1}(1+O_r(1/p)) \qquad(p\to\infty).
\]
We may lower-bound the actual valuation by the number of these positive indicators even when an individual carry has value greater than one.

Conversely, **zero valuation** is equivalent to all interacting digit sums being at most p−1. If every digit sum is at most p−1, then each partial sum of residues is less than \(p^j\) by the geometric bound, and each \(C_{p,j}=0\). If any digit sum is ≥p then its level forces a positive term, as above. In particular under uniform residues modulo \(p^D\), the exact no-carry fraction through level D is \(\nu_{p,r}^D\). The equivalent condition \(\sum_i\{a_i/p^j\}<1\) at each level is the indicator of the unit simplex on the \(r\)-torus. If \(p^{D+1}>r X\), all higher valuation terms vanish because \(T\le r X\), so these finite digit tests characterize \(V_p=0\) exactly.

For the comparison coefficient, for \(1\le k\le T\),
\[
        W_p(k):=v_p\binom Tk
              =\sum_{j\ge1}1_{\{T\bmod p^j<k\bmod p^j\}} .     \tag{4}
\]
All terms are zero or one. Divisibility holds precisely when \(W_p(k)\le V_p\) for every prime p. This comparison concerns the full prime valuations, not just their supports.

## 3. Subcritical side simultaneously for every smaller argument

Put \(L=\log X\), \(s_*=\sqrt{\lambda_r L}\),
\[
 M=\lfloor e^{s_*-C\log L}\rfloor,\qquad H_0=M^3
\]
with a fixed sufficiently large \(C\), for instance \(C=40\) works for each fixed r once X is sufficiently large (constants in estimates may depend on r). As \(X\to\infty\), \(M=X^{o(1)}\) tends to infinity. We show
\[
                         \Pr(F_r\le M)=O_r(L^{-1/2}).           \tag{5}
\]
The law of T has individual point masses at most \(1/X\), because convolution of a uniform integer law with any probability law cannot increase its maximum mass. Also \(r\le T\le rX\). Discard \(T<M\) at probability at most \((M/X)^r\), since that event implies every \(a_i<M\).

### 3.1 Small primes, including arbitrarily high powers

For all \(p\le2M\), exclude any multiple of \(p^j>H_0\) in \((T-M,T]\). As in [F], a possible multiple requires \(p^j\le rX\); its probability costs \(O_r(M/p^j+M/X)\) because there are \(O_r(X/p^j+1)\) multiples in the range and each covers at most M possible endpoints. For each p the sum \(p^{-j}\) over \(p^j>H_0\) is at most \(2/H_0\), and only \(O_r(L)\) exponents occur below \(rX\). Thus these exclusions cost
\[
 O_r(M^2/H_0+M^2L/X)=O_r(1/M+M^2L/X).
\]
On its complement (4) gives \(W_p(k)\le J_p:=\lfloor 3\log M/\log p\rfloor\) for all \(k\le M\), because every nonzero term above \(H_0\) would require a multiple in the excluded window (as \(p^j>M\ge k\)). This is one exclusion for all k simultaneously.

For \(p\le2M\), \(D_p=\lfloor L/\log p\rfloor\) satisfies \(p^{D_p}\le X\), \(D_p\gg_r\sqrt L\), \(J_p/D_p=O_r(L^{-1/2})\). The joint residue distribution of \(r\) uniform integers in \([1,X]\) is dominated by \(2^r\) times the law of independent uniform residues modulo \(p^{D_p}\), since each residue has relative weight at most two. By (2),(3),
\[
 \Pr(V_p<J_p)
   \le 2^r \nu_{p,r}^{D_p}
      \sum_{i=0}^{J_p}\binom{D_p}{i}(r!)^i .                   \tag{6}
\]
The factor \((r!)^i\) bounds the Bernoulli probability ratio even though it is not generally at most one. The logarithm of the sum is \(o_r(D_p)\) uniformly, by the binomial entropy bound and \(J_p/D_p=O_r(L^{-1/2})\). If \(p\le L^2\), \(D_p\gg L/\log L\) and \(\nu_{p,r}\le3/4\), so their sum in (6) is \(e^{-\Omega_r(L/\log L)}\). If \(L^2<p\le\sqrt{2M}\), use \(D_p\ge2L/\log(2M)-1\) and \(\ln\nu_{p,r}=-\lambda_r+O_r(L^{-2})\); their sum is
\[
 \exp\{\tfrac12\log(2M)-(\lambda_r-o_r(1))2L/\log(2M)\}
                             =e^{-\Omega_r(\sqrt L)}.
\]
Finally for \(\sqrt{2M}<p\le2M\) we have \(J_p\le6\). The sum in (6) is \(O_r(L^6)\). With \(s=\log(2M)=s_*-C\log L+O(1)\), summing the exponential part over these primes gives
\[
  O_r(L^6 e^{s-\lambda_r L/s})
          = O_r(L^{6-2C}),
\]
up to a fixed constant factor, since \(s-\lambda_rL/s=-2C\log L+O_r(1+(\log L)^2/\sqrt L)\). Thus all small primes obey the desired comparison for every \(k\le M\), apart from the negligible cutoff and probability bounds just calculated.

### 3.2 Larger primes: the r-coordinate initial simplex

For \(p>M\), if any \(k\le M\) has \(W_p(k)\ge2\), then \(T\bmod p^2<M\) and \(p^2\le T\) by (4). This is because every \(k\bmod p^j=k\), and at least one contributing level has \(j\ge2\); reduction modulo \(p^2\) gives a residue smaller than k. Since \(T\ge M\), such a level has \(p^j\le T\). The probability of any such event for any prime \(p>M\) is
\[
 O_r\left(M\sum_{p>M}p^{-2}+M\sqrt{rX}/X\right)
                         =O_r(1/\log M+M/\sqrt X),             \tag{7}
\]
using the point-mass upper bound and Chebyshev prime-count estimate as in [F]. Outside these exclusions a failure for a large prime requires \(W_p(k)=1,\ V_p=0\). Necessarily \(T\bmod p<k\le M\), since some level contributes in (4) and reduces to that first-level condition modulo p. Under \(V_p=0\) the first digit sum is exactly \(T\bmod p\). Thus
\[
                         \sum_i(a_i\bmod p)<M .
\]
For \(p>M\) the exact number of favorable ordered digit vectors is \(\binom{M+r-1}{r}=O_r(M^r)\). All remaining retained levels have no-carry probability \(\nu_{p,r}\). For \(D=\max(1,\lfloor L/\log p\rfloor)\), note \(p^D\le X\) except \(X<p\le rX\) with \(D=1\); every residue's actual relative weight is at most \(r+1\) for all \(p\le rX\). Consequently
\[
 \Pr\{\exists k\le M: W_p(k)=1,\ V_p=0\}
 \ll_r (M/p)^r \nu_{p,r}^{D-1}
 \ll_r (M/p)^r e^{-\lambda_r L/\log p}.                         \tag{8}
\]
We used \(D-1\ge L/\log p-2\) and \(D/p=o(1)\) uniformly for \(p>M=e^{s_*+O(\log L)}\), together with (3). No prime \(p>rX\) contributes.

Sum (8) over dyadic ranges \([P,2P]\) beginning at \(P=M\); at most \(O_r(L)\) ranges suffice. Counting all integers rather than only primes is an upper bound. Each range contributes at most
\[
 O_r(M^r P^{-(r-1)}e^{-\lambda_r L/\log(2P)})
 =O_r\big(\exp\{r\log M-(r-1)u-\lambda_rL/u\}\big),\quad
                                     u=\log(2P)\ge\log M+\log2.
\]
For \(r=2\) use \(u+\lambda_2 L/u\ge 2s_*\) to get aggregate \(O(L^{1-2C})\), as in [F]. For \(r\ge3\), the function \(f(u)=(r-1)u+\lambda_r L/u\) is increasing over this entire range for large X: its derivative is \((r-1)-\lambda_r L/u^2\ge r-2-o_r(1)>0\), since the lower endpoint is \(s_*+O_r(\log L)\). Thus the displayed exponent is maximized at \(u=\log M+\log2\). It is at most \(\log M-\lambda_r L/\log M+O_r(1)=-2C\log L+O_r(1)\). Hence the aggregate for \(r\ge3\) is also \(O_r(L^{1-2C})\).

In particular one must minimize the large-prime exponent only on \(u\ge\log M\). Using the unconstrained saddle point \(\sqrt{\lambda_r L/(r-1)}\) when \(r>2\) and \(M\) is near the threshold would give an incorrect constant, since that saddle lies below the allowed prime range. Equations (6)–(8), the three cutoff estimates, and \(\log M\asymp_r\sqrt L\) prove (5).

## 4. Supercritical side for prescribed arguments

We prove a stronger uniform-in-the-short-interval statement which immediately also supplies the first-failure upper bound: for
\[
 \log K=c\sqrt L+O(1),\quad c>\sqrt{\lambda_r},
 \qquad\text{or}\qquad
 \log K=s_*+C\log L+O(1),                                     \tag{9}
\]
where \(C=40\), with probability \(1-O_{r,c}(L^{-1/2})\) every integer \(K\le k\le\lfloor1.1K\rfloor\) fails divisibility, with a **single** prime obstruction.

### 4.1 Flexible band choice

We use the precise elementary alignment lemma of [P, §2], with \(c_0=\lim\log K/\sqrt L\) equal to c or \(\sqrt{\lambda_r}\). Its proof is repeated here to check the dependence on fixed arity. Vary \(s\) between \(\log(1.25K)\) and \(\log(1.45K)\). The range of \(L/s\) has length tending to \(d_0=\log(1.45/1.25)/c_0^2>0\). Choose \(\gamma>0\) smaller than both \(d_0/20\) and \(1/20\), and find s in that interval where the distance of \(L/s\) from the integers is at least \(2\gamma\): the excluded intervals have length \(4\gamma\) each and are disjoint, whereas the available continuous interval eventually has length \(>10\gamma\). Set \(P=e^s,\ D=\lfloor L/s\rfloor\), and \(\mathcal P\) the primes from P to \(P(1+1/D)\). Then
\[
 \begin{gathered}
 \mathcal P\subset[1.2K,1.5K], \quad D\asymp_{r,c}\sqrt L,\quad
 p^D\le X P^{-\gamma},\quad p^{D+1}\ge X P^\gamma>rX,\\
        p^j/q^j\in[e^{-1},e]\quad(1\le j\le D).
 \end{gathered}                                                \tag{10}
\]
Indeed \(D+2\gamma\le L/s\le D+1-2\gamma\), and the short relative band increases \(P^D\) by at most e; the fixed-r top-level bound is valid for sufficiently large X. By the classical PNT error, \(N=|\mathcal P|\sim P/(D\log P)\asymp_{r,c}P/L\). Write \(\mu=(r!)^{-D}\). Then
\[
 \log(P\mu)=s-\lambda_r L/s+O_r(1)
 =
 \begin{cases}
  (c-\lambda_r/c)\sqrt L+O_{r,c}(1), &\text{first case in (9)},\\
  2C\log L+O_r(1+(\log L)^2/\sqrt L), &\text{second case}.
 \end{cases}                                                 \tag{11}
\]
In either case \(P\mu\) exceeds the polynomial margins required below, and \(N\mu\to\infty\).

### 4.2 Exact no-carry event with a stricter first digit

For \(p\in\mathcal P\), let \(A_p\) be the event \(V_p=0\) and \(T\bmod p<K\). Because \(V_p=0\) means all the digit sums are at most \(p-1\), the latter inequality is exactly that the first \(r\) digits have sum \(<K\). By (10) and the no-carry criterion in §2, the event can be expressed as the stricter simplex
\[
 \sum_i\{a_i/p\}< K/p
\]
on the first level (where \(K/p<1\)), and as the ordinary no-carry simplex
\(\sum_i\{a_i/p^j\}<1\) on every \(2\le j\le D\). Exact uniform-residue counts through these levels give full-period probability
\[
 \frac{\binom{K+r-1}{r}}{p^r}\,\nu_{p,r}^{D-1}
   = r!\alpha_p\mu (1+O_r(D/P)),\qquad
          \alpha_p=\frac{(K/p)^r}{r!}.
\]
This follows from (3) and the binomial coefficient count for the first digit simplex; \(K\asymp P\) and fixed r. The factor \(\alpha_p\) is the volume of that first simplex and lies between \((2/3)^r/r!\) and \((5/6)^r/r!\). Counting full residue \(r\)-cubes of side \(p^D\), with incomplete rectangular boxes each bounded by one corresponding full cube, gives relative error \(1+O_r(p^D/X)\): if \(u=\lfloor X/p^D\rfloor\) the actual favorable count is between \(u^r\) and \((u+1)^r\) times the full-cube count. Hence
\[
            \Pr(A_p)=r!\alpha_p \mu(1+O_r(D/P+P^{-\gamma})).
                                                                    \tag{12}
\]
It is important that \(\alpha_p\) is bounded away from zero for fixed r; no estimate uniform in growing arity is claimed.

### 4.3 Pair correlations by an r-dimensional majorant

We extend exactly the Fourier machinery of [F, §5] and [P, §4], with every dimension-dependent factor specified. Let \(H=\lfloor L^3\rfloor\), \(\Delta=L^{-1}\), \(W=L^5\). On the torus \([0,1)^r\) enlarge the relevant simplex (first-level volume \(\alpha_p\), later volume \(1/r!\)) by max-distance \(\Delta\) and convolve with the product of r Fejér kernels of degree H, each nonnegative and of integral 1. Divide by \(1-\xi\), where \(\xi=O_r((H\Delta)^{-1})=O_r(L^{-2})\) is the kernel mass outside the circular max-distance \(\Delta\) cube. The result is nonnegative and majorizes the simplex indicator: every shift within that distance of a point of the simplex belongs to the enlarged set. The enlarged volumes differ from the original ones by \(O_r(\Delta)\), uniformly in \(K/p\) in the fixed ratio interval, since only strips of width \(O_r(\Delta)\) about the coordinate seams or the hyperplane \(\sum_i u_i=K/p\) (or =1) are added. The hyperplane strip inside the unit cube has volume \(O_r(\Delta)\) by integrating the last coordinate. Its constant coefficient \(b_{p,j}\) is therefore \(\alpha_p+O_r(\Delta)\) at \(j=1\) and \(1/r!+O_r(\Delta)\) later. Every coefficient has magnitude at most its own constant coefficient by nonnegativity, and the absolute sum is at most \((2H+1)^r b_{p,j}\) since these are all the frequencies.

For a pair \(p,q\), the constant term in the product of these majorants is
\[
 B_{pq}:=\prod_{j=1}^D b_{p,j}b_{q,j}
    =(r!\alpha_p \mu)(r!\alpha_q\mu)(1+O_r(D\Delta))
    =\Pr(A_p)\Pr(A_q)(1+O_r(L^{-1/2})).                        \tag{13}
\]
The first equality is relative because the original simplex volumes have fixed lower bounds. Equation (12) justifies the last equality. Thus the product's constant matches the actual varying first moments.

Use the scalar resonance exceptional conditions from [P] with the same \(\gamma\) as in (10). A pair is lower-bad if there is a level \(j<D\) and scalar integers \(h,l\in[-H,H]\), not both zero, with \(|h/p^j+l/q^j|<(W/P)/T_j\), \(T_j=\max(p^j,q^j)\). At the top \(j=D\) replace \(W/P\) by \(P^{-\gamma/2}\). For any fixed \(p,j,h,l\) the condition with threshold t forces \(hl\ne0\) and \(|h(q/p)^j+l|<t\); its monotone derivative in q has magnitude at least \(1/(e^2P)\) by (10). Hence the violating integer q's number \(O(Pt+1)\). Union over the \(O(H^2)\) coefficient pairs and D levels and divide by \(N\asymp P/L\). We obtain
\[
                 f_{\rm low}=O_{r,c}(L^{14}/P),\qquad
                 f_{\rm top}=O_{r,c}(L^8 P^{-\gamma/2}).        \tag{14}
\]
These are fractions of ordered distinct prime pairs. This scalar exclusion controls all r coordinate frequencies; if any vector frequency indices are active at a level, at least one of their scalar coordinates is an active pair. No additional combinatorial enumeration of bad pairs in r dimensions is needed.

For each good pair, bound the joint probability by the box average of the nonnegative product of all \(2D\) majorants evaluated on the scaled coordinate fractions. Expand into its finite Fourier series, extract the constant term (13), and group all other terms by their smallest active exponent \(j\). In an active scalar coordinate at that level the absolute frequency has the required lower or top separation by (14). The later scalar frequencies have total magnitude at most \(2eH/((P-1)T_j)\), less than half the lower separation for \(j<D\); there are none in the top case. The resulting nonzero total scalar frequency is less than \(1/2\) in modulus and at least \(W/(2PT_j)\) or \(P^{-\gamma/2}/T_D\), respectively. Its exponential average over \(1,\ldots,X\) is bounded by a constant divided by X times its absolute frequency by the geometric-sum formula. All other scalar coordinate averages are bounded by one. Independence of the r coordinates gives the corresponding bound for the product expectation of this Fourier term.

Earlier inactive levels contribute their own constant coefficients exactly. Each of the two polynomials per remaining level contributes at most \((2H+1)^r\) times its own constant coefficient to the absolute Fourier sum. Dividing by \(B_{pq}\) the total relative error is at most
\[
 O_r\left[\sum_{j=1}^{D-1}
       (2H+1)^{2r(D-j+1)}\frac{P T_j}{WX}
       +(2H+1)^{2r}\frac{P^{\gamma/2} T_D}{X}\right].          \tag{15}
\]
By (10), \(T_j\le XP^{-\gamma-(D-j)}\). The first sum is \(O_r(H^{4r}P^{-\gamma}/W)\), a geometric sum with ratio \((2H+1)^{2r}/P=o(1)\) as \(D-j\) increases starting at one. The second is \(O_r(H^{2r}P^{-\gamma/2})\). Both are exponentially small in \(\sqrt L\) up to powers of L for fixed arity. In particular the increased number of Fourier coordinates does not force a factor exponential in \(D\log H\) without a compensating frequency scale. Together with (13) this proves a uniform good-pair upper bound by \(\Pr(A_p)\Pr(A_q)(1+O_r(L^{-1/2}))\).

For top-only bad pairs omit the top conditions/majorants, preserving the first-level condition. Since \(D\to\infty\), the omitted factor has limiting constant \(1/r!\), and omitting it in both primes changes the normalized constant by at most a fixed multiple of \((r!)^2\). The same lower-level cancellation argument applies with \(D-1\) levels and yields the bound \(O_r(\mu^2)\). For lower-bad pairs the single-event bound \(O_r(\mu)\) in (12) suffices.

Finally put \(Z=\sum_{p\in\mathcal P}1_{A_p}\). Its mean is \(\asymp_r N\mu\) by (12). Summing the diagonal and the preceding pair bounds gives
\[
 \operatorname{Var}Z/(\mathbb EZ)^2
 \ll_{r,c} L^{-1/2}+(N\mu)^{-1}+f_{\rm top}+f_{\rm low}/\mu
                         =O_{r,c}(L^{-1/2}),                    \tag{16}
\]
using (11),(14). The good-pair term sums to at most the square of the actual mean times \(1+O_r(L^{-1/2})\) even with the varying first digit volumes. Chebyshev proves \(\Pr(Z=0)=O_{r,c}(L^{-1/2})\). This is the complete r-dimensional moving-prime argument; there is no invocation of a new multidimensional digit equidistribution theorem.

### 4.4 One prime obstructs the whole interval

Choose any prime with \(A_p\) on the high-probability event of (16). For every \(k\in[K,\lfloor1.1K\rfloor]\), \(k<p\) by (10), while \(T\bmod p<K\le k\). Thus the first Legendre indicator in (4) is positive, whereas \(V_p=0\). Accordingly \(\binom Tk\nmid B_r\) for every such k, with the same witness prime. Discard the negligible event \(T<1.1K\) (probability \(O_r((K/X)^r)\)) to ensure \(k\le T\). This proves the uniform-in-prescribed-interval claim.

Taking the second case of (9) and, in particular, \(k=K\), gives \(F_r\le K\) with probability \(1-O_r(L^{-1/2})\). Combining with (5) gives a threshold within \(40\log L+O(1)\) of \(s_*\). Outside probability \(O(L^{-r})\), \(X/L\le T\le rX\), because \(T<X/L\) forces all \(a_i<X/L\). Then \(\log T=L+O_r(\log L)\), changing the threshold center by \(O_r(\log L/\sqrt L)\). This proves (1). For moving prescribed \(k(T)=\lfloor e^{c\sqrt{\log T}}\rfloor\) choose \(K=\lfloor e^{c\sqrt{\log(X/L)}}\rfloor\). On \(X/L\le T\le rX\) the ratio of the extreme prescribed values is \(1+O_{r,c}(\log L/\sqrt L)\), so they belong to the entire interval starting at K for large X. The same holds for the second scale of (9) with the factor \((\log T)^{40}\). Thus the claimed moving-argument conclusions follow.

## 5. Transfer to macroscopic ensembles and target fractions

The probability bound (1) means the number of exceptional vectors in \([1,X]^r\cap\mathbb Z^r\) is \(O_r(X^r/\sqrt{\log X})\); the threshold is expressed in \(T\), not in X. A fixed bounded Jordan-measurable positive-volume region of rescaled vectors is contained in a larger box of side \(\lfloor K_0 X\rfloor\) for one fixed \(K_0\), and has \((\operatorname{vol}U+o(1))X^r\) integer points by Riemann summation. Hence the same exceptional proportion follows by comparison. The prescribed moving-argument result transfers identically.

For uniform T in \([X,2X]\) and uniform compositions with all \(a_i\ge\epsilon T\), the number of allowed r-vectors at fixed T equals
\[
 \binom{T-r\lceil\epsilon T\rceil+r-1}{r-1}
                 \asymp_{r,\epsilon}X^{r-1},
\]
by subtracting the lower bounds and stars and bars; the argument is positive for large T because \(r\epsilon<1\). Each allowed vector therefore has joint probability \(O_{r,\epsilon}(X^{-r})\), and belongs to the box \([1,2X]^r\). The box exceptional bound gives probability \(O_{r,\epsilon}(L^{-1/2})\). Averaging over T and using Markov, all but \(O_{r,\epsilon}(X L^{-1/4})\) target integers have an exceptional composition fraction at most a constant times \(L^{-1/4}\). Dyadic summation yields a natural-density-one set of targets on which the exceptional fraction tends to zero. The same argument holds separately for any prescribed fixed supercritical c and the near-threshold prescribed scale. This establishes all the stated macroscopic versions.

## 6. Sources and prior scope

[F] B. Stone, *The first failure of binomial divisibility: Pomerance's sharp threshold and the typical full-row problem* (2 January 2027). This is the first-failure threshold for the central and two-variable models, with exact all-small-k lower bound and two-dimensional triangular no-carry correlations. Its proof and credit are explicitly imported and generalized here. Immutable parent manuscript: https://github.com/blakestone-x/math/blob/06f109132a8e8a8384125794d3f1ab582341b453/Number-Theory/ErdosGrahamRuzsaStraus-Pomerance-Li-BinomialDivisibility-ExactFirstFailureLogarithmicThreshold-SharpRandomRowAndCentralShift-728-20270102/proof.md .

[P] B. Stone, *Prescribed supercritical gaps fail: the exact upper counterpart of Sothanaphan–Pomerance binomial divisibility* (2 January 2027). The fixed prescribed-k result and flexible alignment lemma, prime-dependent first digit and dimension-one/two Fourier correlation templates are direct antecedents. Immutable parent manuscript: https://github.com/blakestone-x/math/blob/d3d61b1560a27086e69144311aeae820f5e675a7/Number-Theory/ErdosGrahamRuzsaStraus-SothanaphanPomerance-BinomialDivisibility-FixedSupercriticalParameters-ExactHeuristicResolution-728-20270102/proof.md .

[LD] B. Stone, *Large deviations for the least nondivisor of the central binomial coefficient*, actual immutable paper https://github.com/blakestone-x/math/blob/d37037c645417154a4ea41520e9175241e19604b/Number-Theory/ErdosGrahamRuzsaStraus-Li-CentralBinomialLeastNondivisor-FullLogarithmicScaleLargeDeviations-731-20270102/proof.md . Central missing-prime Fourier separation and alignment proof, with EGRS and Eric Li antecedents credited.

Nat Sothanaphan, *Resolution of Erdős Problem #728: a writeup of Aristotle's Lean proof*, arXiv:2601.07421v4, especially Theorem 1, Theorem 3, Corollary 1 and final heuristic, actual https://arxiv.org/pdf/2601.07421v4 . Carl Pomerance, *Remarks on the middle binomial coefficient*, INTEGERS 26 (2026), A47, actual https://math.colgate.edu/~integers/aa47/aa47.pdf . These establish the original logarithmic-gap result and sharp subcritical constant for the **shifted-central binomial** setting, not the all-arity random composition theorem. No first #728 resolution or first central lower-bound claim is made.

Kummer's/Legendre's formulas and the multinomial generalization of their carry interpretation, stars and bars, and independent digit counts are classical. David Singmaster's theorem that any fixed integer divides almost all binomial coefficients (see the historical credit in the introduction of the primary Grabner et al. digital/binomial paper https://www.math.tugraz.at/~grabner/Publications/Binomial.pdf) is antecedent to general arithmetic typical divisibility; it does not assert the growing range of *other binomial coefficients* studied here. We claim neither first fixed-integer divisibility nor first carries/digits study.

The new scope is the sharp common all-fixed-r constant, which is \(\sqrt{\log(r!)}\) instead of just \(\sqrt{\log2}\), the all-smaller-k simultaneous comparison including prime powers, and the first-failure plus prescribed failure theorem for uniformly sampled macroscopic multinomial splits. The exponent arises from the simplex no-carry probability \(1/r!\) per level. No result is claimed when r grows, neither for indivisibility of prescribed supercritical gaps in every individual composition, nor at the exact critical multiplicative scale.

Current targeted searches for multinomial random first binomial nondivisor, moving divisibility thresholds, and carry threshold \(\log(r!)\) on 2 January 2027 returned classical fixed-modulus, factorial and central-binomial antecedents, not this result. Fresh WRS 14,045 / AIRR 5,337 full raw record screening for multinomial least-nondivisor, binomial divisibility, first failure and no-carry thresholds located no exact match. The prior own #729 manuscript studies different denominator-prime support and Gaussian windows for factorial ratios; it does not determine this simultaneous subexponential binomial-divisor comparison. Fresh own broad gate clear apart from the cited distinct #729 denominator-prime phase. Three independent cold audits (Director, combinatorics and discovery lanes) reconstructed all proofs in the exact 28,021-byte mathematical version: simplex digit fractions, independent forced positive carry tails, the constrained large-prime saddle, flexible alignment and dimension-r relative Fejer majorants, scalar active-coordinate resonance counting, the simultaneous one-prime prescribed interval and density/quenched composition transfer. All passed without gaps. This final editorial version adds immutable parent pins and exact source/cohort receipts only.
