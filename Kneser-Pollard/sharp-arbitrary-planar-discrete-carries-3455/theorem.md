# The sharp asymptotic no-carry probability for arbitrary planar digit systems

**Abstract.** For any integer \(b\ge2\), take one representative in \(\mathbb Z^2\) of every class modulo \(b\mathbb Z^2\). We show that the maximum probability that two independent uniform representatives sum to a representative tends to \(7/12\) as \(b\to\infty\). The upper bound has no geometric, connectedness or size-of-coordinates hypothesis. The proof removes low-order Fourier obstructions by a subgroup descent, then passes cyclic section profiles to a compact group while retaining their fine-scale additive correlations.

## 1. Result and strategy

Put
\[
 N(X)=\#\{(u,v)\in X^2:u+v\in X\},\qquad
 C_2(b)=\max_X N(X)/b^4 ,
\]
where \(X\subset\mathbb Z^2\) ranges over complete representative sets modulo \(b\mathbb Z^2\). Membership is tested **without reducing the sum**.

**Theorem.** \(\displaystyle\lim_{b\to\infty} C_2(b)=7/12.\)

This determines the asymptotic optimum in the planar carries problem of [Diaconis–Shao–Soundararajan, §7][DSS] and [Shao, §2.3][Shao]. The product proposal gives \(9/16+o(1)\); the disk upper bound of Shao gives \(1-3\sqrt3/(4\pi)+o(1)\). We do not determine the exact maximum in each finite base.

We use the following profile bound from [the continuous theorem, §§3–5][Cont]. Write \(\psi(a,d,c)\) for the area of pairs in centered intervals of lengths \(a,d\) whose sum belongs to the centered interval of length \(c\). It is symmetric, continuous, and homogeneous of degree two. If \(A:\mathbb T\to[0,2]\) is measurable on the Haar probability circle \(\mathbb T=\mathbb R/\mathbb Z\) and
\[
 A(t)+A(t+1/2)=2\ \text{a.e.},\qquad
 \left|\int_{\mathbb T}A(t)e^{-2\pi i t}\,dt\right|>53/100,
\]
then
\[
 \int_{\mathbb T^2}\psi(A(t),A(s),A(t+s))\,dt\,ds\le7/12. \tag{1}
\]
Indeed, use \(A/4\) in place of the section function in §3 of [Cont], starting at the right side of (3) there. Horizontal circle rearrangement and scaling multiply the integral by sixteen, exactly canceling the factor from the lengths. Equation (4) there applies with the displayed coefficient modulus, and §§4–5 give the bound. This profile argument does not require realizing \(A/4\) as sections of an actual transversal.

A direct application of the continuous tile theorem to arbitrary discrete representatives would not suffice: replacing grid points by cells can change many exact sums. Nor is it enough to count successes modulo \(2b\): for odd \(b\) a subgroup can achieve perfect modular success. We handle both issues below.

## 2. A restriction on bounded-order characters

Write \(n=b^2\). The following estimates apply to any \(Y\subset\mathbb Z^2\) with distinct residues modulo \(b\mathbb Z^2\). Every arithmetic progression meets \(Y\) in at most \(b\) points, since its step has order at most \(b\) after reduction. Consequently, for any three subsets \(U,V,W\subset Y\), [Shao, Theorem 2.1][ShaoThm] with \(d=1,k=3\) gives
\[
 \#\{(u,v,w)\in U\times V\times W:u+v=w\}
 \le J(|U|,|V|,|W|)+o(n^2), \tag{2}
\]
where \(J(a,d,c)\) is the analogous integral for centered planar disks of the indicated areas. The error is uniform as \(b\to\infty\). Indeed, an excess at least \(\epsilon n^2\) would require all three sets to have size \(\gg_\epsilon n\) by fixing two coordinates. Applying the cited result to \(U,V,-W\), whose union has size at most \(3n\), would give a progression of rank at most one meeting this union in \(\gg_\epsilon n\) points, impossible since the intersection has at most \(2b\) points.

