# Sharp linear ranks for every simplicial complex, with rigidity at strict balance

**Abstract.** Let \(\mathcal F\) be a simplicial complex on \(d\) vertices, and let \(\lambda\) be the largest ratio of the size of a nonempty vertex set to its number of incident faces. For arbitrary rectangular matrix pencils over any field, the exact rank analogue of the generalized arithmetic Kakeya exponent of \(\mathcal F\) is \(d+\lambda\). This includes complexes for which a decreasing-weight entropy certificate fails. At strict balance, all equality images in the homogeneous inequality split as free coordinates, zero coordinates, and equally repeated point anchors. The proof uses an upper-shadow inequality with unit-capacity chains, followed by simultaneous normalization and leading monomials of vector-valued functions.

## 1. Statement and scope

Let \(\mathcal F\subseteq 2^{[d]}\), \(d\ge1\), be closed under subsets and contain all singletons. Write
\[
 k=|\mathcal F|,\qquad
 N(T)=\#\{F\in\mathcal F:F\cap T\ne\varnothing\},\qquad
 \lambda=\max_{\varnothing\ne T\subseteq[d]}\frac{|T|}{N(T)}.
\]
Thus \(d/(k-1)\le\lambda\le1\). Say that \(\mathcal F\) is **strictly balanced** when
\[
 \lambda=\frac{d}{k-1},\qquad
 \lambda N(T)>|T|\quad\text{for every }\varnothing\ne T\subsetneq[d].
 \tag{1}
\]
In particular, strict balance allows \(d=1\).

Let \(W,V\) be finite-dimensional vector spaces over any field \(K\), with \(n=\dim V\), and let \(A_0,A_1,\ldots,A_d:W\to V\) be linear maps. Use the rank of a list of maps to mean the rank of their stacked map with common input. Put
\[
 L_F=A_0+\sum_{i\in F}A_i,\quad M=\max_{F\in\mathcal F}\operatorname{rank} L_F,\quad
 U=\operatorname{rank}(A_1,\ldots,A_d),\quad
 J=\operatorname{rank}(A_0,A_1,\ldots,A_d),\quad p=J-U.
\]
No independence, square shape, or simultaneous diagonalization of the maps is assumed.

**Theorem 1 (sharp bound).** For every complex and every field as above,
\[
 \boxed{\displaystyle U+\lambda p\le(d+\lambda)M.} \tag{2}
\]
Moreover the supremum of \(U/M\) over all such pencils with \(M>0\), allowing arbitrary finite dimensions, is attained and equals \(d+\lambda\) over each field. Already pencils with \((A_1,\ldots,A_d)\) injective attain it.

**Theorem 2 (rigidity).** Suppose the complex is strictly balanced. Equality in (2) holds if and only if, after a single change of coordinates in \(V\) applied to all \(d+1\) components, the joint image
\[
 \mathcal S=\{(A_0w,A_1w,\ldots,A_dw):w\in W\}\subseteq V^{d+1}
\]
is a direct product of the following scalar-coordinate subspaces of \(K^{d+1}\), with scalar coordinates denoted by \((x,y_1,\ldots,y_d)\):
* \(p\) free slots, each the whole \(K^{d+1}\);
* for each face \(F\) including \(\varnothing\), exactly \(a\) slots of the form
  \[
    x+\sum_{i\in F}y_i=0;
  \]
* \(n-p-ka\) zero slots, each the origin.

Here \(a=(M-p)/(k-1)\) must be a nonnegative integer. The statement allows \(a=0\), equivalently \(M=p\) at equality, and includes the zero pencil. It classifies the joint image, not redundant directions in the kernel of the original parametrization.

