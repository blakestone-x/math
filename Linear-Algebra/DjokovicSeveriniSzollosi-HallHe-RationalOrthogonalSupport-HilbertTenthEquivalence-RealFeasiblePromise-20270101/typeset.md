# Rational orthogonal support is as hard as Hilbert's tenth problem over the rationals

Blake Stone — 1 January 2027

## 1. Exact scope and theorem

For an explicitly given square binary matrix \(P\in\{0,1\}^{n\times n}\), ask whether a rational matrix \(Q\) exists such that \(Q^TQ=I_n\) and
\[
Q_{ij}\ne0\quad\Longleftrightarrow\quad P_{ij}=1.
\]
Denote this decision problem by \({\rm RO}_{\mathbb Q}\). The dimension is part of the input. The zero/nonzero conditions are exact; no tolerance, approximate realization, or specified absolute values are being used.

Let \({\rm H10}_{\mathbb Q}\) be the decision problem whose input is an integer polynomial in an arbitrary finite number of variables and whose yes-instances have a rational zero.

**Theorem 1.** The problems \({\rm RO}_{\mathbb Q}\) and \({\rm H10}_{\mathbb Q}\) are polynomial-time many-one equivalent. The hardness reduction has all of the following simultaneous promises, for *every* output, positive or negative:

1. The support has an exact real orthogonal realization, and hence also a unitary realization.
2. Every pair of distinct rows and every pair of distinct columns shares a nonzero position.
3. The pattern is fully indecomposable.
4. All its non-dense named columns have three common core rows, and every other column is prescribed dense.

In particular no decision algorithm for rational orthogonal support, even under these real-feasibility and combinatorial promises, exists if the reported negative resolution of Hilbert's tenth problem over \(\mathbb Q\) by OpenAI [4, Theorem 1.1] holds; moreover its Turing degree is then \(0'\), by [4, Corollary 7.1]. The equivalence itself is unconditional. It does not prove a negative answer to Hilbert's tenth problem independently.

**Corollary 2.** Rational *symmetric* orthogonal exact support recognition is also polynomial-time equivalent to \({\rm H10}_{\mathbb Q}\), even under the promise of an exact real symmetric orthogonal realization with zero diagonal and trace zero.

The historical context is the 2009 paper of Đoković, Severini and Szőllősi [1], whose basic questions compare exact supports over the rationals, reals and complex numbers. Hall and Severini [2] separated the fields and asked the complexity of recognizing saturated Z-local unitary support for arbitrary digraphs with loops allowed. The latter question, and the real orthogonal complexity question [1, Problem 5.4], have already been answered by He [3], Theorems 1 and 2: both are existential-real complete, and real hardness holds even under the promise of unitary feasibility and pairwise support intersections. He uses arithmetic in three coordinates and a fixed-support completion of orthogonal columns. The present manuscript does **not** claim these earlier real or complex classifications, nor first examples separating rational and real support. It treats the distinct arithmetic decision problem over \(\mathbb Q\), and gives hardness even when the real problem is promised positive.

The classical rational orthogonal density argument also appears in Hall–Li–Parnass–Rozložník, 2017, Theorem 4.10, https://doi.org/10.1515/spma-2017-0016 (full nonzero sign patterns); we do not claim rational density as new.

The main extra step is that real/complex normalization of a partially constructed orthogonal family, by division by its norm, does not in general preserve rationality. A separate completion argument is needed. We give one using four rational private coordinates per named column, and then impose the real-feasibility promise using a nonsquare with an actual real square root. A self-contained projective arithmetic construction, which allows zero-valued wires, is supplied to make both reductions effective without reliance on a separate universality theorem.

## 2. Selective orthogonality in three core coordinates

Fix \(\mathbb F=\mathbb Q\) or \(\mathbb R\), with the ordinary positive-definite inner product. A selective system has \(m\) named nonzero vectors in \(\mathbb F^3\). Some unordered pairs of distinct names are required orthogonal, some are required nonorthogonal, and all remaining pairs are unconstrained. All named vectors will also be required to have all three coordinates nonzero. This last condition does not restrict the selective realizability of a finite family of nonzero vectors.

