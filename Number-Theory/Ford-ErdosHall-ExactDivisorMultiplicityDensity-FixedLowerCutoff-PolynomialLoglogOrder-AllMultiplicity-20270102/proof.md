# Exact large-upper-cutoff orders for a prescribed number of divisors in an interval: fixed lower endpoint

Blake Stone — January 2, 2027.

## Scope and theorem

For fixed real \(y\ge1\) and integer \(r\ge1\), let
\[
 \epsilon_r(y,z)=\lim_{X\to\infty}X^{-1}
 \#\{n\le X:\#\{d\mid n:y<d\le z\}=r\}.
\]
This limit exists exactly for each finite \(z\), by periodicity modulo \(\operatorname{lcm}(1,\ldots,\lfloor z\rfloor)\). It is Ford's notation for the natural density associated with \(H_r(X,y,z)\).

In the actual printed p.399 closing Remark of §5 of Kevin Ford's 2008 paper [F], he conjectures that for each fixed \(r\) and \(y^{10}\le z\le X^{1/2}\),
\[
 H_r(X,y,z)/X\asymp Q_r(\log\log y,\log\log z)/\log z
\]
for some polynomial \(Q_r\). His Theorem 4 gives the complete order for \(r=1\), and Theorem 5 gives a complete bounded-power range for fixed \(r\ge2\) and a lower bound in the larger range. We determine the exact log-log power of the periodic density in the remaining large-upper-cutoff direction for **every fixed lower cutoff** \(y\ge1\) and every fixed \(r\). We also prove in §8 the same estimate for finite \(X\), uniformly for \(X\ge z^{1+\epsilon}\) for any fixed \(\epsilon>0\). This includes the conjectured range \(z\le\sqrt X\) at every fixed lower cutoff, but we do not claim a two-variable polynomial uniform in growing \(y\), or a full resolution of Ford's conjecture.

Call an integer \(a\) \(y\)-smooth if all its prime factors are at most \(y\) (including \(a=1\)). Define
\[
 D_y(a)=\#\{d\mid a:d\le y\},\qquad
 {\cal A}_{y,r}=\{a:\ a \text{ is }y\text{-smooth},\
                  a\le y^{r+1},\ \tau(a)-D_y(a)\le r\}.
\]
For \(y=1\) this set consists only of 1. Define the finite arithmetic exponent
\[
 \boxed{\quad
 t_{y,r}=\max\left\{t\in\mathbb Z_{\ge0}:
       \exists a\in{\cal A}_{y,r},\ c\in\mathbb Z_{\ge1},\
       r+D_y(a)=2^t\tau(a)c\right\}.\quad}             \tag{1}
\]
The set is nonempty: choose \(a=1,c=r+1,t=0\). Also \(2^t\le r+1\), since \(D_y(a)\le\tau(a)\).

**Theorem.** For every fixed real \(y\ge1\) and integer \(r\ge1\), as \(z\to\infty\),
\[
 \boxed{\qquad
 \epsilon_r(y,z)\asymp_{y,r}
       \frac{(\log\log z)^{t_{y,r}}}{\log z}.
 \qquad}                                                        \tag{2}
\]
The two constants are positive, may depend on \(y,r\), and do not depend on \(z\). Thus the exact exponent is given by a finite calculation involving only the primes at most \(y\) and a bounded set of their products. In particular the residual log-log power at \(y=1\) is exactly
\[
                    t_{1,r}=\nu_2(r+1),                        \tag{3}
\]
where \(\nu_2\) is the exponent of 2 in a positive integer. It can vanish, even for arbitrarily large fixed \(r\). At \(r=1\), \(t_{y,1}=1\) for all \(y\ge1\); (2) then agrees with the earlier Ford estimate (not novel in this case).

## 1. Exact geometric-prime model and bounded small-prime factor

For finite \(z\ge y\), independently for \(p\le z\) let \(E_p\) have distribution
\[
       \Pr(E_p=e)=(1-1/p)p^{-e},\quad e=0,1,\ldots.
\]
The divisor count in \((y,z]\) of the random finite prime product
\(B_z=\prod_{p\le z}p^{E_p}\) has exactly the arithmetic natural-density law. For each \(p\le z\) the event depends only on \(\min(E_p,\lfloor\log z/\log p\rfloor)\), so the finite CRT modulus with these prime power exponents gives the asserted equality, including the geometric upper tail in the capped state. We may retain the full independent geometrically distributed exponents because they give the same capped law. The natural density does not depend on primes beyond \(z\).