**Context.** For finite fields with uniform input, these ranks times \(\log |K|\) are precisely the entropies of the indicated linear images, and \(p\log |K|\) is the conditional entropy of \(A_0w\) given the other components. Compare [Pohoata–Zakharov (3)][PZ] for the general integer entropy problem and the [previous simplicial-complex note][S] for its incidence lower bound, exact graph values and a limitation of decreasing weights. Here the upper bound is for **linear ranks**. It does not give the upper bound for arbitrary joint probability laws, over the integers or even over a finite field. In particular it shows why a linear-rank counterexample cannot close the gap left by the 36-vertex example of [the previous note, §5][S]. References checked December 17, 2026; no exhaustive priority claim is made.

## 2. An upper-shadow inequality

For a subfamily \(\mathcal A\subseteq\mathcal F\) containing \(\varnothing\), let \(\partial^+\mathcal A\) consist of faces outside \(\mathcal A\) obtained by adjoining one vertex to a face of \(\mathcal A\). No closure of \(\mathcal A\) is required.

**Lemma.**
\[
 |\partial^+\mathcal A|\ge d-\lambda(|\mathcal A|-1).
 \tag{3}
\]
If equality holds and \(S=\{i:\{i\}\in\mathcal A\}\), then
\[
 \mathcal A=\{\varnothing\}\cup\{F:F\cap S\ne\varnothing\},\qquad
 \lambda N(S)=|S|.
 \tag{4}
\]
Here and below face quantifiers range over \(\mathcal F\). Consequently in a strictly balanced complex equality requires \(\mathcal A=\{\varnothing\}\) or \(\mathcal A=\mathcal F\).

**Proof.** Each vertex sends one unit of mass to faces containing it, with capacity \(\lambda\) at each nonempty face. Reserve \(\lambda\) from each vertex for its own singleton. The remaining allocation to faces of size at least two exists since for each \(T\subseteq[d]\)
\[
 \lambda(N(T)-|T|)\ge(1-\lambda)|T|.
\]
Indeed scale to integers and match remaining vertex tokens to incident face slots by the bipartite marriage theorem: any collection of tokens supported at \(T\) has at most the displayed right side in scaled units and has the left side available when \(T\) is its exact support.

Route the mass assigned from \(i\) to \(F\) along chains
\(\varnothing,\{i\},\ldots,F\), splitting it equally among all orders of adding \(F\setminus\{i\}\). All intermediate sets belong to the complex. A singleton has load exactly one. A face \(G\) of size \(s\ge2\) has terminal mass \(u_G\le\lambda\). For a strictly larger destination \(F\supsetneq G\) and start \(i\in G\), the fraction of chains visiting \(G\) is
\[
 \binom{|F|-1}{s-1}^{-1}\le\frac1s.
\]
The \(s\) vertices of \(G\) have total nonsingleton mass \(s(1-\lambda)\), of which \(u_G\) already ends at \(G\). Thus its load is at most
\[
 u_G+\frac{s(1-\lambda)-u_G}{s}
 \le 1-\frac{\lambda}{s}<1.
\]
At least \(d-\lambda(|\mathcal A|-1)\) mass ends outside \(\mathcal A\); every such chain visits the upper shadow. This proves (3).

At equality, the shadow consists of singletons only, by strictness for larger faces. Hence any nonempty face in \(\mathcal A\) has every coface in \(\mathcal A\). Every nonempty face in \(\mathcal A\) has terminal mass \(\lambda>0\), by equality in the capacity bound on mass ending inside. No chain of positive mass ending inside can visit the shadow: its total load is already required for chains ending outside. Thus every nonempty face in \(\mathcal A\) contains a starting vertex in \(S\). The converse follows by upward closure from singletons. Now \(|\partial^+\mathcal A|=d-|S|\) proves (4). \(\square\)

## 3. A vector-valued expansion bound

For \(q\ge0\), write \(\mathcal P\) for the space of \(K^q\)-valued functions on \(\mathcal F\). Write \(x_i(F)=\mathbf1_{\{i\in F\}}\). If \(\mathcal B\subseteq\mathcal P\) is a linear subspace containing every constant function, set
\[
 h=\dim\mathcal B,\qquad
 \mathcal D=\mathcal B+\sum_{i=1}^d x_i\mathcal B .
\]
Then
\[
 \boxed{\displaystyle \dim\mathcal D\ge(d+\lambda)q+(1-\lambda)h.} \tag{5}
\]

