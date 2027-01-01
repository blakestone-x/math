# Functional Gaussian fluctuations and sharp record-mean first-passage laws for the small-prime part of binomial coefficients (Erdős #684)

## Abstract

Let \(u(n,k)\) be the part of \(\binom nk\) supported on primes at most \(k\), and define \(f_c(n)=\min\{k:\log u(n,k)>c\log n\}\) for fixed \(c>0\). Eric Li (June 2026) established the normal order \(f_c(n)\sim c\log n/(1-\gamma)\), the exact arithmetic centre \(m(k)\), and a marginal Gaussian limit for \(\log u(n,k)-m(k)\). We prove a functional Gaussian limit on the entire logarithmic scale, with explicit covariance kernel obtained from independent nested prime-residue thresholds. We then invert this limit simultaneously over compact intervals of threshold exponents, despite the nonmonotonicity of \(\log u(n,k)\) and of its arithmetic centre. Writing \(M(k)=\max_{j\le k}m(j)\), the process \([M(f_c(n))-c\log n]/\sqrt{\log n\log\log n}\) has a continuous Gaussian limit, and a uniform normal approximation for the actual distribution functions \(\mathbb P(f_c(n)\le k)\) uses the deterministic record \(M(k)\). No short-interval prime number theorem at the square-root scale is needed. This is a first-passage fluctuation theorem in the exact arithmetic record scale, not an assertion of a direct Gaussian law for \(f_c(n)-c\log n/(1-\gamma)\), and not a solution of the worst-case question.

## 1. Statements

For integers \(n\ge2,\ 0\le k\le n\), put
\[
U_k(n)=\log u(n,k)=\sum_{p\le k}(\log p)\nu_p\binom nk .
\]
Set \(U_0=U_1=0\), and put \(f_c(n)=\infty\) if the defining set is empty. Throughout, \(n\) is uniformly distributed on the integers in \([X,2X)\), \(L=\log X\), and \(b_L=\sqrt{L\log L}\); finitely many small \(X\) can be omitted. Define
\[
m(0)=0,\qquad m(k)=k\sum_{p\le k}\frac{\log p}{p-1}-\log(k!),\qquad M(k)=\max_{0\le j\le k}m(j).
\tag{1}
\]
Write \(\alpha=1-\gamma>0\) and \(v=2-\log(2\pi)>0\). For \(s,t\ge0\), set
\[
K(s,t)=\int_0^{\min(s,t)}
 \left(\min(\{s/x\},\{t/x\})-\{s/x\}\{t/x\}\right)dx,
\tag{2}
\]
where the values at \(x=0\) and at the countable set of jumps are immaterial. In particular \(K(t,t)=vt\).

**Theorem 1 (functional law).** For every fixed \(A>0\), linearly interpolate the grid values
\[
Z_X(k/L)=\frac{U_k(n)-m(k)}{b_L},\qquad 0\le k\le\lceil AL\rceil.
\]
Then \(Z_X\Rightarrow G\) in \(C[0,A]\) with its uniform norm, where \(G\) is a centred Gaussian process with covariance (2), in its continuous version. The same convergence holds for the step version in the space of cadlag paths with the Skorokhod topology, and the uniform difference of the two versions tends to zero in probability.

**Theorem 2 (simultaneous record-mean inversion).** Fix \(0<c_0<c_1<\infty\). With probability tending to one, every \(f_c(n)\), \(c_0\le c\le c_1\), is finite. On this event define
\[
Y_X(c)=\frac{M(f_c(n))-c\log n}{\sqrt{\log n\log\log n}}.
\tag{3}
\]
On the complement one may define the whole process to be zero. Then the processes converge in distribution, in the space of cadlag paths on \([c_0,c_1]\), to the continuous Gaussian process \(-G(c/\alpha)\). In fact with \(Z_X\) as in Theorem 1 for any \(A>c_1/\alpha\),
\[
\sup_{c_0\le c\le c_1}|Y_X(c)+Z_X(c/\alpha)|\longrightarrow0
\quad\hbox{in probability}.
\tag{4}
\]
Consequently the limiting covariance in (3) is \(K(c/\alpha,d/\alpha)\). For each fixed \(c>0\) this is a normal law with variance \(vc/\alpha\).

