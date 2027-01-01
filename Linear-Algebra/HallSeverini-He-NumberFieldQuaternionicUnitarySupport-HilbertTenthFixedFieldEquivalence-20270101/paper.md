# Exact unitary support over real, complex and quaternionic number algebras: a uniform arithmetic decision classification

Blake Stone — 1 January 2027

## 1. Statement

Fix a number field \(F\) embedded in \(\mathbb R\). It need not be totally real: only the specified embedding is required to be real. Consider any one of the following fixed scalar algebras \(D\), with its indicated involution:

* \(D=F\), with the identity involution;
* \(D\) a conjugation-stable nonreal quadratic extension of \(F\) embedded in \(\mathbb C\), with ordinary complex conjugation and fixed field exactly \(F\);
* \(D=(a,b)_F\), a quaternion algebra with \(a,b\in F\) both strictly negative at the specified real embedding, with canonical quaternionic conjugation. Thus \(D\) is a division algebra and embeds into Hamilton's quaternions at that embedding.

In each case write \(x\mapsto\bar x\) for the involution, \(A^*=\bar A^T\), and use right vector spaces over \(D\). The fixed elements of the involution are precisely \(F\), and \(\bar x x=x\bar x\in F\) is positive at the specified real embedding for \(x\ne0\). The third case includes rational Hamilton quaternions; the second includes the Gaussian rationals.

Given an explicit binary square pattern \(P\), let \({\rm USupp}(D)\) ask whether there exists a matrix \(U\) over \(D\) with \(U^*U=I\) and exactly that nonzero support. The size of \(U\) is part of the input. No approximation, entry magnitudes or rank constraints are specified independently of the binary support.

Let \({\rm H10}(F)\) be rational-integer-coefficient polynomial feasibility over \(F\), with arbitrarily many variables. Equivalently one may permit coefficients in the fixed field \(F\) encoded by rational coordinates in a fixed basis; the equivalence between these two conventions is included below.

**Theorem 1.** For each fixed algebra \(D\) as above, \({\rm USupp}(D)\) is polynomial-time many-one equivalent to \({\rm H10}(F)\). The hardness reduction has the following simultaneous promises on every output:

* it admits an exact real orthogonal realization (hence also complex and quaternionic unitary realizations);
* it is fully indecomposable and any two distinct rows, and any two distinct columns, share a star;
* it is obtained by a fixed three-coordinate selective Hermitian-orthogonality encoding and a witness-independent dense orthonormal completion pattern.

The same polynomial-time equivalence holds for self-adjoint unitary matrices over \(D\), even when an exact real symmetric orthogonal realization with diagonal and trace zero is promised.

More generally a single construction of a pattern from an integer polynomial \(f\) and any fixed positive integer \(p\) that is not a square in \(F\) works over all such algebras with fixed elements \(F\); the same pattern admits an exact \(D\)-unitary realization precisely when \(f\) has an \(F\)-zero.

The theorem itself is unconditional. Theorem 3 also gives full quaternionic support existential-real completeness and complex support existential-real hardness even promised quaternionic feasibility, unconditionally.