Indeed a common orthogonal change of coordinates preserves every inner product. For any particular nonzero vector \(v\) and coordinate functional, the set of real orthogonal changes that make that coordinate zero has empty interior: the corresponding row is a unit vector and its orthogonal hyperplane is a proper closed subset of the sphere with empty relative interior. For a finite family a generic orthogonal change makes every coordinate nonzero. Over \(\mathbb Q\), the same can be done with a rational orthogonal change. We record the rational density fact explicitly for later use.

**Lemma 3 (rational orthogonal density).** The group \(O(k,\mathbb Q)\) is dense in \(O(k,\mathbb R)\).

*Proof.* A real reflection with normal \(w\ne0\) is
\[
R_w=I-2ww^T/(w^Tw).
\]
Nonzero rational normals approximate any real normal, and \(R_w\) is rational for rational \(w\). Every real orthogonal matrix is a finite product of reflections: inductively send its first column to the first coordinate vector by a reflection or leave it fixed if already equal, then work on the remaining coordinate complement. Approximating the finitely many normals proves the assertion. \(\square\)

For \(k=1\) the conclusion about generic nonzero coordinates is automatic. For all \(k\ge2\), if a real orthonormal basis exists in which each of finitely many nonzero linear functionals is nonzero on each basis vector, the property is open; the lemma then supplies a rational orthogonal change when the starting basis and functionals are rational. No numerical approximation is made to the selective zero conditions; common orthogonal changes preserve them exactly.

## 3. From rational polynomials to selective orthogonality

We present an explicit projective arithmetic encoding over a positive-definite subfield of the reals. Only \(\mathbb Q\) and \(\mathbb R\) are needed. The construction produces a finite list of named nonzero vectors and pair constraints independent of witnesses.

We use two types of names, point and line. A point denotes a one-dimensional vector subspace of \(\mathbb F^3\); a line denotes a nonzero coefficient vector, with its kernel the corresponding two-dimensional projective line. A point is incident to a line exactly when the two named vectors are orthogonal; a required nonincidence is encoded by the nonorthogonality constraint. Any point and line may be rescaled by a nonzero scalar without altering either condition. Distinct names need not denote distinct points or lines unless forced by the constraints.

Two linearly independent points determine a unique line up to a nonzero scalar, since their common annihilator has dimension one. Two distinct lines determine a unique point up to a nonzero scalar, since their common kernel has dimension one. Thus when we specify a join or an intersection below by two incidences, the claimed uniqueness is a genuine consequence of the constraints, provided the displayed points or lines cannot coincide. We verify this directly for each operation.

### 3.1. The projective affine frame

Introduce three point names \(O,X_\infty,Y_\infty\) and require them pairwise orthogonal. They are nonzero, hence independent. Introduce the lines \(\ell_x,\ell_y,\ell_\infty\) determined respectively by
\[
(O,X_\infty),\qquad (O,Y_\infty),\qquad (X_\infty,Y_\infty).
\]
Introduce another point \(F_0\) with required nonincidences to all three lines. The latter condition means that its three coordinates in the independent frame are all nonzero.

Rescale the three frame basis vectors individually using these nonzero components, so that their projective coordinates become
\[
O=(0,0,1),\quad X_\infty=(1,0,0),\quad
Y_\infty=(0,1,0),\quad F_0=(1,1,1).
\]
This is a coordinate convenience only. Incidence conditions are invariant under invertible coordinate changes, and the displayed coordinates of line names mean precisely the corresponding dual coefficients. Nothing requires the displayed coordinates of all names to be their actual coordinates in the ambient inner-product basis. The original orthogonality of the three frame points was used only to force their independence; no new coordinate-dependent inner-product condition will be imposed on points.

Now use the joins through \(F_0\) and each infinite point and intersect with the appropriate coordinate axis:
\[
U=(F_0Y_\infty)\cap\ell_x=(1,0,1),\qquad
V=(F_0X_\infty)\cap\ell_y=(0,1,1).
\]
Both joins have distinct defining points, as \(F_0\) is finite and the other point infinite. Neither join is the coordinate line with which it is intersected; this follows from the other affine coordinate of \(F_0\). These are the unit coordinate points. Finally,
\[
D_\infty=(UV)\cap\ell_\infty=(1,-1,0).
\]
The finite points \(U,V\) are distinct and their join is not \(\ell_\infty\), so this is uniquely defined.