**Theorem 3 (uniform distribution function).** For the same compact range of \(c\),
\[
\sup_{c\in[c_0,c_1]}\sup_{k\in\mathbb Z_{\ge0}}
\left|\mathbb P_X(f_c(n)\le k)
-\Phi\left(\frac{M(k)-cL}{\sqrt{vcL\log L/\alpha}}\right)\right|\to0 .
\tag{5}
\]
Here \(\Phi\) is the standard normal distribution function, and \(M(k)\) is defined even when \(k>n\). This describes all quantiles in the arithmetic record scale, without identifying that scale with a linear function at Gaussian precision.

## 2. Prior and exact reduction

The original problem is Erdős [1], pp. 76–77, the threshold \(c=2\), asking for bounds on the individual function. Alexeev–Putterman–Sawhney–Sellke–Valiant [2] give a worst-case upper bound of order \((\log n)^2\); subsequent work improves the lower bound along sequences. We do not alter either pointwise result.

Li [3] Theorem 1.1/Corollary 1.2 establishes the exact normal order for every fixed \(c>0\), Proposition 5.3 uniform linear concentration over every logarithmic window, and Theorem 1.3 the marginal centred Gaussian law, variance asymptotic and mean/variance comparison. We explicitly use the same Kummer reduction and centre. The new content is functional tightness across moving \(k\), the joint process covariance, and the record-mean inversion rather than the marginal law or the original normal order.

Legendre's formula gives exactly
\[
\nu_p\binom nk=\sum_{a\ge1}{\bf1}_{[n]_{p^a}<[k]_{p^a}},
\tag{6}
\]
where \([x]_q\) is the least nonnegative residue modulo \(q\). Averaging each residue uniformly gives the absolutely convergent complete-residue mean
\[
\sum_{p\le k}\log p\sum_{a\ge1}\frac{[k]_{p^a}}{p^a}=m(k).
\tag{7}
\]
Indeed \([k]_{p^a}/p^a=k/p^a-\lfloor k/p^a\rfloor\), and the sum of the floor terms weighted by \(\log p\) is \(\log(k!)\). By the classical estimate \(\sum_{p\le k}\log p/(p-1)=\log k-\gamma+o(1)\) and Stirling, or directly Li [3, Lemma 2.3],
\[
m(k)=\alpha k+o(k),\qquad
\sup_{k\le AL}|m(k)-\alpha k|=o_A(L).
\tag{8}
\]
The finite small-\(k\) errors vanish after division by \(L\). It follows also that \(\sup_{k\le AL}|M(k)-\alpha k|=o_A(L)\), since the comparison linear function is increasing.

We shall need the separate exact bound
\[
0\le M(k+1)-M(k)\le C\log(2k+2).
\tag{9}
\]
For \(k\ge1\), subtract the two consecutive expressions (1): the result is \(\sum_{p\le k}\log p/(p-1)-\log(k+1)\), plus \((k+1)\log(k+1)/k\) if \(k+1\) is prime. This is \(O(\log(2k+2))\), by the same prime sum bound, including small \(k\) by increasing \(C\). Since \(M(k)\ge m(k)\), a new positive record increment is no larger than the positive part of \(m(k+1)-m(k)\). The case \(k=0\) is immediate.

## 3. Uniform deletion of all higher prime-power levels on the Gaussian scale