By independence, writing \(B_z=ab\) with \(a\) supported on primes \(\le y\) and \(b\) on primes \(y<p\le z\), we have the exact expression
\[
 \epsilon_r(y,z)=\prod_{p\le z}(1-1/p)
 \sum_{\substack{a\ y\text{-smooth},\ P^-(b)>y,\ P^+(b)\le z\\
            \#\{d\mid ab:y<d\le z\}=r}}\frac1{ab}.                 \tag{4}
\]
The conditions on \(b\) allow \(b=1\). The sum is nonnegative and convergent for each finite \(z\), by its finite Euler majorant. Mertens gives the prefactor \(\sim e^{-\gamma}/\log z\).

Assume throughout the upper proof that \(z\) is sufficiently large in terms of \(y,r\), in particular \(z>y^{r+2}\). Every eligible \(a\) in (4) belongs to \({\cal A}_{y,r}\). Indeed if \(y>1\) and \(a>y^{r+1}\), order its prime factors with multiplicity in any order. The first product exceeding \(y\) is at most \(y^2\). If the number of remaining factors were less than \(r\), the full product would be at most \(y^{r+1}\), impossible. The first product and the next \(r\) successive products therefore give \(r+1\) distinct divisors in \((y,y^{r+2}]\), contradiction. At \(y=1\) there is no nontrivial \(a\). Thus \(a\le y^{r+1}\) and, because \(z>y^{r+2}\), every divisor of \(a\) above \(y\) lies in \((y,z]\). This implies the remaining constraint \(\tau(a)-D_y(a)\le r\). In particular the number of possible \(a\) is finite, and all constants involving them may be taken uniform for fixed \(y,r\).

Any eligible \(b\) has at most \(r\) distinct prime factors because each of its distinct primes individually lies in the interval and is a divisor of \(ab\). The number \(D_y(ab)=D_y(a)\) is exactly fixed by its small-prime part: no divisor involving a prime of \(b\) can be at most \(y\).

We will prove that the sum on the right side of (4) has upper and lower orders \((\log\log z)^{t_{y,r}}\).

## 2. Lower bound: small free prime factors and a fixed number of large primes

Choose a witness \((a,t,c)\) of (1) attaining the maximum. Let \(L=\log\log z\), and choose \(t\) distinct prime factors of exponent one in
\[
                     y<p\le z^{1/(10(r+1))}
\]
and \(c-1\) distinct prime factors of exponent one in
\[
                     z^{3/5}<q\le z^{7/10}.
\]
All these choices are disjoint for large \(z\); empty lists are allowed. Take \(b\) to be their squarefree product. Since \(t\le r\), the product of all the small chosen primes is at most \(z^{1/10}\), while \(a\) is fixed. Thus every divisor involving no large prime, or exactly one large prime, has size at most \(a z^{1/10+7/10}<z\) for sufficiently large \(z\). Any divisor involving two large primes exceeds \(z^{6/5}>z\). There are precisely \(c\) ways to select at most one large prime, \(2^t\) ways to select small chosen primes, and \(\tau(a)\) ways to choose the \(a\)-divisor. Unique factorization makes these divisor choices injectively distinct. Exactly \(D_y(a)\) of their products are at most \(y\), so the eligible count in \((y,z]\) is
\[
                         c2^t\tau(a)-D_y(a)=r.                  \tag{5}
\]

The sum of \(1/p\) on the small chosen-prime band is \(L+O_{y,r}(1)\) by Mertens, whereas the sum of \(1/q\) over the large band tends to \(\log((7/10)/(3/5))=\log(7/6)>0\). For any fixed integer \(m\ge1\), the sum over distinct unordered \(m\)-element prime selections of their reciprocal products is the elementary symmetric sum of their reciprocal weights. In the small band it is asymptotic to \(L^m/m!\): in the ordered product, the repetitions have mass \(O_m((1+L)^{m-2}\sum_p p^{-2})\) if \(m\ge2\), and no correction is needed for \(m=0,1\). In the large band, its limit is \((\log(7/6))^m/m!\), because the squared reciprocal sum tends to zero, with the same repetition argument. Include the fixed factor \(1/a>0\). Thus the contribution of the explicit products (5) to (4) is at least a positive fixed multiple of \(L^t\), proving the lower bound in (2).

## 3. Preliminaries for the upper bound

For readability write \(t_*=t_{y,r}\) and \(k=t_*+1\). We will use only strong PNT and Mertens, in the following elementary forms.

1. The total reciprocal prime mass \(y<p\le z\) is \(O_y(1+L)\).
2. In a normalized logarithmic dyad
\[
  2^{-l-1}<(\log p)/(\log z)\le2^{-l},
\]
the reciprocal mass of primes \(p>y\) is \(O_y(1)\), uniformly in \(l\ge0,z\). To verify this where both endpoints are beyond a fixed constant, use the uniform Mertens estimate
\(\sum_{p\le T}1/p=\log\log T+M+O(1/\log T)\), whose difference is bounded by \(\log 2+O(1)\). If the lower endpoint is bounded, the upper endpoint is at most its square and is bounded too. Likewise the reciprocal mass of \(p>y\) with \(\log p/\log z>2^{-l-1}\) and \(p\le z\) is \(O_y(l+1)\), by the same difference and the same bounded-endpoint treatment. In the latter treatment \(l+1\gg\log\log z\) when the lower endpoint is bounded.
3. For fixed \(c_0>0\), and any real interval \(I\subset[c_0,1]\) of length at most \(h\), with \(h\ge c_1/\log z\) for a fixed \(c_1>0\), one has uniformly
\[
 \sum_{\substack{p\le z,\ p\ \mathrm{prime}\\ \log p/\log z\in I}}\frac1p
       \ll_{c_0,c_1}h.                                          \tag{6}
\]
Indeed the strong PNT \(\pi(T)=\operatorname{Li}(T)+O(T e^{-c\sqrt{\log T}})\), partial summation with weight \(1/T\), and endpoints \(T\ge z^{c_0}\) show that the reciprocal mass equals \(\int_I du/u+O(e^{-c'\sqrt{\log z}})\), after decreasing \(c'\). Endpoint primes cost at most \(O(z^{-c_0})\). The integral is at most \(h/c_0\) and the error is \(o(h)\). This establishes (6) even for a moving interval whose location and width depend on other selected primes, provided those primes are fixed when summing this one.

Classify prime factors of \(b\) into free primes of exponent exactly 1 and repeated primes of exponent at least 2. There are at most \(r\) distinct primes in all. In bounding reciprocal products, we can label and order within each category and sum without enforcing distinctness when giving upper bounds; there are only finitely many category sizes and label permutations for fixed \(r\).

Any configuration with a repeated prime \(p>z^{1/(16r^2)}\) has total reciprocal-product mass \(o(1)\), summed over the eligible \(a,b\). Indeed
\[
 \sum_{p>z^{1/(16r^2)}}\sum_{e\ge2}p^{-e}
 \le 2\sum_{m>z^{1/(16r^2)}}m^{-2}
 \ll_r z^{-1/(16r^2)},
\]
and all other repeated prime sums are bounded by
\(\sum_{p}\sum_{e\ge2}p^{-e}<\infty\), while each free prime contributes \(O_y(1+L)\). At most \(r-1\) others occur. The finite sum over \(a\) costs only a constant. The resulting \(O_{y,r}(z^{-1/(16r^2)}(1+L)^r)\) tends to zero. We may discard these configurations.

For every remaining repeated prime \(p\le z^{1/(16r^2)}\), the exponent in \(b\) is at most \(r\). Otherwise \(p,p^2,\ldots,p^{r+1}\) are \(r+1\) distinct divisors in \((y,z]\), since \(p>y\) and \((r+1)/(16r^2)\le1\). Thus after the discarded configurations the total normalized logarithmic size of the repeated-prime part is at most
\[
                 r\cdot r/(16r^2)=1/16.                        \tag{7}
\]
The entire repeated-prime part will be summed with \(O_r(1)\) reciprocal-product mass, after dropping distinctness and extra constraints. The finite \(a\) may be fixed throughout.

If \(b\) has at most \(t_*\) free primes, the unconstrained Mertens bound already gives total \(O_{y,r}((1+L)^{t_*})\). It therefore remains to bound the contribution of configurations with at least \(k=t_*+1\) free primes.

## 4. Decisive seam implication

Fix one such configuration. Order its \(m\ge k\) free primes increasingly as \(p_1<\cdots<p_m\), and let \(x_i=\log p_i/\log z\). Let \(b_0\) be its repeated-prime part. Remove the first \(k\) free primes from the set of variables to be specified initially in a divisor choice. For each choice of exponents of the repeated primes and choice of a subset of the remaining \(m-k\) free primes, let \(u\) be the corresponding divisor of \(b_0\prod_{i>k}p_i\). Its normalized logarithm is \(w=\log u/\log z\).

The sum of normalized logs of all \(k\) removed primes is at most \(k x_k\). The normalized log of \(a\) is at most \(C_{y,r}'x_k\) for a constant \(C_{y,r}'\), since \(x_k\ge \log 2/\log z\) and \(a\le y^{r+1}\). Choose once and for all
\[
 C_{y,r}''=k+(r+1)\log(\max(y,2))/\log 2+1,
\]
so the product of \(a\) and all \(k\) removed primes has normalized log strictly less than \(C_{y,r}''x_k\). If \(w<1-C_{y,r}''x_k\), every choice of a divisor of \(a\) and a subset of those \(k\) primes gives a product \(u\) times that choice at most \(z\). This contributes exactly \(2^k\tau(a)\) divisors \(\le z\). If \(w>1\), none of the choices gives a divisor \(\le z\). All divisor choices are unique and disjoint by prime factorization.

Therefore if there were **no** choice of \(u\) with
\[
                 1-C_{y,r}''x_k\le \frac{\log u}{\log z}\le1,   \tag{8}
\]
the total number of divisors of \(ab\) at most \(z\) would equal \(2^k\tau(a)c'\) for an integer \(c'\ge1\). Here \(c'\ge1\) follows because \(1\mid ab\) has size at most \(z\). Subtracting the exactly \(D_y(a)\) divisors at most \(y\) gives
\[
                       r+D_y(a)=2^k\tau(a)c',
\]
contradicting (1), since \(k=t_*+1\). Hence at least one choice \(u\) satisfies (8). This exact seam implication is the main counting device; it uses the prescribed count \(r\), not a fictitious independent-divisor assumption.

If \(x_k\ge c_2>0\) for any fixed sufficiently small \(c_2\), only the first \(k-1=t_*\) free primes can have normalized logs below \(c_2\). Their reciprocal mass contributes at most \(O_y((1+L)^{t_*})\), while the mass of each other free prime \(p\in[z^{c_2},z]\) is bounded by a constant depending on \(c_2\). Repeated primes and \(a\) cost constants by §3. So configurations with \(x_k\ge c_2\) are already controlled.

Choose \(c_2>0\) so small that \(C_{y,r}''c_2<1/4\). For \(x_k<c_2\), any choice \(u\) satisfying (8) has normalized log \(>3/4\). By (7), its repeated-prime contribution is at most \(1/16\). It follows that \(u\) uses one of the remaining free primes with normalized log at least \(1/(2r)\), since it uses at most \(r\) such primes and their total contribution exceeds \(11/16\). Fix the label of one such prime, say \(p_j\), \(j>k\), and fix the subset and repeated-prime power choices defining \(u\). There are at most \(r\cdot 2^r(r+1)^r\) such combinatorial choices, independent of all actual prime values. Overcounting by this number is harmless.

## 5. Summing the seam

Put \(x_k\) in its dyad \(2^{-l-1}<x_k\le2^{-l}\), \(l\ge0\), and bound the reciprocal-product mass of all configurations with the fixed seam labels from §4. A nonempty such dyad satisfies \(2^{-l}\ge\log 2/\log z\).

First fix all primes other than the chosen seam prime \(p_j\), including all repeated primes, \(p_k\), the chosen \(k-1\) smaller free primes and all other larger free primes. Because \(p_j\) appears to exponent exactly one in \(u\), condition (8) restricts its normalized log to a real interval of length at most \(C_{y,r}''2^{-l}\). It also has normalized log at least \(1/(2r)\). We may intersect this interval with \([1/(2r),1]\). Formula (6), with the upper size \(h=C_{y,r}''2^{-l}\ge c_1/\log z\), bounds the reciprocal prime mass of these possibilities by \(O_{y,r}(2^{-l})\), uniformly in all the fixed remaining values. If the interval is empty, the contribution is zero. In applying this bound we may ignore ordering and differences from the fixed primes, as these can only reduce the count.

The mass of \(p_k\) itself is \(O_y(1)\) by the normalized logarithmic dyad bound in §3. The first \(k-1=t_*\) smaller primes are each bounded by the entire mass \(O_y(1+L)\). Every other free prime with index larger than \(k\), apart from \(p_j\), must have normalized log \(>x_k>2^{-l-1}\), so its reciprocal mass is \(O_y(l+1)\) by §3. There are at most \(r\) of them. All repeated prime sums and the finite sum over \(a\) cost only constants, as already noted. Thus the total contribution per dyad and fixed combinatorial seam labels is
\[
          O_{y,r}\!\left((1+L)^{t_*}(l+1)^r 2^{-l}\right).
\]
The series \(\sum_{l\ge0}(l+1)^r2^{-l}\) converges. Summing all dyads and the finitely many labels gives \(O_{y,r}((1+L)^{t_*})\). Adding the configurations with fewer free primes, with \(x_k\ge c_2\), and the negligible repeated-large-prime error, proves the required uniform upper bound on (4) for all sufficiently large \(z\). Mertens converts it to (2).

## 6. Explicit consequences and limitations

When \(y=1\), only \(a=1\) occurs in (1); hence \(r+1=2^t c\) and \(t_{1,r}=\nu_2(r+1)\). For example, the natural densities at fixed lower cutoff 1 for counts \(r=1,2,3,4,5,6,7\) have respective log-log powers \(1,0,2,0,1,0,3\). The exponent depends on the binary divisibility of \(r+1\), not on \(\nu_2(r)\), which controls a different regime (Ford's bounded-power upper interval).

For \(r=1\), \(a=1,c=1,t=1\) is admissible for every \(y\), and \(2^{t_*}\le2\), so \(t_*=1\). This agrees with the earlier Ford and elementary large-interval estimate. More generally \(a=1\) gives the lower bound \(t_{y,r}\ge\nu_2(r+1)\), while \(t_{y,r}\le\lfloor\log_2(r+1)\rfloor\). The precise finite criterion (1) determines which arithmetic improvements between these bounds occur. In particular increasing \(y\) is not simply the same as replacing \(\nu_2(r+1)\) by \(\nu_2(r)\).

Nothing in the proof provides uniform constants as \(y\) grows. The small-prime cutoff \(a\le y^{r+1}\), comparison constants, and the edge of the macro logarithmic range all enter those constants. The theorem and its finite-\(X\) extension in §8 address Ford's actual large-ratio open regime only in its fixed-lower-cutoff specialization, not his full two-variable uniform conjecture. It does not give an exact leading coefficient of the power of \(\log\log z\), only a two-sided constant-factor order.

## 7. Sources and prior boundary

[F] Kevin Ford, *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), 367–433, actual publisher PDF https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf . Actual p.375 Theorem 4, p.376 Theorem 5, and p.399 last Remark of §5 were directly read. Theorem 5 (1.6) determines \(H_r/H\) for \(10y\le z\le y^C\) with any fixed \(C\), which does not give constants uniform in \(z\) when \(y\) is fixed. Theorem 5 (1.7) gives a lower bound for large \(z\), not the matching upper. The actual Remark explicitly conjectures an order with polynomial \(Q_r(\log\log y,\log\log z)\), and asks for extensions of the reasoning used for \(r=1\). Our model is exactly the periodic density defined in the paper; we credit the existing \(r=1\) order. Equation (1), the seam-counting argument, and the finite-\(X\) transfer in §8 supply additional higher-\(r\) fixed-\(y\) scope without treating the full conjecture.

[C] Stijn Cambie, *Resolution of Erdős' problems about unimodularity*, arXiv:2501.10333v1, https://arxiv.org/pdf/2501.10333 , later Journal of Number Theory 280 (2026), 271–277. Actual §2 gives the nonunimodality of the exact-one-divisor density and a large number of local maxima, not a prescribed-multiplicity large-upper-cutoff order. Our own previous #692 paper uses Ford to locate the exact-one global maximizer scale in a different regime; no new priority claim for that assertion.

Direct own repository Number-Theory subtree at daf6836e229d28f5a90136993c4e0e85cda068bd found the previous #692 exact-one peak, bounded-multiplicity primitive covers, and divisor occupancy/moment papers, but no exact all-\(r\) large-upper-cutoff density theorem or finite exponent (1). A fresh scoped external search and independent cold verification are required before publication.

## 8. Finite-\(X\) extension throughout the fixed-power upper range

The preceding density proof supplies the main harmonic bound needed for the actual counting function. We now show that no new loss is incurred uniformly throughout Ford's finite-\(X\) range, and somewhat beyond it, provided \(y\) remains fixed.

**Theorem 2.** For each fixed real \(y\ge1\), integer \(r\ge1\) and \(\epsilon>0\),
\[
 \boxed{\quad
 H_r(X,y,z)\asymp_{y,r,\epsilon}
 \frac{X(\log\log z)^{t_{y,r}}}{\log z}
 \qquad (z\to\infty,\ X\ge z^{1+\epsilon}).
 \quad}                                                        \tag{9}
\]
The comparability is uniform over every \(X\) in that range. Equivalently it holds whenever \(z\le X^\theta\) for any fixed \(\theta<1\). In particular it covers all \(X\ge z^2\) for fixed \(y\), as in the conjectured range in [F, p.399]. The constants still depend on \(y\); no uniform growing-\(y\) claim is made. For \(r=1\) the overlapping range of Ford's Theorem 4 is prior.

We use the *actual* elementary rough-number sieve lemma from [F, printed p.381, Lemma 2.3], directly checked in the publisher PDF. With
\[
 \Phi(T,z)=\#\{m\le T:P^-(m)>z\},\quad P^-(1)=\infty,
\]
its upper bound is \(\Phi(T,z)-\Phi(T-\Delta,z)\ll\Delta/\log z\) whenever \(1<z^{1/100}\le\Delta\le T\). It gives the corresponding lower bound whenever \(T\ge2z\), \(z\) is sufficiently large and \(\Delta\ge T\exp(-(c_1/2)\sqrt{\log T})\), with \(\Delta\le T\). Taking \(\Delta=T\) yields
\[
 \Phi(T,z)\ll T/\log z\ (T\ge z),\qquad
 \Phi(T,z)\gg T/\log z\ (T\ge2z).                          \tag{10}
\]
These are the exact uniform inputs. They do not rely on a prime count in an interval shorter than its stated range.

### 8.1 Lower bound by a fixed prime power

Choose a witness \((a,t,c)\) in (1) at \(t=t_*\). Fix in addition a prime \(q>y\), independent of \(z,X\). Choose \(t\) distinct free primes \(p>y\), excluding \(q\), with
\[
              p\le z^\lambda,\qquad
        \lambda=\frac{\min(1,\epsilon)}{10(r+1)}.
\]
Rather than using large-prime subsets as in the separate density lower bound, here take
\[
                   b=q^{c-1}\prod_{i=1}^t p_i .
\]
If \(c=1\) the fixed power is simply 1. Since \(t\le r\), both \(a\) and \(q^{c-1}\) are fixed, and \(t\lambda<\min(1,\epsilon)/10\), for all sufficiently large \(z\) we have
\[
       ab\le z^{\min(1,\epsilon)/5}<z.
\]
Every divisor of \(ab\) is therefore at most \(z\), and their exact count in \((y,z]\) is \(\tau(a)c2^t-D_y(a)=r\). Any \(m\) with \(P^-(m)>z\) contributes no additional divisor at most \(z\) involving a prime of \(m\). Thus all integers \(n=abm\le X\) have the desired prescribed count.

For these choices \(T=X/(ab)\ge z^{1+\epsilon-\min(1,\epsilon)/5}\ge2z\) eventually, uniformly in \(X\ge z^{1+\epsilon}\). By (10) each choice contributes at least \(c' X/(ab\log z)\) integers. The factorization of \(n\) into its prime parts \(\le y\), in \((y,z]\), and \(>z\) is unique; in the chosen middle part the free-prime set is uniquely determined since \(q\) is fixed and excluded. There is no overcounting. Mertens and the distinct-choice estimate from §2 give a reciprocal mass \(\asymp_{y,r,\epsilon}L^t\) for the choices of \(b\) (the fixed \(q^{c-1}\) contributes a positive constant). This proves the lower bound in (9).

### 8.2 Reducing the upper bound to the very large middle part

Every integer counted by \(H_r(X,y,z)\) factors uniquely as \(n=abm\) with \(a\) \(y\)-smooth, \(b\) supported on primes \(y<p\le z\), and \(P^-(m)>z\). Its divisor count in \((y,z]\) is precisely the divisor count of \(ab\). Thus every such \(a,b\) is eligible in (4). Let \(T=X/(ab)\).

If \(T\ge z\), the number of possible \(m\) is \(\Phi(T,z)\ll X/(ab\log z)\) by (10). If \(T<z\), the only possible \(m\) is 1 (if \(ab>X\) there is none). For those terms with \(T\ge\log z\) this contribution 1 is again at most \(X/(ab\log z)\). Hence all terms except
\[
                    m=1,\qquad X/\log z < ab\le X             \tag{11}
\]
have aggregate upper bound \(O_{y,r}(XL^{t_*}/\log z)\) by the harmonic upper bound proved in §§3–5. The remaining near-\(X\) case requires an actual counting argument, not a density estimate.

Put \(\beta=\min(1,\epsilon)/(16r^2)\). Integers divisible by a repeated prime \(p>z^\beta\) have total count at most
\[
 X\sum_{p>z^\beta}p^{-2}\ll_{r,\epsilon}X z^{-\beta}
 =o(X/\log z).
\]
This includes all such exceptions in (11), regardless of their exponents. Discard them. As before every remaining repeated prime \(y<p\le z^\beta\) has exponent at most \(r\); otherwise \(p^1,\ldots,p^{r+1}\le z\) contradict the prescribed count. The whole repeated-prime part \(b_0\) has normalized log at most \(r^2\beta=\min(1,\epsilon)/16\). Its reciprocal mass summed without restrictions is bounded as in §3.

By (11) and fixed \(a\), writing \(X\ge z^{1+\epsilon}\), we have uniformly
\[
       \frac{\log b}{\log z}\ge 1+\epsilon
              -O_{y,r}\bigl((1+\log\log z)/\log z\bigr)
             =1+\epsilon-o(1).                                \tag{12}
\]
Thus at least one free prime has normalized log \(\ge1/(2r)\), because there are at most \(r\) distinct primes and the repeated-prime contribution is at most \(1/16\). In particular there is always a free prime to count in this near-\(X\) range.

If we select any one free prime \(p_h\) with normalized log \(\ge c_3>0\), and fix \(a\) and the remaining prime factors \(b'=b/p_h\), then \(n=ab\le X\) gives the actual upper bound
\[
 \#\{p_h:z^{c_3}\le p_h\le \min(z,X/(ab')),\ p_h\ {\rm prime}\}
                  \ll_{c_3}\frac{X}{ab'\log z}.                \tag{13}
\]
If its upper endpoint is below \(z^{c_3}\), the count is zero. Otherwise the ordinary PNT upper estimate \(\pi(U)\ll U/\log U\) at \(U=\min(z,X/(ab'))\ge z^{c_3}\) gives (13), even if \(X/(ab')>z\). This is a count, not a harmonic sum in the selected prime; it supplies the necessary \(1/\log z\). We will choose \(p_h\) so that the reciprocal mass of the remaining configurations is still \(O(L^{t_*})\).

### 8.3 Choosing the counted prime outside the seam

Let \(m_f\) denote the number of free primes in \(b\), so \(m_f\le r\), and keep \(k=t_*+1\).

If \(m_f\le k\), count any prime with normalized log \(\ge1/(2r)\) by (13), available by (12), and sum over the remaining free primes. There are at most \(k-1=t_*\) of them, and the harmonic Mertens bound immediately gives \(O_{y,r}(L^{t_*})\), after including the bounded repeated-prime reciprocal mass and finitely many choices of \(a\) and labels. This handles the entire case \(m_f\le k\).

If \(m_f>k\), order the free prime logs increasingly as in §4. Choose \(c_2>0\), depending on \(y,r,\epsilon\), so small that
\[
                 C_{y,r}''c_2<\min(1,\epsilon)/4.
\]
If \(x_k\ge c_2\), every free prime except the first \(k-1\) has normalized log \(\ge c_2\). Count one of the largest by (13) with \(c_3=c_2\), then all remaining normalized-log-large primes have bounded reciprocal mass and the at most \(k-1\) small ones contribute \(O(L^{t_*})\). This proves the desired bound here.

Suppose finally \(m_f>k\) and \(x_k<c_2\). The same exact seam implication (8) applies to this \(a,b\): it follows solely from the prescribed divisor count and the definition of \(t_*\). Fix a seam product \(u\) composed of a subset of the free primes with index \(>k\) and a divisor of \(b_0\), with \(w=\log u/\log z\in[1-C_{y,r}''x_k,1]\). Its repeated-prime contribution is bounded by \(\min(1,\epsilon)/16\), and \(w\ge3/4\), so it contains a free prime \(p_j\), \(j>k\), of normalized log at least \(1/(2r)\), by the argument of §4.

We also have a second large free prime *outside* this seam product. Indeed, (12) and \(w\le1\) give
\[
                       \frac{\log(b/u)}{\log z}\ge\epsilon-o(1).
\]
In this complement product the repeated-prime contribution is at most \(\min(1,\epsilon)/16\), and the combined contribution of the first \(k\) free primes is at most \(kx_k<C_{y,r}'' c_2<\min(1,\epsilon)/4\). Thus the normalized log from the remaining free primes outside the seam is at least \(\min(1,\epsilon)/2\) for sufficiently large \(z\). At most \(r\) primes contribute, so at least one of them, \(p_h\) with \(h>k\), has normalized log at least \(c_3=\min(1,\epsilon)/(2r)>0\). Importantly \(p_h\) is not in \(u\), so it differs from \(p_j\). The conclusion holds for every eligible configuration in this case, and we can count with a bounded overcount by summing over all labels and subsets for \(u\), and both choices \(j,h\).

We first count \(p_h\) by (13), with all other variables fixed. The constraint on the location of \(p_j\) arising from (8) is completely independent of \(p_h\): \(u\) omits \(p_h\), and the parameter \(x_k\) remains from the fixed smaller primes. Thus after using (13), the reciprocal-product sum over all remaining variables still has the seam restriction needed to apply (6) in exactly the manner of §5. Specifically on the dyad \(2^{-l-1}<x_k\le2^{-l}\), the conditional reciprocal sum over \(p_j\) is \(O_{y,r}(2^{-l})\), the \(p_k\) weight costs \(O_y(1)\), the first \(k-1\) weights cost \(O_y(L^{t_*})\), and the other free weights (now with \(p_h\) omitted) cost \(O_y((l+1)^r)\). The repeated-prime part still costs \(O_r(1)\). We may drop any remaining restrictions involving \(p_h\) after its count; this only enlarges the upper bound. The dyadic series converges as before, so this remaining reciprocal sum is \(O_{y,r,\epsilon}(L^{t_*})\). Multiplying by \(X/\log z\) from (13) completes the bound for this case.

These cases exhaust (11); the negligible repeated-large-prime term and the earlier rough-count terms do not change its order. Combined with §8.1 this proves (9). The proof never compares \(X\) to the exponentially large CRT period via a uniform absolute discrepancy, which would not yield this range. It uses the periodic proof's exact arithmetic seam condition and a separate count of a large prime outside that seam. No statement is made at a moving exponent \(z=X^{1-o(1)}\) without a fixed margin; the constants and the lower construction depend on \(\epsilon\).

## Final source and independent audit receipt

January 2, 2027 10:20 UTC: direct fresh WRS index 14,045 entries and AIRR catalog 5,372 entries, both HTTP 200, screened broad Ford, divisor, exactly-r, prescribed multiplicity, interval count and density title and relevant AIRR abstract aliases. No exact fixed-lower-cutoff multiplicity order appeared; only unrelated Ford tree motions and accidental surname occurrences. Direct current queries returned Ford's 2008 article and author bibliography, the exact-one Cambie work and related divisor-density estimates, not the finite exponent (1) or Theorem 2. Actual Ford p.399 conjecture, Theorems 4/5 and the precise rough count Lemma 2.3 on p.381 were reopened and checked. Own canonical Number-Theory tree at daf6836e229d28f5a90136993c4e0e85cda068bd returned previous single-divisor peak, divisor occupancy/moment and related multiplicity papers, but no fixed-y all-r sharp order. The claim is deliberately limited to fixed y,r and fixed positive upper exponent margin; no uniform growing-y claim.

Director and independent combinatorial cold audits passed the integrated 29,515-byte mathematical proof, including the finite exact exponent, seam inequality, dyadic harmonic prime count, fixed-q lower construction, exact rough sieve input, near-X split and large free prime outside the seam for the finite-X count. No mathematical changes were made following these audits.
Independent discovery cold audit also passed the complete integrated mathematical proof, specifically exact fixed-prime-power lower, rough count split, near-X exceptional repetitions, existence of a free prime outside the seam and independent PNT count followed by the dyadic harmonic sum. The displayed choice of the seam constant already satisfies (C''_{y,r}>k). No math edits followed. Mathematical agent audits are not external peer review or Lean formalization.
