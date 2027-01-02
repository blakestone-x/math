# A positive proportion of prime anchors avoid all prescribed factorial differences and sums

Blake Stone — January 2, 2027.

## Abstract

Erdős problem #1059 asks for infinitely many primes p for which every p−j! with j!<p is composite. Johan Land's September 2026 proof answers infinitude; our preceding quantitative extension gives X^{1-o(1)} such primes in suitable intervals, even for both signs, but not a positive proportion. Recent independent sieve methods of Ding–Li–Zhang and Aquila give a positive proportion of *integer* anchors avoiding at most a fixed multiple of log X prescribed shifts; Ding–Li–Zhang additionally give a positive proportion of prime anchors with both adjacent gaps large, using short-shift averaged singular series. We transfer the adjacent-dimension cancellation to **prime** anchors for arbitrary prescribed polynomial-size shifts at the natural uniform log X/log log X scale. In particular, a fixed positive lower proportion of all primes p have every p±j!, j!<p, composite. This is an unconditional positive-density strengthening of the stated infinitude result, not a first solution of the infinitude problem. The cardinality scale log X/log log X is optimal in order for a uniform positive-proportion theorem: when more shifts are allowed, an explicit primorial-multiple random selection gives adversarial positive shifts with avoidance proportion tending to zero.

## 1. Precise theorem and scope

Throughout logarithms are natural. Fix constants A,B,C>0 and 0<γ<1. For real X large put L=log X. Let H be any set of distinct nonzero signed integers satisfying
\[
 |H|\le C\,\frac{L}{\log L},\qquad |h|\le X^B\quad(h\in H).
\]
Let I⊂(X,2X] be any real interval of length U≥X/L^A.

**Theorem 1.** There are δ>0 and X_0, depending only on A,B,C,γ, such that for every X≥X_0 and every H,I as above, at least δ U/log X primes p∈I have the following property: each integer p−h, h∈H, has a prime divisor q≤X^γ, and each of these integers that is positive is composite. Divisibility of signed integers, including zero, has its usual meaning. No assertion of compositeness is intended for nonpositive integers. The conclusion also holds for H empty by the prime number theorem.

**Corollary 2 (bilateral factorial avoidance at positive prime lower density).** There is an absolute δ_0>0 such that, for all sufficiently large T,
\[
 \#\{p\le T:p\text{ prime},\ \forall j\ge1,\ j!<p,\quad p-j!,p+j!\text{ composite}\}
     \ge \delta_0\frac{T}{\log T}.
\]
In particular the relative lower density of these primes among the primes is positive. The same primes satisfy the one-sided condition posed in #1059. We do not claim that a relative density exists, determine its conjectured value, or assert the uniform theorem at the larger cardinality C log X for arbitrary shifts.

The original Land theorem [L] gives one prime for each prescribed o(log X) family of positive shifts, not a positive proportion. Our preceding [P] quantifies that method and handles a sufficiently small absolute multiple of log X with a subpower or power loss in the count. The new positive-proportion result uses the different, fixed-dimensional adjacent-dimension cancellation of [A,D]. In [A, Theorem 2] the positive-proportion assertion is for **integer** anchors in arbitrary intervals; [D, Theorem 1.1] concerns integer anchors for primitive linear forms. [D]'s separate positive proportion of primes with large gaps on both sides uses singular-series averages over short boxes of shifts. The present theorem concerns arbitrary prescribed polynomial-size shifts and does not use such averages.

The log X/log log X scale is sharp in order for uniform positive proportions by Theorem 4 below, rather than a claim of a sharp numerical constant or threshold for mere existence. In particular, for an adversarial family of shifts divisible by a common large primorial, the local probability of a shifted value being prime conditional on a prime anchor may be much larger than the unconditional integer-anchor probability. No inference of prime-anchor positivity from the integer-anchor theorem is valid merely by intersecting its positive-density set with the primes. We explicitly establish the prime-weighted moment estimates needed for cancellation.

## 2. The auxiliary primes and effective sieve intensity

