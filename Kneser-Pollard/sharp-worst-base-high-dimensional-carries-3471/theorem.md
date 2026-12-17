# High-dimensional carries: the sharp worst-base scale for any fixed number of inputs

**Abstract.** For each fixed \(k\ge2\), the best probability that \(k\) uniform digits add without a carry in dimension \(d\) is at least a positive \(k\)-dependent constant times the Euclidean ball benchmark, **in every integer base**, including two. This determines the order of the infimum over bases as \(d\to\infty\), and also the order of the large-base and continuous optima. The construction uses random index-prime hyperplane lattices. The key finite-base step preserves a positive fraction of primitive \(k\)-tuples forming a strictly obtuse superbase, even with binary sign ties.

## 1. Statement and scope

For \(d\ge1,\ b\ge2,\ k\ge2\) integers, let
\[
 C_{d,k}(b)=\max_A b^{-dk}
 \#\{(x_1,\ldots,x_k)\in A^k:\textstyle\sum_i x_i\in A\},
\]
where \(A\subset\mathbb Z^d\) has exactly one representative of each class modulo \(b\mathbb Z^d\). The sum test is in \(\mathbb Z^d\), not in the quotient. Write \(C^{\rm mix}_{d,k}(b)\) for the maximum with \(k+1\) independently chosen representative systems, one for each input and one for the output. Define \(P_{d,k}\) and \(P^{\rm mix}_{d,k}\) analogously as suprema of the probabilities for measurable fundamental domains of \(\mathbb Z^d\) in \(\mathbb R^d\), with independent uniform inputs. All such domains have volume one.

For any centered Euclidean ball \(B\) of positive radius in \(\mathbb R^d\), set
\[
 \tau_{d,k}=\frac{|\{(x_1,\ldots,x_k)\in B^k:\sum_i x_i\in B\}|}{|B|^k},
 \qquad
 \beta_k=\left(\frac{(k+1)^{k-1}}{k^k}\right)^{1/2},
 \qquad a_k=\frac{k^k}{(k+1)^{2k+1}} .
\]
Volume is Lebesgue measure in the relevant dimension. By scaling, \(\tau_{d,k}\) is independent of radius.

**Theorem.** For each fixed \(k\ge2\), as \(d\to\infty\),
\[
 \tau_{d,k}\sim
 \left(\frac{(k+1)^{k+1}}{\pi k(k-1)^k d}\right)^{1/2}\beta_k^d . \tag{1}
\]
Uniformly for **all** integers \(b\ge2\),
\[
 C_{d,k}(b)\ge (1-o_k(1))\,a_k\,\sigma_{b,k}\,\tau_{d,k},
 \qquad
 \sigma_{b,k}=
 \begin{cases}
 2^{-(k+1)},&b=2,\\
 1,&b>2.
 \end{cases} \tag{2}
\]
Here \(o_k(1)\) tends to zero as \(d\to\infty\) for fixed \(k\), independently of the base. Moreover for each \(d\ge2\),
\[
 \limsup_{b\to\infty} C^{\rm mix}_{d,k}(b)\le\tau_{d,k},\qquad
 a_k\tau_{d,k}\le P_{d,k}\le P^{\rm mix}_{d,k}\le\tau_{d,k}. \tag{3}
\]
In particular
\[
 \inf_{b\ge2} C_{d,k}(b)\asymp_k
 \inf_{b\ge2} C^{\rm mix}_{d,k}(b)\asymp_k
 d^{-1/2}\beta_k^d.
\]
The same order holds for the large-base liminf and limsup of either optimum and for the two continuous suprema. We do **not** assert a matching upper bound at every fixed finite base as \(d\to\infty\), or a leading constant for the optimal digit systems.