Fix \(A>0\) and put \(B=\lceil AL\rceil+1\). For the complete process \(0\le k\le AL+1\), let
\[
S_k(n)=\sum_{p\le k}\log p\,\left({\bf1}_{[n]_p<[k]_p}-[k]_p/p\right).
\tag{10}
\]
We prove
\[
\mathbb E_X\sup_{k\le AL+1}|U_k(n)-m(k)-S_k(n)|\ll_A\sqrt L.
\tag{11}
\]
The omitted prime-power levels \(p^a\le B,\ a\ge2\) have total weight at most \(\sum_{a\ge2}\vartheta(B^{1/a})\ll\sqrt B\), by \(\vartheta(y)\ll y\). Indeed the \(a=2\) term is \(O(\sqrt B)\), while \(3\le a\le\log_2 B\) contributes \(O(B^{1/3}\log B)=O(\sqrt B)\). Each centred indicator has absolute value at most one. On levels \(p^a>B\), the indicator in (6) is bounded uniformly over \(k\le B\) by \({\bf1}_{[n]_{p^a}<B}\), and its mean by \(B/p^a\). For \(p^a>2X\), the actual indicator vanishes since \(n\ge X>B\). For \(B<p^a\le2X\), the arithmetic expectation is at most \(B/p^a+O(B/X)\), from the counts in each of the \(B\) residue classes. The total error weighted by \(\log p\) is
\[
O\left(\frac BX\sum_{p\le B}\sum_{a\le\log(2X)/\log p}\log p\right)
=O(B^2\log X/X).
\]
For all \(a\ge2\) with \(p^a>B\), the sum \(B\sum_{p\le B}\log p\sum_{a:p^a>B,\ a\ge2} p^{-a}\) is \(O(\sqrt B)\): if \(p\le\sqrt B\) each geometric series after multiplication by \(B\) is at most 2; if \(p>\sqrt B\) use \(2B/p^2\) and partial summation \(\sum_{p>y}\log p/p^2=O(1/y)\). This proves (11), including the full mean's infinite tail. Thus interpolated centred higher-power remainders vanish in expected uniform norm after division by \(b_L\). This direct uniform deletion is special to the full macroscopic logarithmic scale and uses only the first absolute moment, not independence of prime powers.

## 4. Finite-dimensional limits

For each prime \(p\le B\), let \(R_p\) be independent uniform on \(\{0,\ldots,p-1\}\). Replace the residue \([n]_p\) in (10) by \(R_p\) to obtain the independent-prime comparison \(S_k^*\). For any fixed positive integer \(r\), the expectations of every \(r\)-fold product of a uniformly bounded collection of centred residue indicators indexed by primes \(p_1,\ldots,p_r\le B\) differ between arithmetic and independent models by at most \(C_r B^r/X\), since the period is the product of the distinct prime labels, at most \(B^r\), and the uniform mean over the incomplete interval differs from a period mean by at most \(2B^r/X\) times the uniform bound. Repeated labels are handled within the same residue function; they are not independent copies. This comparison applies without change to products of differences of two such indicators, with bound \(2^r\) in place of one. Expanding any fixed moment of sums with coefficients \(O(\log B)\) and at most \(B\) labels gives total absolute error \(O_r(B^{2r}(\log B)^r/X)\); even after normalizing by \(b_L^r\) it tends to zero faster than any inverse power of \(L\).

For fixed \(s,t\in[0,A]\), put \(k_s=\lfloor sL\rfloor\). The independent covariance is exactly
\[
\mathbb E S_{k_s}^* S_{k_t}^*
=\sum_{p\le\min(k_s,k_t)}(\log p)^2
\big[\min([k_s]_p/p,[k_t]_p/p)-[k_s]_p[k_t]_p/p^2\big].
\tag{12}
\]
For \(p\ge\varepsilon L\), the functions in (12) tend to the integrand in (2) at every \(p/L=x\) outside finitely many possible jumps in the compact interval \([\varepsilon,A]\). The convergence is uniform away from arbitrarily small intervals around those jumps, by the floor formula and \(k_s/L\to s\). The prime number theorem gives the weighted weak convergence
\[
\frac1{L\log L}\sum_{p\le AL}(\log p)^2\delta_{p/L}\ \Rightarrow\ dx|_{[0,A]},
\]
by partial summation or by \(\vartheta(y)\sim y\) on each fixed interval bounded away from zero. Primes below \(\varepsilon L\) contribute \(O(\varepsilon)\) to the normalized measure using \(\vartheta(y)\ll y\). Letting \(\varepsilon\downarrow0\) proves (12) divided by \(b_L^2\) tends to (2).

