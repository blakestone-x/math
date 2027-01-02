# Typical minimal binomial gcds for every fixed number of comparable prime factors

Blake Stone — January 2, 2027. General-arity companion to the comparable three-prime minimizing-column theorem.

## Abstract

For each fixed integer \(r\ge3\), sample \(r\) distinct ordered primes \(p_1<\cdots<p_r\) in any fixed comparable range \([AX,BX]\). For all but a proportion \(O(X^{-\eta_r})\) of the tuples, the least gcd of \(n=p_1\cdots p_r\) and its nontrivial binomial coefficients is \(p_1\), its least prime factor. We determine the exact limiting law of the number of attaining columns normalized by \(p_1\): a product of \((r-1)(r-2)\) independent uniform variables times a piecewise macroscopic length given by simultaneous fractional-digit restrictions. The count formula holds uniformly outside a polynomially small exceptional family of the \(r-1\) larger primes. The first attaining column can also be taken to be the product of those larger primes times a polylogarithmic integer, for a proportion tending to one. The new arithmetic input for general r is an elementary high-derivative argument giving generic separation of a finite vector of Laurent frequencies; it is combined with the classical prime exponential sum theorem to recover exact independence of the target digit phases. We do not claim a limiting first-index law in arities \(r>3\), nor a new solution of any unrestricted part of Erdős problem 700.

## 1. Statements and exact scope

Take fixed \(r\ge3\) and \(0<A<B<\infty\). For positive real X tending to infinity put
\[
  n=p_1\cdots p_r,\qquad Q=p_2\cdots p_r,\qquad
  f(n)=\min_{2\le k\le n/2}\gcd(n,\tbinom nk),
\]
where the sample is uniform among all distinct primes \(AX\le p_1<\cdots<p_r\le BX\). Define
\[
 W(\mathbf p)=\#\{2\le k\le n/2:\gcd(n,\tbinom nk)=p_1\},\qquad
 K(\mathbf p)=\min\{k/Q:\ k\text{ belongs to this set}\},
\]
with \(K=\infty\) when \(W=0\). We will show that every attaining index is a positive integer multiple of Q.

Let \(a_1<\cdots<a_r\) be the order statistics of independent real uniform variables on \([A,B]\). Put \(D=(r-1)(r-2)\), and take independent uniform random variables \(U_{j,h}\in[0,1]\) indexed by \(2\le j\le r,\ 1\le h\le r-2\), independent also of all \(a_i\). Define positive macroscopic ratios
\[
            \tau_j(\mathbf a)=\frac{\prod_{i=1}^r a_i}{a_j^r},
\]
and let
\[
 L(\mathbf a)=\operatorname{Leb}\left\{u\in[0,1/2]:
                \{u\tau_j(\mathbf a)\}\le\{\tau_j(\mathbf a)\}
                            \quad(2\le j\le r)\right\}.           \tag{1}
\]
This is the length of a finite intersection of explicit interval unions. It is strictly positive except possibly when one of these ratios is a positive integer. For \(\tau_r(\mathbf a)<1\) its particular restriction is automatic, but it is convenient to retain every j in (1).

**Theorem 1.** Jointly in distribution,
\[
 \boxed{\left(\frac{p_1}X,\ldots,\frac{p_r}X,\frac{W(\mathbf p)}{p_1}\right)
  \ \Longrightarrow\
    \left(a_1,\ldots,a_r,L(\mathbf a)
                    \prod_{j=2}^r\prod_{h=1}^{r-2}U_{j,h}\right).} \tag{2}
\]
There exists \(\eta_r>0\), depending at most on fixed r, such that
\[
                \Pr(f(n)\ne p_1)=O_{A,B,r}(X^{-\eta_r}).          \tag{3}
\]
There is also a fixed \(C_r>0\) such that
\[
                        \Pr(K(\mathbf p)>(\log X)^{C_r})=o(1).    \tag{4}
\]
No limiting first-index distribution beyond r=3 is asserted. The preceding triple companion establishes the additional finite hitting-time distribution when \(r=3\). The present theorem supplies the uniform all-fixed-arity count and equality and the polylogarithmic first-index bound.

The variable \(L(\mathbf a)\) is positive almost surely, because each positive integer equation \(\tau_j(\mathbf a)=m\) is a surface of zero Lebesgue measure in the ordered region and the ratios stay in a fixed compact positive interval. In particular the limit in (2) is positive almost surely, although it can be very small. For every fixed \(s>0\), boundedness gives
\[
  \lim_{X\to\infty}\mathbb E[(W/p_1)^s]
       =\frac{\mathbb E[L(\mathbf a)^s]}{(1+s)^D}.                 \tag{5}
\]
Conditional on the macroscopic coordinates the count limit is a constant times a product of D independent uniforms; equivalently the negative logarithm of that product has the gamma distribution of D independent mean-one exponentials. No independence of the local count and unproved higher-arity first index is claimed.