For two inputs the common exponential rate in these conclusions is \(\sqrt3/2\). This compares with the product proposal \((3/4)^d\) after [Shao, Corollary 2.4][ShaoCarries] in the setting of [Diaconis–Shao–Soundararajan, §7][DSS]. The lower bound in (2) already beats that proposal exponentially in high dimensions, even without taking the base large. The ball asymptotic (1) at \(k=2\) is the clustering coefficient asymptotic of [Dall–Christensen, equation (13)][DC], by negating one input. We give a unified proof for fixed \(k\) because we need concentration on a particular type of tuple, not just the value. The ball benchmark and the discrete large-base upper bound come from [Shao][Shao].

## 2. The upper bounds

Apply [Shao, Theorem 2.1][Shao] with its dimension parameter \(d-1\), in the torsion-free group \(\mathbb Z^d\), to \(k+1\) systems with the last negated. Each has size \(b^d\). The zero-sum integral for the balls of corresponding volume in \(\mathbb R^d\) is \(b^{dk}\tau_{d,k}\). A fixed positive normalized excess would meet the hypothesis there, since the union has size at most \((k+1)b^d\). Thus a progression of rank at most \(d-1\) would meet the union in \(\gg b^d\) points for fixed \(d,k\) and excess. But such a progression has at most \(b^{d-1}\) residues: reduce each step coefficient modulo \(b\). Each residue supports at most \(k+1\) members of the union. This is a contradiction for \(b\) large, proving the discrete part of (3).

The continuous upper bound is the ball rearrangement inequality [Shao, Proposition 2.3][Shao] for \(k+1\) sets, again negating the output. The compact-set statement suffices: approximate each measurable volume-one set from inside by compact subsets in measure. Removing mass \(\eta\) in one slot loses at most \(\eta\) in the integral by fixing that slot and \(k-1\) others, and all the comparison balls are contained in the ball of volume one.

## 3. Ball tuples concentrate at a regular simplex

Take the radius to be one. For inputs \(x_1,\ldots,x_k\) let \(G=(x_i\cdot x_j)_{i,j=1}^k\). We will prove (1) and also the following concentration:
\[
 \begin{gathered}
 x_0=-\sum_{i=1}^k x_i,\qquad
 x_i\cdot x_j<0\quad(0\le i<j\le k) \tag{4}
 \end{gathered}
\]
holds on a fraction \(1-o_k(1)\) of the successful ball tuples. A list with sum zero, this strict obtuseness, and independent \(x_1,\ldots,x_k\) will be called a strictly obtuse superbase of its span.

For \(d>k+1\), up to a constant common to numerator and denominator, the volume element of tuples pushed to positive definite Gram matrices is
\[
 (\det G)^n\,dG,\qquad n=(d-k-1)/2 ,
\]
where \(dG\) is Lebesgue measure on the symmetric matrices with their Frobenius inner product. For a direct derivation introduce the vectors successively; dependent lists have measure zero. With \(G_j\) the leading Gram block of size \(j\) and \(\det G_0=1\), the projection of \(x_j\) onto the preceding span changes to its \(j-1\) inner products with Jacobian factor \((\det G_{j-1})^{-1/2}\) in the volume element. The perpendicular component in dimension \(d-j+1\) contributes a constant times
\((\det G_j/\det G_{j-1})^{(d-j-1)/2}\)
upon changing its radius to squared radius, which is \(G_{jj}\) minus the squared projection norm. Multiplication telescopes to the claimed power, with the choice of Frobenius volume affecting only the common constant.

