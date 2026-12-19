# Full tiny three-mark endpoint-cluster bound

December 19, 2026 UTC. Independently internally audited. Let \(d\ge3\), \(0<p_1<p_2<p_3<\cdots<p_d<b\) be sampled uniformly among primitive ordered marks, \(G_b\) be the number of minimal homogeneous binomial generators, and \(1\le A<b\). Then
\[
 \mathbb E[G_b;\ p_3\le A]\ll_{d,\epsilon} b^\epsilon A^4 b^{d-6}
 \quad(\epsilon>0).
\]
In particular, for five marks (\(d=3\)), the expected contribution of three low marks is \(o(1)\) when \(A\le b^{3/4-\epsilon}\). There is no relative comparability assumption among these low marks, nor any restriction on outside marks other than the original ordering.

## An averaged pair of unequal caps

Fix \(a=p_3\). For each possible lower ordered pair \(0<p_1<p_2<a\), let \(g_0=\gcd(a,p_1,p_2)\), \(n=a/g_0\), and \(q_i=p_i/g_0\). Thus \(0<q_1<q_2<n\) and \(\gcd(q_1,q_2,n)=1\). The homogeneous kernel for the four cluster locations \(0,p_1,p_2,a\), projected to the two free exponent coordinates, is \(M=\{z\in\mathbb Z^2:q_1z_1+q_2z_2\equiv0\pmod n\}\). Let \(\Lambda=\lambda_2(M)\) be its last unscaled Euclidean minimum. We obtain caps
\[
 C_1\ll \min(n,\Lambda n/q_1),\qquad
 C_2\ll \min(n,\Lambda n/(n-q_2))
\]
for the \(p_1,p_2\) exponents in chosen representatives of all components of any disconnected whole fiber (with possible changes of representatives, not simultaneous requirements on all monomials).

Indeed, rounding in \(M\) costs \(O(\Lambda)\) in each coordinate using two independent vectors. To cap the first coordinate choose real target \((-K\Lambda n/q_1,C\Lambda)\), where \(C\) exceeds the rounding constant and \(K\) is sufficiently large compared with \(C\); for the second use \((C\Lambda,-K\Lambda n/(n-q_2))\). The respective completions at \(p_3,0\) are minus the scalar products with \((q_1/n,q_2/n)\) and \((1-q_1/n,1-q_2/n)\). They are nonnegative after rounding: in the first case the needed ratio of magnitude at the negative pivot to the positive free coordinate is at most \(\max(q_2/q_1,(n-q_2)/(n-q_1))\le n/q_1\), and in the second at most \(n/(n-q_2)\). The total free exponent sum decreases. Alternatively consume \(n\) copies of one mark and produce \(q_i\) copies of \(p_3\) and \(n-q_i\) of zero. Pick the smaller consumption bound separately at each coordinate. Apply a reduction only when the current exponent at the negative pivot strictly exceeds its consumption, ensuring a common variable with the new point. These reductions preserve the support component and terminate by decrease in the free exponent total. The bounds apply also to small heights.

## Arithmetic average over the two caps

Set \(c=n-q_2>0\). Cover the possible \(q_1,c\) by dyadic shells \(q_1\asymp H_1,c\asymp H_2\) with both \(\le n\). In each bin, further decompose \(\Lambda\) into dyadic shells \(\Lambda\asymp n/U\) (recall \(1\le\Lambda\le n\)). Then
\[
 C_1 C_2\ll \min\left(n^2,\frac{n^4}{U^2 H_1 H_2}\right).
\]
The count of ordered primitive tuples in such a shell divided by \(n^2\) is
\[
 \ll n^{o(1)}
 \left(\frac{H_1H_2U^2}{n^3}+\frac{\min(H_1,H_2)U}{n^2}\right).
\]
For clarity this is the mixed-width rectangle count of 3896 in dimension two, and can be verified directly. Transference gives a short dual numerator of some exact order \(\ell\mid n\), with each coordinate bounded by \(U'=C U\ell/n\), and matching a unit multiplier \(h\) modulo \(\ell\). Replacing \(q_2\) by \(c=n-q_2\) just negates the second numerator, so both mark/numerator pairs belong to the lattice \(y\equiv hx\pmod\ell\). Ignore orders with \(U'<1\). Let \(H=\max(H_1,H_2)\), \(J=\min(H_1,H_2)\). When the symmetric wide rectangle has rank two, the number of points per multiplier in \(|x|\le U',1\le y\le H\) is \(O(U'H/\ell)\). Summed over multipliers, the number in the narrow rectangle is \(O(U' J)\): for \(x\ne0\), writing \(f=\gcd(x,\ell)\), there are at most \(\lfloor J/f\rfloor\) candidate positive y and at most f multipliers per y; for \(x=0\), the total is at most J. Thus the combined rank-two bound is \(O((U')^2 HJ/\ell)\). Rank one with any positive mark must be oblique: if a positive vertical point is present, \(H\ge\ell\) and \(U'\ge1\) yield two independent points in the wide box. For an oblique rank-one generator \((x_0,y_0)\) with \(y_0>0\) and both coordinates nonzero, the product of multiplicity bounds is at most \(U'J/(|x_0|y_0)\); at most \(f=\gcd(x_0,\ell)\) multipliers correspond to that generator and \(f\mid y_0\). Sum over f, substitute \(x_0=f x',y_0=f y'\), and use harmonic sums to get \(O(U'J\tau(\ell)\log^2(2n))\). These counts need not enforce ordering or global primitivity; the true primitive sample is contained in them. Divide by \(n^2\) and sum the exact orders with \(U'\asymp U\ell/n\), giving the asserted bound.

Multiplying by the cap product, the rank-two term is \(O(n^{1+o(1)})\) per bin. For the rank-one term the bound per bin becomes
\[
 n^{o(1)}\min\left(U\min(H_1,H_2),\frac{n^2}{U\max(H_1,H_2)}\right)
 \le n^{1+o(1)},
\]
by the geometric mean. Summing dyadic bins costs polylogarithms. Consequently the sum of cap products for primitive pairs at modulus n is \(O(n^{3+o(1)})\). To sum over all original pairs modulo a, use one-to-one division in each exact gcd stratum; \(\sum_{n\mid a} n^{3+o(1)}\ll a^{3+o(1)}\).

## Averaging over curves

At each disconnected fiber select a spanning tree on common-variable components, with reduced representatives. A chosen pair of disjoint-support representatives has height at most \(2b\) by the minimal zero-sum sequence argument, and oriented difference uniquely gives its fiber/component pair. Count p1 and p2 exponent differences using the caps, the \(d-3\) larger active coordinates with the height box, and solve the remaining congruence for the p3 coordinate modulo b. This gives \(O_d(C_1 C_2 b^{d-3}\gcd(a,b))\) possibilities. Sum over the \(O_d(b^{d-3})\) outside choices, use the \(a^{3+o(1)}\) bound, and divide by \(\gg_d b^d\) primitive ordered curves. Finally \(\sum_{a\le A}\gcd(a,b)\le A\tau(b)\) yields the result. Reflection gives the same result at the upper endpoint. The proof uses only the four-location cluster circuit, not any restrictions on spacings relative to the other endpoint.

Run `node check.cjs` for direct finite circuit and mixed-bin checks. These supplement the proof, not a claim of unrestricted mean convergence.