The original Erdős–Szekeres 1978 question [ES], Erdős problem 700, asks for a characterization of upper-bound equality \(f(n)=n/Q_0(n)\), with \(Q_0(n)\) the greatest prime-power divisor, and uniform polylogarithmic savings. In this squarefree family this upper bound equals \(n/p_r\). For \(r\ge3\) and large primes it exceeds \(p_1\), the lower bound. Thus (3) describes the *opposite* typical equality, not a characterization of the rare upper-bound equalities. Part (b), infinitely many \(f(n)>\sqrt n\), is already settled by the close-three-prime constructions of Price and Tresmontant; these are credited, not challenged by a typical sampling theorem. Onishi's finite upper-equality criterion and fixed-cofactor families, and the fixed-gcd count of Cui–Yang, are important previous distinct results. We also directly credit Davis's simultaneous-column construction and Laurent frequency separation for part (c), under different large-digit/many-divisor hypotheses, below.

## 2. Exact Lucas comparison and integer witness parameter

For a prime s dividing n, Lucas' theorem gives \(s\mid k\) whenever \(s\nmid\binom nk\), from the lowest digit. Hence \(f(n)\ge p_1\): otherwise the gcd must be 1 and all \(p_i\) divide k, impossible for \(0<k<n\). Similarly gcd \(p_1\) occurs exactly when all primes \(p_j\), \(2\le j\le r\), are absent from the binomial coefficient. Such k must be \(k=Q\ell\) for an integer \(1\le\ell\le p_1/2\). For this range the absence of \(p_2,\ldots,p_r\) indeed forces gcd \(p_1\) (also Lucas at \(p_1\) forces its presence because \(p_1\nmid k\)). Thus W and K are precisely the count and first index of those \(\ell\) for which simultaneously
\[
             p_j\nmid\binom{p_1 Q/p_j}{\ell Q/p_j},
                           \qquad 2\le j\le r.                    \tag{6}
\]
The one bottom zero digit of the two original indices is removed in each base.

Set
\[
 \alpha_{j,h}=\frac{Q}{p_j^{h+1}}
       \quad(2\le j\le r,\ 1\le h\le r-2),\qquad
 T_{j,h}=\{p_1\alpha_{j,h}\},\qquad
 \tau_j=\frac{p_1Q}{p_j^r}.                                      \tag{7}
\]
The first vector of D phases depends only on the larger primes, not on \(p_1\). All the \(\tau_j\) lie in a fixed compact subset of \((0,\infty)\) when all primes lie in the comparable range. For an integer M the base-\(p_j\) digit at position \(h-1\) divided by \(p_j\) is exactly
\[
        \{M/p_j^h\}-\{M/p_j^{h-1}\}/p_j
                  =\frac{\lfloor p_j\{M/p_j^h\}\rfloor}{p_j}.      \tag{8}
\]
Use \(M=\ell Q/p_j\) and \(p_1Q/p_j\), respectively. For \(h=1,\ldots,r-2\), the requirement that the lower digit be at most the upper one is equivalent to
\(\{\ell\alpha_{j,h}\}<T_{j,h}\)
except possibly where
\[
                    |\{\ell\alpha_{j,h}\}-T_{j,h}|\le1/p_j.       \tag{9}
\]
We intentionally allow the equality endpoints in the exceptional strip; this handles all prime powers in the denominator of the phase, not only the bottom one.

For \(h=r-1\) the two fractions are \(\{\tau_j\ell/p_1\}\) and \(\{\tau_j\}\). The same criterion agrees, outside
\[
                 |\{\tau_j\ell/p_1\}-\{\tau_j\}|\le1/p_j,        \tag{10}
\]
with the corresponding condition in (1). As a function of \(u=\ell/p_1\in[0,1/2]\), the left fractional expression is linear of slope \(\tau_j\) between a bounded number of jumps, with slope bounded away from zero. The strip (10) therefore contains \(O_{A,B,r}(1)\) integer \(\ell\)'s. The analogous interval domain of allowed u is a union of \(O_{A,B,r}(1)\) intervals, and so is their intersection over all j. We denote that intersection by \(I_{\boldsymbol\tau}\), of length \(L(\mathbf p/X)\).