Write z=L^{100}, and define the positive integer
\[
 \Delta=\prod_{h\in H}|h|\prod_{\{h,h'\}\subset H}|h-h'|.
\]
Empty products are one. All its factors are nonzero, and
\[
 \log\Delta=O_{B,C}(L^3).
\]
Indeed there are O_C(L^2) factors and each is at most 2X^B. Let \(\mathcal Q\) be the set of all primes q>z not dividing Δ. All shifts are nonzero and pairwise different modulo each q∈\mathcal Q. The omitted reciprocal mass among q>z is
\[
 \sum_{\substack{q>z\\q\mid\Delta}}q^{-1}
       \le \frac{\log\Delta}{z\log z}
       =O_{B,C}(L^3/(z\log z))=o(1).                  \tag{1}
\]
The bound uses each distinct prime at most once, so all repeated factors or collisions in Δ cause no problem. We never put the product of all small primes into an arithmetic-progression modulus in our prime averaging; it enters only the Euler-product normalization
\[
 \kappa=\prod_{q\le z}(1-1/q)^{-1},\qquad
 \eta=\kappa/L.
\]
Mertens' theorem gives \(\kappa\sim e^{\gamma_E}\log z=100e^{\gamma_E}\log L\), where γ_E is the Euler constant. Hence η→0, and the effective intensity
\[
 \lambda=\eta\,|H|
\]
is in a bounded interval [0,K_C] uniformly. For example take K_C=1000(1+C) for all sufficiently large X. This is precisely why the theorem allows any fixed C at the smaller cardinality scale.

Fix a positive number ρ≤min(γ/2,1/32), kept fixed throughout the proof. Divisor sums below use only squarefree divisors whose prime factors belong to \(\mathcal Q\), and their product in each factor is at most X^ρ. Choose real symmetric smooth test functions F on nonnegative orthants, admitting smooth compact extensions, with support where the sum of their coordinates is less than ρ. For a list of j distinct labels h_1,…,h_j from H define
\[
 D_F(p;h_1,\ldots,h_j)=
 \sum_{\substack{d_1,\ldots,d_j\ge1\\ d_i\mid p-h_i\\
                   q\mid d_i\Rightarrow q\in\mathcal Q}}
        \left(\prod_{i=1}^j\mu(d_i)\right)
        F(\log d_1/L,\ldots,\log d_j/L).             \tag{2}
\]
For j=0, this is the scalar F. The support ensures the sum is finite even for p−h_i=0. Non-squarefree divisors have Möbius coefficient zero. For an unordered subset of labels use any order; symmetry makes the value independent of the ordering.

Our positive prime measure is
\[
 \mathcal E_X f=\frac1U\sum_{p\in I}(\log p)\,f(p).
\]
The prime number theorem with its classical error term, subtracted at both endpoints, gives \(\mathcal E_X 1=1+o(1)\) uniformly for U≥X/L^A.

## 3. Prime-weighted mixed divisor moments

We prove the precise analogue of Aquila's divisor-moment Lemma 3 [A, pp. 3–6], with primes in place of a conditioned integer measure. Its proof has two independent parts: a prime-distribution transfer and an Euler-factor calculation. Both are uniform in the actual labels.

Consider a product of at most four divisor sums (2) with fixed functions and dimensions; it is harmless to include dimension zero factors. Call the coordinate appearances in all factors the M slots. Let M_1,…,M_t partition the slots according to equality of the shift labels, so t is the number of distinct labels. Let the support budgets of the factors sum to b≤4ρ≤1/8. Put
\[
 \mathcal D F=(-1)^j\partial_1\cdots\partial_j F
\]
for a j-variable function, and \(\mathcal D F=F\) in dimension zero.

**Lemma 3.** With M,t fixed as above,
\[
 \mathcal E_X\prod_\ell D_{F_\ell}(p;U_\ell)
       =\eta^t(c_{\mathcal M,F}+o(1)),              \tag{3}
\]
where the coefficient depends only on the slot partition and functions and is finite, and the additive o(1) is uniform in I,H and the chosen labels. If each part M_i has size one or two, it is computed by taking the product of the functions \(\mathcal D F_\ell\), setting the coordinate of every singleton part to zero, identifying the two coordinates in each pair part, and integrating each common pair coordinate over [0,∞). This includes vanishing coefficients. Products with only scalar factors have the evident corresponding formula.

### 3.1. Exact arithmetic progression main term

Expand (2). In a nonzero tuple all divisors are squarefree, and their product is at most X^b. Let d be their least common multiple, then d≤X^b. Divisibility conditions at any q|d can be compatible only if all slots containing q have the same label, since q∤Δ; in that case they specify p≡h_i mod q. The Chinese remainder theorem gives one residue class modulo d, and it is a *unit* class because q∤h_i. Incompatible terms contribute zero. A compatible tuple's expected value of its divisibility indicator can therefore be replaced by 1/φ(d), with error bounded by a standard prime-distribution discrepancy divided by U.

For clarity, write
\[
 E(d)=\max_{\substack{a\bmod d\\(a,d)=1}}\ 
      \max_{v\le 2X}
      \left|\sum_{\substack{p\le v\\p\equiv a\bmod d}}\log p-\frac v{\phi(d)}\right|,
\]
with max over v≥0. Subtracting two prefixes bounds the interval error by 2E(d)/U. For d=1 use the same convention. The classical maximal Bombieri–Vinogradov theorem yields, for every fixed R>0,
\[
 \sum_{d\le X^{1/8}} E(d)\ll_R X L^{-R}.             \tag{4}
\]
The customary version for von Mangoldt weights and maximal prefix length has the same bound for moduli this small. Removing higher prime powers contributes at most O(X^{1/8}\sqrt X L^2) to the sum, negligible against every stated logarithmic saving. All uses of (4) are unconditional; constants and the large-X threshold need not be effective.

We need a weighted version because a least common multiple d may be repeated in the expansion. For any fixed K≥1, the elementary divisor function \(\tau_K(d)\) is the number of ordered K-tuples of positive integers of product d. For squarefree d, \(\tau_K(d)=K^{\omega(d)}\). On squarefree d≤X^{1/8},
\[
 E(d)\ll XL/d .
\]
Indeed the number of integers in one progression up to 2X is at most 2X/d+1, each logarithmic weight is at most log(2X), and d/φ(d)≪L by the Mertens bound (or the elementary product bound from prime factors). Therefore by Cauchy–Schwarz,
\[
 \begin{split}
 \sum_{\substack{d\le X^{1/8}\\d\text{ squarefree}}}\tau_K(d) E(d)
 &\le \left(\sum_d E(d)\right)^{1/2}
       \left(\sum_{d\text{ squarefree}}\tau_K(d)^2E(d)\right)^{1/2}\\
 &\ll_R XL^{(K^2+1-R)/2}. 
 \end{split}                                                   \tag{5}
\]
Here
\[
 \sum_{\substack{d\le X^{1/8}\\d\text{ squarefree}}}
         \frac{\tau_K(d)^2}{d}
 \le\prod_{q\le X^{1/8}}(1+K^2/q)\ll_K L^{K^2}
\]
by Mertens' theorem. Taking R arbitrarily large in (5) gives every fixed inverse logarithmic power. K is allowed to be any fixed integer, independent of X, even if large.

For M slots with squarefree least common multiple d, each prime of d may be assigned to any of the \(2^M-1\) nonempty subsets of slots. Thus at most \(\tau_{2^M-1}(d)\) tuples have this least common multiple, before imposing any support or compatibility constraints. All test functions are bounded. Applying (5), dividing by U≥X/L^A, and taking a sufficiently large fixed R, we replace the arithmetic progression count throughout the product expansion by its complete main term with total error \(O_{F,M,A,R'}(L^{-R'})\) for any fixed R'>0. In particular this is \(o(\eta^t)\). The argument does not require estimates in any individual large-modulus progression, let alone a prime number theorem in one chosen progression. It uses only the sum over all d via (4) and a fixed-slot multiplicity bound.

The complete main term is now the divisor sum with density \(1/\phi(d)=\prod_{q\mid d}1/(q-1)\). This is the exact prime-weighted density instead of the integer-model product 1/d. We next evaluate it uniformly, keeping the difference in the local factors.

### 3.2. Fourier and Euler-factor calculation

For each j-variable F, take a smooth compact extension Ψ of \(e^{\sum v_i}F(v)\) from the nonnegative orthant. Use the Fourier inversion convention
\[
 \widehat\Psi(y)=(2\pi)^{-j}\int_{\mathbb R^j}\Psi(v)e^{iy\cdot v}\,dv,\qquad
 F(v)=\int_{\mathbb R^j}\widehat\Psi(y)e^{-\sum_\alpha(1+iy_\alpha)v_\alpha}\,dy
 \quad(v\ge0).
\]
This is legitimate also for the cumulative functions used later, since their extensions are smooth after cutting off negative coordinates. The transform decreases faster than every power. For scalar factors omit the integral. Write \(w_\alpha=1+iy_\alpha,\ \zeta_\alpha=w_\alpha/L\) and \(\zeta_E=\sum_{\alpha\in E}\zeta_\alpha\).

For q∈\mathcal Q the complete local Euler factor in the Fourier representation is
\[
 P_q=1+\frac1{q-1}
          \sum_{i=1}^t\sum_{\varnothing\ne E\subseteq M_i}
                     (-1)^{|E|}q^{-\zeta_E}.                  \tag{6}
\]
Only one label may occur at q, by construction. For q∉\mathcal Q the factor is one. The absolutely summed local magnitudes are bounded by
\[
 1+\frac{2^M-1}{q-1}q^{-1/L}
       \le 1+2(2^M-1)q^{-1-1/L}.
\]
Consequently the product of all such unsigned bounds is dominated by a fixed power of \(\zeta_{\rm R}(1+1/L)\ll L\), where \(\zeta_{\rm R}\) denotes the Riemann zeta function, not the slot variables. This justifies interchanging Fourier integrals and the full Euler product: the original functions vanish outside their supports, and after inversion the absolute Fourier-divisor integral is finite by the bound. The contribution from outside the box \(\max_\alpha |y_\alpha|\le\sqrt L\) is \(O_{F,M,N}(L^{-N})\) for every fixed N, by rapid decay.

Compare the Euler factors to the standard factors in [A, Lemma 3]:
\[
 B_q=\prod_{i=1}^t\prod_{\varnothing\ne E\subseteq M_i}
          (1-q^{-1-\zeta_E})^{-(-1)^{|E|}}.                    \tag{7}
\]
For q>z sufficiently large, expansion of \(\log(1-v)\) and the exponential (all constituent magnitudes ≤1/q) gives \(B_q=1+\sum_{i,E}(-1)^{|E|}q^{-1-\zeta_E}+O_M(q^{-2})\), and \(|B_q^{-1}|\le2\). Thus for q∈\mathcal Q, (6) gives
\[
 P_q/B_q=1+O_M(q^{-2}),
\]
since \(|1/(q-1)-1/q|=1/[q(q-1)]\). For q>z omitted because q|Δ, the inverse comparison factor is \(B_q^{-1}=1+O_M(1/q)\). By (1),
\[
 \prod_{q>z}P_q/B_q=1+o(1),                                    \tag{8}
\]
uniformly in the Fourier variables (on or off the box) and the family H. The product here sets P_q=1 on omitted primes. This is a global uniform exclusion bound for the entire family, stronger than needing only the discriminant of an individual fixed tuple. It will be multiplied only by the bounded effective intensity when summing mixed moments, as shown below.

At zero slot variables the factor \(B_q=(1-1/q)^t\), since for any nonempty M_i the sum of \((-1)^{|E|}\) over nonempty subsets E is −1. Along the segment from zero to the actual slot variables on the frequency box, derivatives of the logarithm of each constituent factor have magnitude O_M(L^{-1/2}\log q/(q-1)). Thus using \(\sum_{q\le z}\log q/(q-1)\ll\log z\),
\[
 \prod_{q\le z}B_q^{-1}
      =\kappa^t\big(1+O_M(L^{-1/2}\log z)\big)
      =\kappa^t(1+o(1)).                                      \tag{9}
\]
This is precisely the normalization \(\eta=\kappa/L\); the small-prime product is not an arithmetic progression imposed on the anchor.

Over *all* primes the product of (7) is
\[
 \prod_q B_q=
   \prod_i\prod_{\varnothing\ne E\subset M_i}
          \zeta_{\rm R}(1+\zeta_E)^{(-1)^{|E|}}.
\]
Throughout, the subset notation in these products includes the full nonempty set M_i. The simple pole expansion \(\zeta_{\rm R}(1+v)=v^{-1}(1+O(|v|))\) applies uniformly on the box, where \(|v|=O_M(L^{-1/2})\) and \(\Re v>0\). Because each part contributes a total exponent −1 to the zeta factors, this gives
\[
 \prod_q B_q=L^{-t}\big(1+O_M(L^{-1/2})\big)
    K(w),\qquad
 K(w)=\prod_i\prod_{\varnothing\ne E\subseteq M_i}
             \left(\sum_{\alpha\in E}w_\alpha\right)^{-(-1)^{|E|}}.
                                                                  \tag{10}
\]
Every denominator in K has real part at least one before taking its reciprocal; K has at most polynomial growth in the Fourier variables. Equations (8)–(10) yield the product \(\eta^t K(w)(1+o(1))\) uniformly on the box. Integrating against the rapidly decreasing transforms, the coefficient is the finite integral of \(K(w)\prod_\ell\widehat\Psi_\ell(y_\ell)\) over all its Fourier variables, with an additive error \(o(\eta^t)\). This remains true if that coefficient is zero; the tail outside the box has arbitrary inverse logarithmic decay, and the polynomial kernel bound dominates the integral of the multiplicative relative error. Combined with §3.1 this proves (3).

For a singleton part the kernel is \(w_\alpha\), giving the negative derivative at zero by Fourier inversion. For a pair it is \(w_\alpha w_\beta/(w_\alpha+w_\beta)\); substitute \(1/(w_\alpha+w_\beta)=\int_0^\infty e^{-(w_\alpha+w_\beta)v}\,dv\). Inversion gives the two negative derivatives in their common coordinate v, then integration on the diagonal. The real parts of the w variables are one, which makes this interchange absolutely convergent with the transforms. This proves the evaluation for patterns of singletons and pairs. For parts of size three or four we need only the finiteness already established.

This completes the prime-specific transfer of the actual Aquila moment formula. The key two distinctions from [A, Lemma 3] are the weighted prime-progression density in §3.1 and \(1/(q-1)\) instead of \(1/q\) in (6). The exclusion q>z and q∤Δ makes the change uniformly negligible at every fixed slot count without averaging singular series over the shift locations.

## 4. Adjacent-dimension cancellation and removal of the square

We now reproduce the algebra of [A, §4, Lemma 4] (and [D, §3, Proposition 3.2]) explicitly to show where our uniform moment estimate is sufficient. Fix a finite largest degree k, a scalar f_0, and real smooth symmetric functions f_j for 1≤j≤k compactly supported in the open simplex \(t_i>0,\ \sum_i t_i<\rho\). Extend by zero outside that simplex. Put f_{k+1}=0 and define cumulative functions
\[
 F_j(v)=\int_{t_i\ge v_i\ (1\le i\le j)} f_j(t)\,dt,\quad F_0=f_0,\quad F_{k+1}=0 .
\]
On the orthant \(\mathcal D F_j=f_j\). For j≥1 they admit smooth compact extensions by cutting off the formula in negative coordinates; all functions on the orthant have the support required in (2). Let T f(t)=\int_0^\infty f(t,v)\,dv, taking the natural scalar convention. Define the real polynomial
\[
 Z(p)=\sum_{j=0}^k\ \sum_{\substack{S\subseteq H\\ |S|=j}}D_{F_j}(p;S).
\]
For a shift h let \(\mathcal R_h(p)\) be the event that p−h has no prime divisor q∈\mathcal Q with q≤X^ρ. Let G be a fixed real smooth function on [0,∞), G(0)=1, G(v)=0 for v≥ρ, and let \(c_G=\int_0^\infty |G'(v)|^2\,dv\). On \(\mathcal R_h(p)\), any divisor variable in the h coordinate contributing to \(Z\) can only be 1: if d>1 it contains an allowed prime ≤d≤X^ρ. Group terms indexed by a subset not containing h with the subset obtained by adjoining h. This gives \(Z(p)=Z_h(p)\) on \(\mathcal R_h(p)\), where \(Z_h\) is the same polynomial on \(H\setminus\{h\}\) but uses
\[
 F_j^*=F_j+F_{j+1}(\cdot,0),\qquad
 \mathcal D F_j^*=f_j+T f_{j+1}.
\]
In positive dimension \(f_j+Tf_{j+1}\) vanishes on every coordinate face, as required for the unmatched singleton argument. Also \(D_G(p;h)=G(0)=1\) on the same event. Pointwise on all primes,
\[
 Z(p)^2 1_{\mathcal R_h(p)}
       \le Z_h(p)^2D_G(p;h)^2.                                \tag{11}
\]
Indeed equality holds on the event, and the expression on the right is nonnegative everywhere.

Write \(m=|H|\), and define
\[
 w(\lambda)=\sum_{j=0}^k\frac{\lambda^j}{j!}\|f_j\|_2^2,\qquad
 v(\lambda)=\lambda\sum_{j=0}^k\frac{\lambda^j}{j!}
                      \|f_j+T f_{j+1}\|_2^2.                 \tag{12}
\]
Norms are over their orthants, with scalar absolute value in dimension zero. Expanding \(Z^2\), unequal subsets produce at least one singleton label. The evaluation in Lemma 3 sets a coordinate of the corresponding f to zero, where it vanishes. Identical subsets of size j contribute \(\eta^j(\|f_j\|_2^2+o(1))\). The number of assignments is \(\binom{m}{j}\), and uniformly for bounded λ=ηm,
\[
 \eta^j\binom{m}{j}=\lambda^j/j!+O_k(\eta)
\]
(with the exact j=0 value). Generally a mixed moment on t distinct labels has at most \(m^t\) assignments for each fixed slot partition. The additive uniform \(o(\eta^t)\) errors of Lemma 3 hence sum to \(o((m\eta)^t)=o(1)\); there are only finitely many patterns at fixed k. This includes all error terms from the global Δ exclusion, arithmetic progression replacement and Fourier tails, and does not multiply them by a further unrestricted family size. Parts of size three or four occur only in the fourth moment, where a finite coefficient suffices. It follows that
\[
 \mathcal E_X Z^2=w(\lambda)+o(1),\qquad
 \mathcal E_X Z^4=O_{C,\rho,k,F}(1).                           \tag{13}
\]

For the sum of (11) over h, in each product the selected h label occurs twice in the G factors and nowhere else. It contributes exactly \(c_G\) to the matching coefficient. For the other two factors only equal subsets contribute, by the same singleton-face argument. The matching assignments number \(m\binom{m-1}{j}\) for j≥0 (zero if impossible). Uniformly for bounded λ, after multiplying by \(\eta^{j+1}\) this equals \(\lambda^{j+1}/j!+O_k(\eta)\), including m=0 under the zero-assignment convention. Thus (11) and Lemma 3 give
\[
 \mathcal E_X\left(Z^2\sum_{h\in H}1_{\mathcal R_h}\right)
        \le c_G v(\lambda)+o(1).                             \tag{14}
\]
The relevant products have two copies of G and two cumulative functions, so their total support budget is still at most 4ρ; no extra support restriction was introduced.

If \(\mathcal E(p)\) is the event that every h has an allowed prime divisor q≤X^ρ in p−h, then \(1_{\mathcal E}\ge1-\sum_h1_{\mathcal R_h}\). Hence
\[
 \mathcal E_X(1_{\mathcal E} Z^2)
        \ge w(\lambda)-c_Gv(\lambda)-o(1).                   \tag{15}
\]
The adjacent-dimension test functions make this strictly positive even for arbitrarily large, but fixed, bounded-intensity intervals.

## 5. Finite uniform choice of the test families

This is the exact test-function mechanism in [A, §5, pp.7–8], also present in [D, Lemma 2.2] and the OpenAI long-gaps theorem [O, §4]. We supply its qualitative finite-cover construction to avoid any reliance on a numerical value of the final positive constant. We need only that for every fixed K_C and ρ there is a finite list of test families with
\[
 \text{for every }0\le\lambda\le K_C,\quad
    w(\lambda)-c_Gv(\lambda)>1/2
\]
for at least one family. All functions, slot counts, support budgets and constants may thus be fixed before X and before H are chosen. One may pad all families to a common degree by zeros.

Choose a real smooth cutoff χ taking values in [0,1], equal to 1 on [0,ρ/3], zero on [2ρ/3,∞), and put \(G=\chi\) on the nonnegative half-line. For λ=0 choose f_0=1 and all other f_j=0; its margin w−c_Gv equals 1−c_Gλ, so it handles a neighborhood of zero.

For each fixed λ_0>0 we construct a smooth nonnegative \(g\) of compact support in (0,∞) with
\[
 \int g^2=1,\qquad \int g=\sqrt{\lambda_0},\qquad
 \int v g(v)^2\,dv<\rho/8.                                    \tag{16}
\]
Indeed choose a smooth nonnegative \(\varphi_R(v)\) equal to 1/v on [1,R], supported in [1/2,2R] and bounded above by 1/v there. Write \(a_R=\int\varphi_R,\ b_R=\int\varphi_R^2\). Then \(a_R\ge\log R,\ b_R\asymp1,\ \int v\varphi_R(v)^2dv=O(\log R)\). Set \(d=\lambda_0 b_R/a_R^2\) and \(g(v)=\varphi_R(v/d)/\sqrt{d b_R}\). Its squared norm and L1 norm are exactly the first two desired values; its first moment is \(\lambda_0 (\int v\varphi_R^2)/a_R^2=O(\lambda_0/\log R)\). Choose R sufficiently large for (16). This is exactly the scaled reciprocal-shape bump of [A] with only the needed qualitative constants.

Let the support of g be inside [c_*,B_*] with 0<c_*≤B_*<∞, and let \(\mu_g=\int v g^2<\rho/8\). Choose an integer k large, put \(r=\lfloor\sqrt k\rfloor\), \(j_0=k-r+1\), \(\alpha_j=\lambda_0^j/j!\), and define
\[
 Q_j(t)=k^{j/2}\prod_{i=1}^j g(k t_i),\qquad
 f_j(t)=\frac{(-1)^j}{\sqrt{r\alpha_j}}Q_j(t)\chi(t_1+\cdots+t_j)
   \quad(j_0\le j\le k),
\]
taking all other f_j zero and \(Q_0=1\). These functions have the stipulated open simplex support: each coordinate is positive on the support and the cutoff ensures sum<ρ. Under the product probability density \(Q_j^2\), the sum of coordinates has mean \(j\mu_g/k\le\mu_g\) and variance at most \(B_*^2/k\). Chebyshev's inequality gives
\[
 \|Q_j\chi(\textstyle\sum t_i)\|_2^2=1-O_{\rho,g}(1/k)
\]
uniformly for j≤k. Consequently \(w(\lambda_0)=1-O_{\rho,g}(1/k)\).

Integrating the last coordinate of \(Q_{j+1}\) gives exactly \(\sqrt{\lambda_0/k}Q_j\). Moving the cutoff χ past this integration incurs an L2 error at most
\[
 \sqrt{\lambda_0/k}\,\|\chi'\|_\infty B_*/k,
\]
since the last coordinate is at most B_*/k and g≥0. For interior degrees \(j_0\le j<k\), the opposite signs and
\[
 \sqrt{\frac{\alpha_j}{\alpha_{j+1}}}\sqrt{\lambda_0/k}
        =\sqrt{(j+1)/k}
\]
yield
\[
 \sqrt{r\alpha_j}\,\|f_j+Tf_{j+1}\|_2
    \le |1-\sqrt{(j+1)/k}|+\|\chi'\|_\infty B_*/k
    \le r/k+\|\chi'\|_\infty B_*/k .
\]
At each of the two end degrees \(j_0-1,k\), only one summand remains; its scaled norm is at most one, using \(\sqrt{j_0/k}\le1\) at the lower boundary. All other degrees contribute zero. Therefore
\[
 v(\lambda_0)\le \lambda_0\left[
      \frac2r+\left(\frac r k+\frac{\|\chi'\|_\infty B_*}{k}\right)^2
         \right]\xrightarrow{k\to\infty}0.                    \tag{17}
\]
Take k large (depending on λ_0,ρ) to make the margin >3/4. For these fixed functions w and v in (12) are continuous polynomials in λ. The strict margin persists above 1/2 on a neighborhood of λ_0. Compactness of [0,K_C] gives a finite list of families, including the scalar family near zero, covering all λ. This is the exact finite-family consequence we need; we do not claim an optimized quantitative dependence of the final δ on C.

## 6. Positive proportion and the factorial application

For each permitted X,H choose a member of the finite test list corresponding to the actual intensity λ. Since the list is finite, the fourth-moment bound in (13) has a single finite constant M_4 and every error in (13)–(15) tends to zero uniformly over the list, interval and shifts. Equation (15) gives, for all sufficiently large X,
\[
 \mathcal E_X(1_{\mathcal E}Z^2)>1/3.
\]
All measures here are finite positive measures on actual prime anchors. By Cauchy–Schwarz,
\[
 \big(\mathcal E_X 1_{\mathcal E}Z^2\big)^2
          \le (\mathcal E_X 1_{\mathcal E})(\mathcal E_X Z^4)
\]
so the log-weighted mass \(\mathcal E_X1_{\mathcal E}\) is at least \(1/(9M_4)>0\). Since \(\log p\le\log(2X)\sim L\), the number of primes in this event is at least \(c U/L\), with c positive uniform. Each p−h has some allowed prime divisor q≤X^ρ≤X^γ.

The only failure of literal positive compositeness can occur if a positive p−h≤X^ρ (including 1, which in fact cannot belong to the divisor event). At each fixed h this excludes at most \(X^\rho+1\) integer p, regardless of sign or size of h. The union over H has size at most \(m(X^\rho+1)=o(U/L)\), since \(m=O_C(L)\), U≥X/L^A, and ρ<1. Discard these anchors. All positive p−h then exceed X^ρ, and their known prime divisor is proper. Nonpositive shifts still have the promised divisibility and are not called composite. Shrinking the constant c proves Theorem 1. For H empty the same conclusion is immediate from the prime number theorem.

For Corollary 2 take X=T/2, take I=(X,2X], and let H include both signs of all factorials j!≤2X with j≥1. The values 1!,2!,… are distinct. The forced h nonzero condition holds, and \(|h|\le 2X\le X^2\) for large X. Stirling's formula, or the elementary lower bound \(\log(j!)\ge \lfloor j/2\rfloor\log(j/2)\), gives
\[
 \#\{j:j!\le2X\}=O(L/\log L).
\]
Thus m satisfies the theorem with fixed absolute A,B,C,γ (for example choose A=1, B=2, C large enough and γ=1/4). At every counted prime p∈(T/2,T], every factorial j!<p occurs in H with both signs, and both positive p−j! and p+j! are composite. Therefore immediately the cumulative count below T is \(\gg T/\log T\) for every sufficiently large T; no interpolation across factorial bands is needed. Dividing by \(\pi(T)\sim T/\log T\) proves the claimed positive relative lower density. The convention 0!=1 is harmless since that shift already occurs as 1!.

This strengthens the actual #1059 conclusion, and the argument also handles arbitrary signed polynomial-size families at the stated fixed-intensity scale. It does not rely on Hardy–Littlewood prime-tuple assumptions. The classical BV theorem is the only prime distribution beyond PNT and Mertens. The theorem does not assert a Poisson limit or exact density, and Theorem 4 shows that positive prime density cannot hold uniformly for all such arbitrary O(log X) families. The new mechanism is not the original Land weight but the transfer of a fixed-degree cancellation weight to prime anchors with the deliberately enlarged small-prime Euler-product normalization and a uniform arbitrary-shift collision exclusion.

## 7. Arbitrary prescribed primitive affine forms

The positive prime-anchor conclusion has a useful exact extension with no new prime-distribution assumption.

**Corollary 3.** Fix A,B,C>0 and 0<γ<1. In Theorem 1 replace the shifts \(p-h\) by any family of at most \(C L/\log L\) distinct primitive integral affine forms
\[
     \ell_i(p)=a_i p+b_i,\qquad
     1\le a_i\le X^B,\quad 0<|b_i|\le X^B,\quad (a_i,|b_i|)=1.
\]
Then at least \(\delta U/L\) primes p∈I have every absolute value \(|\ell_i(p)|\) composite, with a prime divisor q≤X^γ, for a uniform positive δ depending only on the fixed parameters.

To prove this, replace each label h in the divisor sums by an affine form and replace the global excluded product by
\[
  \Delta'=\prod_i|a_i b_i|\prod_{i<j}|a_i b_j-a_j b_i|.
\]
The determinants in this product are nonzero: two proportional primitive integer pairs with positive first coordinate must coincide, which the assumed distinctness forbids. All factors have logarithm O_B(L) and \(\log\Delta'=O_{B,C}(L^3)\), just as before. At each q>z not dividing Δ' the condition q|\(\ell_i(p)\) specifies the unique unit residue \(-b_i/a_i\bmod q\), and distinct labels have different residues. Thus §3.1's exact compatible unit residue class, §3.2's complete Euler factors, the same normalization \(\eta\), and every mixed-moment formula (3) remain **identical**, with the uniform omitted bound (1). Sections 4–5 use only the condition that an uncovered coordinate has no allowed prime divisor ≤X^ρ, independent of the arithmetic form represented in that coordinate. Their entire cancellation and the prime-measure Cauchy–Schwarz conclusion therefore apply. Finally for each \(a_i\ge1\) the number of integers p satisfying \(|a_i p+b_i|\le X^\rho\) is at most \(2X^\rho+2\); discard this exceptional union of \(o(U/L)\) anchors. The remaining absolute values are positive and exceed their known proper prime divisors. This proves the corollary.

The nonzero intercept and primitive distinct form convention ensure the excluded determinant product is nonzero and the unit-residue calculation is applicable. In particular the identity anchor \(\ell(p)=p\), which can never be made composite, is not among the forms. The theorem with shifts follows by \(a_i=1,b_i=-h_i\). The cardinality scale is smaller than Tao's structured geometric perturbation family; Corollary 3 instead permits arbitrary prescribed polynomial-size coefficients.

## 8. Optimal cardinality scale: adversarial families with vanishing avoidance proportion

**Theorem 4 (sharp order for uniform positive proportion).** Let \(K(X)\) be any integer-valued function with \(K(X)/(L/\log L)\to\infty\). There exist sets \(H_X\subset[1,X]\cap\mathbb Z\) of distinct **positive** shifts with \(|H_X|\le K(X)\) such that
\[
 \frac{\#\{p\in(X,2X]:p\text{ prime},\ p-h\text{ composite whenever }h\in H_X\}}
 {\pi(2X)-\pi(X)}
 \longrightarrow0 .
\]
Indeed for a fixed absolute constant c and all large X the left side is at most
\(c L/(k'\log L)\), where \(k'=\min(K(X),\lfloor X/W\rfloor)\) and \(W=\prod_{q\le\sqrt L}q\). Together with Theorem 1 this gives the exact order \(L/\log L\) of the largest family cardinality for which every prescribed family can be guaranteed a positive fixed proportion uniformly. The counterexample concerns proportions, not existence of even a single avoiding prime, nor the density of any one fixed infinite sequence of shifts.

**Proof.** By the prime number theorem for the Chebyshev function,
\[
 \log W=(1+o(1))\sqrt L,\quad W=X^{o(1)},
 \qquad
 \kappa_W=W/\phi(W)\sim (e^{\gamma_E}/2)\log L
\]
by Mertens. Put \(N=\lfloor X/W\rfloor=X^{1-o(1)}\) and \(k'=\min(K(X),N)\), so \(k'\ge1\) eventually and \(k'/(L/\log L)\to\infty\). Choose H uniformly from all k'-subsets of the N distinct positive shifts \(W,2W,\ldots,NW\).

Every prime p∈(X,2X] is a unit residue modulo W for large X. In each such residue list its primes in increasing order, and let j≥1 be the rank of p in that list. For each of the j−1 earlier primes q in the same class, the difference p−q is a distinct positive multiple of W not exceeding X, hence one of our N allowed shifts. If the chosen subset H contains any of these j−1 shifts, p is not an avoiding prime, since p minus that shift is another prime q. The conditional probability that H avoids all these particular j−1 choices (and therefore an upper bound on the probability p avoids all shifts) is
\[
   \frac{\binom{N-(j-1)}{k'}}{\binom{N}{k'}}
       \le(1-(j-1)/N)^{k'}
       \le e^{-k'(j-1)/N}.
\]
Here the fraction is zero if the chosen count exceeds the remaining population, and \(j-1\le N\) by the spacing W of the earlier primes in an interval of length X. The first inequality follows by multiplying the successive conditional probabilities when sampling without replacement; the second is \(1-u\le e^{-u}\).

Sum this bound over all primes p in one unit residue; extending the rank sum indefinitely gives
\[
 \sum_{j\ge1} e^{-k'(j-1)/N}
      =(1-e^{-k'/N})^{-1}
      \le 1+N/k'\le 2N/k'.
\]
The penultimate inequality is equivalent to \(e^{k'/N}\ge1+k'/N\); the last uses \(k'\le N\). There are at most φ(W) unit residue classes, irrespective of how primes are distributed among them. Thus by linearity of expectation the expected number of avoiding primes over H is at most
\[
       2\phi(W)N/k'\le 2X/(\kappa_W k').
\]
Some deterministic subset attains at most this mean. Divide by \(\pi(2X)-\pi(X)\sim X/L\) and use the displayed asymptotic for κ_W to get the stated bound, which tends to zero. No prime number theorem in a progression modulo W is used, only the global PNT and grouping of the actual primes by residue. This proves the theorem.

Notice the contrast to [A]'s integer-anchor threshold: conditioning on primality permits the primorial-multiple shifts above to raise the local collision frequency. Theorem 4 also explains why Theorem 1's cardinality hypothesis cannot be improved to arbitrary fixed multiples of log X with a uniform positive prime density. The larger-scale existence theorem [P] remains entirely compatible with a zero limiting proportion.

## 9. Direct sources and novelty boundary

[L] Johan Land, *A proposed solution to Erdős Problem 1059: Prime avoidance for a sparse set of shifts*, September 5 2026, immutable primary PDF https://github.com/beetree/math_erdos_1059/blob/fc55de6105bbfc6108e8e40aa784950d54c7c079/erdos_1059_full_proof.pdf , actual Theorem 1 and Corollary 1 read directly. The independent December 22 Plasma review https://erdosproblems.ai/wiki/library/primes/land_2026_proposed_solution_erdos_problem_1059_prime_avoidance_sparse_set_shifts records acceptance on its analytic inputs. Original claim is infinitude and uniform existence for o(log X) shifts, not a positive proportion. Current problem source https://erdosproblems.ai/problems/1059 . No first infinitude claim.

[P] Blake Stone, *Quantitative prime avoidance for linearly logarithmic families of shifts*, January 2 2027, immutable commit 009b71bda13644bcf6a52aa36a9e737991eaf20e, repository manuscript path Number-Theory/Land-Erdos1059-PrimeAvoidance-LinearLogarithmicShiftFamilies-QuantitativeNearFullExponentLowerBound-20270102. The previous result allows a small absolute fixed multiple of log X signed shifts with count at least \(U/(4\log X)\exp[-3\cdot10^6(k+\sqrt{\log X})]\), and factorial count \(X^{1-o(1)}\). Here the range is smaller but the fractional lower bound positive, including all factorials. No duplicate quantitative theorem or first signed avoidance claim.

[A] Wren Aquila, *On Ruzsa's density-one conjecture for additive complements of the primes*, Hexagon 2612.00379v2, December 7 2026, actual PDF https://hexagonmath.org/pdf/2612.00379v2 . Direct read pp.1–9: Theorem 2 is an integer-anchor positive proportion for fixed C log H arbitrary shifts of polynomial diameter and arbitrary intervals; Lemma 3 pp.3–6 exact Fourier Euler factors and singleton/pair coefficient; Lemma 4 pp.5–6 adjacent deletion identity; §5 pp.7–8 reciprocal bump and finite test family; §6 removes the square. Our §§3–6 reproduce or transfer these mechanisms explicitly, not claim first invention. The v2 introduction credits the earlier independent Ruzsa proof of [D]. The conditional-on-residue-class integer averaging in [A] is replaced here by prime-weighted arithmetic progression averaging with no fixed primorial modulus, and the prime-specific local factor is (q−1)^{-1}.

[D] Yuchen Ding, Huixi Li and Zihan Zhang, *Almost additive complements and cancellation between divisor sums of adjacent dimensions*, arXiv:2612.11137v2, December 14 2026, actual PDF https://arxiv.org/pdf/2612.11137 . Theorem 1.1 pp.1–2 uniform integer anchors for bounded-slope primitive forms, Corollary 1.1 settles Ruzsa density-one conjecture, Theorem 1.3 handles sums of two squares, and the subsequent prime-gap theorem and §§5,7.2 average short-shift singular series for prime anchors. Actual Proposition 3.2 pp.13–14 abstracts the exact mixed-moment criterion and test-function cancellation. Our result is the arbitrary-prescribed-shift, positive prime-anchor version at cardinality order log X/log log X, not a novelty claim for density-one integer complements or prime-index large-gap positivity.

[O] OpenAI, *Improved long gaps between primes*, public research release, §§4–5; the adjacent-dimension divisor moment and square techniques are credited in both [A,D]. No priority claim for that sieve method or its test functions.

[V] Classical maximal Bombieri–Vinogradov theorem. The exact standard formulation with both prefix and reduced-residue maxima is stated historically in A. Perelli, J. Pintz and S. Salerno, *Bombieri's theorem in short intervals*, Annali della Scuola Normale Superiore di Pisa 11 (1984), 529–539, opening equation (1), p.2 of actual PDF (directly fetched) https://www.numdam.org/item/ASNSP_1984_4_11_4_529_0.pdf , before their stronger short-interval problem; see their citation to Bombieri's p.57. We use only moduli≤X^{1/8} and derive the needed fixed-divisor-weight variant in (5). No new BV theorem asserted.

[R] Artyom Radomskii, *Additive complements to the primes and large gaps between Romanoff numbers*, arXiv:2610.14127v3, November 1 2026, actual PDF https://arxiv.org/pdf/2610.14127 . Theorem 1.1 gives blocks of omitted integers for arbitrary complements and Theorem 1.2 lower-bound log X log log X for cofinite complements; its large-shifts lemma is an antecedent for integer avoidance, not the current prime-anchor theorem.

[S] *Singular Series for Factorial Shifts: Uniform asymptotics and a conditional Poisson law*, aiXiv2701.00752 (January 2 2027), actual indexed abstract and introduction https://aixiv.online/abs/2701.00752 . Gives uniform singular-series estimates and a Poisson law under an explicitly stated uniform growing-shift prime-tuple hypothesis, for signed factorial shifts. Also credits Guirous's earlier November 29 heuristic. We claim neither a new singular-series asymptotic nor a Poisson law. The positive prime lower-density conclusion obtained here is unconditional, on standard prime distribution results.

[T] Terence Tao, *A remark on primality testing and decimal expansions*, arXiv:0802.3361v4 and Journal of the Australian Mathematical Society (2011/2012), actual Theorem 1.2 in the publisher PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AFC833FBCF093EB85B5432734E9A87FD/S1446788712000043a.pdf/a-remark-on-primality-testing-and-decimal-expansions.pdf p.2: for fixed K, a positive proportion of primes have every \(|kp\pm ja^i|\) composite over specified bounded a,j,k and i=O(log X). Jackson Hopper and Paul Pollack, *Digitally delicate primes*, Journal of Number Theory 168 (2016), 247–256, DOI10.1016/j.jnt.2016.04.007, extend the structured digital family. Their positive prime proportions for those geometric shifts are established, not new here. Corollary 3 permits arbitrary nonproportional primitive forms of polynomially growing coefficients at the smaller uniform intensity scale. [D, Theorem 1.1] already allows bounded-slope arbitrary forms at the larger O(log X) scale but with integer anchors. No priority claim for digital delicacy, geometric perturbation families or integer-anchor affine avoidance.

Current broad title and external prior screening at 07:42 UTC January 2 2027: WRS 14,045 and AIRR 5,362 actual raw records, searched reversed-order prime avoidance/factorial/composite/shift/prime complements/Ruzsa/Romanoff/Polignac and authors; only unrelated multifactorial prime test, fractional factorial valuation, mixed binomial kernel, harmonic shifts and quantum hits. Current exact source sweep identified [L,A,D,R,S] and credited their stated mechanisms and conclusions. We have not found an exact earlier unconditional positive prime proportion for all prescribed polynomial-size families at the stated log X/log log X scale, or the bilateral factorial consequence. This is scoped evidence, not exhaustive priority proof or external refereeing.

The Director/root and comb independently cold HARD on the 35,006-byte mathematical core, including the exact maximal-BV transfer and Euler factors, cutoff family, and positive relative lower density. The Director separately checked the affine-form extension, which replaces only the unit-residue label and final small-value exclusion. The Director's own canonical repository tree gate at 9270f38053a2ec6e161b20b4f0877a13cd570a80 found only [P] and unrelated factorial denominator/exponent and conditional Romanoff processes, no true positive-prime-anchor avoidance duplicate. Fresh direct exact prior re-query at 07:47 UTC confirmed [L,A,D,R,S,T] and no literal prior positive-proportion factorial theorem. Comb also independently cold HARD on the integrated §§7–8, including primitive affine-unit roots and the exact geometric-sum sharpness argument. Discovery cold pending. The Director independently HARD on the geometric-sum adversarial sharpness argument of §8 (including (k'=min(K,N))); direct exact topic search at 07:50 for prime-anchor uniform threshold, primorial adversarial prescribed shifts, and sharp log X/log log X scale found no exact earlier theorem. This last claim is limited to the uniform relative lower-proportion guarantee.