We need the mixed estimate
\[
 J(a,d,c)\le c_* (adc)^{2/3},\qquad
 c_*=1-\frac{3\sqrt3}{4\pi}<\frac{59}{100}. \tag{3}
\]
Here are details. Use positive radii \(R,S,T\) for the three disks, so \(a=\pi R^2,d=\pi S^2,c=\pi T^2\). Inside the strict triangle regime let \(\alpha,\beta,\gamma\) be the opposite angles and \(\Delta\) the area of this triangle. The derivative \(J_a\) is the overlap area of the last two disks at center distance \(R\), by integrating in radial shells of the first disk. Two sectors minus two triangles give \(J_a=S^2\gamma+T^2\beta-2\Delta\), and similarly for \(J_d\). Hence
\[
 aJ_a-dJ_d=\pi\big[T^2(R^2\beta-S^2\alpha)-2\Delta(R^2-S^2)\big]\le0
 \quad\text{if }R\ge S .
\]
In fact \(2\Delta/T^2=\sin\alpha\sin\beta/\sin(\alpha+\beta)\); by the sine rule and \(\sin^2\alpha-\sin^2\beta=\sin(\alpha+\beta)\sin(\alpha-\beta)\), the sign assertion reduces to monotonicity of
\[
 \theta\longmapsto\theta/\sin^2\theta-\cot\theta,
 \quad\text{whose derivative is }2(\sin\theta-\theta\cos\theta)/\sin^3\theta>0
 \quad(0<\theta<\pi).
\]
Outside the triangle regime \(J\) is the product of the two smaller areas, giving the same derivative ordering. The shell derivatives are continuous across the boundaries. Thus moving the three log areas linearly toward their common average never decreases \(J\): the log derivatives are oppositely ordered to the log areas. At equal areas homogeneity gives (3), since \(J(1,1,1)=\tfrac32 J_a(1,1,1)=c_*\). Zero areas are immediate.

Suppose \(|Y|=\rho n\), \(\rho\) bounded below by a positive constant, and \(N(Y)/|Y|^2\ge7/12\). Let \(\chi\) be any character on \(\mathbb Z^2\) of bounded finite order, and \(\mu\) the probability distribution of its values on \(Y\), indexing the roots of unity additively in a finite cyclic group. Write \(z=\mathbb E_{y\in Y}\chi(y)\) and \(r=|z|\). Applying (2)–(3) to each triple of fibers gives
\[
 \frac7{12}\le c_*\sum_{i,j}(\mu_i\mu_j\mu_{i+j})^{2/3}+o(1).
\]
To estimate the sum, put \(k=i+j\) and consider the three probability distributions on pairs \((i,j)\):
\[
 P=\mu_i\mu_j,\qquad Q=\mu_i\mu_k,\qquad R=\mu_j\mu_k.
\]
Pointwise \((PQR)^{1/3}\le(\sqrt{PQ}+\sqrt{QR}+\sqrt{RP})/3\). Therefore the deficit of the sum from one is at least
\[
 \frac16\sum_{\{D,E\}\subset\{P,Q,R\}}\|\sqrt D-\sqrt E\|_2^2
 \ \ge\ \frac{r^2(1-\operatorname{Re}z)}4. \tag{4}
\]
For the second inequality, for two probability vectors \(p,q\) and a unit-modulus test \(\omega\), Cauchy–Schwarz gives
\(\|\sqrt p-\sqrt q\|_2^2\ge|\sum\omega_j(p_j-q_j)|^2/4\).
Compare \(P,Q\) conditional on \(i\), using the root of unity indexed by \(j\). The two means differ by \(z(1-\overline{\omega_i})\), whose mean square over \(i\) is \(2r^2(1-\operatorname{Re}z)\). The \(P,R\) comparison is identical with the inputs interchanged. For \(Q,R\) condition on \(k\), testing the root indexed by \(i\). The two means are \(z,\omega_k\overline z\), with the same mean squared difference.

In particular, along any such sequence,
\[
 r^2(1-\operatorname{Re}z)\le 4\left(1-\frac{7/12}{59/100}\right)+o(1)<0.046 \tag{5}
\]
eventually. For \(0.30\le r\le0.94\) this is impossible, since even \(r^2(1-r)\) exceeds \(0.046\) on that interval.

## 3. Descent and a large character of growing order

Argue by contradiction along a sequence with \(b\to\infty\) and \(N(X)/n^2\ge7/12+\epsilon\) for some fixed \(\epsilon>0\).

Start with \(Y=X\). Whenever a subgroup of index two in \(\mathbb Z^2\) contains at least \(97\%\) of the current set, discard the points outside it, and send a basis of the subgroup to the standard basis by a linear map. There are still no repeated residues modulo \(b\): a congruence in the new lattice would imply that the old difference belongs to \(b\) times the subgroup. Exact sum relations are preserved on the retained points. If a step discards \(d n\) points, every lost triple has at least two discarded coordinates by reduction modulo the subgroup. Thus the loss is at most \(3d^2n^2\), and \(d\le0.03\).