There is only one remaining possible digit (position \(r-1\)) in every base of (6), because \(p_1Q/p_j=O_{A,B,r}(X^{r-1})<p_j^r\) for large X. That most significant digit is automatically no greater in the lower index than in the upper, since the lower index is at most half the upper. All higher digits vanish. Thus all the nonautomatic Lucas conditions were accounted for by \(h=1,\ldots,r-1\) above. No assumption about the leading digit values themselves was made.

The crucial issue for (9) is controlling many fractional phases at once. We establish the needed separation for almost every larger-prime tuple and then use discrepancy.

## 3. Generic nonresonance for the Laurent frequency system

Fix r and \(D=(r-1)(r-2)\) as above. Choose small exponents
\[
        c=2^{-r-10},\qquad \epsilon=\frac{c}{100(D+1)},\qquad
        H=\lfloor X^\epsilon\rfloor,\quad\Delta=X^{-c}.             \tag{11}
\]
Call an \((r-1)\)-tuple of comparable integers \(p_2,\ldots,p_r\) good if
\[
        \left\|\sum_{j=2}^r\sum_{h=1}^{r-2}b_{j,h}\alpha_{j,h}\right\|
                \ge\Delta
     \quad\text{for every }0<\max_{j,h}|b_{j,h}|\le H,             \tag{12}
\]
with all coefficients integers. The norm is distance to the nearest integer. The definition does not require the entries to be prime or distinct; we use integer counting as an upper bound for the prime exceptions.

**Lemma 2.** The number of non-good integer tuples in \([AX,BX]^{r-1}\) is
\[
                   O_{A,B,r}(X^{r-1-c/3}).                       \tag{13}
\]
The proportion of non-good prime tuples and of full ordered prime samples having a non-good larger-prime tuple is polynomially small.

Proof. Fix a nonzero coefficient vector in (12). We split into two types.

**Type I: some active index has \(h<r-2\).** Select an index j with such a nonzero row, fix every other integer entry, and vary \(x=p_j\in[AX,BX]\). Put \(A_0=\prod_{i\ge2,i\ne j}p_i\asymp_{A,B,r}X^{r-2}\). The sum in (12) is exactly a Laurent expression
\[
                    F(x)=C_0 x+A_0\sum_{h=1}^{r-2}b_{j,h}x^{-h}.
                                                                      \tag{14}
\]
Here \(C_0\) is an arbitrary real constant determined by the other variables; every term with row \(i\ne j\) is linear in x. Let \(h_0\) be the smallest active h in the selected row, so \(1\le h_0\le r-3\). Set \(d=r-2-h_0\ge1\) and \(s=d+1\), hence \(2\le s\le r-2\). The s-th derivative kills the entire linear term, regardless of its magnitude. The leading nonzero inverse term in (14) has s-th derivative of fixed sign and magnitude
\[
      |b_{j,h_0}| A_0\, h_0(h_0+1)\cdots(h_0+s-1)x^{-h_0-s}
                   \asymp_{A,B,r}|b_{j,h_0}|X^{-1},
                                                                      \tag{15}
\]
since \(h_0+s=r-1\). The sum of derivatives of all subsequent inverse terms is \(O_{A,B,r}(H/X)\) times the magnitude of (15), because each has at least one extra inverse power of x and \(|b_{j,h_0}|\ge1\). For all large X this ratio is uniformly smaller than \(1/2\). Therefore on the whole real range, \(F^{(s)}\) has one sign and magnitude between fixed positive multiples of \(|b_{j,h_0}|X^{-1}\). This is the precise uniform derivative estimate, including coefficient cancellations and all choices of the other tuple entries.