A named scalar \(t\in\mathbb F\) is represented by a point name \(T\) incident to \(\ell_x\) and nonincident to \(\ell_\infty\). Its unique normalized projective coordinates are \((t,0,1)\). This convention includes \(t=0\), represented by \(O\), and \(t=1\), represented by \(U\). Different named scalar points may coincide. The finiteness constraint is crucial: it excludes an infinite point from serving as a spurious arithmetic value.

All coordinates written here can be interpreted in \(\mathbb F\); if the realizing vectors are rational, the coordinate change to this frame and all extracted affine values are rational.

### 3.2. Fixed-size arithmetic constructions

Denote a finite affine point \((x,y,1)\) simply by \((x,y)\). A line joining a finite point to \(X_\infty\) is horizontal, and one joining a finite point to \(Y_\infty\) is vertical.

Given a scalar point \(T=(t,0)\), join it to \(D_\infty\) and intersect with \(\ell_y\). The result is the finite point \(T_y=(0,t)\): the line has direction \((1,-1)\). Even for \(t=0\) the join contains an infinite point distinct from the finite input and is not \(\ell_y\), whose infinite point is \(Y_\infty\ne D_\infty\). Conversely, applying the same diagonal direction to \((0,t)\) returns \((t,0)\).

**Addition.** For scalar inputs \(T=(t,0)\), \(S=(s,0)\), construct \(S_y=(0,s)\). Intersect the vertical line through \(T\) with the horizontal line through \(S_y\), obtaining \(W=(t,s)\). These lines are distinct because their infinite direction points are distinct. The line through \(W\) and \(D_\infty\) intersects \(\ell_x\) uniquely at \((t+s,0)\), since \(D_\infty\ne X_\infty\). Require the scalar output name to be this intersection. Every defining point is finite when stated, and no defining line pair coincides, regardless of the input values.

**Multiplication.** For scalar inputs \(T=(t,0)\), \(S=(s,0)\), construct \(S_y=(0,s)\). The vertical line through \(U=(1,0)\) and horizontal line through \(S_y\) meet at \(A=(1,s)\). The line \(OA\) is well-defined because \(A\) and \(O\) have different first coordinates. It is not vertical. Intersect it with the vertical line through \(T\), obtaining \(B=(t,ts)\). This line pair is distinct even when \(t=0\) or \(s=0\). The horizontal line through \(B\) meets \(\ell_y\) at \((0,ts)\); the diagonal transfer above gives \((ts,0)\). Require the designated scalar output to be this intersection. No nonzero-wire assumption is used.

**Equality.** For scalar names \(T,S\), require both to lie on a fresh line through \(Y_\infty\). This is a vertical line, uniquely determined by the finite point \(T\). Its intersection with \(\ell_x\) is unique. Thus the two scalar values are equal, with no need for their names to be identical.

Each operation uses a bounded number of fresh point and line names and pair constraints. A scalar value that occurs more than once in a circuit can be the same name, and outputs that are required equal to constants can be linked with the equality construction. All added intermediate names are merely nonzero projective vectors; they do not require their displayed affine values to be nonzero. For example, a zero product produces the finite point \(O\), which is still a nonzero vector.

This proves the exact equivalence between satisfaction of a finite addition/multiplication/equality circuit over the field and realization of its selective incidence system. The forward implication assigns the explicitly constructed projective points and dual lines, using frame coordinates with \(F_0=(1,1,1)\). The reverse implication follows inductively from the uniqueness of all indicated joins and intersections. Every vector so obtained can be given a common orthogonal coordinate change ensuring all three ambient coordinates are nonzero, by §2, without altering any of the selective constraints (including the nonincidences).

### 3.3. Integer polynomial inputs and the real-feasibility promise

Given an integer polynomial \(f(x_1,\ldots,x_r)\), use a polynomial-size arithmetic circuit over constants \(0,1\) to compute \(f\). Binary integer constants are built by repeated doubling and addition; negation can be encoded by the equation \(x+(-x)=0\), and binary exponents by repeated squaring. Each introduced scalar is finite; the equality and gate constructions handle all zero values. This takes polynomial time for sparse standard binary polynomial encodings, and also works for arithmetic-circuit encodings.

Introduce one additional scalar \(w\), and instead ask for the polynomial equation
\[
(w^2-2)f(x_1,\ldots,x_r)=0. \tag{1}
\]
A rational assignment satisfies (1) if and only if the original polynomial has a rational zero, because \(w^2\ne2\) over \(\mathbb Q\). In the forward direction, if \(f(x)=0\) we may choose \(w=0\). On the other hand (1) always has a real solution: choose \(w=\sqrt2\), with all the original variables, for example, zero. The circuit computes without division, so this witness has no hidden undefined gate even when vanishing on intermediate values.