Indeed the scalar functions \(x_G=\prod_{i\in G}x_i\) for \(G\in\mathcal F\), including \(x_\varnothing=1\), form a basis: their values are the subset incidence matrix, triangular with unit diagonal in order of size. A monomial indexed by a nonface is identically zero. Give vector-valued monomials \(x_G e_j\) a total order that compares **color \(j\) first**, then degree, then lexicographic order of indicator vectors, with the largest monomial taken as the lead. Any choice of total order on the colors works.

For each color \(j\), let \(\mathcal A_j\) be the family of faces leading in that color for some nonzero member of \(\mathcal B\). Constants ensure \(\varnothing\in\mathcal A_j\). Row reduction gives \(\sum_j|\mathcal A_j|=h\). If \(x_G e_j\) leads and \(i\notin G\) with \(G\cup\{i\}\) a face, multiplying by \(x_i\) gives lead \(x_{G\cup\{i\}}e_j\): lower colors stay lower, lower degrees rise by at most one, same-degree terms already containing \(i\) do not increase degree, and the remaining same-degree terms preserve lexicographic order under adjoining \(i\). In particular no other term cancels this lead.

The possible leads in \(\mathcal D\) thus include every \(\mathcal A_j\) and its upper shadow in the same color. By (3),
\[
 \dim\mathcal D\ge h+\sum_j|\partial^+\mathcal A_j|
 \ge h+dq-\lambda(h-q),
\]
which is (5). In the case \(q=0\) the assertion is immediate.

## 4. Passing to arbitrary matrix pencils

Put \(q=n-M\), and for each face choose a \(q\)-dimensional subspace \(B_F\subseteq V^*\) annihilating \(\operatorname{im} L_F\). With \(b\in B_F\), write \((1,F)\otimes b\) for the tuple of covectors with first entry \(b\) and entry \(i\) equal to \(x_i(F)b\), \(1\le i\le d\). Define
\[
 h=\dim\sum_F B_F,\qquad
 E=\sum_F(1,F)\otimes B_F\subseteq (V^*)^{d+1}.
\]
We claim
\[
 \dim E\ge(d+\lambda)q+(1-\lambda)h. \tag{6}
\]

For this calculation extend the field to an algebraic closure. All dimensions of spans and kernels in the original data are unchanged, by invariance of matrix ranks. Choose \(v_1,\ldots,v_q\in V\) over the extension so that evaluation on these vectors maps each \(B_F\) isomorphically onto \(K^q\), here writing \(K\) temporarily for the extension. In fixed bases of the \(B_F\), each determinant is a nonzero polynomial in the \(v_j\), since a single independent list of covectors admits dual vectors. The product is nonzero and the extension is infinite. Choose bases \(b_{F,1},\ldots,b_{F,q}\) of \(B_F\) dual to these same \(v_j\).

Take \(\mathcal B\) to be the image of the map
\[
 V\longrightarrow\mathcal P,\qquad
 v\longmapsto \big[F\mapsto (b_{F,j}(v))_{j=1}^q\big].
\]
It contains all constants by our common choice of \(v_j\), and has dimension \(h\). The space \(\mathcal D\) of §3 is the image of the map taking \((z_0,\ldots,z_d)\in V^{d+1}\) to the list of
\(b_{F,j}(z_0+\sum_{i\in F}z_i)\) over all \(F,j\). Its row span is exactly \(E\), so (5) proves (6). Empty bases work for \(q=0\).