Thus \(\tau_{d,k}\) is the ratio of two integrals of \((\det G)^n\). The denominator imposes \(G_{ii}\le1\) for \(1\le i\le k\); the numerator also imposes \(\mathbf1^T G\mathbf1\le1\) with \(\mathbf1\) the all-ones vector. Let \(r\) denote the number of constraints, \(k\) or \(k+1\). Write
\[
 (G_*,c)=
 \begin{cases}
 (I,1),&r=k,\\
 ((1+1/k)I-\mathbf1\mathbf1^T/k,\ k/(k+1)),&r=k+1.
 \end{cases}
\]
Each is feasible with all constraints tight. Let \(l_j\) be the \(k\) coordinate vectors and, for the numerator, additionally \(\mathbf1\). Then \(G_*^{-1}=c\sum_j l_j l_j^T\), so the tangent inequality for \(\log\det\) shows that \(G_*\) uniquely maximizes determinant, since \(\operatorname{tr}(G_*^{-1}(G-G_*))\le0\). Equivalently apply \(\log t\le t-1\) to the eigenvalues after conjugation by \(G_*^{-1/2}\). In the numerator all off-diagonal entries are \(-1/k\), and each row sum is \(1/k\), so (4) holds in a neighborhood of the maximizer. The feasible closures are compact. Outside any neighborhood the determinant is uniformly smaller; inside, a small contraction of the maximizer has an open feasible neighborhood with determinant arbitrarily close to the maximum. This proves the concentration.

### The prefactor

Write \(p_0=k(k+1)/2\) for the dimension of symmetric matrices, and put
\(G=G_*^{1/2}(I+W)G_*^{1/2}\).
This change has Jacobian \((\det G_*)^{(k+1)/2}\), by diagonalizing \(G_*\) and using the diagonal and off-diagonal coordinates. The constraints are
\[
 u_j=-\langle W,P_j\rangle\ge0,\qquad
 P_j=G_*^{1/2}l_j l_j^T G_*^{1/2}.
\]
The Gram matrix \(R\) of these normals has entries \((l_i^T G_* l_j)^2\). It is the identity in the denominator. For the numerator its diagonal is one and every off-diagonal entry \(1/k^2\), whence \(\det R=(1-1/k^2)^k(1+1/k)\). In both cases the normals are independent. Let \(W_T\) be the orthogonal projection onto the orthogonal complement of their span. The volume element in coordinates \((u,W_T)\) is \((\det R)^{-1/2}\,du\,dW_T\), and \(\operatorname{tr}W=-c\sum_j u_j\).

