# A negative answer to Odell’s Problem 4 and the convex approximation dichotomy

26 December 2026. Independent construction. I obtain the following much stronger obstruction, which requires independent checking and a wider priority search.

**Theorem.** For each \(1<p<\infty\) and \(\eta>0\), the space \(C[0,\omega^\omega]\) has a closed subspace \(E\) admitting a surjective bounded linear map \(Q:E\to\ell_p\), for which the induced isomorphism \(E/\ker Q\to \ell_p\) has distortion at most \(1+\eta\). Consequently a quotient of \(C[0,\omega^\omega]\) contains an isomorphic copy of \(\ell_p\) and is not \(c_0\)-saturated.

The quotient in the second sentence is \(C[0,\omega^\omega]/\ker Q\), not \(\ell_p\) itself. There can be no surjection \(C[0,\omega^\omega]\to\ell_p\) since its adjoint would embed \(\ell_q\) into \(\ell_1\), where \(q=p/(p-1)\). The ordering of subspace and quotient is essential.

Odell, [On quotients of Banach spaces having shrinking unconditional bases](https://arxiv.org/abs/math/9201219), Illinois J. Math. 36 (1992), 681–695, §3, Problem 4, preprint p. 11, asks whether every quotient of \(C(\omega^\omega)\), or generally of \(C(K)\) for countable compact metric \(K\), is \(c_0\)-saturated. The construction gives **no**, already in the first case. The observation there concerning sequences with \(\ell_1\) spreading model does not apply to the \(\ell_p\) copy. Gasparis, [New examples of \(c_0\)-saturated Banach spaces](https://arxiv.org/abs/0809.1808), Theorem 1.1 and discussion on pp. 1–2, obtained an isomorphically polyhedral space with unconditional basis and an \(\ell_p\) quotient, explicitly showing that his space does not embed into any such \(C(K)\). Our construction does not claim an unconditional basis. It supplies exactly the subquotient that the remarks on p. 2 would require. It also gives a negative answer to Rosenthal’s more general question about quotients of \(\ell_1\)-preduals recorded there, if still open.

## 1. Aim and elementary reduction

Work over the reals. Put \(D=c_{00}\cap B_{\ell_p}\). We construct a countable compact metric space \(K\), a map \(\Phi:D\to B_{C(K)}\) with no linearity assumed, and a \((1-\delta)\)-norming family \(\mathcal B\subset B_{\ell_q}\) such that for each \(b\in\mathcal B\) there is a bounded linear functional \(\Lambda_b\) on \(C(K)\) with
\[
        \|\Lambda_b\|\le1+\delta,\qquad
        \Lambda_b(\Phi(a))=\langle a,b\rangle \quad(a\in D).
\]
Here \(\delta>0\) is as small as desired. Then
\[
 (1-\delta)\Big\|\sum_i c_i a^i\Big\|_p
 \le (1+\delta)\Big\|\sum_i c_i\Phi(a^i)\Big\|_\infty
\]
for every finite linear combination. This is exact even with arbitrarily large cancellation. Define \(Q\Phi(a)=a\) and extend linearly and continuously to \(E=\overline{\operatorname{span}}\Phi(D)\) by this estimate. Every finitely supported vector has a lift of norm no larger than its own norm, by homogeneity and \(\Phi(D)\subset B_{C(K)}\). Every \(x\in\ell_p\) is a sum of finitely supported vectors of total norm at most \(\|x\|+\epsilon\), for arbitrary \(\epsilon>0\), by taking a sufficiently long initial truncation and then successively geometrically better truncations. Summing lifts proves surjectivity and \(\|(Q^{-1})_{\rm quotient}\|\le1\). Choose \(\delta\) with \((1+\delta)/(1-\delta)\le1+\eta\).

For \(i\ge1\), let the finite alphabet \(B_i\) be the multiples of \(\delta 2^{-i}\) lying in \([-1,1]\), including zero. Let \(\mathcal B\) contain all finitely supported \(b\) with \(b_i\in B_i\), \(\sum |b_i|^q\le1\). This family is \((1-\delta)\)-norming on \(c_{00}\) by rounding an exactly norming, finitely supported vector toward zero, with total \(\ell_q\)-error bounded by \(\sum_i\delta 2^{-i}=\delta\). Density extends the estimate to all \(\ell_p\). The finite alphabet per index is important for compactness below.

## 2. A bounded representation of each dyadic band

For fixed \(b\in\mathcal B\), use the probability distribution on marked indices \((i,b_i)\) of nonzero coordinates with masses \(p_i=|b_i|^q\), and a dummy mark \(\star\) of mass \(1-\sum_i p_i\). On a mark \((i,r)\) put
\[
   X_{i,r}(a)=\operatorname{sign}(r)\,a_i/|r|^{q-1},\qquad X_\star(a)=0 .
\]
For \(a\in D\), \(\mathbb EX=\langle a,b\rangle\) and \(\mathbb E|X|^p\le1\), using \(p(q-1)=q\).

Fix \(T>1\) large. Split the marks by the value of \(X(a)\) into band 0 where \(|X|\le T\), and bands \(j\ge1\) where \(T2^{j-1}<|X|\le T2^j\). In each band put \(Y_j=X\mathbf1_{\mathrm{band}\ j}/(T2^j)\), so \(|Y_j|\le1\). For
\[
   M_0=T,\qquad M_j=(T2^{j-1})^p\quad(j\ge1),\qquad
   h_j(s)=\max(-1,\min(1,M_j s)),
\]
we have \(h_j(\mathbb E Y_j)=M_j\mathbb E Y_j\), since \(\mathbb E|X|\le1\) in the estimate for band zero and \(\Pr(|X|>T2^{j-1})\le1/M_j\) for the others. Thus
\[
  \langle a,b\rangle=\sum_{j\ge0}\gamma_j h_j(\mathbb E Y_j),
  \qquad
  \gamma_j=T2^j/M_j,\qquad
  \sum_j\gamma_j=1+\frac{2T^{1-p}}{1-2^{1-p}} .
\]
The sum is as close to 1 as desired. It remains to represent \(h_j(\mathbb E Y_j)\) by bounded functions from a countable compact family with coefficient cost arbitrarily close to 1. A direct sampling approximation would give a fixed uniform error. Exactness for all finite linear combinations requires the next step.

## 3. Conditioning away the head and telescoping

Fix \(j\), abbreviate \(Y=Y_j,\ M=M_j,\ h=h_j\), and choose \(0<\rho<1\). Let \(n_0\) be a positive integer with \(M/\sqrt{n_0}\le\rho\), and \(n_d=4^d n_0\). Put
\[
   A_d=\sum_{i\le d}p_iY_{i,b_i},\qquad
   P_d=1-\sum_{i\le d}p_i
\]
with the zero terms omitted. Let \(L_d\) denote the conditional mark law on indices \(i>d\) and the dummy mark, renormalizing the remaining masses by \(P_d\). When \(P_d=0\) take the dummy law. Define
\[
   G_d(a)=\mathbb E_{I_1,\ldots,I_{n_d}\ {\rm iid}\ L_d}
             h\Big(A_d+P_d\, \frac{1}{n_d}\sum_l Y_{I_l}\Big).
\]
The inner argument has mean \(\mathbb E Y\), variance at most \(1/n_d\), and \(h\) is \(M\)-Lipschitz. Hence \(G_d\to h(\mathbb E Y)\) uniformly. For a given \(a\) this is exact as soon as \(d\ge\max\operatorname{supp}a\).

The initial \(G_0\) is an average of functions bounded by 1 indexed by \(n_0\) marks. We now express \(G_{d+1}-G_d\) as an average of functions bounded by \(\rho2^{-d}\) that vanish identically on all \(a\) supported on the first \(d\) coordinates. Put \(n=n_d\), take \(4n\) fixed tail marks \(J_l\) of index greater than \(d+1\) or the dummy, and write \(y_l=Y_{J_l}(a)\). For the fixed prefix \(b_1,\ldots,b_{d+1}\), put
\[
  \alpha=p_{d+1}/P_d,\quad w=Y_{d+1,b_{d+1}}(a),
  \quad m=A_{d+1}+P_{d+1}\frac1{4n}\sum_{l=1}^{4n}y_l
\]
using zero for a missing ratio or mark value. Choose \(n\) distinct ordered positions \(R_l\) uniformly without replacement from \(1,\ldots,4n\), and independent Bernoulli variables \(\xi_l\) of mean \(\alpha\). Define
\[
  V=A_d+\frac{P_d}{n}\sum_{l=1}^n
           [\xi_l w+(1-\xi_l)y_{R_l}].
\]
Conditionally on the displayed fixed prefix and tail marks, \(\mathbb EV=m\). Each random summand inside the square brackets has absolute value at most one. Two distinct summands have covariance \((1-\alpha)^2\operatorname{Cov}(y_{R_1},y_{R_2})\le0\), since sampling without replacement gives minus the population variance divided by \(4n-1\). Therefore
\[
  |h(m)-\mathbb E h(V)|\le M/\sqrt n\le \rho\,2^{-d}
\]
uniformly for every choice of the marks, every prefix, and every \(a\). The left difference vanishes if \(a\) is supported in the first \(d\) coordinates. Include in the family the normalized function
\[
  F_{j,d,\mathrm{prefix},J}(a)=
       \frac{h(m)-\mathbb E h(V)}{\rho\,2^{-d}}.
\]
Now average over \(J_l\) independently distributed by \(L_{d+1}\). Unconditionally the ordered sublist \(J_{R_l}\) is iid \(L_{d+1}\), since the positions are distinct and chosen independently of the marks. The independent Bernoulli replacements give precisely iid \(L_d\) values, except when \(P_d=0\), in which case the random term is multiplied by zero and both sides coincide. Thus
\[
      G_{d+1}-G_d=\rho 2^{-d}\,\mathbb E_J F_{j,d,\mathrm{prefix},J}.
\]
This simultaneous coupling of two successive conditional samples gives both exactness and a uniform bound on each individual summand, including atypical mark lists.

## 4. The countable compact parameter space

Let \(\mathcal T_m\) be the one-point compactification of the discrete countable set of marks \((i,r)\) with \(i>m,\ 0\ne r\in B_i\), using \(\star\) as its added point. For fixed \(a,j\), the map from a mark to \(Y_j(a)\) is continuous as it vanishes outside finitely many marks. For each \(j\), make an initial component \(\mathcal T_0^{n_0(j)}\) indexing the integrands for \(G_0\), and for each \(d\ge0\) and allowed prefix of length \(d+1\) make a component \(\mathcal T_{d+1}^{4 n_d(j)}\) indexing the functions \(F\) above. The allowed prefixes are a finite set at each length and include all restrictions of members of \(\mathcal B\). Take \(K\) to be the one-point compactification of the topological sum of these countably many compact metrizable components.

For \(a\in D\) define \(\Phi(a)\) on those components by the functions just specified evaluated at \(a\), and by zero at the added point. This is continuous on each component by finite averaging of continuous functions. It vanishes on every correction component with \(d\ge\max\operatorname{supp}a\). For fixed \(a\), every possible mark value of \(X(a)\) belongs to a finite set, since only finitely many indices and only a finite alphabet at each such index are relevant. Thus all components with sufficiently large \(j\) also give zero. Only finitely many components remain. This proves continuity at the added point and \(\|\Phi(a)\|_\infty\le1\).

The compactum is countable and metrizable. In a finite product of \(N\) copies of a convergent sequence, the derivative of order \(s\le N\) consists of tuples with at least \(s\) added-point coordinates, by induction. Hence all the components have finite ranks, unbounded among them. The \(\omega\)-th derivative of \(K\) consists just of the additional point, since it survives each finite derivative by unboundedness of the component ranks. The Mazurkiewicz–Sierpiński classification of countable compact metric spaces gives \(K\cong [0,\omega^\omega]\).

For fixed \(b\), each averaging over mark lists is a probability average of evaluations on the relevant component of \(K\). Summing with coefficient \(\gamma_j\) for the initial term and \(\gamma_j\rho 2^{-d}\) for the corrections gives an absolutely convergent series of bounded linear functionals \(\Lambda_b\) on \(C(K)\), with
\[
  \|\Lambda_b\|\le (1+2\rho)
          \left(1+\frac{2T^{1-p}}{1-2^{1-p}}\right)\le1+\delta
\]
by first taking \(T\) large and then \(\rho\) small. The telescoping identity yields the exact pairing required in §1. This proves the theorem.

## 5. Implications for convex approximation

If \(F=E/\ker Q\) and \(g:E\to\mathbb R\) is convex and globally bounded above by \(f\circ Q+C\), then it is constant on all cosets of \(\ker Q\). Indeed its restriction to each line parallel to the kernel is convex and bounded above on the whole real line. It descends to a convex function on \(\ell_p\). A pointwise Fréchet Taylor expansion through degree \(k\) with remainder \(o(\|h\|^k)\) passes to the quotient. Its multilinear coefficients vanish when one argument belongs to the kernel by invariance under kernel translations and uniqueness of the Taylor polynomial, followed by polarization. They descend to bounded forms by the open mapping theorem. To control the remainder lift each increment with norm at most a fixed multiple of its quotient norm. The same argument gives continuity of derivatives when needed, since nearby basepoints can likewise be lifted close to any given lift.

In particular take \(p=2\), \(f(z)=\|z^+\|_2\), and define a global convex Lipschitz function on \(C(K)\) by
\[
     F_0(x)=\inf_{e\in E}\{ f(Qe)+L\|x-e\|\},\quad L\ge\|Q\|.
\]
This agrees with \(f\circ Q\) on \(E\) by Lipschitz continuity. For a global convex \(C^2\) minorant of \(F_0\), or even one with pointwise order-two Peano expansions, the quotient reduction and the positive-sphere obstruction give deficit at least \(R\) in supremum on the radius-\(R\) ball. To see the precise radius, take any \(r<R\), lift every vector of norm \(r\) with a lift of norm \(<R\), apply the sphere bound and let \(r\uparrow R\). The function \(F_0\) can be divided by \(L\) for a 1-Lipschitz example whose deficit is at least \(R/(1+\eta)\). Approximation by convex smooth functions to any fixed finite two-sided error on the full space is impossible by allowing \(R\to\infty\). The obstruction passes to ambient Banach spaces containing an isomorphic copy, using the same Lipschitz extension once more.

For countable compact metric \(K\) this proves the dichotomy at the first infinite derivative height. If the compactum has finite Cantor–Bendixson height, \(C(K)\) is finite dimensional or isomorphic to \(c_0\) and the positive proof applies. Otherwise the ordinal classification shows \(K\) contains a closed initial interval homeomorphic to \([0,\omega^\omega]\), and continuous retraction onto this interval by taking the minimum with its endpoint gives an isometric copy of \(C[0,\omega^\omega]\). Thus the universal assertion fails even for separable isomorphically polyhedral spaces. This conclusion also follows more directly from Gasparis’s theorem using the quotient transfer alone.

More generally every quotient of every closed subspace of a space with the universal \(C^\infty\) approximation property inherits the property. Combine the subspace extension and quotient argument, lifting a ball to a slightly larger ball by openness. In particular each such subquotient must be \(c_0\)-saturated by the earlier obstruction and Deville’s theorem.

## Review targets

The crucial points are summability of the coefficients across bands when \(p>1\), uniform worst-list control in the conditional coupling, exact rather than approximate recovery of every scalar product, and continuity at the final added point. The finite alphabet cannot be dropped from the last check as written. No uniform convergence in the input \(a\) at that point is asserted or needed. The maps \(\Phi\) and \(b\mapsto\Lambda_b\) need not be linear. Only the induced map on the span is linear, by the exact scalar products. This proof has no numerical or asymptotic assumptions and requires independent adversarial verification before any priority claim.