We import the classical van der Corput s-th derivative estimate in the exact form quoted in Heath-Brown, arXiv:1601.04493v3, p.1 Eq.(1), from Titchmarsh:
if on an interval of length N one has \(0<\lambda\le |g^{(s)}|\le C\lambda\), constant sign, then
\[
 \Big|\sum_{m\text{ integer in that interval}}e(g(m))\Big|
 \ll_{C,s} N\lambda^{1/(2^s-2)}
            +N^{1-2^{2-s}}\lambda^{-1/(2^s-2)}.                 \tag{16}
\]
Here endpoints can be adjusted by \(O(1)\) and the sign changed by conjugation if needed. The formula stated for \([0,N]\) translates directly to our comparable interval. Take \(g=mF\) for positive integer Fourier frequency \(1\le m\le M=\lfloor X^c\rfloor\). The parameter \(\lambda\asymp_{A,B,r}m|b_{j,h_0}|/X\) lies between fixed multiples of \(X^{-1}\) and \(X^{-1+c+\epsilon}\), and its comparison constant is fixed. With \(N\asymp_{A,B}X\), the normalized first term in (16) is \(O(X^{-(1-c-\epsilon)/(2^s-2)})\); the normalized second is \(O(X^{-2^{2-s}+1/(2^s-2)})\). Both give a saving of at least \(2^{-r-2}\), uniformly for \(2\le s\le r-2\). Indeed \(c+\epsilon<1/2\), \(2^s-2<2^{r-2}\), and \(2^{2-s}-1/(2^s-2)\ge 2^{-s}\) for every \(s\ge2\). Thus
\[
       \left|\sum_{AX\le x\le BX,\ x\in\mathbb Z}e(mF(x))\right|
                  \ll_{A,B,r} X^{1-\beta},\qquad
       \beta=2^{-r-2}>c.                                        \tag{17}
\]
The standard one-dimensional Erdős–Turán discrepancy bound for the fractional parts of F(x), with cutoff M and interval(s) of total length \(2\Delta\) adjoining 0 modulo 1, now shows
\[
   \#\{x:\|F(x)\|<\Delta\}
       \ll X\Delta+X/M+X^{1-\beta}\log(2M)
       \ll_{A,B,r} X^{1-c}.                                    \tag{18}
\]
All constants are uniform in the chosen vector, other integer entries and m.