If the total discarded fraction is \(s\), write \(\rho=1-s\). At every step
\[
 \frac{N(Y)}{n^2}\ge \frac{N(X)}{n^2}-0.09s .
 \tag{6}
\]
For sufficiently large \(b\) we can never reach \(s\ge0.01\): at the first crossing \(0.01\le s\le0.04\), contrary to (2)–(3), since
\[
 7/12-0.09s>0.59(1-s)^2
\]
throughout this interval with uniform positive gap. The process terminates: there can be only finitely many positive deletions, and in a step without deletion the sum of absolute determinants of pairs of points halves. This is a positive integer since the set has more than \(b\) points with distinct residues and cannot lie on a line through zero.

Use the terminal \(Y\). In particular \(N(Y)/|Y|^2\ge7/12\) by (6). On the finite group \(G_b=(\mathbb Z/(2b))^2\), reduce \(Y\) modulo \(2b\) and set \(p\) equal to one at those points, zero at the other lifts of their base-\(b\) residues, and \(1/4\) at all four lifts of each missing residue. Use normalized counting measure. Then \(\mathbb E p=1/4\) and
\[
 16T(p)\ge N(Y)/n^2+s/4,\qquad
 T(p)=\mathbb E_{x,y}p(x)p(y)p(x+y).
 \tag{7}
\]
Indeed, conditional on two base residues, weight their four lifts by the probabilities \(p\). The success score is the expected value of \(p\) at the sum. It counts every actual success on \(Y\), and whenever the first residue is missing its uniform lift gives conditional score \(1/4\). These contributions are disjoint.

For each nontrivial character \(\gamma\) of \(K=\{0,b\}^2\) let \(a_\gamma(x)=\sum_{h\in K}\gamma(h)p(x+h)\). These real functions are signs on represented fibers and zero on missing ones. Their Fourier supports are the respective distinct nonzero parity classes of \(k\in G_b\); \(4p=1+\sum a_\gamma\). Thus, as in [Cont, §2],
\[
 16T(p)=\frac14\left(1+\sum T(a_\gamma)\right),\qquad
 T(a)=\sum_k|\widehat a(k)|^2\operatorname{Re}\widehat a(k).
\]
For \(k\) in the parity class of \(a=a_\gamma\) we have
\[
 \widehat a(k)=4\widehat p(k)=n^{-1}\sum_{y\in Y}e^{-2\pi i k\cdot y/(2b)}. \tag{8}
\]

Any sequence of such frequencies of bounded order has \(|\widehat a(k)|<0.30\) eventually. To see this, apply (5) to the character in (8). If the asserted bound fails along a subsequence, its mean \(z\) on \(Y\) must satisfy \(|z|>0.94\). For order greater than two, the squared character descends to a nontrivial character modulo \(b\). Rotating the character so its mean is real positive, its squared real part therefore has average \(1/2\) on a complete set of base residues (the squared real part is independent of the lift). Cauchy–Schwarz gives \(|z|\le1/\sqrt{2\rho}\), a contradiction. For order two, \(z\) is real and (5) forces \(z>0.94\), so its kernel contains more than \(97\%\) of \(Y\), contradicting termination.

By (6)–(7), some \(a\) satisfies \(T(a)\ge4/9\). Choose \(k\) maximizing the real part of \(\widehat a(k)\), say \(u\). Parseval gives \(u\ge4/9\) since \(\sum|\widehat a|^2=\rho\le1\). In particular its order \(m\) tends to infinity. We next show that
\[
 |\widehat a(k)|>53/100\quad\text{with a uniform positive margin}. \tag{9}
\]

For a second frequency \(l\ne\pm k\) of order tending to infinity,
\[
 \operatorname{Re}\widehat a(k)+\operatorname{Re}\widehat a(l)
 \le 8/(3\pi)+o(1). \tag{10}
\]
Here real parts, rather than absolute values, avoid a finite-order phase issue. Put \(U=(k+l)\cdot x/(2b), V=(k-l)\cdot x/(2b)\) in the circle for uniform \(x\in G_b\). By the sum-to-product identity, the left side is at most \(2\mathbb E|\cos\pi U||\cos\pi V|\).