Apply the selective encoding of §3.1–3.2 to this circuit and its final equality to zero. It therefore produces a system \(\mathcal S_f\) with the two exact properties
\[
\mathcal S_f\text{ is realizable over }\mathbb Q
\iff f\text{ has a rational zero},
\qquad
\mathcal S_f\text{ is always realizable over }\mathbb R. \tag{2}
\]
There is no issue if the original polynomial has no variables, or is identically zero: the extra scalar and frame still give a nonempty system with exactly the asserted equivalences.

The use of a real but not rational square root in (1) is the source of the promise. It is related in spirit to the complex bypass in He [3, Theorem 2], where a factor \(1+t^2\) vanishes at a complex value but not a real one. Here the bypass operates at the different rational/real field boundary and the gates explicitly permit zero values.

## 4. Exact completion over the rationals

We now prove the crucial rational replacement for the usual real orthogonal normalization/completion. Let \(\mathcal S\) be any selective system as in §2 with \(m\ge1\) named columns. Write \(b\) for the number of constrained nonorthogonal pairs and \(u\) for the number of unconstrained pairs.

**Lemma 4 (one fixed rational support).** Construct the square binary pattern of order
\[
N=3+b+2u+4m
\]
by the following deterministic instructions.

* In the first three rows and first \(m\) columns put stars at every position.
* For every required nonorthogonal pair of names, add a row with stars precisely at those two names among the first \(m\) columns.
* For every unconstrained pair of names, add two rows, each with stars precisely at those two names among the first \(m\) columns.
* For each name, add four rows with stars only at that one name among the first \(m\) columns.
* In each of the remaining \(N-m\) columns put stars at every row.

All unspecified positions of the first \(m\) columns are zero. Then the pattern has a rational orthogonal realization if and only if \(\mathcal S\) is realizable over \(\mathbb Q\). It has a real orthogonal realization if and only if \(\mathcal S\) is realizable over \(\mathbb R\).

*Proof.* First consider any orthogonal realization of the specified pattern over the field. Restrict its first \(m\) columns to the original three rows. These are nonzero and have all three coordinates nonzero. Any required orthogonal pair shares only the three core rows, so its core inner product vanishes. Any required nonorthogonal pair shares the core rows and exactly one additional row, at which the product of its two nonzero entries is nonzero; the total inner product is zero, so the core inner product is nonzero. No property is needed for the unconstrained pairs. This recovers the selected system.

Conversely, given a realization \(v_1,\ldots,v_m\) of the selective system over \(\mathbb F\), initialize the first three rows with those vectors. For a required nonorthogonal pair \(i,j\), its core inner product \(c=v_i^T v_j\) is nonzero. Fill its unique pair row with entries \(1,-c\) at the respective columns, cancelling its core inner product. For an unconstrained pair, use entries \(1,1\) in one named column on its two rows and \(a,-c-a\) in the other, choosing \(a\in\mathbb F\setminus\{0,-c\}\). Every prescribed star is nonzero and the two added row products sum to \(-c\), again cancelling the core inner product. Each such row affects only its own pair; no correction modifies the inner product of any other distinct pair of named columns. Required orthogonal pairs have no such correction row and already have zero inner product.

At this stage the named columns are pairwise orthogonal and nonzero, but need not be unit vectors. Over the rationals, choose a positive rational scale for each column small enough that its current squared norm is strictly below one (e.g., some reciprocal of a sufficiently large integer). Scaling preserves pairwise orthogonality and all nonzero positions. Write \(D_j>0\) for the residual squared norm needed to reach one. It is rational in the rational case.

The classical four-square theorem gives a rational vector of squared norm \(D_j\): if \(D_j=a/b\) with positive integers \(a,b\), write \(ab\) as a sum of four integer squares and divide each of the four integers by \(b\). This is a nonzero rational vector. By rational orthogonal density (Lemma 3) it may be rotated using a rational orthogonal \(4\times4\) matrix so that every coordinate is nonzero. This preserves its squared norm exactly. Put these four coordinates in the four private rows of column \(j\). Over the reals simply choose all four private entries equal to \(\sqrt{D_j}/2\), which is positive and supplies precisely the same mechanism. The private rows of different names are disjoint and no other named columns use them. Thus the first \(m\) columns now form an exact orthonormal family over the chosen field with every required star nonzero.