For every fixed finite linear combination of the normalized independent variables, the summands over \(p\) are independent, centred, and uniformly bounded by \(C(\log B)/b_L=o(1)\). Their variances converge to the quadratic form of (2), which is nonnegative as a limit of variances. The triangular-array Lindeberg theorem gives a Gaussian limit (the zero-variance case follows by Chebyshev). Moreover all absolute moments are uniformly bounded by Hoeffding's inequality: the sum of squared ranges is \(O(\sum_{p\le B}(\log p)^2/b_L^2)=O_A(1)\), so the centred normalized sums have a uniform subgaussian tail. Therefore each ordinary moment converges to the corresponding Gaussian moment. The incomplete CRT comparison just established transfers all fixed moments to the arithmetic variables. The Gaussian law is moment-determinate, so the method of moments and Cramér–Wold prove finite-dimensional convergence to the centred Gaussian covariance (2). The floor-to-interpolation difference will be justified by tightness.

For clarity, the variance constant can be checked directly:
\[
K(t,t)=t\int_0^1\{1/x\}(1-\{1/x\})dx
=t\sum_{j\ge1}\int_j^{j+1}\frac{(y-j)(j+1-y)}{y^2}dy.
\]
The \(j\)-th integral is \((2j+1)\log((j+1)/j)-2\). Summing \(1\le j\le N\) gives \((2N+1)\log(N+1)-2\log(N!)-2N\), which tends to \(2-\log(2\pi)\) by Stirling. This is Li's marginal constant, not a new single-coordinate computation.

## 5. Tightness: uniform increments despite residue resets

Let \(0\le k<\ell\le\lceil AL\rceil,\ h=\ell-k\ge1\), and let \(V(k,\ell)=\operatorname{Var}(S_\ell^*-S_k^*)\). The main estimate is, uniformly in these integers,
\[
\frac{V(k,\ell)}{L\log L}\le C_A (h/L)^{9/10} .
\tag{13}
\]
When \(h\ge L\) this follows from the crude separate variance bound \(O_A(L\log L)\), so assume \(h<L\).

For a prime \(p\le h\), the difference of two centred indicators, allowing one to be zero, has variance at most a constant. Its total contribution is at most \(C\sum_{p\le h}(\log p)^2\ll h\log(2h)\).

For \(p>h\), a reset or insertion occurs if some integer \(r\in(k,\ell]\) is a positive multiple of \(p\). Insertion of a new prime \(k<p\le\ell\) is such a reset, via \(r=p\). If no reset occurs and the prime is present at both ends, the two residue thresholds differ by exactly \(h/p\), so the raw indicator difference is an interval indicator of that mean and has variance at most \(h/p\). If absent at both ends its contribution is zero. At a reset the contribution is at most \(C(\log p)^2\). Consequently
\[
V(k,\ell)\ll h\log(2h)+h\sum_{h<p\le B}\frac{(\log p)^2}{p}
+\sum_{\substack{p>h,\ p\le B\\p\mid r\ {\rm for\ some}\ k<r\le\ell}}(\log p)^2 .
\tag{14}
\]
For all \(h\), the last sum is bounded by
\(\sum_{r=k+1}^{\ell}\sum_{p\mid r}(\log p)^2\le\sum_{r=k+1}^{\ell}(\log r)^2\le h(\log B)^2\), since the distinct-prime logarithms have sum at most \(\log r\). The middle sum is at most \(O((\log B)^2)\) by partial summation. Thus \(V\ll_A h(\log L)^2\). When \(h\le L^{3/4}\), this implies (13), since \(d=h/L\le L^{-1/4}\) and \(d\log L\ll d^{9/10}\).

For \(L^{3/4}<h<L\), use a sharper reset estimate. Every reset prime \(p>h\) lies in some interval
\[
(k/j,\ell/j],\qquad 1\le j\le B/h.
\]
Its length is \(h/j\ge h^2/B\gg_A L^{1/2}\); in particular the logarithm of the length is at least \((1/3)\log L\) for large \(L\). The ordinary Brun–Titchmarsh interval bound (modulus one), uniformly in the starting point, bounds the number of primes in that interval by \(C_A h/(j\log L)\). Multiplying by \((\log B)^2\) and summing gives \(O_A(h\log L(1+\log(B/h)))\). The middle sum in (14), by partial summation and \(\vartheta(y)\ll y\), is \(O_A(\log L(1+\log(B/h)))\). Consequently the normalized variance is \(O_A(d(1+\log(1/d)))=O_A(d^{9/10})\), proving (13). This argument uses no asymptotic for primes in short intervals: the interval upper bound is only used at lengths at least a constant times \(L^{1/2}\), and for smaller increments the elementary divisor bound is sufficient.