Returning to the original field, let \(B=\sum_F B_F\) and \(C=\{z:(z,0,\ldots,0)\in\mathcal S\}\), so \(\dim C=p\). Then
\[
 \mathcal S\subseteq E^\perp,\qquad C\subseteq B^\perp,\qquad p\le n-h.
\]
The first inclusion follows by applying the defining annihilators to the test images, and the second follows by restricting to constant tuples. All \((z,0,\ldots,0)\) with \(z\in B^\perp\) lie in \(E^\perp\). Modulo \(\mathcal S\) they contribute \(n-h-p\) dimensions. Hence
\[
 J+n-h-p\le(d+1)n-\dim E.
\]
As \(J=U+p\), we get
\[
 \begin{aligned}
 U+\lambda p&\le dn-\dim E+h+\lambda p\\
 &\le dn-(d+\lambda)q+\lambda(h+p)\\
 &\le (d+\lambda)(n-q)=(d+\lambda)M.
 \end{aligned} \tag{7}
\]
This proves (2).

**Attainment.** Choose a nonempty maximizing \(T\) and put \(m=N(T)\). Form a direct product of scalar slots with independent linear parameters. In the first slot use \(x=0\) and \(y_i\) freely varying exactly on \(T\), zero elsewhere. For each hit face \(F\), use one more slot with all \(y_i\) free and \(x=-\sum_{i\in F}y_i\). Set \(W\) to be the full parameter space and \(V=K^{m+1}\). The stacked \(Y\)-map is injective with rank \(dm+|T|\). Each test has rank exactly \(m\): a hit test sees the first slot and all but its own anchor, while a missed test sees every anchor and not the first slot. Distinct binary rows differ by a coefficient \(1\) or \(-1\), nonzero also in characteristic two. Thus this attains \(d+\lambda\) over every field.

## 5. Rigidity at strict balance

Assume (1) and equality in (2). Every step of (7) is an equality. Since \(\lambda>0\), we have \(h+p=n\). In particular \(n-h-p=0\); equality in the dimension estimate and \(\mathcal S\subseteq E^\perp\) now give
\[
 \mathcal S=E^\perp. \tag{8}
\]
Also (6) is sharp, so the normalized function space in §4 attains equality in (5).

### 5.1. The equality function space

Work over the algebraic closure as in §4. Write \(D_0=K^{\mathcal F}/K\mathbf1\) for scalar functions modulo constants, of dimension \(k-1\), and let \(P\subseteq D_0^q\) be the image of \(\mathcal B\) after quotienting out all constant functions, so \(\dim P=h-q\).

For every order of the colors, each color family in §3 is either \(\{\varnothing\}\) or \(\mathcal F\): equality in (5) requires equality in (3) for every color, and (1) and (4) leave exactly these choices. The same is true after **any** invertible common change of the \(q\) colors, since it preserves \(\dim\mathcal B,\dim\mathcal D\) and the constant functions.

It follows that whenever \(\ell_1,\ldots,\ell_t\) are linearly independent scalar linear functionals on the color space \(K^q\), the map
\[
 \ell_t:\ \{z\in P:\ell_1(z)=\cdots=\ell_{t-1}(z)=0\}
            \longrightarrow D_0
 \tag{9}
\]
has image zero or all of \(D_0\). Each functional acts by taking the same linear combination of color entries, now with values in \(D_0\). To justify the claim, extend the functionals to a basis and use them as the colors in decreasing priority. In \(\mathcal B\) the dimension of the image in color \(t\) with higher colors zero is precisely the number of possible leading pivots of that color: row reduction of the projected subspace gives these pivots. This count is one or \(k\). In the quotient, higher colors that are constant can be made identically zero by subtracting a constant vector function. The color-\(t\) projection contains the scalar constants, so quotienting reduces the count by one. This proves (9).

Apply this observation in any fixed coordinate order. Keep the coordinates whose projected image on the kernel of all preceding coordinates is onto. Zero-image coordinates impose no extra constraint on that kernel. Thus after relabeling there are \(a\) kept coordinates, where
\[
 h-q=(k-1)a,\qquad
 P\longrightarrow D_0^a
\]
by projection onto these coordinates is an isomorphism: the kernel is zero, and the dimension identity follows by adding the successive rank drops. In particular \(0\le a\le q\).