It remains to choose the prescribed dense completion columns over the same field. Let \(W\) be the span of the named columns. No coordinate basis vector \(e_r\) lies in \(W\). To see this, a nonzero combination of named columns has a nonzero coefficient on some named column, whose four private entries are not cancelled by any other column. Such a combination has at least four nonzero entries, unlike \(e_r\). Consequently every coordinate functional is nonzero on \(W^\perp\).

Over the reals take an orthonormal basis of \(W^\perp\) and make a generic orthogonal change of this basis. Each basis vector then has every coordinate nonzero: for each fixed row, the restricted coordinate functional is a nontrivial linear functional on the complement, and the condition of vanishing on a particular basis vector is a proper closed subset of the orthogonal group with empty interior. The finite union of these closed sets has empty interior. Equivalently, a Haar-random orthogonal change avoids them with probability one; the completion existence does not enter the computation of the pattern.

For the rational case we first require a rational orthonormal basis of \(W^\perp\), not just a rational vector-space basis. This follows from explicit rational reflections. Given the rational orthonormal named columns, send the first to \(e_1\) by the reflection with normal \(v-e_1\) if \(v\ne e_1\); its squared norm denominator is a nonzero rational and the reflection is rational. If \(v=e_1\), no reflection is required. Inductively work in the remaining coordinate complement to send each next column to its corresponding coordinate axis, preserving earlier axes. The product is a rational orthogonal matrix that maps \(W\) exactly to the span of the first \(m\) axes. Its inverse applied to the remaining axes is a rational orthonormal basis of \(W^\perp\). Apply a rational orthogonal change in this complement: by the generic real argument the open set of changes with all resulting entries nonzero is nonempty; by Lemma 3 it contains a rational orthogonal change. This yields all the specified dense columns, exactly orthogonal to one another and to the named columns. It completes the entire rational square matrix.

The proof is valid even if many named vectors agree in projective value, since the shared rows correct inner products and the private rows force the stated support and span properties. All normalization and completion procedures are existence arguments in the target field; the output pattern itself is determined before any witness is found. \(\square\)

This proves precisely why rational realization is not merely a consequence of the real normalization used in He [3, Lemma 1]. The four-square and rational-completion steps replace that operation without altering any forced zero or nonzero.

## 5. Complexity and the promise conditions

Apply Lemma 4 to \(\mathcal S_f\) from (2). Its number \(m\) of names is polynomial in the input size. The count of pair rows is at most \(2\binom m2\), so the order \(N\) is \(O(m^2)\), and writing all \(N^2\) binary entries takes polynomial time. No search for a rational realization, numerical approximation, or arithmetic operation on an unknown witness is performed by the reduction.

By (2) and Lemma 4,
\[
f\in{\rm H10}_{\mathbb Q}
\iff P_f\in{\rm RO}_{\mathbb Q}. \tag{3}
\]
Every \(P_f\), including an output corresponding to a polynomial with no rational zero, has a real orthogonal realization. This establishes the field-feasibility promise unconditionally.

Every pair of rows shares a star because there is at least one dense completion column, as \(N-m=3+b+2u+3m>0\). Every pair of named columns shares the three core rows; a pair involving any dense column also intersects. In fact all named column pairs share at least three stars, which is more than the pairwise non-disjointness promise in the statement.

We check full indecomposability, rather than merely connectedness of the bipartite support graph. For a square binary pattern, full indecomposability is equivalent to the strict Hall property: for every nonempty proper subset \(J\) of columns, the union of their row supports has cardinality strictly larger than \(|J|\). This equivalence follows immediately by complementing the row set in a forbidden all-zero rectangular block of dimensions \(r\times(N-r)\) with \(0<r<N\); an even smaller union would also provide such a block. For our patterns, use the guaranteed real orthogonal realization. Orthogonality shows at least \(|J|\) rows are needed to support \(|J|\) independent columns. If there were exactly \(|J|\), those columns would span the entire coordinate space of their union of supports. All columns outside \(J\) would have to vanish on that row set. But a dense column cannot be in \(J\) (its support is all \(N\) rows, and \(|J|<N\)); hence a dense column outside \(J\) would have to vanish on a nonempty row set, a contradiction. The strict Hall property is therefore true for every output, as claimed.