For independent centred summands bounded by \(2\log B\), expansion of the fourth moment yields
\[
\mathbb E|S_\ell^*-S_k^*|^4
\le 3V(k,\ell)^2+4(\log B)^2 V(k,\ell).
\tag{15}
\]
After normalization by \(b_L^4\), (13) bounds the first term by \(C_A d^{9/5}\). For the second term note \((\log B)^2/b_L^2\ll_A \log L/L\ll d^{9/10}\) for every \(d\ge1/L\). Hence it has the same bound. The fourth-moment CRT error from Section 4, even uniformly over all choices of \(k,\ell\), is \(O_A(B^8(\log B)^4/(X b_L^4))=o(L^{-9/5})\). We have proved the arithmetic increment estimate
\[
\mathbb E_X\left|\frac{S_\ell(n)-S_k(n)}{b_L}\right|^4
\le C_A(|\ell-k|/L)^{9/5}.
\tag{16}
\]

Let \(\widetilde S_X\) be the linear interpolation of \(S_k/b_L\). The same bound (16) holds at all real arguments in \([0,A]\), with \(|t-s|\) in place of \(|\ell-k|/L\) and an enlarged constant. Indeed within one interpolation interval of length \(1/L\), multiplication of its single adjacent increment by the fraction \(\lambda=L|t-s|\) multiplies its fourth moment by \(\lambda^4\le\lambda^{9/5}\). Across intervals split into at most two fractional end segments and one whole-grid segment, and use Minkowski's inequality for the fourth-root norm; each segment length is at most the total distance, so the sum introduces at most a factor \(3^4\) in the fourth moment. Kolmogorov's tightness criterion applies, since \(9/5>1\) and \(\widetilde S_X(0)=0\). Together with finite-dimensional convergence it yields a unique continuous Gaussian limit. The maximal adjacent grid increment tends to zero in probability either by this tightness or directly by (16) and a union bound over \(O_A(L)\) increments. Thus step and interpolated versions differ by \(o_{\mathbb P}(1)\) uniformly, and interpolation has the asserted finite-dimensional laws. Finally the uniform \(L^1\) deletion (11) transfers these conclusions to the full centred statistic \(Z_X\). Theorem 1 follows.

## 6. Record inversion and the true first-passage law

Choose \(A>c_1/\alpha+1\). By (8) and tightness in Theorem 1,
\[
\sup_{0\le k\le AL}|U_k(n)-\alpha k|=o_{\mathbb P}(L).
\tag{17}
\]
Also \(\log n=L+O(1)\) uniformly for \(n\in[X,2X)\). For any fixed \(\epsilon>0\) sufficiently small, (17) implies with probability tending to one, simultaneously for all \(c\in[c_0,c_1]\), that every integer \(k\le(c/\alpha-\epsilon)L\) satisfies \(U_k(n)<c\log n\), whereas \(k=\lceil(c/\alpha+\epsilon)L\rceil\) satisfies \(U_k(n)>c\log n\). These integers lie below \(AL<n\) for large \(X\); the first statement covers the whole earlier interval, not simply one crossing candidate. This proves simultaneous finiteness and
\[
\sup_c |f_c(n)/L-c/\alpha|=o_{\mathbb P}(1).
\tag{18}
\]
All subsequent statements can be restricted to this probability-one-in-the-limit event.

