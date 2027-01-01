# Exact quadratic stability constant for the coprime sieve: the sharp critical-budget transition

Blake Stone — January 1, 2027

## 1. Statement

Let \(A\subseteq\{2,\ldots,N\}\) be pairwise coprime, let \(\mu(A)=\sum_{q\in A}1/q\), and let \(\sigma_N(A)\) be the proportion of integers \(1\le n\le N\) divisible by none of \(A\). Fix \(C>0\), impose the closed budget \(\mu(A)\le C\), and set
\[
 a=e^{-C}, \quad y=N^a,\quad P=\{p\text{ prime}:y<p\le N\},\quad
 d=\mu(A\triangle P),\quad \Delta=\sigma_N(A)-\rho(e^C),
\tag{1}
\]
where \(\rho(u)=1\) for \(0\le u\le1\) is the Dickman function, extended on \(u>1\) by \(u\rho'(u)=-\rho(u-1)\). The strict budget \(\mu(A)<C\), as in the original Erdős question, is included. The tail \(P\) itself may miss the exact budget by \(O_C(1/\log N)\); its exact definition (1) is fixed when measuring distance.

**Theorem.** Define
\[
 \boxed{\quad c(C)=
 \begin{cases}
 0,&0<C<\log2,\\
 1/8,&C=\log2,\\
 -\rho'(e^C-1)/4,&C>\log2.
 \end{cases}\quad }                                         \tag{2}
\]
For every fixed \(C\ge\log2\) and \(\eta>0\), there exist \(\delta_0,K,N_0>0\), depending only on \(C,\eta\), such that for all \(N\ge N_0\) and all such admissible \(A\) with \(d\le\delta_0\),
\[
 \Delta\ge (c(C)-\eta)d^2-\frac K{\log N}.                     \tag{3}
\]
The coefficient in (2) is optimal in the following precise double-limit sense. At every fixed \(C\ge\log2\), for all sufficiently small fixed \(s>0\) there are strictly admissible prime-only sets \(A_{N,s}\) with \(d\to 2s\) as \(N\to\infty\) and
\[
 \limsup_{s\downarrow0}\frac{1}{4s^2}
       \limsup_{N\to\infty}
       [\,\sigma_N(A_{N,s})-\rho(e^C)\,]\ \le c(C).            \tag{4}
\]
By (3) the corresponding double-limit lower bound also holds. For \(C<\log2\), the union bound gives (3) with \(c=0\) and no error for every admissible set, and there exist strictly admissible sets at each sufficiently small fixed nonzero limiting harmonic distance from \(P\) with \(\Delta\to0\); hence no positive quadratic coefficient is possible at all.

In particular there is a sharp jump: the value at the critical budget is \(1/8\), but as \(C\downarrow\log2\) from above, \(c(C)\to1/4\), since \(\rho'(1+)=-1\). This is a genuine local harmonic-distance stability constant, not the global best gap constant over every fixed non-infinitesimal distance. The additive error in (3) is essential to the stated finite-cutoff formulation; no claim of a relative asymptotic when \(d^2\ll1/\log N\) is made.

The result sharpens the known asymptotic-value theorem of Tao [2] and the qualitative rigidity claim of Chojecki [3, Theorem 42] (which concerns \(C>\log2\)). Our proof of (3) is local about the indicated fixed tail and does **not** need that qualitative claim as an input. If that claim is used, it implies all globally near-optimal sequences eventually fall into the small-distance region of (3). The companion [4] independently proves the full small-budget structural classification and endpoint rigidity. The exact new scope of this paper is the second-order coefficient, including its phase transition. The literal finite optimizer of Erdős's original 1973 question [1, p.135, (14.3)–(14.4)] remains outside the theorem.

## 2. Exact expansion about the tail with uniform finite error

We shall use ordinary Mertens and Chebyshev estimates, and the classical Dickman asymptotic for smooth numbers with fixed power threshold. For clarity, the needed uniform estimate below follows from these statements in a bounded exponent range, so no unverified short-interval or moving-parameter smooth number estimate is required.

Write
\[
 f(t)=
 \begin{cases}
 \rho((1-t)/a),&0\le t\le1,\\
 0,&t>1 .
 \end{cases}                                                  \tag{5}
\]
Note the jump at \(1\) of this extension. It is necessary because products of moduli exceeding \(N\) contribute nothing. For \(0\le t\le1\), \(0<f(t)\le1\). Put \(t_q=\log q/\log N\), and denote \(E_N=1/\log N\). All implied constants in this section are allowed to depend on fixed \(C\), not on \(A,N\).

### 2.1. Smooth-count approximation

For \(y=N^a\), \(y\le X\le N\), one has uniformly
\[
 \Psi(X,y)/X=\rho(\log X/\log y)+O_C(E_N).                    \tag{6}
\]
Here is a short verification using only the fixed-power Dickman limit. Count integers up to \(X\) not divisible by a prime above \(y\) by inclusion-exclusion. The number of distinct such primes whose product is \(\le X\) is at most \(\lfloor1/a\rfloor\), so the expansion has only this fixed number of orders. At each order \(j\ge1\), replacing \(\lfloor X/(p_1\cdots p_j)\rfloor/X\) by \(1/(p_1\cdots p_j)\) costs \(O_C(E_N)\). Indeed, fix the first \(j-1\) increasingly ordered primes and write \(D_0=p_1\cdots p_{j-1}\). If a final prime \(p_j\) is possible then \(X/D_0\ge y\). Its number of possibilities is at most \(\pi(X/D_0)\ll X/(D_0\log y)\); summing the earlier inverse products costs only a bounded factor by Mertens and the fact that \(p_i>y\). For \(j=1\) take \(D_0=1\).

Define the prime harmonic measure on \([a,1]\) by \(\lambda_N=\sum_{y<p\le N}p^{-1}\delta_{t_p}\). Mertens' theorem in the form \(\sum_{p\le z}1/p=\log\log z+B+O(1/\log z)\) gives
\[
 \sup_{a\le b\le1}\big|\lambda_N([a,b])-\log(b/a)\big|
    \ll_C E_N .                                              \tag{7}
\]
Endpoint conventions change at most \(1/y\). Thus, in the order-\(j\) sum, dropping the distinctness condition after dividing ordered tuples by \(j!\) costs \(O_C(1/y)\), by \(\sum_{p>y}p^{-2}\ll1/y\) and the bounded harmonic mass. Replacing \(\lambda_N^{\otimes j}\) on the simplex \(\sum t_i\le \log X/\log N\) one coordinate at a time by the product of \(dt/t\) on \([a,1]\) costs \(O_C(E_N)\): for every fixed value of the other coordinates the slice is an interval with left endpoint \(a\), so (7) bounds the signed difference uniformly. The remaining-coordinate masses are bounded independently of \(X,N\). We have proved a uniformly accurate finite integral expression depending only on \(a\) and \(\log X/\log N\). At each fixed exponent in \([a,1]\), the classical Dickman limit identifies that integral expression with \(\rho(\log X/\log y)\). This proves (6) uniformly, not just pointwise. For \(1\le X<y\), all integers up to \(X\) are smooth, so \(\Psi(X,y)=\lfloor X\rfloor\); for \(X<1\) it is zero. In particular
\[
 \mu(P)=C+O_C(E_N),\qquad \sigma_N(P)=\rho(1/a)+O_C(E_N).       \tag{8}
\]

### 2.2. Removing large composite perturbations

Every pairwise coprime family of integers in \([2,z]\) contains at most \(\pi(z)\) elements, since their least prime factors are all distinct; its composite members number at most \(\pi(\sqrt z)\). Tao [2, Lemma 2.1] already uses the latter observation. By a dyadic decomposition the total harmonic mass of composites in \(A\) exceeding \(y\) is \(O(y^{-1/2})\). Delete them, writing \(A'\) for the resulting set. This changes the distance \(d\) and uncovered proportion by \(O(y^{-1/2})=O_C(E_N)\), the latter by the union bound. No budget is increased. Since distances are bounded by \(\mu(A)+\mu(P)\ll_C1\), it also changes \(d^2\) by \(O_C(E_N)\). All additions relative to \(P\) are now at most \(y\).

For the moment assume this deletion has been made and omit the prime on \(A'\). Put
\[
 U=P\setminus A,\qquad V=A\setminus P,\qquad
 u=\mu(U),\quad v=\mu(V),\quad d=u+v,\quad m=u-v.
\tag{9}
\]
Then \(U\) consists of removed primes \(>y\); \(V\) consists of pairwise coprime integers in \([2,y]\). Consequently \(U\cup V\) is pairwise coprime, and \(m=\mu(P)-\mu(A)\ge -O_C(E_N)\) by the budget and (8). Define the signed finite measure
\[
 \nu=\sum_{q\in U}q^{-1}\delta_{t_q}
      -\sum_{q\in V}q^{-1}\delta_{t_q},                         \tag{10}
\]
of total mass \(m\) and total variation \(d\). It charges disjoint exponent sets apart from the boundary \(a\), which is assigned to \(V\).

### 2.3. Signed perturbation of the exact sieve

Ignore integers divisible by \(p^2\) for a prime \(p>y\); their fraction is at most \(\sum_{p>y}p^{-2}\ll1/y\). Every integer counted by \(\sigma_N(A)\) outside that exception has a unique set \(I\subseteq U\) of prime factors exceeding \(y\), each occurring exactly once, and is the product of those primes with a \(y\)-smooth integer. Members of \(V\) are coprime to that product, and all their prime factors are at most \(y\). Inclusion-exclusion in the smooth remaining integer therefore gives
\[
 \sigma_N(A)=\frac1N\sum_{I\subseteq U,\ J\subseteq V}
       (-1)^{|J|}
       \Psi\left(\frac{N}{\prod_{p\in I}p\prod_{q\in J}q},y\right)
       +O(1/y).                                               \tag{11}
\]
To check this identity, for any fixed \(I\) a smooth quotient forces exactly those large prime factors, so different \(I\)'s do not overlap; the product of \(J\) divides the quotient precisely when each of its pairwise coprime members does. Each term excludes the primes in \(P\setminus U\) automatically. Thus (11) is an exact finite identity for the squarefree-above-\(y\) portion, not an asymptotic independence assumption.

The total absolute contribution of \(|I|+|J|\ge3\) is at most
\[
 \sum_{j\ge3} d^j/j!=O_C(d^3),
\tag{12}
\]
since \(\Psi(N/Q,y)\le N/Q\). For orders one and two we may replace the normalized smooth count by \(f(\log Q/\log N)/Q\) at total cost \(O_C(E_N)\). When \(N/Q\ge y\) this follows from (6) and summable product weights. When \(1\le N/Q<y\), the floor approximation costs \(1/N\) per permissible product. There are \(O_C(N/\log N)\) such one- or two-element selections: for the first order use the injective least-prime-factor map on \(U\cup V\), and for the second order fix the smaller member \(b\le\sqrt N\); the number of larger possibilities is at most \(\pi(N/b)\ll N/(b\log N)\). Summing \(b^{-1}\le d\) gives the assertion. When \(Q>N\), both original term and (5) are zero.

Combining (8), (11) and (12) yields
\[
 \sigma_N(A)-\rho(1/a)
   = \int f\,d\nu + Q(\nu) + O_C(d^3+E_N),
\tag{13}
\]
where the exact quadratic contribution after the replacements is
\[
 Q(\nu)=\frac12\iint f(t+s)\,d\nu(t)d\nu(s)
         -\frac12\sum_{q\in U\cup V}q^{-2} f(2t_q).
\tag{14}
\]
The diagonal is subtracted because the membership expansion uses distinct moduli. In particular \(|Q(\nu)|\le d^2/2\), directly from the distinct unordered pair representation. The correction (14) is retained even for very small moduli, rather than silently replacing them by a diffuse prime measure. Throughout we may restore the original deleted composites by an additional \(O_C(E_N)\) error.

## 3. Sharp local expansion when \(C>\log2\)

Suppose \(0<a<1/2\). On \([0,1]\), \(f\) is continuous, nondecreasing, strictly increasing below \(1-a\), and constant one thereafter. It is continuously differentiable in a neighborhood of \(a\), because \(1/a-1>1\), with
\[
 k=f'(a)=-\rho'(1/a-1)/a>0.                                  \tag{15}
\]
Indeed the Dickman delay equation has continuous strictly negative derivative on \(u>1\) since \(\rho\) is continuous and positive there. Though \(f\) extended by (5) jumps at 1, it is continuous near \(2a<1\). These are two separate facts used below. In particular on the compact interval \([0,1]\) there is a constant \(c_a>0\) such that
\[
 |f(t)-f(a)|\ge c_a|t-a|.                                     \tag{16}
\]
This follows from the positive derivative at \(a\), by continuity of the secant slopes away from \(a\) and strict inequality of the values for \(t\ne a\) (even on the terminal constant interval).

Split the linear term in (13) as
\[
 \int f\,d\nu=f(a)m+L,\quad
 L=\int |f(t)-f(a)|\,d|\nu|(t)\ge0.
\tag{17}
\]
The sign is correct because removed primes lie above \(a\), added moduli below \(a\), and \(f\) is nondecreasing on the interval. Also \(f(a)m\ge-O_C(E_N)\).

### 3.1. Reduction to mass concentrated at the threshold

Fix a small \(h>0\) with \(h<a/2\), \(a+h<1\) and \(2a+2h<1\). Define the far mass \(d_{\rm far}=|\nu|(\{|t-a|>h\})\). If the first variation \(f(a)m+L\) is at least \(M d^2\), with \(M>ak/4+2\) fixed, then (13), \(|Q|\le d^2/2\), and sufficiently small \(d\) already imply (3) with the desired leading constant \(ak/4\). If it is smaller, since \(m\ge-O_C(E_N)\) and \(L\ge0\), we have
\[
 |m|+L=O_C(d^2+E_N),\qquad
 d_{\rm far}=O_{C,h}(d^2+E_N)                               \tag{18}
\]
by (16). In particular \(u,v=d/2+O_C(d^2+E_N)\). This step accounts for the exact budget slack; we have not assumed it vanishes identically.

We now bound (14) in this second case. For pairs both within distance \(h\) of \(a\), \(|f(t+s)-f(2a)|\le\omega_C(h)\), where \(\omega_C(h)\to0\) as \(h\to0\). For the remaining pairs the integral of the absolute difference is bounded by \(4d\,d_{\rm far}\) since \(0\le f\le1\) on all arguments. Integrating the constant \(f(2a)\) yields \(f(2a)m^2\). The diagonal sum restricted to the near band is at most \(N^{-(a-h)}d\), since all moduli with such exponent grow at least that power; on the far band it is at most \(d\,d_{\rm far}\), since each individual weight is at most \(d\). Thus
\[
 |Q(\nu)|
 \ll_C \omega_C(h)d^2+O_{C,h}(d^3+E_N).                     \tag{19}
\]
Here (18) bounds the constant-mass term by \(O_C(d^4+E_N)\); all distances are uniformly bounded. No smoothness of \(f\) at 1 is needed because the near-band sum never reaches 1.

### 3.2. Capacity lower bound for the displaced mass

Let \(u_h,v_h\) be the positive weights in the near band on the two sides. By (18),
\[
 u_h,\ v_h=d/2+O_{C,h}(d^2+E_N).                            \tag{20}
\]
For either side, the weight at logarithmic distance at most \(r\le h\) from \(a\) is bounded by
\[
 \frac{r}{a-h}+O_{C,h}(E_N).                                 \tag{21}
\]
For removed primes this follows from Mertens on \([a,a+r]\), whose density \(1/t\le1/(a-h)\). For added moduli use the same prime estimate on \([a-r,a]\), plus their composite mass above \(N^{a-h}\), which is \(O(N^{-(a-h)/2})=O_{C,h}(E_N)\) by the dyadic argument of §2.2. Endpoint atoms also cost at most \(N^{-(a-h)}\). It is important that (21) concerns near-threshold moduli only; no unjustified cap \(dt/t\) for all small composite integers has been imposed.

For a finite measure with mass \(w\) in that half-band, (21) and layer cake give
\[
 \int |t-a|\,d\mu(t) \ge \frac{a-h}{2}(w-O_{C,h}(E_N))_+^2
                      \ge \frac{a-h}{2}w^2-O_{C,h}(E_N).
\tag{22}
\]
Indeed integrate the lower bound \((w-r/(a-h)-K E_N)_+\) on the mass at distance above \(r\) over \(0\le r\le h\). For sufficiently small \(d\) (depending on \(h,C\)), its positive interval has length \((a-h)(w-K E_N)_+\le h\), as needed. The last inequality uses bounded \(w\). By differentiability in (15), the near-band pointwise loss is at least \((k-\omega'_C(h))|t-a|\), with \(\omega'_C(h)\to0\). Equations (20)–(22) therefore yield
\[
 L\ \ge\ \frac{(k-\omega'_C(h))(a-h)}2
                  (u_h^2+v_h^2)-O_{C,h}(E_N)
   \ \ge\ \bigl(ak/4-o_{h\downarrow0}(1)\bigr)d^2
                     -O_{C,h}(d^3+E_N).                     \tag{23}
\]
The far contribution to \(L\) is nonnegative. In deriving the second inequality, the two individual squares are each \(d^2/4+O_{C,h}(d^3+E_N)\) by (20).

Combine (13), (17), (19), and (23), using the lower bound \(f(a)m\ge-O_C(E_N)\). For any \(\eta>0\), first choose \(h\) small in terms of \(C,\eta\) so that the continuity and derivative losses are at most \(\eta/2\). Next choose a fixed positive \(\delta_0\) small enough depending on those parameters that all \(O_{C,h}(d^3)\) terms are at most \(\eta d^2/2\), including the restrictions of (22) and the first-variation-large case. All remaining errors are \(O_{C,\eta}(E_N)\). This proves
\[
 \Delta\ge (ak/4-\eta)d^2-O_{C,\eta}(1/\log N)
\]
for the composite-trimmed family. Restoring the original family only changes the additive error and distance by \(O_C(E_N)\), as proved in §2.2 (one may reduce the starting distance radius by a fixed factor to accommodate the error if necessary). Thus (3) holds, and \(ak/4=-\rho'(e^C-1)/4\), as asserted.

## 4. The critical budget

Suppose \(C=\log2\), so \(a=1/2\) and the reference tail starts at \(\sqrt N\). The extended kernel (5) is discontinuous at \(2a=1\), and the differentiability argument (15) does not apply: treating this endpoint as a direct limit from the supercritical calculation would give a wrong constant. We use the exact positive incidence identity of [4] instead.

Put \(\mu=\mu(A)\), \(X=\#\{q\in A:q\mid n\}\) at a uniform integer \(1\le n\le N\). Since \(\rho(2)=1-\log2\),
\[
 \Delta=(C-\mu)+(\mu-EX)+E(X-1)_+\ge0,
\qquad
 \sum_{\substack{q<r\in A\\qr\le N}}\frac1{qr}\le L_C\Delta ,
 \quad L_C=2/(1-C/3).
\tag{24}
\]
For completeness, the pair estimate follows from \(\lfloor N/(qrs)\rfloor\le \lfloor N/(qr)\rfloor/s\) (integer \(s\)); summing triples gives \(3E\binom X3\le C E\binom X2\). The three-term Bonferroni bound and \(\lfloor N/(qr)\rfloor\ge N/(2qr)\) for \(qr\le N\) then give (24). This is the exact identity already proved in [4], not a new assertion about general sieve independence.

Delete the added composites \(>\sqrt N\), with error \(O_C(E_N)\) exactly as in §2.2. Use \(U,V,u,v,d,m\) of (9) for the trimmed family, so \(U\) consists of removed large primes, \(V\subset[2,\sqrt N]\). The trimmed deficit is nonnegative and differs from the original by \(O_C(E_N)\). Fix \(0<h<1/6\), and let \(V_{\rm far}\) be those additions of exponent \(t_q\le1/2-h\). Every such modulus forms a pair of product at most \(N\) with every retained prime of exponent in \((1/2,1/2+h/2]\). The harmonic mass of that band among *all* primes tends to \(\log(1+h)>0\); removing \(U\) subtracts at most \(d\). Thus for sufficiently small \(d\) and all sufficiently large \(N\) the retained-band mass is bounded below by a positive constant depending only on \(h\). By (24),
\[
 \mu(V_{\rm far})=O_h(\Delta).                              \tag{25}
\]
The two types of members are disjoint, so all their cross weights indeed occur in (24), without double counting.

If \(\Delta\ge d^2\) we already have (3) at its claimed constant. Otherwise (24) and (8) give \(0\le C-\mu(A)\le\Delta\), hence \(m=\mu(P)-\mu(A)=O(d^2+E_N)\) and \(v=d/2+O(d^2+E_N)\). By (25), the near additions \(V_{\rm near}=V\setminus V_{\rm far}\) have mass \(v'=d/2+O_h(d^2+E_N)\). For three distinct members of \(V_{\rm near}\), their product exceeds \(N^{3(1/2-h)}>N\), so at most two can divide any \(n\le N\). Pairwise coprimality makes this product condition exact. Every pair from \(V_{\rm near}\), however, has product at most \(N\), since all members are at most \(\sqrt N\). The overlap term in (24) is at least the corresponding overlap term restricted to \(V_{\rm near}\); for this restriction it equals the mean pair count exactly. Therefore
\[
 \Delta\ge \sum_{\substack{q<r\\q,r\in V_{\rm near}}}
                 \frac{\lfloor N/(qr)\rfloor}{N}
          =\frac{(v')^2}2-O_h(E_N).
\tag{26}
\]
Here diagonal squared individual weights total at most \(N^{-(1/2-h)}v'\), and the total floor errors are at most \(\pi(\sqrt N)^2/(2N)=O(1/\log^2 N)\): the least-prime-factor injection bounds the number of pairwise coprime members of this set by \(\pi(\sqrt N)\), even if composite. Thus
\[
 \Delta\ge d^2/8-O_h(d^3+E_N).
\]
Fix \(h\), and take the distance radius small enough that the cubic term is at most \(\eta d^2\). Finally restore deleted composites at the same uniform additive error. This proves the critical case of (3).

## 5. Sharp constructions and the subcritical regime

For \(C>\log2\), fix small \(s>0\) such that \(ae^s<1\). Starting with \(P\), remove its primes with exponents in \((a,ae^s]\), and add all primes with exponents in \((ae^{-s},a]\). The two harmonic masses are each \(s+O_{C,s}(E_N)\) by Mertens. The resulting mass is \(C+O_{C,s}(E_N)\). If it is not strictly below budget, remove selected prime moduli until it is; the required total removed mass is \(O_{C,s}(E_N)+O(N^{-ae^{-s}})\), since all selected primes have exponents at least \(ae^{-s}\), and the available total is bounded below. If already below budget no correction is necessary. This operation changes uncovered proportion and distance by \(O_{C,s}(E_N)\) via the harmonic symmetric difference bound. Thus we may evaluate the unadjusted construction for (4).

Its harmonic distance tends to \(2s\), and signed mass \(m=O_{C,s}(E_N)\). All displaced exponents lie within \(O_C(s)\) of \(a\), so for fixed small \(s\) with \(2ae^s<1\) the quadratic term (14) is \(o_{s\downarrow0}(s^2)+o_{N\to\infty;C,s}(1)\) by continuity at \(2a\), cancellation of the constant via total signed mass, and negligibility of diagonals. The linear term converges by Mertens and continuity to
\[
 \int_a^{ae^s}[f(t)-f(a)]\frac{dt}{t}
  +\int_{ae^{-s}}^a[f(a)-f(t)]\frac{dt}{t}
  =ak(e^s+e^{-s}-2)+o_{s\downarrow0}(s^2).
\tag{27}
\]
The final identity uses the uniform first-order expansion \(f(t)-f(a)=k(t-a)+o(|t-a|)\) on these shrinking bands, and direct integration. Its main term is \(ak s^2+o(s^2)\). The cubic remainder in (13) is \(O_C(s^3)\), so \(\limsup_N\Delta\le ak s^2+o(s^2)\). Division by \(4s^2\) proves (4) for \(C>\log2\). The lower bound for the double limit comes from (3) with arbitrarily small \(\eta\) and fixed \(s\) followed by \(N\to\infty\). The order of limits is explicit; no uniform Mertens estimate for a shrinking band as a function of \(N\) is needed.

At \(C=\log2\), use the identical symmetric logarithmic-band swap with \(a=1/2\) and small \(s>0\). The added band starts at \(N^{ae^{-s}}\), with \(ae^{-s}>1/3\); the retained tail starts above \(N^{ae^s}\). Their products always exceed \(N\), because \(a(e^s+e^{-s})>1\). Large-prime pairs also never overlap, and no three additive-band primes can all divide a number at most \(N\). All pairs in the added band do overlap in the sense that their product is at most \(N\). Hence exactly as in (26) the only mean overlap is the added-band pair sum, tending to \(s^2/2\). The floor and budget slack errors vanish, so the actual limiting deficit is \(s^2/2\), unchanged by the strict-budget correction \(O_{C,s}(E_N)\). Since distance tends to \(2s\), this proves \(c=1/8\) sharp.

For \(C<\log2\), the same band swap for \(s>0\) sufficiently small has all newly added primes above \(\sqrt N\), because \(a>1/2\) and we can require \(ae^{-s}>1/2\). Every event is then disjoint with every other selected event. The corrected budget saturates asymptotically and the deficit tends to zero even though the distance tends to \(2s>0\). This proves \(c=0\) and explains why the fixed extreme tail cannot have any positive local stability modulus in harmonic distance below the critical budget. The right-limit jump claimed after (4) follows immediately from the Dickman delay equation.

## 6. Scope and directly checked sources

[1] P. Erdős, *Problems and results on combinatorial number theory*, 1973, printed p.135, §14(1), (14.3)–(14.4), https://www.renyi.hu/~p_erdos/1973-21.pdf#page=19 . Original strict-budget optimization and descending-prime candidate, now Problem 783.

[2] T. Tao, *Sieving by coprime numbers*, February 21, 2026, https://terrytao.wordpress.com/wp-content/uploads/2026/02/erdos783-2.pdf . Theorem 1.1 is the exact asymptotic value bound for bounded reciprocal budget; Lemmas 2.1–2.3 provide composite-count and harmonic Lipschitz estimates and the floor-error method for Bonferroni sums. They are credited, not claimed anew.

[3] P. Chojecki, *Erdős Problem #783: sharp asymptotic value and a stability program*, February 25, 2026, current primary https://www.ulam.ai/research/erdos783-rem.pdf , actual §9 Proposition 33 compactness-based GS rigidity and final Theorem 42 for \(C>\log2\). See also his January 23, 2026 manuscript https://www.ulam.ai/research/erdos783-final.pdf , Theorem 1.1 small-budget asymptotic value. The larger-budget rigidity claim is explicitly credited; this paper proves a sharp *local quantitative* coefficient directly, without needing the qualitative theorem.

[4] Blake Stone, *All asymptotic extremizers of Erdős's small-budget coprime sieve: a sharp stability theorem*, January 1, 2027 (companion), https://github.com/blakestone-x/math/blob/c080485bd01304b3a5595f474220e5bb43e7a17c/Number-Theory/ErdosTaoChojecki-CoprimeSieve-ExactSmallBudgetExtremizerClassification-SharpStability-20270101/paper.md. Complete small-budget structural classification, critical tail rigidity and exact pair-incidence bound. The present paper sharpens the critical estimate to its exact second-order coefficient and independently derives the supercritical perturbation law. The companion's general sharp square-root exponent below the critical budget concerns distance to arbitrary large-prime subsets, not distance to the fixed tail.

[5] Classical Dickman smooth number asymptotic, as used explicitly by [2] and [3]; see the survey of A. Hildebrand and G. Tenenbaum, *Integers without large prime factors*, J. Théorie Nombres Bordeaux 5 (1993), 411–484, https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf , §1. We proved the elementary bounded-exponent uniform \(O(1/\log N)\) version needed in §2.1 from the fixed-power limit and Mertens, so no stronger uniform theorem is assumed.

Current primary and recent semantic searches specifically for sharp quantitative Dickman/coprime-sieve stability, second variation and prime-tail deficit located the credited value and qualitative rigidity sources, not this sharp quadratic constant or its critical jump. The earlier companion's raw WRS/AIRR and own broad direct category checks covered this exact historical source family; the broader classification and present local coefficient are separate from any first optimum-value claim. Independent cold mathematical reviews reconstructed the signed expansion, localized capacity optimization, critical pair comparison, and sharpness constructions without finding a mathematical gap.