For the computability consequences, Bhargava and Burungale [6, Theorem A, Corollary 1.1] and Jaswal and Ryan [7, Theorems A–C] recently report Diophantine definitions of the integers in number fields. The totally real case is proved there without the announced abc result; the general number-field argument uses the reported OpenAI number-field abc theorem. Taking these stated number-theoretic antecedents, Theorem 1 therefore gives recursive-enumerability completeness under computable many-one reductions for the unitary support problem over every one of the above scalar algebras, with the same real-feasible promise. We have not independently verified those arithmetic antecedents. For \(F=\mathbb Q\), the separate reported OpenAI October 6 rational-Hilbert-tenth result [8, Theorem 1.1 and Corollary 7.1] suffices already to conclude undecidability and Turing degree \(0'\); it is only a Turing-degree conclusion from that source alone.

The zero-pattern distinctions among rational, real, complex and quaternionic unitary/orthogonal matrices were studied by Đoković, Severini and Szőllősi [1] and Hall and Severini [2], who explicitly ask recognition complexity in the latter paper. He [3] proves the real and complex support decisions existential-real complete, even real hardness with guaranteed complex feasibility, and gives arithmetic in three coordinates with a predetermined square completion. Eriksson [4] independently studies field separations and real recognition complexity via rank embeddings. We do not reassert any first result about those ordinary real or complex decisions or the existence of separating support patterns. The rational case of the present arithmetic classification was established in the companion [5]. The new scope here is the entire stated real-number-field, conjugation-stable complex-number-field and definite quaternion-number-algebra family, with reduction to the **fixed field of the involution**, even for noncommutative quaternion coefficients.

## 2. Preliminary algebra

For \(D=F\) everything is commutative. Any conjugation-stable nonreal number field \(K\subset\mathbb C\) can be included as the second case: putting \(F=K\cap\mathbb R\), choose \(u=z-\bar z\ne0\) for a nonreal \(z\in K\). Then \(\bar u=-u\) and \(u^2=-c\) with \(c\in F\) strictly positive at the specified embedding. Every \(x\in K\) has the decomposition
\[
x=(x+\bar x)/2+u\,((x-\bar x)/(2u)),
\]
with both coefficients in \(F\). Thus \(K=F+uF\), a quadratic extension, even when \(F\) is not totally real. We make no claim about a nonreal number field not closed under its specified complex conjugation.

For the quaternion algebra \(D=(a,b)_F\) we can fix generators \(i,j\) with \(i^2=a,j^2=b,ij=-ji\), so \(D\) has \(F\)-basis \(1,i,j,ij\). At the chosen real embedding, send \(i\) to \(\sqrt{-a}\,I\) and \(j\) to \(\sqrt{-b}\,J\) in Hamilton's quaternions. Their multiplication relations and linear independence show this is an injective \(F\)-algebra embedding. The canonical conjugation negates the three imaginary coordinates, and the norm \(\bar x x\) is strictly positive at that embedding for \(x\ne0\). The inverse \(x^{-1}=\bar x/(\bar x x)\) exists in \(D\), proving the division-algebra assertion. In both nonreal cases the elements fixed by conjugation are exactly \(F\), not just those commuting with other algebra elements. For a commutative complex field, that fixed-element statement, rather than the center of the field, is what we use.

For column vectors \(v,w\in D^n\), use the Hermitian inner product \(v^*w\), right linear in the second argument, and \(v^*v\in F\). At the selected embedding this is positive definite. The standard identities \( (AB)^*=B^*A^*\) and \((v\lambda)^*w=\bar\lambda(v^*w)\) hold also for quaternionic multiplication, so orthogonality and nonorthogonality of projective right lines are independent of nonzero scalar choices.

These algebras have fixed finite dimensions over \(F\); multiplication, addition and involution in their fixed \(F\)-bases are all given by polynomial formulas with coefficients in \(F\). We exploit this in the inverse reduction.

## 3. Selective Hermitian orthogonality in three right coordinates

A selective system consists of finitely many named nonzero columns in \(D^3\), with certain distinct pairs constrained orthogonal and others constrained nonorthogonal. Unselected pairs are free. We will additionally require all three ambient entries of every named column to be nonzero. This last support convention is harmless: after any realization of the selective constraints, one may apply a common real rational orthogonal \(3\times3\) matrix \(R\), regarded also as a unitary matrix over \(D\), to ensure all entries nonzero.

Here is the argument including noncommutative entries. The map sending a row of real weights \(r=(r_1,r_2,r_3)\) to \(\sum r_\ell v_\ell\), with \(v_\ell\in D\), is a nonzero real vector-valued linear map for a fixed nonzero column. Its zero set on the real unit sphere has empty interior. Finitely many such row and column constraints therefore admit a generic real orthogonal matrix avoiding all their zeros. The set of good orthogonal matrices is open. Real rational orthogonal matrices are dense in the real orthogonal group: every real orthogonal matrix is a product of real reflections, each approximable by rational reflections \(I-2ww^T/(w^Tw)\) with nonzero rational normals. Thus the common change can be chosen rational, preserves the actual coefficients in \(D\), and preserves every required inner product exactly. This works as well for the real witnesses needed below.

### 3.1. Projective incidence over a division ring

A projective point is a one-dimensional right subspace of \(D^3\), represented by a nonzero column \(v\). A projective line is the right kernel of a nonzero row linear form \(\ell\) (its dimension is two). Store a line as the normal column \(\ell^*\), so incidence of a point column \(v\) to this line is exactly \(\ell v=0\), an allowed orthogonality constraint. Nonincidence is the allowed nonorthogonality constraint. Replacing the point by \(v\lambda\), \(\lambda\ne0\), or the line normal by any right-scaled version, preserves incidence and nonincidence. Any line can be represented this way, because every row is the adjoint of a column.

Two independent point right lines have a unique joining projective line (their two-dimensional right span), and two distinct projective lines have a unique intersecting projective point (their common kernel). These statements follow from Gaussian elimination over a division ring, or the dimension formula for finite-dimensional right modules. All constructions below amount to requiring incidences of fresh names to define these joins and intersections; we explicitly verify that the defining points/lines are distinct for all allowed values. We do not prescribe a coordinate algebraic formula in the output pattern; only the incidence and orthogonality constraints are specified.

Introduce frame points \(O,X_\infty,Y_\infty\), pairwise orthogonal. Their actual nonzero vectors are independent: taking inner product with each of the orthogonal vectors in a putative linear dependence gives its coefficient zero, since the squared norm is invertible. Introduce the lines \(\ell_x=OX_\infty,\ell_y=OY_\infty,\ell_\infty=X_\infty Y_\infty\), and a frame point \(F_0\) nonincident to all three lines. Hence the three coordinates of \(F_0\) in the independent right basis are nonzero. Multiplying each basis vector on its right by the corresponding nonzero coefficient of \(F_0\) gives a new right basis in which
\[
O=(0,0,1),\quad X_\infty=(1,0,0),\quad
Y_\infty=(0,1,0),\quad F_0=(1,1,1).                         \tag{1}
\]
The rescaled actual basis remains orthogonal; write its squared norms as \(h_X,h_Y,h_O\in F\setminus\{0\}\). They are positive at the selected embedding. Its Hermitian Gram matrix is \(\operatorname{diag}(h_X,h_Y,h_O)\), with central coefficients. We use this specific rescaling when imposing additional Hermitian constraints later.

The projective computations in these coordinates are valid also for quaternion values, because all coordinate changes are isomorphisms of right modules and dual incidence uses row multiplication on the left. In particular the ordinary joins define
\[
U=(F_0Y_\infty)\cap\ell_x=(1,0,1),\qquad
V=(F_0X_\infty)\cap\ell_y=(0,1,1),\qquad
D_\infty=(UV)\cap\ell_\infty=(1,-1,0).                       \tag{2}
\]
For example \(F_0\alpha+Y_\infty\beta\) has coordinates \((\alpha,\alpha+\beta,\alpha)\); at the intersection with \(\ell_x\) we have \(\beta=-\alpha\), giving exactly \(U\). The other unit point follows identically, and \(U\alpha+V\beta\) has coordinates \((\alpha,\beta,\alpha+\beta)\), whose last coordinate vanishes only when \(\beta=-\alpha\). The frame incidence/nonincidence guarantees each of these is a genuine join and intersection of distinct subspaces.

A scalar \(t\in D\) is represented by a point name \(T\) incident to \(\ell_x\) and nonincident to \(\ell_\infty\). Its coordinate column has the unique normalized form \((t,0,1)\): if its last coordinate is \(c\ne0\), multiply on the right by \(c^{-1}\). The scalar may be zero; the normalized zero point is \(O\). Distinct names are allowed to coincide as projective points. Every scalar name is explicitly required finite by the nonincidence condition.

### 3.2. Zero-safe arithmetic

Write \((x,y)\) for the normalized finite point \((x,y,1)\). A vertical line through such a point joins it to \(Y_\infty\); its finite points have first coordinate \(x\). Indeed \((x,y,1)\alpha+(0,1,0)\beta\), normalized on the right when \(\alpha\ne0\), has first coordinate \(x\) and second \(y+\beta\alpha^{-1}\). A horizontal line similarly fixes its second coordinate. All such joins are genuine as a finite point is distinct from each infinite point; a vertical and horizontal line cannot coincide since their unique infinite points are distinct.

The diagonal transfer sends \((t,0)\) to \((0,t)\) by joining to \(D_\infty\) and intersecting with \(\ell_y\): its normalized finite points have coordinates \((t+\gamma,-\gamma)\), \(\gamma\in D\). The line is not \(\ell_y\) because \(D_\infty\ne Y_\infty\). The reverse transfer from \((0,t)\) to \((t,0)\) uses the same infinite direction.

For **addition**, from scalar inputs \((t,0),(s,0)\) form the corner \((t,s)\) by the vertical and horizontal construction. Join it to \(D_\infty\); its normalized finite points are \((t+\gamma,s-\gamma)\). Intersect with \(\ell_x\), getting exactly \((t+s,0)\).

For **ordered multiplication**, form \((1,s)\) from the unit vertical line and the horizontal line through \((0,s)\). Join it to \(O\). In normalized coordinates the points of this join are
\[
(1,s,1)\beta+(0,0,1)\alpha=(\beta,s\beta,\alpha+\beta),
\]
so its finite points are precisely \((x,sx)\). It is not vertical because the two defining finite points differ in first coordinate. Intersect it with the vertical line through \(T=(t,0)\), giving \((t,st)\). Horizontal projection to \(\ell_y\) gives \((0,st)\), and diagonal transfer returns \((st,0)\). In particular the multiplication order is as stated in the noncommutative case. Either order can be selected by exchanging inputs.

For **equality**, constrain two scalar names to lie on a fresh line through \(Y_\infty\). This line is vertical and meets the scalar axis \(\ell_x\) in exactly one point; the two scalar values are equal.

All lines in these constructions are straight projective right subspaces, so the displayed solutions verify independently that there is never a false join/intersection degeneracy, even when one or both scalar inputs are zero or when named scalar points coincide with earlier points. For every arithmetic gate, a bounded number of named points/lines and selected pair incidences suffice. The output of the final construction may be equated to a specified scalar name using the equality gadget. No normalization over the Euclidean norm has been used in the arithmetic construction.

### 3.3. Force arithmetic variables to lie in the fixed field

Incidence alone would allow scalar arithmetic over \(D\). In the nonreal cases this could create false solutions not in \(F\), and in the quaternion case it could introduce spurious noncommuting gate values. The following short metric gadget prevents both.

Introduce a scalar point \(Q=(q,0,1)\) with its actual column required orthogonal to the unit scalar point \(U=(1,0,1)\). In the frame (1), the metric has the central positive coefficients \(h_X,h_Y,h_O\), so
\[
0=U^*Q=h_X q+h_O,\qquad q=-h_O/h_X\in F\setminus\{0\}.       \tag{3}
\]
These equalities refer to the particular normalized representatives; right scalings of the actual point columns do not alter the vanishing of the inner product. The scalar \(Q\) is finite and uniquely specified by the scalar-axis and orthogonality constraints.

For a scalar name \(T=(t,0,1)\), introduce a finite scalar name \(S=(s,0,1)\), impose the ordered product constraint \(st=q\) using §3.2, and additionally require the actual \(T,S\) point columns orthogonal. This gives
\[
st=q,\qquad h_X\bar t s+h_O=0,
\quad\text{hence}\quad \bar t s=q.                          \tag{4}
\]
Since \(q\) is central and nonzero, both \(s,t\) are invertible. From \(st=q\) we obtain \(s=q t^{-1}\). Consequently \(ts=t q t^{-1}=q\). Comparing this equality to \(\bar t s=q\) and multiplying on the right by \(s^{-1}\) gives \(\bar t=t\). In every case under consideration this means exactly \(t\in F\). Conversely for any \(t\in F\setminus\{0\}\) the assignment \(s=q/t\) satisfies both constraints and has all projective points finite. We have proved an exact test for a nonzero scalar in the fixed field.

To test an arbitrary input scalar \(x\), including zero, introduce two fresh nonzero-tested names \(r,s\), and impose \(x+s=r\). Every \(x\in F\) admits such a decomposition: choose \(s\in F\setminus\{0,-x\}\) and \(r=x+s\), both nonzero. Conversely such test realizations force \(r,s\in F\), hence \(x=r-s\in F\). All remaining circuit scalars will be computed from the input scalars and the constants \(0,1\) by additions and multiplications, so they automatically lie in \(F\) and commute. No test of general intermediate values, or division of a zero scalar, is necessary.

This metric condition is related to He's already published real-wire enforcement in [3, §3]; it is not claimed as the first use of a three-coordinate metric test over complex numbers. The above gadget works literally over a quaternion division ring, without replacing its multiplication by a commutative arithmetic before testing the inputs, and does not require a separate equal-scale calibration of the two axes.

### 3.4. Integer polynomials, fixed nonsquare, real witness

Take an integer-coefficient polynomial \(f\), with any finite number of variables. Build a polynomial-size addition/multiplication circuit using constants \(0,1\) (binary integer constants by doubling, binary exponents by repeated squaring, negative values by the equation \(x+(-x)=0\)). Let \(p>0\) be a fixed integer not a square in \(F\), for example a rational prime not dividing the discriminant of \(F\); if its square root lay in \(F\), its ramification in the quadratic subfield would force ramification in \(F\). Alternatively the finitely many quadratic subfields of \(F\) cannot contain square roots of all primes. The choice is independent of the input \(f\).

Introduce one more scalar variable \(w\). Encode
\[
(w^2-p)f(x_1,\ldots,x_r)=0                                  \tag{5}
\]
by the circuit just described and final equality to zero. Apply the fixed-field test of §3.3 to each original input scalar and to \(w\). We may even apply it when \(D=F\) so that the same pattern-generating construction is used for the entire family.

Every realization over \(D\) decodes by the projective arithmetic and metric tests to an \(F\)-assignment satisfying (5). Since \(p\) is not a square in \(F\), the first factor cannot vanish, so \(f=0\) holds. Conversely an \(F\)-zero of \(f\), with any \(F\)-value of \(w\) (say zero), gives an \(F\)-witness for the circuit and all the metric tests. For the latter, choose the standard frame and hence \(h_X=h_Y=h_O=1,q=-1\); decompose each tested value into a difference of nonzero \(F\)-values and choose its companion as in (4). Use the explicitly given projective joins and their actual dual normals to realize the constraints. The frame and all coordinates may be taken in \(F\), so this is also a valid \(D\)-witness.

Finally, every output selective system has a real witness, regardless of the original polynomial. Choose \(w=\sqrt p\in\mathbb R\) and all other variables zero; (5) holds and the real arithmetic and metric tests are feasible just as above. All such computations are polynomial equations and no nonzero-wire assumption is imposed on the intermediate values. Thus this real bypass is valid even for constants, zero gates, or polynomials with no zero in any field in question. As in [3, §4] a bypass factor supplies a positive answer over the larger scalar universe while preserving the smaller-field problem; here it is a nonsquare in the fixed number field with a real square root.

The system constructed in this way, denoted \(\mathcal S_f\), has polynomially many names and selected constraints, and
\[
\begin{split}
 \mathcal S_f\text{ is realizable in }D^3
 &\quad\Longleftrightarrow\quad f\text{ has a zero in }F,\\
 \mathcal S_f\text{ is realizable in }\mathbb R^3
 &\quad\text{for every } f.                                 \tag{6}
\end{split}
\]
The all-three-nonzero ambient support convention follows by the common rational orthogonal change at the start of §3, without affecting the actual relative frame or any metric test.

## 4. Fixed-support completion over all stated algebras

Let a selective system have \(m\ge1\) named columns, \(b\) selected nonorthogonal pairs and \(u\) unconstrained pairs. Form a binary square pattern of order \(N=3+b+2u+4m\) by specifying:

1. all stars in the first three rows of the first \(m\) named columns;
2. for each nonorthogonal pair, one new row with stars at exactly that pair of names;
3. for each unconstrained pair, two new rows with stars at exactly that pair of names on both rows;
4. four private new rows per name, each with its only named-column star at that name;
5. every entry of every remaining \(N-m\) column a star.

Unspecified positions in the named columns are blank. This pattern is computed from the selected system alone, before any scalar witness is known. The real/complex completion in [3] has the same type of pair rows, with two private rows and ordinary real/complex norm normalization. The rational companion [5] replaces the latter using four squares and a rational orthogonal complement. We now verify the arithmetic completion over all the selected scalar algebras, including noncommutative ones.

**Lemma 2.** The pattern just constructed has a \(D\)-unitary realization if and only if the selective system is realizable over \(D\). For real realizations the analogous equivalence holds.

*Proof.* In a unitary realization, restrict the first \(m\) columns to the three core rows. Any selected orthogonal pair shares no other rows, so its core inner product vanishes. Any selected nonorthogonal pair shares exactly one other row, with nonzero entries; the product of the conjugate of the first and the second entry is nonzero in a division ring. Since the total inner product vanishes, the core inner product is nonzero. The required selective conditions are therefore recovered, even with noncommuting scalar entries.

Conversely start from a selective realization \(v_1,\ldots,v_m\). For a pair of named columns \(i<j\), let \(c=v_i^*v_j\). If the pair is required nonorthogonal, fill its unique pair row with \(1,-c\) in columns \(i,j\). If free, put \(1,1\) in column \(i\) on its two pair rows and \(d,-c-d\) in column \(j\) there, for \(d\ne0,-c\). This is possible because \(D\) contains the infinite field \(\mathbb Q\). In both cases the added inner products are exactly \(-c\), because the first factors are \(1\). Each added row affects only its own pair. Required orthogonal pairs need no pair-row correction. Hence the current named columns are pairwise orthogonal.

### 4.1. Arithmetic norm filling

Their current squared norms \(S_j=v_j^*v_j\) (after adding pair rows) lie in \(F\) and are positive at the selected real embedding. At another real embedding of \(F\) they need not be positive: a quaternion algebra may split there, or the chosen nonreal quadratic algebra may have a real embedding above that place. We do not assume positivity of \(S_j\) at any other embedding. Instead choose a sufficiently small positive rational \(\lambda_j\) so that
\[
D_j=1-\lambda_j^2 S_j
\]
is **totally positive** in \(F\), meaning positive at every real embedding of \(F\). Such a rational scale exists, since the field has finitely many real embeddings and the finitely many real values \(\sigma(S_j)\) are bounded; for instance ensure \(|\lambda_j^2\sigma(S_j)|<1/2\) at all of them. The nonreal embeddings impose no order or positivity condition and play no role in total positivity. Multiply column \(j\) by the central rational \(\lambda_j\), preserving pairwise orthogonality and all required stars.

The classical four-squares theorem for number fields says that every totally positive element of a number field is a sum of four squares of elements of that field (Siegel 1921; see [9]). For reference it also follows from the Hasse–Minkowski theorem applied to the five-dimensional form
\[
X_1^2+X_2^2+X_3^2+X_4^2-D_j X_5^2 .
\]
At each real place the form is indefinite by total positivity, at a complex place isotropic, and at every nonarchimedean completion of the number field a quadratic form of dimension five is isotropic by the local dimension bound (including dyadic places). Hence there is a nonzero global isotropic vector. Its last coordinate cannot vanish: in the selected real embedding a sum of four real squares can vanish only when all four entries vanish. Dividing by that coordinate gives the claimed representation.

Choose this sum-of-four-squares representation of \(D_j\) in \(F\). It is a nonzero real vector at the selected embedding. A generic rational orthogonal rotation in four dimensions, using real rational density as in §3, makes all four coordinates nonzero, preserves the exact sum of squares in \(F\), and keeps the entries in \(F\). Insert these four nonzero values in the four private rows of column \(j\). Because different columns have disjoint private rows, the named columns have now become exact orthonormal columns over \(D\), without any division by possibly missing square roots and without losing stars. For ordinary real realizations the same conclusion follows directly by putting four equal positive entries with squared sum \(D_j\), where only positivity in \(\mathbb R\) is needed.

### 4.2. A right-module Householder completion

We provide an explicit completion of a unit vector over \(D\). Let \(v\in D^k\) with \(v^*v=1\), and \(e=(1,0,\ldots,0)^T\). If \(v=e\), use the identity. Otherwise \(v_1\ne1\): if \(v_1=1\), the positive-definite norm at the chosen embedding forces all other entries zero. Set \(w=v-e\), \(\lambda=(1-v_1)^{-1}\), and
\[
H=I-w\lambda w^*.                                          \tag{7}
\]
The order of multiplication in (7) is part of the formula. Since \(w^*v=1-v_1\), we have \(Hv=e\). Also
\[
 w^*w=2-v_1-\bar v_1\in F,\qquad
 \lambda+\bar\lambda=\bar\lambda(w^*w)\lambda.               \tag{8}
\]
To verify the latter equality without commuting noncentral entries, write \(w^*w=(1-\bar v_1)+(1-v_1)\). The first summand gives \(\bar\lambda(1-\bar v_1)\lambda=\lambda\); the second gives \(\bar\lambda(1-v_1)\lambda=\bar\lambda\). Thus
\[
H^*H=I-w\big(\lambda+\bar\lambda-\bar\lambda(w^*w)\lambda\big)w^*=I .
\]
Over a division ring a square right-linear map with a left inverse is invertible, so this is a genuine unitary matrix, also \(HH^*=I\). All its entries remain in \(D\). This is a quaternion-compatible version of the usual rational orthogonal Householder step; no norm-dependent complex phase is introduced.

Inductively apply (7) to the first named column, then to the next column within the remaining coordinate right subspace, and so on. Orthogonality to the previous coordinate axes guarantees each next vector has zero in those coordinates. The resulting finite product of \(D\)-unitaries sends the named orthonormal family to the first \(m\) coordinate axes. Applying its inverse to the remaining axes supplies an actual orthonormal basis over \(D\) of the orthogonal complement of the span \(W\) of the named family. This argument works also in the ordinary real case.

### 4.3. Force dense completion columns without changing the field

No coordinate vector \(e_r\in D^N\) belongs to \(W\). Indeed a nonzero right-linear combination of named columns uses a nonzero coefficient on some column. All four private entries of that column remain nonzero in the combination, because other named columns have zeros in those rows, and multiplication by a nonzero right scalar in a division ring cannot make a nonzero entry zero. Thus the combination has at least four nonzero coordinates. It cannot be a coordinate vector.

Consequently every coordinate functional is nonzero on \(W^\perp\): the orthonormal families from §4.2 give the orthogonal direct sum \(D^N=W\oplus W^\perp\); if the \(r\)-coordinate vanished on \(W^\perp\), then \(e_r\) would be orthogonal to \(W^\perp\) and belong to \(W\). Express a fixed \(D\)-orthonormal basis of \(W^\perp\) as the columns of \(B\). For each row \(r\) at least one entry of that row of \(B\) is nonzero. Under a real orthogonal change \(R\) of the complement basis, the entry \((BR)_{rj}\) is a nonzero \(D\)-valued real linear expression in the \(j\)-th column of \(R\). Its zero set on the real unit sphere has empty interior, including when \(D\) is noncommutative. Hence the finitely many entry conditions admit a generic real orthogonal change \(R\) making all entries nonzero, and the set of such changes is open. Real rational orthogonal density supplies a rational orthogonal choice \(R\) in this set. As its entries are central rationals, \(BR\) remains a \(D\)-valued orthonormal complement with exactly the prescribed dense support. Dimension one causes no exception, since in that case each nontrivial row functional is automatically nonzero on either unit basis vector. 

Together the named columns and this complement form a square \(D\)-unitary matrix with precisely the specified support. The generic change is an existence argument, not a computation from the unknown witness; the binary pattern itself was fixed before any realization. The converse has already been proved. \(\square\)

## 5. Polynomial reductions and promises

Apply Lemma 2 to \(\mathcal S_f\) from (6). For a fixed field and algebra the nonsquare \(p\) is a fixed circuit constant. The number of arithmetic gates and selected names is polynomial in the input encoding length. The construction adds at most \(2\binom m2\) pair rows and \(4m\) private rows, so \(N=O(m^2)\); writing all \(N^2\) bits takes polynomial time. None of the existence choices of field vectors, four-square representations or Householder completions is made by the reduction algorithm.

By (6) and the lemma, \(f\) has an \(F\)-zero if and only if the output pattern has a \(D\)-unitary realization. The same lemma applied to the real witness from (6) shows that all outputs admit real orthogonal realizations.

All named columns share the three core rows, and there is at least one dense completion column. Thus every pair of distinct columns intersects in at least one star, including pairs involving dense columns; every pair of rows similarly intersects in a dense column. The patterns are fully indecomposable as well. To see this use the guaranteed real orthogonal realization. Any nonempty proper subset of columns \(J\) must have at least \(|J|\) rows in its union of supports, by independence. If equality held, those columns would span the whole coordinate subspace of their union of supports and all columns outside \(J\) would vanish there. A dense column could not belong to \(J\), because its support is all \(N>|J|\) rows, so a dense column outside \(J\) would vanish on a nonempty row set, impossible. This establishes the strict Hall condition for full indecomposability.

### 5.1. The reverse polynomial-time reduction

In a fixed \(F\)-basis of \(D\), introduce coordinate variables in \(F\) for every star of a given binary pattern, assigning zero to blanks. The equations \(U^*U=I\), expanded in this fixed basis, are polynomial equations over \(F\) of degree at most two in the coordinates. At each star \(x\), impose the equation
\[
(\bar x x)\,z=1                                             \tag{9}
\]
with a fresh scalar variable \(z\in F\). The norm is a quadratic polynomial over \(F\), and (9) is exactly the nonzero condition because the norm is positive at the selected real embedding for every nonzero \(x\in D\). No sign ambiguity at another embedding affects this equivalence. The number of variables and monomials is polynomial in the explicit binary pattern size, as the algebra has fixed finite \(F\)-dimension.

These are polynomial equations **with coefficients in \(F\)**. We now show how to replace all those coefficients by integer coefficients, and hence respect the input convention of \({\rm H10}(F)\). The same argument also shows the equivalence if arbitrary \(F\)-coefficients, represented in a fixed rational basis, are permitted in the original Hilbert-tenth input.

Fix a primitive element \(\theta\) for \(F/\mathbb Q\). Its irreducible polynomial \(m_\theta(Y)\in\mathbb Q[Y]\), of degree \([F:\mathbb Q]\), and the rational coordinate expressions of all fixed basis elements in powers of \(\theta\) may be precomputed for the fixed field. Write every coefficient as a polynomial of degree less than \([F:\mathbb Q]\) in \(\theta\) with rational coefficients. Introduce a new variable \(\eta\) constrained by \(m_\theta(\eta)=0\), replace each coefficient expression in \(\theta\) by the same expression in \(\eta\), and clear nonzero rational denominators in each equation, including the minimal polynomial equation.

If the original system is solvable over \(F\), choose \(\eta=\theta\). Conversely if the new system has a solution with some root \(\eta\in F\) of \(m_\theta\), the degree of \(\eta\) over \(\mathbb Q\) is exactly \([F:\mathbb Q]\) by irreducibility, so \(\mathbb Q(\eta)=F\). The map \(\theta\mapsto\eta\) therefore defines a \(\mathbb Q\)-automorphism \(\sigma\) of \(F\). Applying \(\sigma^{-1}\) to all other solution coordinates gives a solution of the original coefficient system. Ordered-real properties are not used in this conjugacy argument. In particular if an automorphism changes the signs of structure constants \(a,b\) at the particular real embedding, it changes all the coefficient equations and their solutions consistently; we apply its inverse before interpreting a solution as an actual matrix over the original \(D\). No unwanted ambiguity about which embedded algebra is being decided remains.

The field is fixed, so these expansions and denominator clearing have polynomial bit cost. For sparse input polynomials over \(F\), each coefficient expands into a fixed bounded number of rational terms; denominators can be cleared by a product whose bit length is bounded by the sum of their input bit lengths. Finally, since \(F\subset\mathbb R\) in the selected embedding, a finite system of integer-coefficient polynomial equations \(g_j=0\) is equivalent over \(F\) to the single equation \(\sum_j g_j^2=0\). The expansion has at most polynomially many monomial occurrences. This yields a polynomial-time many-one reduction to \({\rm H10}(F)\) with integer coefficients. In particular the conjugation involution on \(D\) has been encoded by its fixed \(F\)-linear operation in this basis, not by an unquantified analytic positivity predicate.

Together with the forward reduction this proves Theorem 1.

### 5.2. Hermitian support with zero trace

For a square pattern \(P\), use the block pattern
\[
\widehat P=\begin{pmatrix}0&P\\ P^T&0\end{pmatrix}.
\]
Every self-adjoint matrix over \(D\) of this support is
\[
S=\begin{pmatrix}0&A\\ A^*&0\end{pmatrix}
\]
for some \(A\) of exact support \(P\). Its unitarity is \(S^2=I\), exactly \(AA^*=A^*A=I\); for square matrices over a division ring these are equivalent to unitarity of \(A\). Conversely a \(D\)-unitary realization gives such a self-adjoint unitary matrix. The doubling has zero diagonal and zero trace in the ordinary sum-of-diagonal-entries sense (hence no quaternion trace convention matters). If the original has a real orthogonal realization, the doubling has an exact real symmetric orthogonal realization. The upper reduction simply adds self-adjointness to the coordinate equations. We do not claim full indecomposability for this doubled pattern.


### 5.3. Ordinary complex and quaternionic support with a quaternionic bypass

**Theorem 3.** Exact unitary support recognition over the full Hamilton quaternions \(\mathbb H\) is \(\exists\mathbb R\)-complete. Complex unitary support recognition remains \(\exists\mathbb R\)-hard even promised quaternionic feasibility. More strongly, that reduction outputs only patterns either (yes) exactly real orthogonally realizable, or (no) quaternionically unitary realizable but not complex unitary realizable. All outputs of both reductions are fully indecomposable with pairwise row and column intersections.

*Proof.* Real solvability of integer polynomials represented by polynomial-size arithmetic circuits is \(\exists\mathbb R\)-complete. Indeed, put an existential formula into negation normal form; encode \(f\ne0,f\ge0,f>0\) respectively by \(fy=1,f=y^2,fy^2=1\) with fresh auxiliary variables, and combine conjunctions by sums of squares, disjunctions by products. Keep arithmetic circuits with named gate outputs to avoid expansion. This is also the input normalization of [3, §2].

For full quaternionic recognition, take the real-feasibility instance \(f=0\). Run §3 over \(\mathbb H\), with initial inputs (including auxiliary normalization witnesses) forced self-conjugate by (3)–(4), but omit the nonsquare bypass (5). Fixed elements of quaternion conjugation are exactly \(\mathbb R\), so every quaternionic realization gives a genuine real zero of \(f\). Conversely a real zero gives the real selective realization. The construction of Lemma 2 applies over full \(\mathbb H\): pair correction, the right-module Householder and generic dense complement are literal identities, and the four private entries with residual squared norm \(D_j>0\) can now be chosen as \(\sqrt{D_j}/2\), real and nonzero. Thus the output has a quaternionic realization iff \(f=0\) has a real zero. Membership in \(\exists\mathbb R\) follows by introducing four real coordinates per quaternionic star, expanding \(U^*U=I\) into its four components via the fixed multiplication table, and requiring each star's squared norm strictly positive. This is a polynomial-size existential formula. Complex membership is identical with two real coordinates.

For the stronger complex hardness, again test every original input scalar self-conjugate, but introduce two fresh scalar names \(u,v\) **without** the self-conjugacy tests. In place of \(f=0\) impose
\[
 \bigl(1+(uv-vu)^2\bigr)f(x)=0 .                             \tag{10}
\]
Compute both ordered products \(uv,vu\) by the multiplication gadget of §3.2 with the inputs exchanged as appropriate, subtract via an addition/equality to zero, and compute the square and final product. All intermediate values are finite and permitted to be zero. In particular we do not require the bypass factor nonzero. The original \(f\)-input tests enforce self-conjugacy of its variables and auxiliary witnesses over both \(\mathbb C\) and \(\mathbb H\).

Over \(\mathbb C\) the commutator vanishes, so (10) is exactly \(f=0\) with real inputs. Conversely a real zero gives a real witness (choose \(u=v=0\)). Over \(\mathbb H\) choose \(u=i,\ v=j/2\), with \(ij=k=-ji\). Then \(uv-vu=k\) and \(k^2=-1\), so the factor is zero. Any assignment of real inputs, for example all zero, gives a quaternionic witness to (10), including its fixed-field tests (use differences of nonzero reals). All projective operations are the ordered, zero-safe constructions in §3. Completing by Lemma 2 over the full scalar algebras as just described gives the promised dichotomy.

Both reductions have polynomial output size by the same gate and pair-row counts as §5. Every pattern has a dense column and every named column shares the three core rows. For full indecomposability, a proper nonempty column subset containing a dense column has union of supports of size \(N\), strictly larger than the subset; a subset consisting solely of named columns has at least four distinct private rows per member, again strictly larger. This proves the strict Hall condition, even for a negative quaternionic instance. \(\square\)

Theorem 3 adds the next scalar-feasibility step after He's real-support hardness with guaranteed complex feasibility [3, Theorem 2]: complex hardness with guaranteed quaternionic feasibility. Its noncommutative bypass \(1+[u,v]^2\) uses commutative complex versus quaternionic arithmetic. Neither this result nor the quaternionic recognition classification uses any number-theoretic hypothesis.

## 6. Arithmetic consequences and exact scope

For a fixed \(F\) and \(D\), \({\rm USupp}(D)\) is recursively enumerable unconditionally: enumerate tuples of elements in the fixed rational-coordinate bases and exactly check the matrix and support identities. The same is true of \({\rm H10}(F)\). The reductions prove that their general computability classification, including their Turing and computable many-one degrees, is identical, and that the forward reduction produces only instances of exact real orthogonal feasibility.

Bhargava–Burungale [6, Theorem A, Corollary 1.1] report a Diophantine definition of \(\mathbb Z\) in any number field. For fields having a real embedding, their Corollary 1.1(2) explicitly provides one fixed integer-coefficient polynomial defining the integers with existential witnesses in the field. Thus, conditional on that reported arithmetic result, any integer polynomial equation can be reduced computably many-one to integer-coefficient polynomial solvability over \(F\): add a copy of the fixed defining equation to constrain each original variable to be integral, and take the sum of squares of those equations and the original polynomial. Realness at the selected embedding validates the sum-of-squares conjunction. By integer H10 recursive-enumerability completeness and the exhaustive enumeration upper bound, our promised support problem is therefore recursively-enumerable complete under computable many-one reductions. The self-adjoint version has the same classification. Jaswal–Ryan [7] supply the same reported antecedent, explicitly separating the totally real case (Theorem C) from the number-field abc implication (Theorem B).

For \(F\) totally real, those antecedent proofs claim no dependency on the announced abc result. For a real-embedded number field that is not totally real, their general proofs use the announced number-field abc inequality. This is why the computability consequence for that scope is conditional on the reported abc-based arithmetic theorem. Nothing in the support reductions uses abc, an arithmetic height bound, or a number-theoretic decision theorem. For Gaussian rational and rational quaternionic coefficients, \(F=\mathbb Q\), the independent reported OpenAI result [8] transfers already the undecidability and Turing degree \(0'\), separately from any integer-definability claim.

Theorem 1 is a classification for fixed finite number algebras embedded as described, not for infinite algebraic fields, unrestricted number algebras given as part of the input, algebras with zero divisors at the selected representation, or arbitrary involutions. In particular for a real-closed field the usual existential-real support problem is a different question. The reduction does not assert a positive result about the unknown witness size, an approximate realization algorithm, or hardness at fixed matrix order.

## References and attribution

[1] D. Ž. Đoković, S. Severini, F. Szőllősi, *Rational orthogonal versus real orthogonal*, Electronic Journal of Linear Algebra 18 (2009), 649–673; https://arxiv.org/abs/0903.2853. Exact field support comparison and Problem 5.4's real decision question.

[2] H. Tracy Hall and Simone Severini, *Locality for quantum systems on graphs depends on the number field*, J. Phys. A 46 (2013), 295301, https://arxiv.org/abs/1204.3681v2. Conclusions explicitly ask complexity of saturated Z-local unitary recognition and distinguish number fields including quaternions. Their field-separation mechanism and existential-real upper-bound observation are prior, not claimed here.

[3] Zixuan He, *Existential-real complexity of exact unitary and orthogonal support*, WRS-P009729-v1, https://worldresearchstate.com/research/papers/WRS-P009729/v/1/paper.pdf. Direct full text, Theorems 1 and 2 resolve ordinary complex and real support complexity. Section 2 and Lemma 1 use three-coordinate arithmetic and fixed-support completion; Section 3 enforces real scalar wires in complex data; Section 4 uses a complex-real bypass factor. These closely adjacent mechanisms are credited. Their conclusion does not classify arithmetic coefficient number fields or quaternion division algebras.

[4] Lluis Eriksson, *Disproof of the Djokovic-Severini-Szollosi Zero-Pattern Conjectures and ETR-Completeness of Orthogonal Support Realizability*, ARR-2026-7MT3EY1YZ28K497A v2, December 29, 2026, https://airr.science/papers/ARR-2026-7MT3EY1YZ28K497A/ARR-2026-7MT3EY1YZ28K497A-v2.pdf, Theorem 5 (real complexity including fully indecomposable real patterns); and December 23 antecedent ARR-2026-0YRXXZ1T8G8ZFTJM. Field-separation examples and real complexity via block rank embedding are prior, not claimed here.

[5] Blake Stone, *Rational orthogonal support is as hard as Hilbert's tenth problem over the rationals*, January 1, 2027. Companion, rational polynomial equivalence and real-feasible promise by four-square norm filling. Immutable https://github.com/blakestone-x/math/blob/8b882c8d43e8aa10a5cc853a97f63de14ef27e78/Linear-Algebra/DjokovicSeveriniSzollosi-HallHe-RationalOrthogonalSupport-HilbertTenthEquivalence-RealFeasiblePromise-20270101/paper.md. The present extension generalizes the coefficient-field mechanism and is proved independently here.

[6] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, arXiv:2612.08971v2, December 13, 2026, https://arxiv.org/pdf/2612.08971v2 . Actual p.2 Theorem A and Corollary 1.1(1),(2),(3); general proof uses announced OpenAI number-field abc, elementary transfer only here. Totally real proof stated independent of abc.

[7] Manvir Jaswal and Jack Ryan, *Hilbert's tenth problem over every number field*, Hexagon 2612.01489v2, December 16, 2026, https://hexagonmath.org/pdf/2612.01489v2 . Actual pp.2–3 Theorem A, Corollary 1.1, Theorem B (one abc exponent below \(3/2\)), Theorem C (totally real without abc).

[8] OpenAI, *Hilbert's tenth problem over the rational numbers*, October 6, 2026. Immutable https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf , Theorem 1.1 (p.3) and Corollary 7.1 (p.56). The latter explicitly states Turing degree \(0'\), not a many-one completeness claim from that version.

[9] C.-L. Siegel, 1921 four-squares theorem in number fields (every totally positive element is a sum of four field squares). A modern direct discussion is *A p-adic analogue of Siegel's theorem on sums of squares*, arXiv:1904.03466, https://arxiv.org/abs/1904.03466, introduction. The Hasse–Minkowski derivation using the standard local dimension bound is included above; the number-field four-squares theorem is classical, not claimed as new.

Scope gate: fresh exact source and semantic searches on quaternionic/number-field/Gaussian-rational exact-support recognition and Hilbert-tenth links, including raw WRS (14,045 entries) and AIRR (5,192 entries), found the previously credited real/complex complexity and field-separation work and unrelated quaternionic quantum applications, but no matching arithmetic reduction for these number algebras. The mathematical equivalence is unconditional; the stated undecidability consequences depend on the indicated recent arithmetic antecedents. The mathematical core and ordinary-scalar extension were reconstructed independently by both root and prior reviewers, including the right-projective ordered products, fixed-field metric tests, total-positivity four-square completion, quaternionic Householder, coefficient-conjugacy transfer and commutator bypass. A fresh direct check of Ganz (Hexagon 2612.00860v1), *The decidability frontier of Diophantine problems*, found related incidence geometry and rank-three partial matrix completion, not this exact unitary support classification. Current targeted search for quaternionic support returned algebraic quaternion-polynomial Nullstellensatz work, not the pattern decision. This is a scoped novelty screen, not absolute priority.