For each \(c\), write \(F=f_c(n)\), and choose any integer \(J\in[0,F-1]\) attaining \(M(F-1)\). For example choose the greatest such integer, so these choices are step functions of \(F\). By uniform (8), \(m(J)=M(F-1)\ge m(F-1)\) implies \(0\le F-1-J=o(L)\) uniformly over all \(F\le AL\): if the uniform deviation from \(\alpha j\) is \(e_LL\) with \(e_L\to0\), then \(\alpha(F-1-J)\le2e_LL\). Hence
\[
\sup_c|J/L-c/\alpha|+\sup_c|F/L-c/\alpha|=o_{\mathbb P}(1).
\tag{19}
\]
The tightness and asymptotic continuity in Theorem 1 imply stochastic equicontinuity in the uniform metric, even evaluated at these random indices: for each \(\delta>0\) the modulus \(\omega(Z_X,\delta)\) is uniformly small in probability as \(\delta\downarrow0\), so (19) gives
\[
\sup_c\big(|Z_X(J/L)-Z_X(c/\alpha)|+|Z_X(F/L)-Z_X(c/\alpha)|\big)=o_{\mathbb P}(1).
\tag{20}
\]

By definition of the *first* strict crossing, \(U_F>c\log n\) but \(U_J\le c\log n\). From \(M(F)\ge m(F)\) and the first inequality we obtain
\[
[M(F)-c\log n]/b_L>-Z_X(F/L).
\]
From \(M(F-1)=m(J)\) and the second inequality, followed by the record-jump bound (9), we also obtain
\[
[M(F)-c\log n]/b_L
\le-Z_X(J/L)+C\log(2AL+2)/b_L.
\]
Use (20) and \(\log L/b_L\to0\) to squeeze uniformly in \(c\). Replacing \(b_L\) by \(\sqrt{\log n\log\log n}\) introduces a multiplicative factor \(1+o(1)\) uniformly in \(n\); the squeezed processes are uniformly tight in sup norm, so this change is \(o_{\mathbb P}(1)\). This proves (4) and the claimed Gaussian limit. The first-passage process \(F(c)\), on the stated event, is a nondecreasing right-continuous step function with finitely many jumps, by its strict comparison against \(c\log n\). Thus (3) is cadlag, and uniform approximation by the tight continuous process \(-Z_X(c/\alpha)\) gives convergence in the Skorokhod topology, in fact the stronger uniform coupling (4). No monotonicity of \(U_k\) or \(m(k)\) was assumed, and no overshoot was silently ignored: the only deterministic overshoot used is the \(O(\log L)\) record jump (9).

For completeness we prove the uniform CDF statement (5) directly to avoid ambiguity on plateaus of \(M\). For \(k\le AL\) define \(H_X(k)=\max_{j\le k}U_j(n)\). We claim uniformly on \(0\le k\le AL\)
\[
\frac{H_X(k)-M(k)}{b_L}=Z_X(k/L)+o_{\mathbb P}(1).
\tag{21}
\]
Indeed a deterministic maximizing index \(J_m\) for \(M(k)\) lies within \(o(L)\) of \(k\) by (8). Any maximizing index \(J_U\) for \(H_X(k)\) lies within \(o_{\mathbb P}(L)\) of \(k\) uniformly by (17), since \(\alpha(k-J_U)\) is bounded by twice the common uniform error. Therefore
\[
Z_X(J_m/L)\le[H_X(k)-M(k)]/b_L\le Z_X(J_U/L),
\]
and stochastic equicontinuity proves (21). This uses both maximizing indices, so also applies to flat arithmetic records.

Consider arbitrary sequences \(c_X\in[c_0,c_1]\), integers \(k_X\ge0\). If \(k_X> AL\), (18) shows the true CDF tends to one, and the normal approximation tends to one since \(M(k_X)\ge M(\lfloor AL\rfloor)=\alpha AL+o(L)\) and \(\alpha A>c_1\). Otherwise pass to a subsequence along which \(c_X\to c_*\), \(k_X/L\to t\in[0,A]\). If \(t<c_*/\alpha\), both CDFs tend to zero by (18) and (8); if \(t>c_*/\alpha\), both tend to one. At \(t=c_*/\alpha>0\), use (21) and Theorem 1 to see
\[
[H_X(k_X)-M(k_X)]/b_L\Rightarrow N(0,v c_*/\alpha).
\]
Here the random threshold \(c_X\log n\) differs from \(c_X L\) by \(O_{c_1}(1)=o(b_L)\), uniformly. The first-passage CDF is exactly \(\mathbb P(H_X(k_X)>c_X\log n)\), since \(k_X\le AL<n\). Pass to a further subsequence on which \([M(k_X)-c_XL]/b_L\) tends to a real number \(z\) or to either infinity. Gaussian continuity gives the common limit \(\Phi(z/\sqrt{v c_*/\alpha})\) for real \(z\), and tightness gives 0 or 1 at the infinities. Thus every possible sequence of parameters has a subsequence on which the difference in (5) vanishes. This proves the claimed uniform convergence.