For the reverse reduction take a square pattern \(P\), introduce a rational variable \(q_{ij}\) for every star, put zero at every blank, and require all entries of \(Q^T Q-I\) to vanish. Impose \(q_{ij}z_{ij}-1=0\) with a new variable \(z_{ij}\) at every star. These are polynomial equations with integer coefficients and exactly impose orthogonality and the nonzero positions. Over \(\mathbb Q\) a single polynomial equation equivalent to this finite conjunction is obtained by adding the squares of their left-hand sides, using that rational squares cannot cancel. Expansion to a sparse polynomial has only polynomially many terms: there are \(O(N^2)\) Gram equations with at most \(N+1\) summands plus the star equations; their squared sum has at most polynomially many monomial occurrences and integer coefficients of polynomial bit length. This proves \({\rm RO}_{\mathbb Q}\le_m^{\rm P}{\rm H10}_{\mathbb Q}\), and completes Theorem 1.

The same reverse reduction works for the promised class by restricting the inputs. We mean polynomial-time many-one hardness on promise inputs: all outputs of the forward reduction satisfy the promise regardless of the original answer; the reverse reduction does not need to verify the promise.

Both problems are recursively enumerable by exhaustive enumeration of rational tuples and exact polynomial or matrix checking. The theorem transfers any further computability classification of \({\rm H10}_{\mathbb Q}\) to this promised support problem. In particular, assuming the announced negative result of [4], rational exact support is undecidable despite the existential-real complexity classification and even despite knowing that the real answer is positive. The exact October 6 version of [4, Corollary 7.1, p.56] additionally states that rational polynomial feasibility has Turing degree \(0'\), using a Turing reduction from integer polynomial feasibility. The unconditional polynomial-time equivalence proved here transfers that degree to the support problem (and to the promised problem via an oracle answering only on promise inputs). This is a Turing-degree statement, not an assertion of recursively-enumerable many-one completeness from that version. A separate, newer arithmetic antecedent is Bhargava–Burungale [6, Theorem A and Corollary 1.1(2)], which states that the integers are Diophantine in every number field, with a totally real proof independent of the announced abc theorem. In particular its claim for \(\mathbb Q\) supplies a fixed integer-coefficient polynomial defining \(\mathbb Z\) there. Assuming that theorem, one may constrain each variable of an arbitrary integer Diophantine instance to lie in \(\mathbb Z\) by adding a copy of this fixed equation, then combine the equations by a sum of squares. Thus the classical integer H10 problem computably many-one reduces to \({\rm H10}_{\mathbb Q}\), and (3) shows that the promised rational support problem is recursively-enumerable complete under computable many-one reductions, not just of Turing degree \(0'\). This stronger consequence uses the additional reported [6] antecedent, not [4, Corollary 7.1] alone. These consequences are not a new proof of the arithmetic antecedent.

### 5.1. A symmetric, trace-zero promise

For any square binary pattern \(P\) replace it by
\[
\widehat P=\begin{pmatrix}0&P\\P^T&0\end{pmatrix}.
\]
A symmetric matrix with this exact support must have the form
\[
S=\begin{pmatrix}0&A\\ A^T&0\end{pmatrix}
\]
with \(A\) of exact support \(P\). The identity \(S^2=I\) is exactly \(AA^T=A^TA=I\), i.e. \(A\) is orthogonal. Its diagonal and trace vanish. Conversely every orthogonal realization of \(P\) gives this symmetric realization of \(\widehat P\) over the same field. The reduction is polynomial-time and preserves the real-feasibility promise, so Corollary 2 follows. No pairwise-intersection or full-indecomposability promise is being asserted for the doubled pattern. The reverse reduction adds the symmetry equations to the polynomial system in §5.

## 6. Interpretation and limitations

The arithmetic impossibility, if the reported negative solution of Hilbert's tenth problem over the rationals is accepted, occurs for a particularly concrete linear-algebraic decision problem. An instance can be known to have an exact real orthogonal realization and to possess abundant pairwise support overlap, yet asking for an exact rational orthogonal matrix with those very same zero and nonzero entries is as difficult as general rational polynomial feasibility. Density of rational orthogonal matrices in the real orthogonal group does not contradict this: density permits approximate zero entries, whereas the input requires exact zeros. The proof is an exact support reduction, not a hardness statement about numerical error thresholds, fixed dimension, orthostochastic magnitudes, or loopless graph sparsity.