To verify (10), pass along any subsequence to one on which every integer relation \(jU+hV=0\) as characters is eventually true or eventually false, by diagonal extraction. If one of \(U,V\) has bounded order, take it constant in order \(d\ge2\); the other has order tending to infinity. The limiting joint law is the product of uniform measure on the order-\(d\) subgroup and circle Haar measure: every mixed Fourier coefficient with nonzero index on the second factor eventually vanishes by the order condition. The average of \(|\cos\pi t|\) on that subgroup is at most \(2/3\): summing cosines gives \(\cot(\pi/(2d))/d\) for even \(d\), and \(\csc(\pi/(2d))/d\) for odd \(d\), maximized among odd \(d\ge3\) at three. The product bound is therefore at most \(8/(3\pi)\).

If both orders tend to infinity, the subgroup of eventual integer relations has rank zero or one, since two independent relations would bound both orders. In rank one let \((j,h)\) generate it. Both indices are nonzero and \(|j|\ne|h|\), since equality would bound the order of \(k\) or \(l\). The absolutely convergent Fourier series of \(|\cos\pi t|\) has constant coefficient \(2/\pi\) and coefficient magnitudes \(2/(\pi(4q^2-1))\) at nonzero indices \(q\). Averaging the product, only eventual relations survive in the limit by dominated convergence. The absolute contribution is bounded as in [Cont, §2]: it is largest for absolute indices \(1,2\), giving at most twice the mean of \(|\sin t\sin2t|\), namely \(8/(3\pi)\). In rank zero the value is \(8/\pi^2\). This proves (10).

If \(r=|\widehat a(k)|\) were at most \(0.53+o(1)\) along a subsequence, the largest real part outside \(\pm k\) would be at most \(0.85-u+o(1)\): use (10) for unbounded orders after extraction and the \(0.30\) bound for bounded orders. Consequently
\[
 \frac49\le T(a)\le 2r^2u+(1-2r^2)(0.85-u)+o(1).
\]
The expression increases in \(r\) for \(u\ge4/9\), and after replacing \(r\) by \(0.53\) it increases in \(u\le0.53+o(1)\). Its upper limit is at most \(0.437978<4/9\). This proves (9).

## 4. From the projection to a cyclic profile

Index the values of \(k\cdot y/(2b)\) modulo one by \(j/m\), \(j\in\mathbb Z/m\), and let \(Y_j\) be these rows. The order \(m\) is even since the character is nontrivial on \(K\), and \(m\le2b\). Its square has order \(m/2\) on the base group. Hence
\[
 B_j=\frac{m|Y_j|}{n},\qquad
 B_j+B_{j+m/2}\le2,\qquad
 \mathbb E_j B_j=\rho .
\]
For any nonnegative cyclic profile write \(L(B)=\mathbb E_{i,j}\psi(B_i,B_j,B_{i+j})\). Then
\[
 N(Y)/n^2\le L(B)+m^2/(4n^2). \tag{11}
\]
Indeed for three finite subsets of \(\mathbb Z^2\) of sizes \(a,d,c\), ordered lexicographically, the number of solutions is at most \(\psi(a,d,c)+1/4\). For \(a\ge d\), take the first row and the remaining last column of the increasing sum matrix, repeating on the residual rectangle. These chains have lengths \(a+d-2j+1\), \(1\le j\le d\), and each contributes at most its length capped at \(c\). The total bound is \(dc\) for \(c\le a-d\), \(ad\) for \(c\ge a+d\), and \(ad-\lfloor(a+d-c)^2/4\rfloor\) between, proving the estimate by rectangle clipping. Apply it to the \(m^2\) row pairs; their actual sums must land in row \(i+j\). Homogeneity gives (11).