Writing the remaining coordinates as linear maps of the kept ones, for every \(j>a\) we have
\[
 z_j=\sum_{i=1}^a T_{ji}z_i,\qquad T_{ji}:D_0\to D_0 .
\]
Fix \(i,j\) in this display and set all the other kept coordinates to zero. The functional \(z_j-\theta z_i\) is independent of those other coordinate functionals for every \(\theta\in K\). By (9), \(T_{ji}-\theta I\) is zero or surjective. Choose an eigenvalue of \(T_{ji}\), possible over the algebraic closure since \(k-1>0\). The difference is not surjective and hence is zero. Thus each \(T_{ji}\) is scalar.

Subtracting the resulting scalar combinations of the first \(a\) colors from the last \(q-a\), we have made \(P=D_0^a\times0\). Since \(\mathcal B\) contains all constants, it is now **exactly** the space of functions whose first \(a\) colors are arbitrary and whose other colors are constant. Indeed any allowed list has its class in \(P\), and one can correct a lift by a constant list. This also handles \(a=0\) and \(a=q\) without any eigenvalue step.

### 5.2. Returning to the original field

A common change of colors is a change of basis within each \(B_F\). In the new bases, the last \(q-a\) covectors are the same for all \(F\): every evaluation by \(v\) gives a constant in each of those colors. These common covectors, together with all first \(a\) covectors over the \(k\) faces, are linearly independent, since their evaluations can be prescribed arbitrarily by the preceding description of \(\mathcal B\). Thus the common intersection of the \(B_F\) has dimension exactly \(q-a\) (there are at least two faces). Modulo that intersection their images are in direct sum.

These conclusions descend to the given field. Indeed the dimension of \(B_*=\bigcap_F B_F\) is preserved on extension, as the intersection is the kernel of the combined quotient maps. Over the original field choose any complements \(D_F\) of \(B_*\) in \(B_F\), of dimension \(a\). They span with \(B_*\) a space of dimension
\[
 h=q+(k-1)a=(q-a)+ka,
\]
so the sum is direct. Choose a final complement of dimension \(n-h=p\) to obtain a basis of \(V^*\) adapted to these spaces, all over the original field.

Use this basis as coordinate functionals on \(V\). By (8), in each coordinate from \(B_*\) every face test must vanish. The empty face and singletons then force all \(d+1\) scalars of that coordinate to vanish. For each coordinate from \(D_F\), precisely the equation of the \(F\)-anchor is imposed. The final \(p\) coordinates are unrestricted. There are no other constraints, because these equations span the annihilator \(E\) in (8). This gives the stated direct product, with \(n-p-ka=q-a\) zero slots and \(M-p=h-q=(k-1)a\).

Conversely, in the displayed normal form each test has rank \(p+(k-1)a\), and the output has rank \(dp+dka\) while the joint rank exceeds it by \(p\). With \(\lambda=d/(k-1)\) this gives equality in (2), completing Theorem 2. \(\square\)

## 6. What this rules out

Direct sums of linear pencils, including independent scalar anchors on arbitrary affine slices, are still linear pencils. Neither such mixtures nor more general coupled linear coordinates improve the lower construction in §4. For rational matrices the rank interpretation also applies to the leading logarithmic coefficients of large integer-box inputs: for any fixed rational matrix of rank \(r\) on independent uniforms in \(\{0,\ldots,N-1\}\), the entropy of the image is \(r\log N+O(1)\). For the lower bound condition on all but \(r\) independent columns; for the upper bound clear denominators and count the possibilities in \(r\) independent rows. This interpretation concerns the leading coefficients, not uniform estimates on finer entropy differences. Any improvement over \(d+\lambda\) in the full entropy problem would need information not captured by those linear ranks.

[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[S]: https://github.com/blakestone-x/math/blob/5ab2099245d61378fe33fbf6fb38b5668bf123a3/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494/theorem.md