Set \(u_j=s_j/n,\ W_T=Y/\sqrt n\). For fixed \(s_j\ge0,Y\) the matrix is eventually positive definite and
\[
 n\log\det(I+W)\ \longrightarrow\
 -c\sum_j s_j-\tfrac12\|Y\|_F^2 .
\]
This follows by the second-order expansion, since the normal component is \(O(1/n)\) for fixed \(s\). Dominated convergence applies on the scaled orthant times tangent space, extending by zero where infeasible. Indeed the eigenvalues \(t\) of \(W\) are bounded above in the feasible region, so \(\log(1+t)\le t-c'_k t^2\) for \(t>-1\) in this range and some \(c'_k>0\). Thus the scaled exponential is bounded by \(\exp(-c\sum_j s_j-c'_k\|Y\|_F^2)\).

The Gram integral with \(r\) constraints is therefore asymptotic to
\[
 (\det G_*)^{d/2}\,
 n^{-(p_0+r)/2}
 \frac{(2\pi)^{(p_0-r)/2} c^{-r}}{\sqrt{\det R}} .
\]
In the numerator \(\det G_*=(k+1)^{k-1}/k^k\), by its eigenvalues \(1/k\) and \(1+1/k\) with the latter repeated \(k-1\) times. Taking the ratio and using \(2n\sim d\) gives (1).

## 4. A lattice average and the continuous lower bound

Let \(p\) tend to infinity through primes, with \(d\) fixed, and put \(T=p^{1/d}\). Choose a uniform nonzero linear form \(\lambda\) on \(\mathbb F_p^d\), and set
\[
 L=\{v\in\mathbb Z^d:\lambda(v\bmod p)=0\}.
\]
This lattice has index \(p\), so \(L/T\) has covolume one. A nonzero vector modulo \(p\) belongs to the kernel with probability \((p^{d-1}-1)/(p^d-1)\le1/p\).

Let \(B\) be a centered ball of volume \(\theta\in(0,1/(k+1))\), with radius \(R_0\). The closed nearest-origin cell of \(L/T\) is a fundamental domain up to null sets, since nearest points exist and distance ties lie on countably many hyperplanes. If a fixed \(x\in B\) is not strictly in this cell, then some \(0\ne u\in L\) satisfies
\[
 \|u-Tx\|\le T\|x\|.
\]
There are at most \((\theta+o(1))p\) integer candidates, uniformly in \(x\): attach disjoint centered unit cubes and bound by the ball of radius \(TR_0+\sqrt d/2\). Every nonzero candidate is nonzero modulo \(p\) for large \(p\), since its norm is \(O(T)=o(p)\) when \(d\ge2\). The failure probability is at most \(\theta+o(1)\). For any \(x_1,\ldots,x_k\) and their sum all in \(B\), a union bound gives simultaneous inclusion with probability at least \(1-(k+1)\theta-o(1)\).

Integrating over these tuples gives a lower bound
\[
 \theta^k\tau_{d,k}\big(1-(k+1)\theta-o(1)\big)
\]
for the expected success integral of the cell. A linear map taking a lattice basis of \(L/T\) to the standard basis has absolute determinant one, preserving this value and giving a fundamental domain of \(\mathbb Z^d\). Let \(p\to\infty\), and take \(\theta=k/(k+1)^2\), which gives the continuous lower bound in (3).

## 5. Primitive tuples in the finite-base construction

For the discrete problem fix \(d\ge2k\), a base \(b\ge2\), and the ball \(B\) of §4. All limits in the construction first send \(p\to\infty\) for these fixed parameters. We need lattice vectors \(v_i\) whose scaled versions
\[
 x_i=v_i/(bT)
\]
are successful ball tuples with (4). Let \(\Omega\subset(\mathbb R^d)^k\) be this region in the \(x_i\), requiring also independence of \(x_1,\ldots,x_k\). It has boundary of measure zero since the defining boundaries lie in finitely many zero sets of nonzero polynomials. It has positive volume, for example by slightly contracting a regular simplex, and by §3
\[
 |\Omega|=(1-o_k(1))\,\theta^k\,\tau_{d,k}\qquad(d\to\infty).
\]

Call the \(d\times k\) integer matrix \(V\) of columns \(v_i\) **primitive** if it has rank \(k\) modulo every prime. Then
\[
 \operatorname{span}_{\mathbb R}\{v_i\}\cap\mathbb Z^d
   =\sum_i \mathbb Z v_i. \tag{5}
\]
Indeed every integer vector in the span has rational coordinates in this basis, by a nonsingular minor. If their least common denominator exceeds one, clearing it and reducing modulo one of its prime divisors gives a nontrivial column relation.

We claim that the number \(M_p\) of primitive tuples in \(bT\Omega\) satisfies
\[
 \liminf_{p\to\infty}\frac{M_p}{b^{dk}p^k|\Omega|}
 \ \ge\ 1-\eta_{d,k},\qquad
 \eta_{d,k}=\sum_{\ell\ {\rm prime}}\sum_{i=0}^{k-1}\ell^{i-d}
 \ \longrightarrow 0 \quad(d\to\infty). \tag{6}
\]
Here the denominator is the volume of \(bT\Omega\). For each fixed prime \(\ell\), Riemann sums on every residue class give the uniform limiting distribution of matrix residues in this region. A random \(d\times k\) matrix over \(\mathbb F_\ell\) fails full rank with probability at most \(\sum_{i=0}^{k-1}\ell^{i-d}\), by revealing the columns successively. This gives the union bound in (6) for finitely many primes.

For clarity, the tail is controlled as follows. Enclose \(bT\Omega\) in a box of coordinate bound \(C T\) with \(C\) depending on the fixed parameters. For \(\ell\le T\) each residue in any coordinate occurs \(O_C(T/\ell)\) times. The number of failures for primes \(A<\ell\le T\) is therefore at most
\[
 O_{b,d,k,\theta}\left(T^{dk}\sum_{\ell>A}\ell^{k-1-d}\right),
\]
negligible as \(A\to\infty\) after division by the volume. For \(\ell>T\), rank loss implies \(\ell\ll T^k\) by a nonzero integer \(k\)-minor. Some column is in the span of the others modulo \(\ell\). Choose its index and the other \(k-1\) columns in \(O(T^{d(k-1)})\) ways. A subspace of dimension \(r\le k-1\) projects injectively onto a suitable choice of \(r\) coordinates, by row reduction of a basis. The remaining column therefore has \(O(T^{k-1})\) possibilities: choose its integer values on those coordinates, after which the other residues are determined and each has only \(O_C(1)\) integer lifts in the box since \(\ell>T\). Even summing over \(O(T^k)\) possible primes gives
\[
 O(T^{d(k-1)+2k-1})=o(T^{dk})
\]
because \(d\ge2k\). This proves the tail control. Finally \(\eta_{d,k}\le k\sum_{j\ge2} j^{k-1-d}=o_k(1)\), proving (6).

## 6. Keeping all required digits

Take the same random lattice \(L\) as in §4. Consider a fixed primitive tuple counted by \(M_p\), and put \(v_*=\sum_{i=1}^k v_i\). The probability that all inputs belong to \(L\) is
\[
 \frac{p^{d-k}-1}{p^d-1}=(1+o(1))p^{-k},
\]
since their rank modulo \(p\) is \(k\). Condition on this event. The sum automatically lies in \(L\).

In each class modulo \(bL\) in \(L\), select a representative of smallest Euclidean norm, choosing independently and uniformly among ties. We want \(v_1,\ldots,v_k,v_*\) all selected. Their \(k+1\) classes are distinct: in the coordinates of (5) the vectors are the standard basis vectors and the all-ones vector, distinct modulo \(b\) because \(k\ge2\). A congruence modulo \(bL\) would imply divisibility by \(b\) of those coordinate differences by (5).

### Competitors outside the tuple span

For a required vector \(v\), a competitor no longer than \(v\) is \(v-bu\) with \(0\ne u\in L\) and
\[
 \|u-v/b\|\le\|v\|/b\le T R_0 .
\]
There are at most \((\theta+o(1))p\) integer candidates per required vector by the same cube estimate as in §4. If \(u\) lies outside the real span of \(V\), then \((V,u)\) has rank \(k+1\) modulo \(p\) for all sufficiently large \(p\), uniformly in these tuples and competitors. Indeed a nonzero \((k+1)\)-minor has magnitude \(O(T^{k+1})=o(p)\), since \(d\ge2k>k+1\) and all entries are \(O_{b,d,k,\theta}(T)\). The conditional probability that such a vector lies in \(L\) is
\[
 \frac{p^{d-k-1}-1}{p^{d-k}-1}\le1/p .
\]
By the union bound, with conditional probability at least \(1-(k+1)\theta-o(1)\) there is no such competitor for any required digit.

### Competitors in the tuple span

Here is why the shape condition (4) matters. Put \(v_0=-v_*\) and \(w_{ij}=-v_i\cdot v_j>0\) for \(0\le i<j\le k\). By (5) every integer vector \(u\) in this span is \(\sum_{i=1}^k\alpha_i v_i\) for integers \(\alpha_i\); set \(\alpha_0=0\). Each required digit \(v=\sum_{i=1}^k\epsilon_i v_i\) has a binary coefficient vector, either a singleton indicator or all ones, and we set \(\epsilon_0=0\). Since \(\sum_{i=0}^k v_i=0\), the Gram matrix is the weighted graph Laplacian with edge weights \(w_{ij}\). Consequently
\[
 \|u\|^2-u\cdot v=
 \sum_{i<j}w_{ij}\big[(\alpha_i-\alpha_j)^2
  -(\alpha_i-\alpha_j)(\epsilon_i-\epsilon_j)\big]\ge0 . \tag{7}
\]
Indeed an integer \(m\) satisfies \(m^2\ge m e\) for \(e=0,\pm1\). Equality in (7) forces \(\alpha_i=\alpha_j\) on each of the two nonempty \(\epsilon\)-classes, and the class with \(\epsilon=0\) has \(\alpha=0\). On the other class the common value is zero or one. Thus equality is possible only for \(u=0\) or \(u=v\).

It follows that
\[
 \|v-bu\|^2-\|v\|^2
 =b(b-2)\|u\|^2+2b(\|u\|^2-u\cdot v)
\]
is strictly positive for \(u\ne0\) when \(b>2\). When \(b=2\) the only other nearest candidate in the span is \(-v\), from \(u=v\). Thus on the event excluding outside competitors the chance of selecting all \(k+1\) required vectors is exactly \(\sigma_{b,k}\), by independence on the distinct classes. This handles binary ties without assuming uniqueness of shortest representatives.

### Averaging

Each selected ordered tuple gives one successful ordered addition. Distinct tuples counted in \(M_p\) remain distinct if selected; no independence between different tuples is required. By linearity of expectation the expected number of successful additions is at least
\[
 M_p\,(1+o(1))p^{-k}
 \big(1-(k+1)\theta-o(1)\big)\sigma_{b,k}.
\]
A basis identifies \(L\) with \(\mathbb Z^d\), carrying \(bL\) to \(b\mathbb Z^d\) and preserving the exact sum relations. Thus the expectation divided by \(b^{dk}\) is a lower bound for \(C_{d,k}(b)\). Sending \(p\to\infty\) and using (6) gives
\[
 C_{d,k}(b)\ge
 (1-\eta_{d,k})|\Omega|\big(1-(k+1)\theta\big)\sigma_{b,k}.
\]
This last bound no longer depends on the auxiliary prime; the same constants hold for every \(b\) although the prime limit was taken at fixed \(b,d\). Substituting \(\theta=k/(k+1)^2\) and the estimate for \(|\Omega|\) proves (2). The stated orders follow from (1)–(3) and the inclusion of the common-system class in the mixed one. \(\square\)

## 7. A binary application: a repeated GHZ strategy

For the classical \(d\)-fold parallel repetition of the three-player GHZ game in [Braverman–Khot–Minzer, §1.1][GHZ], the theorem gives
\[
 \operatorname{val}(\mathrm{GHZ}^{\otimes d})
 \ \ge\ C_{d,2}(2)
 \ \ge\ (1-o(1))\,\frac1{486}
 \sqrt{\frac{27}{2\pi d}}\left(\frac{\sqrt3}{2}\right)^d .
\]
Indeed the verifier chooses independent uniform binary vectors \(x,y\) and gives \(z=x\oplus y\) to the third player. For a fixed binary digit system let \(v_t\) be the representative of \(t\). The first two players output \((v_t-t)/2\bmod2\) on input \(t\), and the third outputs \((-v_z-z)/2\bmod2\). These are integral before reduction. Whenever \(v_x+v_y=v_z\) the XOR of the answers is \(-(x+y+z)/2\bmod2\), which is the coordinatewise OR of the three questions since each coordinate sum is zero or two. This is a deterministic strategy depending only on each player's own query, and counts all exact-addition successes, possibly not all its wins. The factor \(1/486\) is \(a_2/8\).

This corollary is only a lower bound. It does not identify the optimal GHZ strategy or the sharp exponent for that game. Nor does it convert the large-base upper bound to a binary upper bound.

**Context and scope.** The target is the high-dimensional scale, not a leading constant for lattice optimizers or an exact value in each base. The Euclidean comparison and its two-input large-base use are due to the cited work. The proof here uses the random lattice and the primitive, strictly obtuse tuple argument to retain a fixed positive proportion of the ball scale for discrete transversals. No assertion of priority or external verification is made. References checked December 17, 2026.

[Shao]: https://arxiv.org/pdf/1308.2247#page=4
[ShaoCarries]: https://arxiv.org/pdf/1308.2247#page=7
[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[DC]: https://arxiv.org/pdf/cond-mat/0203026#page=8
[GHZ]: https://arxiv.org/pdf/2211.13741v1#page=1