Complete the profile by adding \((2-B_j-B_{j+m/2})/2\) to each entry \(B_j\), obtaining \(A_j\). Then
\[
 A_j+A_{j+m/2}=2,\qquad
 \left|\mathbb E_j A_j e^{-2\pi i j/m}\right|=|\widehat a(k)|.
\]
The added amounts are equal on opposite entries and cancel in this Fourier coefficient. We claim that
\[
 L(A)-L(B)\ge s(\rho/2-2s). \tag{12}
\]
Use linear interpolation, with current entries \(b_j\) and nonnegative speeds \(v_j=A_j-B_j\) equal on opposite rows, \(\mathbb E v_j=s\). For \(0\le a,d,c\le2\),
\[
 D(a,d,c)=\partial_a\psi(a,d,c)=\min\{d,c,(d+c-a)_+/2\},
\]
with one-sided derivatives at endpoints. This is decreasing in \(a\), nondecreasing and 1-Lipschitz in \(c\), and
\[
 D(a,d,c)+D(2-a,d,2-c)\ge d/2.
\]
Indeed, before capping by \(c\) and \(2-c\) the two terms sum to \(d\), since the two affine arguments sum to \(d\) and are clipped to \([0,d]\). At most one extra cap causes loss, because their sum is two, and that loss is at most \(d/2\) by the displayed formula.

For fixed \(i,j\), pair the first-input derivative with that at \(i+m/2,j\). Their sum is at least \(b_j/2-(2-b_{i+j}-b_{i+j+m/2})\) by the preceding monotonicity and Lipschitz properties. Averaging over \(j\) gives at least \(\rho/2-2s\). Multiplying by the equal speeds, averaging over \(i\) and dividing by two for the pairing gives at least \(s(\rho/2-2s)/2\) from this input. The other input gives the same, and the target derivative is nonnegative. Integration proves (12).

Since \(s<0.01\), (6), (11), (12) give
\[
 N(X)/n^2\le L(A)+o(1). \tag{13}
\]
It remains to bound the cyclic expression. Ordinary weak convergence of the profiles alone would not justify passing these triple averages to the limit.

## 5. Compactifying all relevant row frequencies

We prove the following transfer statement. Suppose \(m\to\infty\) through even integers, \(0\le A_j\le2,\ A_j+A_{j+m/2}=2\), and
\[
 \liminf\left|\mathbb E_j A_j e^{-2\pi i j/m}\right|>53/100 .
\]
Then \(\limsup L(A)\le7/12\).

Take a subsequence attaining the upper limit. For every integer \(p\ge0\) list the frequencies of the function \(A^p\) on \(\mathbb Z/m\) in decreasing order of Fourier modulus, breaking ties arbitrarily. Pad beyond \(m\) positions with the zero frequency. Define a homomorphism
\[
 \Phi_m:\mathbb Z/m\longrightarrow\mathbb T^{\mathbb N}
\]
whose first coordinate is \(j/m\) and whose other, countably indexed coordinates are all the listed characters in additive notation. Pass to a subsequence on which every finite integer combination of the coordinates is eventually trivial or eventually nontrivial as a character. Take a further weakly convergent subsequence of the laws of \((\Phi_m(j),A_j)\), on the compact metrizable space \(\mathbb T^{\mathbb N}\times[0,2]\).

The first marginal is Haar measure on a compact subgroup \(G\) of the countable torus. Indeed its Fourier coefficients are zero or one by construction. Intersect the kernels of all characters with coefficient one. The marginal is supported on this subgroup since there are only countably many such characters. It is invariant under translation by each element of the subgroup by its Fourier coefficients, which determine the measure by density of trigonometric polynomials. The first coordinate \(\pi:G\to\mathbb T\) is onto, since \(j/m\) tends in distribution to Haar measure.

Write the limiting law as \(dx\,\nu_x(da)\) with \(dx\) Haar on \(G\) and \(\nu_x\) a conditional probability on \([0,2]\). Such kernels exist on compact metrizable spaces; equivalently take conditional expectations of a countable dense family of continuous functions and extend the resulting positive functionals by continuity. Put \(f_p(x)=\int a^p\,d\nu_x(a)\). We claim
\[
 \lim L(A)=\int_{G^2}\int
 \psi(a,d,c)\,d\nu_x(a)\,d\nu_y(d)\,d\nu_{x+y}(c)\,dx\,dy . \tag{14}
\]