One must distinguish the exact drift \(m(k)\), its monotone record \(M(k)\), and the first-order deterministic slope \(\alpha k\). Formula (8) alone permits their deterministic differences to be much larger than \(b_L\), and a pointwise asymptotic for their derivatives at the Gaussian scale is not provided by the prime number theorem. Equation (5) is therefore intentionally in the arithmetic record scale; its validity does not rely on stronger unproved primes-in-short-intervals input. For example (5) describes any moving threshold with \(M(k)-cL\sim z b_L\); such \(k\) exist by (8), (9), and monotonicity of \(M\). This yields a nondegenerate limiting quantile profile at the exact record scale.

## References and source scope

[1] P. Erdős, *Some unconventional problems in number theory*, Acta Mathematica Academiae Scientiarum Hungaricae 33 (1979), 71–80, actual scanned text https://static.renyi.hu/~p_erdos/1979-23.pdf . At the end of printed p. 76 he defines A(n) as the least k with the small-prime part exceeding n², notes that Mahler's theorem implies A(n)→∞ ineffectively, and asks how fast; the next page suggests a possible crude Baker estimate. This is the literal question recorded as Erdős #684.

[2] B. Alexeev, M. Putterman, M. Sawhney, M. Sellke and G. Valiant, *Short proofs in combinatorics and number theory*, arXiv:2603.29961, https://arxiv.org/abs/2603.29961 . Worst-case upper bound, explicitly not superseded here.

[3] Eric Li, *Erdős Problem 684 at Density One: Small-prime Parts of Binomial Coefficients and Gaussian Fluctuations*, arXiv:2606.08216v1, https://arxiv.org/pdf/2606.08216 . Actual full PDF inspected: Theorem 1.1 and Corollary 1.2 normal order, Theorem 1.3 Gaussian one-time fluctuation law, Lemma 2.3 exact mean asymptotic, Proposition 5.3 uniform logarithmic-window linear concentration, Lemmas 7.1–7.3 prime variance and scalar fluctuation proof. Its full normal order and marginal CLT are prior; our contribution is simultaneous functional law and record-mean first-passage law.

We use standard prime number theorem and Brun–Titchmarsh upper bound, the triangular-array Lindeberg theorem, Hoeffding's inequality, the method of moments, and Kolmogorov tightness. No hypothetical arithmetic input or unresolved conjecture is used. Direct current searches for Erdős 684 first-passage fluctuations, functional Gaussian process, carry covariance and small-prime binomial parts found the exact Li scalar prior but no matching functional or record inversion theorem. The final live registry and independent audit receipt follows.

## Independent review and current prior gate

Discovery and comb independently cold-reconstructed the full 23,096-byte mathematical manuscript: uniform higher-power deletion, arithmetic CRT moment comparison, prime-weight covariance, reset increment bound (both small-divisor and Brun–Titchmarsh ranges), tight interpolation, record-jump squeezing, and all-parameter CDF plateau handling. Both returned HARD with no gap. The only subsequent edits are source metadata and this receipt. Actual Erdős printed pp. 76–77, Li full arXiv v1 source, and explicit distinction from the known normal order and one-coordinate CLT have been checked. Fresh direct complete WRS 14,045 records and AIRR 5,298 records at 23:04 UTC showed zero matching #684 / small-prime binomial / smooth-part process aliases; current targeted searches surfaced only Li's exactly credited prior. Root independently cold-audited the full paper and returned HARD at 23:07 UTC, including variance/reset and functional inversion. The canonical own-tree gate is maintained separately by root.