**Type II: every active \(h=r-2\).** Choose a nonzero row j, fix others and again use (14). After rescaling \(x=Xv\), the sum takes the form
\[
        G(v)=C_1v+B_1v^{-(r-2)},\quad
        |C_1|+|B_1|\ll_{A,B,r}H,\quad |B_1|\gg_{A,B,r}1.
\]
Indeed \(B_1=b_{j,r-2}A_0/X^{r-2}\), and each term from other rows is a linear function of the one scaled variable with bounded coefficient times H. On \(v\in[A,B]\) the second derivative of G has constant sign and magnitude bounded below by a fixed positive constant. Consequently for each fixed integer l the set \(\{|G(v)-l|<\Delta\}\) consists of at most two intervals of total length \(O_{A,B,r}(\sqrt\Delta)\). For a direct elementary bound split the domain where \(|G'|<\sqrt\Delta\) (length \(O(\sqrt\Delta)\) by monotonicity and the lower bound on \(|G''|\)), and the at most two remaining monotone parts where the derivative has magnitude at least \(\sqrt\Delta\), and apply the mean value theorem on each. There are \(O_{A,B,r}(H)\) relevant integers l because G is uniformly \(O_{A,B,r}(H)\). Thus the count of integer x with \(\|F(x)\|<\Delta\) is
\[
                         O_{A,B,r}(H(X\sqrt\Delta+1)),              \tag{19}
\]
since the number of sample points in a union of two intervals of total scaled length \(\ell\) is \(O(X\ell+1)\). This also handles \(r=3\), for which only Type II exists.

For either type there are \(O_{A,B,r}(X^{r-2})\) choices of the fixed other integers. The number of coefficient vectors is \(O_r(H^D)\). The union bound using (18)–(19) thus gives
\[
      \ll_{A,B,r}
      X^{r-1}\left(H^D X^{-c}+H^{D+1}X^{-c/2}
                                   +H^{D+1}/X\right).
\]
By (11), \(H^{D+1}\le X^{c/100}\). Every relative term is \(O(X^{-c/3})\), proving (13). Dividing by \(\asymp_{A,B,r}(X/\log X)^{r-1}\) larger-prime tuples (PNT) absorbs a fixed logarithmic factor; alternatively count all \(O(X)\) possible p1 entries for every bad tuple before dividing by the full \(\asymp(X/\log X)^r\) ordered prime sample. This yields the final assertion. \(\square\)

This separation argument does not condition on primality of the varied x or invoke a random-prime model. Counting all integer x uniformly under fixed other entries and then dividing by the PNT prime tuple count is justified because the error savings are powers of X. It is important that Type I differentiates at order depending on the first active Laurent power, rather than taking one common derivative with too small a size for the shortest frequencies.

## 4. Uniform rotation count and independent prime phases

For a good tuple, any interval J of consecutive integers and any box \(R\subset[0,1)^D\), the multidimensional Erdős–Turán–Koksma inequality gives
\[
 \left|\#\{\ell\in J:(\{\ell\alpha_{j,h}\})_{j,h}\in R\}
             -|J|\operatorname{vol}(R)\right|
    \ll_r |J|/H+\Delta^{-1}(\log(2H))^D.                         \tag{20}
\]
This follows from the count-form discrepancy inequality using Fourier cutoff H in each coordinate, weight \(\prod_i\max(1,|b_i|)^{-1}\), and the geometric sum of each nonzero linear character bounded above by \(1/\|\sum b_{j,h}\alpha_{j,h}\|\le\Delta^{-1}\). It is uniform in the starting point, length, and box; half-open endpoints may always be used.

In (9), for each coordinate its exceptional strip of width at most \(2/p_j\) is contained in a half-open interval of width \(O_{A,B}(X^{-1})\), or in a union of at most two such intervals including the possible endpoints. Enlarge it slightly if necessary to include equality. Apply (20) to this one-coordinate box over the \(O(X)\) possible \(\ell\)'s, leaving the other coordinates unrestricted. The count in all the strips (9) is bounded by
\[
                  O_{A,B,r}(1+X/H+\Delta^{-1}(\log(2H))^D).
\]
The exceptional slow strips (10) contain only \(O_{A,B,r}(1)\) choices as already shown. Hence in counting W we may replace the exact Lucas inequalities by the box condition \(\{\ell\alpha_{j,h}\}<T_{j,h}\) in each fast coordinate and \(\ell/p_1\in I_{\boldsymbol\tau}\), with the displayed total count error. The latter allowed \(\ell\) domain is a union of \(O_{A,B,r}(1)\) consecutive intervals and contains \(p_1 L(\mathbf p/X)+O_{A,B,r}(1)\) integers. Applying (20) to that union and the fast box of side lengths \(T_{j,h}\) proves, uniformly for all comparable p1 and all good larger-prime tuples,
\[
 \boxed{\frac{W(\mathbf p)}{p_1}
      =L(\mathbf p/X)\prod_{j,h}T_{j,h}
                   +O_{A,B,r}(X^{-\epsilon}).}                   \tag{21}
\]
We used \(p_1\asymp_{A,B}X\), \(H\asymp X^\epsilon\), and \(c+\epsilon<1\). In particular the bound does not increase near any macroscopic phase seam.

To turn (21) into the law (2), fix an arbitrary nonzero integer vector \(\mathbf b\in\mathbb Z^D\), kept fixed as X increases. For a good larger-prime tuple let \(\theta=\sum b_{j,h}\alpha_{j,h}\). Dirichlet approximation with denominator cutoff \(Q_*= \lfloor X^{3/4}\rfloor\) gives reduced a/d with
\[
                     |\theta-a/d|\le1/(dQ_*)\le1/d^2,
                       \qquad 1\le d\le Q_* .
\]
If \(d\le X^{\epsilon/2}\), the nonzero coefficient vector d\(\mathbf b\) has entries at most H for all sufficiently large X (depending on the fixed vector) and \(\|d\theta\|\le Q_*^{-1}<\Delta\), contradicting (12). Thus \(X^{\epsilon/2}<d\le X^{3/4}\), uniformly in good tuples.

By the same classical linear Vinogradov–Vaughan estimate used in the triple paper [T],
\[
        \sum_{m\le Y}\Lambda(m)e(m\theta)
               \ll (Yd^{-1/2}+Y^{4/5}+\sqrt{Yd})
                                                     (\log(2Y))^4
\]
for all Y comparable to X. The denominator range gives a fixed positive power saving, depending on r through \(\epsilon\). Subtract prefixes, remove higher prime-power terms of total mass \(O(\sqrt X(\log X)^2)\), and partially sum using \(1/\log v\), as in [T]. For some \(\eta'>0\) we obtain
\[
       \sum_{p\in J,\ p\text{ prime}}e(p\theta)
               =O_{A,B,r}(X^{1-\eta'}/\log X)                   \tag{22}
\]
uniformly in every subinterval \(J\subset[AX,BX]\) and every good tuple, for fixed \(\mathbf b\). The proof does not require a growing Fourier cutoff for this prime sum bound.

We claim
\[
 \left(\frac{p_1}X,\ldots,\frac{p_r}X,
                       (T_{j,h})_{j,h}\right)
       \Longrightarrow (a_1,\ldots,a_r,(U_{j,h})_{j,h}).           \tag{23}
\]
To prove this, consider boxes in the scaled prime coordinates with fixed endpoints and a fixed character \(\mathbf b\) of the D-dimensional phase torus. For the zero character, the PNT gives convergence of the normalized ordered tuple counts to the distribution of r order statistics of independent uniforms. For a nonzero character, sum first over \(p_1\) while fixing the larger primes in the prescribed boxes. The p1 interval includes the cut \(p_1<p_2\) but is otherwise arbitrary, so (22) is uniform. Dividing the resulting total by \(\asymp (X/\log X)^r\) gives \(o(1)\). The non-good tuples cost \(o(1)\) by Lemma 2. Hence all nonzero character integrals tend to zero uniformly for the fixed boxes. Trigonometric polynomial approximation on the torus and ordinary step-function approximation of continuous functions on the compact macroscopic box prove (23). This proves independence of *target* digit phases by a linear prime theorem conditional on the larger primes; no nonlinear exponential sum over the larger primes has been presumed.

Finally the length function (1) is bounded and continuous at all macroscopic configurations with no integer \(\tau_j\). Indeed outside the finitely many endpoints and solutions of \(\{u\tau_j\}=\{\tau_j\}\), the interval indicators converge pointwise as the ratios converge; if the ratios are not integers their right-hand fractional parts are continuous. Dominated convergence of the u integral proves the assertion. The discontinuity set is a finite union of zero-measure hypersurfaces in the fixed comparable range (vary \(a_1\) at fixed other coordinates). Applying (23) and (21), excluding the negligible non-good tuples, proves (2). Positivity of the limiting count and bounded convergence prove the qualitative equality and (5).

## 5. Polynomial equality rate

For a direct rate rather than just the qualitative count convergence, put
\[
                        \delta=X^{-\epsilon/(2(D+1))}.
\]
For each good tuple, apply (20) to the \(O(X)\) comparable integer p1 candidates and the D thin coordinate boxes where \(T_{j,h}<\delta\). The number of bad p1 is \(O_{A,B,r}(X\delta)\): the discrepancy errors are \(O(X/H+\Delta^{-1}(\log(2H))^D)=o(X\delta)\). The same bound holds for the union of slow phase exceptions \(\{\tau_j\}<\delta\), because as a function of p1 each \(\tau_j\) is affine with positive slope comparable to \(1/X\), and its range lies in a fixed compact interval. Thus a finite collection of fractional strips of widths \(\delta\) contains only \(O(X\delta+1)\) candidates for each j.

For the remaining p1, every target fast phase is at least \(\delta\), and so is every slow fractional threshold. The length \(L\) is at least a fixed multiple of \(\delta\): the interval \(0\le u\le \min(1/2,\delta/\max_j\tau_j)\) satisfies every slow condition. Therefore the main term of (21) is at least \(c_{A,B,r}\delta^{D+1}=c_{A,B,r}X^{-\epsilon/2}\), which dominates the \(O(X^{-\epsilon})\) error. Every such p1 produces at least one minimizing column. Counting all integer tuples and p1 candidates, the number of failing prime samples is at most
\[
           O_{A,B,r}(X^r\delta+X^{r-c/3}).
\]
Divide by the PNT total \(\asymp_{A,B,r}X^r/(\log X)^r\) and absorb logarithms into a smaller positive exponent, e.g. \(\eta_r=\epsilon/(4(D+1))\). This proves (3) and the assertion is entirely unconditional given the standard derivative/discrepancy estimates.

## 6. Polylogarithmic first witness

We strengthen the construction near the beginning of the admissible \(\ell\) range, without deducing an unsupported limiting law for these high-arity rotation directions. Run the generic separation proof of Section 3 with logarithmic parameters chosen as follows:
\[
 H_0=\lfloor(\log X)^{K_0}\rfloor,\quad
 \Delta_0=(\log X)^{-L_0},\quad M_0=\lfloor(\log X)^{L_0}\rfloor,
\]
where \(K_0=10D+20\) and \(L_0=10(D+1)(K_0+r)\). Call tuples good for these thresholds by the same definition (12). In Type I the derivative bound (15) remains valid, and the parameter \(m|b|/X\) for \(m\le M_0,|b|\le H_0\) is now \(X^{-1+o(1)}\) and bounded below by a fixed multiple of \(X^{-1}\). Thus (17) retains its positive power saving (after increasing the large-X threshold). The one-dimensional discrepancy bound gives (18) with \(X^{1-c}\) replaced by \(O(X(\log X)^{-L_0})\). In Type II the same elementary sublevel proof yields (19) with \(H_0,\Delta_0\). The union bound for non-good integer tuples gives relative error
\[
 O_{A,B,r}\big((\log X)^{D K_0-L_0}
       +(\log X)^{(D+1)K_0-L_0/2}
       +(\log X)^{(D+1)K_0}/X\big).
\]
By the chosen \(L_0\) this is \(o((\log X)^{-r-3})\), so the probability of failure among full ordered prime samples tends to zero even after the PNT normalization.

Now put \(\delta_0=(\log X)^{-3}\). For each logarithmically good larger-prime tuple, the number of comparable integer p1 candidates failing a fast threshold \(T_{j,h}\ge\delta_0\) or slow threshold \(\{\tau_j\}\ge\delta_0\) is \(O_{A,B,r}(X\delta_0)\) by the proof of Section 5 using (20) with \(H_0,\Delta_0\). Indeed \(H_0^{-1}=o(\delta_0)\), and \(\Delta_0^{-1}(\log(2H_0))^D=o(X\delta_0)\). In converting these candidate exclusions to prime proportions we can retain the prime count for the other \(r-1\) coordinates: there are \(O_{A,B,r}((X/\log X)^{r-1})\) larger-prime tuples, so the total relative prime exception from these p1 exclusions is \(O_{A,B,r}(\delta_0\log X)=o(1)\).

For a tuple surviving both filters, choose \(M_*=\lfloor(\log X)^{C_r}\rfloor\) with \(C_r=L_0+10D+30\). The discrepancy bound (20) for \(1\le\ell\le M_*\) and the D-dimensional box \([0,\delta_0/2)^D\) gives
\[
 \#\{\ell\le M_*:\{\ell\alpha_{j,h}\}<\delta_0/2\ \forall j,h\}
    = M_*(\delta_0/2)^D+
       O_r(M_*/H_0+\Delta_0^{-1}(\log(2H_0))^D).
\]
Both errors are \(o(M_*\delta_0^D)\) by the choices \(K_0>3D\), \(C_r>L_0+3D\). Hence there exists an \(\ell\) in the indicated range. It is at most \(p_1/2\) for large X. Every fast fractional comparison has a margin at least \(\delta_0/2\), exceeding the exact digit rounding error \(1/p_j\) in (8). Every slow lower phase satisfies
\[
              0\le \tau_j\ell/p_1
                   \le O_{A,B,r}((\log X)^{C_r}/X)
                   <\delta_0/2
\]
for large X, so it does not wrap and has the same strict digit margin against the slow upper fractional phase. Thus all the exact Lucas conditions (6) hold simultaneously, including all automatic top digits. We have exhibited a minimizing column \(k=Q\ell\) with \(\ell\le(\log X)^{C_r}\). As all preliminary exceptions have probability tending to zero, (4) follows. This bound concerns the first minimizing column, not a uniform bound for every comparable tuple, and it is not a substitute for an exact limiting first-passage law at higher arity.

## 7. Exact source and prior distinctions

[T] Blake Stone, *Typical sharp minima and exact minimizing-column laws for comparable three-prime binomial rows*, 2 January 2027, preceding #700 companion (immutable main and review 4357e0072ee1a81e8c1c68c0d3fa21db1cf8c356, https://github.com/blakestone-x/math/blob/4357e0072ee1a81e8c1c68c0d3fa21db1cf8c356/Number-Theory/ErdosSzekeresOnishiCuiYang-BinomialGCD-MinimalValueAndJointMinimizingColumnLaws-ComparablePrimeTriples-700-20270102/proof.md). Its two-dimensional Laurent separation by an elementary quadratic sublevel argument, exact three-digit count and first-index law are directly antecedent. The present extension gives all fixed r, including genuinely more general high-amplitude inverse phases. It imports the same exact Lucas, rotation and prime exponential sum tools, and does not assert the higher-arity analogue of the triple first-index law.

[ES] Erdős, P., and Szekeres, G., *Some number theoretic problems on binomial coefficients*, Austral. Math. Soc. Gazette 5 (1978), 97–99, actual https://static.renyi.hu/~p_erdos/1978-46.pdf , printed pp.98–99 Eqs.(6)–(9). The original lower bound and infinitely many fixed-small-factor examples \(f(3pq)=3\), and the three original questions are acknowledged. No first existence or first #700(b) claim. The literal current registry https://raw.githubusercontent.com/google-deepmind/formal-conjectures/main/FormalConjectures/ErdosProblems/700.lean lines69–134 records the upper-equality and uniform all-composite bounds as open, with a greatest-prime-power variant, and credits the settled close-triple part (b) to GPT-5.6 Sol Pro prompted by Liam Price and the independent proof of A. Tresmontant. See [T] for the exact links and access qualifications.

Y. Onishi, *Equality in a binomial gcd bound of Erdős and Szekeres*, November 20, 2026, actual author repository https://github.com/yoshiyoyoyo44/erdos700 , Theorems 2.1, 3.2, 4.2. The precise finite upper-equality criterion and fixed cofactor relative-density result \(f(mp)=m\) for fixed m are prior, as are fixed-cofactor prime-power cases. They neither study the opposite lower-bound equality for all fixed comparable-prime arities nor determine the growing minimizing-column counts.

Z. Cui and Z. Yang, *The distribution of greatest common divisors of binomial coefficients and their upper indices*, arXiv:2611.25794v1, actual https://arxiv.org/html/2611.25794v1 , Abstract, Sections 4–6, uses carry conditions, Selberg and prime exponential sums to count pairs for fixed gcd d and fixed ratios of indices, including a fixed-number-of-prime-factors decomposition in Section 5.2. This is direct methodological prior (and credits Ford–Konyagin). Here the gcd itself equals the growing smallest prime of the tuple, the number and distribution of its minimizing columns are our object, and all comparable prime factors are allowed. No claim of a first fixed-number prime tuple carry analysis or generic gcd distribution is made.

C. Davis with OpenAI Codex, *Erdős and Szekeres on the least binomial gcd*, December 2026, actual published overview https://itsdavis.com/solved-conjectures/results/erdos-700-binomial-gcd/ and the supporting proof *One binomial coefficient for several prime divisors*, https://itsdavis.com/solved-conjectures/results/erdos-700-binomial-gcd/digits/ , directly read lines38–97. Under a large-digit block assumption on many prime divisors of an unrestricted, much larger row n, the latter proof constructs a common index avoiding selected primes for nearly all selected tuples. It explicitly uses, in lines55–74, Laurent frequencies and the expression \(Cx^a+A\sum c_jx^{-j}\) when one prime varies, with a determinant/reciprocal interpolation separation lemma. This is a particularly close and important antecedent; we make no first Laurent-frequency or common-column claim. It does not supply the present fixed-arity comparable prime-row probability/count law, the independent target phase law, or the derivative-based uniform separation at scale \(X^{-c}\) used here with the exact macroscopic upper digits. Its further exceptional-set savings for #700(c) and divisor statements are distinct and not claimed.

D.R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, Proc. Steklov Inst. Math. 296 (2017), 88–103; actual arXiv:1601.04493v3 https://arxiv.org/pdf/1601.04493v3 , printed p.1 Eq.(1), directly read. The classical van der Corput derivative estimate quoted there (from Titchmarsh) is exactly (16), and suffices for this proof; no modern mean-value improvement is required.

The prime number theorem, Lucas' theorem, Erdős–Turán–Koksma discrepancy, Dirichlet approximation and Vinogradov–Vaughan prime exponential sum estimates are classical; see [T] for their exact use and references. No unproved statement about joint prime tuples, nonlinear prime-phase distribution, or primes in shrinking intervals is imported.

Current targeted prior searches on 2 January 2027 (Erdős–Szekeres binomial gcd, all fixed prime factors, minimizing columns, Onishi/Cui–Yang/Davis) found the direct antecedents above, not this complete fixed-comparable-arity count law. Fresh full raw WRS 14,045 and AIRR 5,340 records at 04:11 UTC: binomial-gcd, minimizing-column and Erdős–Szekeres aliases yielded only WRS-P008139 (central binomial gcd excess three), and AIRR's broad convexity/truncated Pascal-window and incidental numeric hits; no exact fixed-comparable-arity mass law. Independent cold reconstruction: Director and combinatorics reviewer both HARD on the 31,773-byte mathematical manuscript, including the derivative bound, generic Laurent separation, uniform discrepancy and prime-phase argument, exact digits and polylogarithmic first-witness estimate. The canonical repository's broadened author/topic gate found no parallel packet except the explicitly credited triple parent. Independent Director regression: 83 tuples of arity 3–5, 446,628 nontrivial columns (n ≤ 74,613), exact full Lucas gcd versus phase-digit comparison; and separate exact integer binomial recurrence on 49 tuples, 39,639 columns. Both PASS. These finite diagnostics corroborate the identities, not the asymptotic theorem.

The present theorem is intentionally scoped to each fixed r and fixed comparable range. No assertion of a rate or complete limiting first-index law when r grows, no claim of a general solution to #700(a),(c), and no pointwise bound \(f(n)=p(n)\) for all comparable-prime products is made.