It suffices by polynomial approximation on \([0,2]^3\) to replace \(\psi\) by each monomial \(a^p d^q c^r\). On the finite groups the average is
\[
 \sum_\xi \widehat{A^p}(-\xi)\widehat{A^q}(-\xi)\widehat{A^r}(\xi).
\]
Keep terms for which \(-\xi\) is among the first \(M\) frequencies listed for \(p\). The omitted sum is at most \(2^{p+q+r}/\sqrt M\) in absolute value by Parseval, the ordering, and Cauchy–Schwarz on the other two factors. For fixed \(M\) the retained coefficients converge to those of \(f_p,f_q,f_r\) at the corresponding restricted coordinate characters, by weak convergence. The \(M\) selected characters stay distinct on \(G\), since differences are eventually nontrivial and have limiting mean zero. Conversely, every restricted trigonometric character outside these \(M\) is eventually different from all of them by the same argument. Its coefficient for \(f_p\) is thus bounded by \(2^p/\sqrt M\). These restricted characters, counted without repetition, form a complete orthonormal system, by translation invariance and Stone–Weierstrass. The same tail bound therefore holds in the limiting Fourier sum. Sending \(M\) to infinity proves convergence to \(\int f_p(x)f_q(y)f_r(x+y)\,dx\,dy\), establishing (14).

Let \(H=\ker\pi\) and
\[
 A_0(t)=\int_{\pi^{-1}(t)}f_1(x)\,dx_t ,
\]
where \(dx_t\) is translated Haar probability on the coset. Integration over \(t\) followed by this fiber integral gives Haar measure on \(G\), by translation invariance. The first-coordinate weak limit and the complementary-pair rule give \(A_0(t)+A_0(t+1/2)=2\) almost everywhere: test the finite identities against arbitrary continuous functions of \(j/m\). We also have \(0\le A_0\le2\) and \(|\widehat A_0(1)|>53/100\).

To bound (14), fix almost every pair \(t,s\) and identify the three fibers with \(H\) by representatives \(x_t,x_s,x_t+x_s\). The conditional average is a success integral on
\[
 H\times\mathbb T^2\times\mathbb R
\]
with probability Haar on the compact factors and length on the last. For an explicit realization, let \(Q_x(u)\) sample \(\nu_x\) by its quantile for \(u\) uniform on \([0,1)\); this is jointly measurable using rational cutoffs of distribution functions. On the first input use centered real intervals of length \(Q_{x_t+h}(u)\) over \((h,u,v)\), on the second use lengths \(Q_{x_s+h'}(u')\), and on the target use lengths \(Q_{x_t+x_s+h''}(v'')\). In the sum we have \(h''=h+h'\), \(v''=v+v'\) modulo one in the circle coordinate. The three randomizers \(u,u',v+v'\) are independent uniform variables independent of \(h,h'\), giving precisely the three conditional laws in (14). The three set measures are \(A_0(t),A_0(s),A_0(t+s)\).

By [Satomi, Theorem 1.2][Sat], the resulting integral is at most \(\psi(A_0(t),A_0(s),A_0(t+s))\). Indeed this group is locally compact abelian, every open subgroup contains the real factor and has infinite measure, and the indicators are integrable with bounded integrable convolutions. Use the convex tests \((w-\lambda)_+\) and the centered interval threshold as in [Cont, §3] to obtain the three-set bound. This step retains all correlations in the compact factor, even when \(H\) is disconnected.

Integrate over \(t,s\) and apply (1) to \(A_0\). This proves the transfer statement. By (9) it applies to the completed profiles of §4. Together with (13) it contradicts the assumed fixed excess over \(7/12\).

## 6. Lower bound

Take the area-one hexagonal tile of [Cont, §6], whose centered vertical section lengths are \(\min(1,(2-3|t|)_+)\) on \([-2/3,2/3]\). Undo the shear by \((t,u)\mapsto(t,u-t/2)\) to get a closed polygonal tile \(F\) for \(\mathbb Z^2\) with \(P(F)=7/12\). Select one integer point in \(bF\) per residue modulo \(b\mathbb Z^2\); tiling guarantees existence, with only boundary ties. The normalized count is a Riemann sum for \(P(F)\) up to \(O(1/b)\): the constraints on the two inputs and their sum give a fixed bounded polytope in four dimensions, with \(O(b^3)\) boundary grid cells by projecting each supporting hyperplane along a coordinate with nonzero coefficient. Thus the lower limit is at least \(7/12\), completing the proof.

**Scope.** This is a limiting value over all bases and all representative choices for the upper bound, with one attaining family asymptotically. It gives neither a matching finite-base formula nor a classification of all near-extremizers. No claim of external verification or priority is made. Sources checked December 17, 2026.

[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Shao]: https://arxiv.org/pdf/1308.2247#page=6
[ShaoThm]: https://arxiv.org/pdf/1308.2247#page=4
[Sat]: https://arxiv.org/pdf/2204.00742#page=1
[Cont]: https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md