The old field-separation conjectures and the real and complex decision results have distinct prior solutions. The rational reduction, its rational normalization/completion proof, and the strengthened real-feasible promise are the claimed contribution. All decidability claims independent of [4] are limited to polynomial-time equivalence and recursive enumerability.

## References and priority scope

[1] D. Ž. Đoković, S. Severini, F. Szőllősi, *Rational orthogonal versus real orthogonal*, Electronic Journal of Linear Algebra 18 (2009), 649–673; https://arxiv.org/abs/0903.2853. The comparison of exact rational and real support and the real support decision question (Problem 5.4) are historical antecedents.

[2] H. Tracy Hall and Simone Severini, *Locality for quantum systems on graphs depends on the number field*, J. Phys. A 46 (2013), 295301; https://arxiv.org/abs/1204.3681v2. Actual Conclusions, pp.4–5, explicitly ask the complexity of recognizing saturated Z-local unitary dynamics on digraphs, with the existential-real upper bound attributed to Aaronson. The paper proves field separations; no first field-separation claim is made here.

[3] Zixuan He, *Existential-real complexity of exact unitary and orthogonal support*, December 2026, WRS-P009729-v1, directly read in full at https://worldresearchstate.com/research/papers/WRS-P009729/v/1/paper.pdf. Theorem 1 resolves the complex decision problem and Theorem 2 the real decision problem, also with guaranteed complex feasibility and pairwise support overlap. Section 2 and Lemma 1 use three-row arithmetic and predetermined square support completion by two private rows per column and normalization in the real/complex fields. Theorem 2 uses a complex bypass factor. These mechanisms are explicitly credited. Their stated conclusions do not treat the rational exact support decision problem; ordinary normalization in the completion proof need not preserve the rational field.

[4] OpenAI, *Hilbert's tenth problem over the rational numbers*, family004 (October 6, 2026 version), immutable primary manuscript https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf . Theorem 1.1 (p.3) and Corollary 7.1 (p.56) directly state negative decidability and Turing degree \(0'\). Their reported results are used only for the stated conditional computability corollaries, not as premises of the support equivalence. No independent verification of the number-theoretic proof is asserted.

[5] Lluis Eriksson, *Small Fully Indecomposable Counterexamples to the Djokovic-Severini-Szollosi Zero-Pattern Conjectures and ETR-Completeness of Orthogonal Support Realizability*, AIRR ARR-2026-0YRXXZ1T8G8ZFTJM (December 23, 2026); and *Disproof of the Djokovic-Severini-Szollosi Zero-Pattern Conjectures and ETR-Completeness of Orthogonal Support Realizability*, ARR-2026-7MT3EY1YZ28K497A v2 (December 29, 2026), DOI 10.5281/zenodo.25744825. The actual public catalog abstracts describe field-separation examples and the real complexity result via a block rank-embedding construction. The v2 body (https://airr.science/papers/ARR-2026-7MT3EY1YZ28K497A/ARR-2026-7MT3EY1YZ28K497A-v2.pdf) was inspected directly; its complexity classification is for real support, including the fully indecomposable real restriction (rank-3 real matroid representability reduction). No Hilbert-tenth or rational decision classification appeared in that text. These are adjacent direct prior results and are credited as such; no first small field-separation example, real complexity result or general rank embedding is claimed. Fresh independent scope screening covered the actual untruncated relevant repository category trees, 14,045 WRS records and 5,192 AIRR records, with broad zero-pattern and rational decision variants, and direct current-source searches. No exact rational Hilbert-tenth support decision classification was found. The mathematical reduction was independently reconstructed by three internal reviewers, including the rational completion, zero-safe projective arithmetic, reverse reduction and all promises. This is a scoped screen, not proof of absolute priority.

[6] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, arXiv:2612.08971v2 (December 13, 2026), https://arxiv.org/pdf/2612.08971v2. Actual Theorem A and Corollary 1.1(2), p.2, explicitly give a fixed Diophantine integer definition (with integer coefficients in the real-embedding case); the totally real argument is independent of the announced abc result. This is used only for the separately attributed recursive-enumerability many-one corollary; no independent verification of that arithmetic proof is asserted.

The present scope remains the exact reduction from arbitrary rational polynomial feasibility, not a claim to have established the announced number-theoretic theorem.
