# Rational positive-semidefinite rank is equivalent to Hilbert's tenth problem, even on a fixed three-value integer palette with guaranteed real feasibility

Blake Stone — January 1, 2027

## Abstract

The rational-restricted positive-semidefinite rank of a rational nonnegative matrix asks for positive-semidefinite factor matrices with rational entries, not merely real factors or rational Gram-square summands of the same width. We prove that its threshold decision problem is polynomial-time many-one equivalent to Hilbert's tenth problem over the rationals. The forward reduction uses only matrix entries in the fixed integer palette \(\{0,1,2304\}\), and every output is positive for the corresponding real PSD rank threshold, regardless of the rational answer. The same statement holds for symmetric nonnegative matrices with zero diagonal and no zero row. The proof combines Shitov's classical two-dimensional missing-entry gadget with a rational projective arithmetic construction and explicit rank-one tests. No rational Cholesky decomposition of the prescribed PSD matrices is assumed: the deletion and compression steps are performed by rational congruences, and the reverse direction reads rational projective directions rather than square roots. A bounded homogenized arithmetic system supplies the real-feasibility promise and allows a constant palette. The compactification by a denominator with no rational zero was previously used by Shitov for rational nonnegative rank; the new reduction is the rational PSD-rank classification with these promises.

## 1. Statement and source scope

For a matrix \(M\in\mathbb Q_+^{p\times q}\), let \(\operatorname{psdrank}_{\mathbb Q}(M)\) be the smallest integer k for which there are real symmetric positive-semidefinite matrices \(P_i,Q_j\) of order k, with all entries rational, satisfying

\[
 M_{ij}=\operatorname{Tr}(P_iQ_j)\qquad
 (1\le i\le p,\ 1\le j\le q).
\tag{1}
\]

Define \(\operatorname{psdrank}_{\mathbb R}\) by allowing arbitrary real entries. In either case we permit rank zero only for the zero input. A rational PSD matrix in this definition is not required to be the outer product of a rational vector when it has rank one, or to have a rational square Cholesky factor. For example the 1-by-1 matrix (2) is a rational PSD matrix and has no rational scalar square root. This distinction is essential in the proof.

Let \({\rm H10}_{\mathbb Q}\) be the integer-coefficient polynomial rational-zero decision problem, with arbitrarily many variables and standard sparse binary encoding.

**Theorem 1.** The decision problem

\[
 (M,k)\longmapsto
 [\,\operatorname{psdrank}_{\mathbb Q}(M)\le k\,]
\tag{2}
\]

is polynomial-time many-one equivalent to \({\rm H10}_{\mathbb Q}\). Its hardness reduction has the simultaneous promises

* every entry of M is in the fixed integer palette \(\{0,1,2304\}\);
* \(\operatorname{psdrank}_{\mathbb R}(M)\le k\) for every output, including outputs corresponding to polynomials with no rational zero;
* M has no zero row and no zero column.

The threshold k is part of the input; no claim is made about a fixed threshold independent of input length. A second reduction gives the same hardness with M additionally **symmetric and zero-diagonal**, and preserves the other promises.

The reduction itself is unconditional. If the announced negative solution of \({\rm H10}_{\mathbb Q}\) by OpenAI [O, Theorem 1.1] is accepted, rational PSD-rank threshold is undecidable even with the stated real-feasibility promise, and by [O, Corollary 7.1] has Turing degree \(0'\). If the stronger announced Diophantine definition of the integers in the rationals from Bhargava–Burungale [BB] is accepted, the standard recursively enumerable completeness corollary under computable many-one reductions follows as well. We do not provide an independent arithmetic proof of either antecedent.

Shitov's 2016 primary manuscript [S1] proves the existential-real completeness of real PSD rank (Theorem 2.3 and Theorem 7.1), using a low-rank completion encoding and a 3-by-3 missing-entry gadget. Its last section explicitly treats rational versus larger field PSD ranks for univariate irrational roots; we credit that field-rank separation and the gadget, rather than claim a new general real hardness theorem. Gouveia–Fawzi–Robinson [GFR] also provide prior rational/real PSD-rank separation examples. Shitov's later paper [S2], Question 15 and Theorem 17, explicitly establishes the equivalence of **rational nonnegative rank** to rational Diophantine solvability through a bounded compactification with a nonsquare denominator. This is the exact antecedent of our bounded-field compactification, not a new rational nonnegative rank result. Further real and complex PSD/CPSD rank hardness is covered in [S3]. Our earlier repository manuscript [CP] also gives a rational CP-width transfer from nonnegative rank; we do not repeat that theorem.

The new main reduction below uses a separate explicit bounded-circuit construction and a rational-safe treatment of the PSD rank-one and missing-entry steps. Its guarantees are stronger than field-dependent examples: every output has the promised real rank bound, every entry belongs to one fixed finite set of integers, and rational feasibility of the same exact threshold encodes arbitrary rational Diophantine feasibility.

## 2. Rational positive-semidefinite linear algebra

We state the elementary field-safe facts needed for the reduction. Let \(F=\mathbb Q\) or \(\mathbb R\) with its usual order and ordinary positive-definite inner product; positivity of an F-valued real symmetric matrix always means positive semidefinite over the reals.

If P,Q are positive semidefinite, then \(\operatorname{Tr}(PQ)\ge0\), and equality holds exactly when their ranges are orthogonal. For example, using their real positive semidefinite square roots, \(\operatorname{Tr}(PQ)=\|P^{1/2}Q^{1/2}\|_{\mathrm F}^2\). This is only a proof of a geometric property: it does **not** produce rational square-root factors and does not place any real square root in a constructed rational certificate. When P,Q have entries in F, their ranges, intersections, orthogonal complements and any direct-sum projections between them have bases or matrices over F by ordinary elimination.

### 2.1. Field-preserving compression

Suppose a factorization (1) in order d over F has the ranges of all first-family factors \(P_i\) contained in an F-defined subspace U of dimension r. Choose a d-by-r matrix L over F whose columns form a basis of U, and a left inverse \(D=(L^TL)^{-1}L^T\) over F. Set

\[
 P'_i=DP_iD^T,\qquad Q'_j=L^TQ_jL .
\tag{3}
\]

These are PSD matrices of order r over F. Since \(LD\) acts identically on the range of P_i and P_i is symmetric, \(LP'_iL^T=P_i\). Cyclicity of trace now gives \(\operatorname{Tr}(P'_iQ'_j)=\operatorname{Tr}(P_iQ_j)\). This compresses without ever requiring an orthonormal basis of U over F. There is a symmetric statement for the second factor family. For U=0 the matrix concerned is zero.

For a nonnegative matrix with a single row or column, the PSD rank over F is at most one, by taking scalar factors with one side equal to 1. Appending a row or column can therefore increase the PSD rank by at most one: pad the existing factors by a zero scalar slot and use that slot to encode the new row or column.

PSD rank is subadditive under addition of nonnegative matrices of the same size, by direct sums of their two factor families. Zero-padding rows or columns does not increase it. Row and column permutations, transpose, and multiplying the whole matrix by a positive scalar in F preserve rank.

### 2.2. Block triangular inequality

For compatible rectangular nonnegative blocks over F,

\[
 \operatorname{psdrank}_F
 \begin{pmatrix}A&0\\ B&C\end{pmatrix}
 \ge \operatorname{psdrank}_F(A)+\operatorname{psdrank}_F(C).
\tag{4}
\]

Indeed in any factorization of the block matrix, let U be the span of the ranges corresponding to the top rows, and V the span corresponding to the rightmost columns. The zero top-right block implies U⊥V. By (3) the rank of A is at most dim U and that of C at most dim V. Their sum is at most the factor dimension. In particular block-diagonal PSD rank is additive, since the opposite inequality also follows by direct-sum factorizations. For the 2-by-2 identity over F, PSD rank is exactly two. It cannot be one since nonnegative scalar products that are both 1 on the diagonal cannot vanish off the diagonal.

## 3. Shitov's missing-entry gadget, in genuinely rational form

For clarity we prove the exact field-preserving version, including the dimensional argument that is used repeatedly. The underlying 3-by-3 matrix is the classical Shitov gadget [S1, Example 4.7, Lemma 4.8, Definition 5.3].

Define

\[
 P(\alpha)=\begin{pmatrix}\alpha&1&1\\1&1&0\\1&0&1\end{pmatrix}.
\tag{5}
\]

For every \(\alpha\in F\cap[0,4]\), it has PSD rank two over F. Put
\(a=1,\ b=\alpha/2-1\in[-1,1]\),
take first row and first column factors
\(\begin{pmatrix}1&a\\a&1\end{pmatrix}\) and
\(\begin{pmatrix}1&b\\b&1\end{pmatrix}\),
and the other two factors in each family \(E_{11},E_{22}\).
Their traces give (5) because the first cross trace is \(2+2ab=\alpha\). All matrices are PSD and have entries in F. The lower rank bound is given by the 2-by-2 identity corner.

Let S be a finite rectangular incomplete matrix with specified nonnegative entries in F and unspecified positions marked ?. Let K>0 be in F. Associate to each unspecified position (i,j) two new private rows and two new private columns. In the submatrix of row i, its two private new rows and column j, its two private new columns, put \(K P(1)\); in every other incidence with those new rows or columns put zero. Original specified entries remain unchanged. The original ? entry itself is now K. Distinct positions have disjoint private indices. Denote the completed rectangular matrix by \(M(S,K)\), and let h be the number of missing positions.

**Lemma 1 (exact rational deletion).** If S has a completion C over F with all entries nonnegative, PSD rank at most r and all missing values at most K, then

\[
 \operatorname{psdrank}_F M(S,K)\le r+2h.
\tag{6}
\]

Conversely, if \(\operatorname{psdrank}_F M(S,K)\le r+2h\), then S has a nonnegative completion over F of PSD rank at most r. Its missing values need not be bounded by K in this direction.

For the forward implication embed C with zero private rows and columns. The residual is the sum over missing positions of the zero-padded nonnegative matrices \(KP(1-C_{ij}/K)\), each of rank two by (5). Subadditivity gives (6).

For the reverse implication it suffices to delete one missing-entry gadget, reducing a supplied upper bound on the rank by two while freeing its original corner nonnegatively. We give that step for a single designated old row i and column j. Assume the matrix including its two new rows and columns admits a factorization in dimension \(d=r_0+2\), padding by zero dimensions if needed. Other rows and columns (including any other gadgets) are regarded as old.

Let U be the span of the ranges of the two new row factors, and V that of the two new column factors. In their mutual 2-by-2 subblock the matrix is \(K I_2\), so dim U, dim V are both at least two. All old row factors except row i have ranges in \(V^\perp\) by their zeros in the two private columns; all old column factors except column j have ranges in \(U^\perp\). All spaces and operations below are over F.

If \(\dim V^\perp\le r_0-1\), compress the factorization of all old rows except i and all old columns to dimension at most \(r_0-1\) using (3). Append the designated old row in a separate scalar slot as in Section 2. Its specified old entries are unchanged and its corner value at j may be any chosen nonnegative element of F, for instance zero. Thus the old matrix with freed corner has rank \(\le r_0\). The same argument with columns handles \(\dim U^\perp\le r_0-1\).

We can consequently assume \(\dim U=\dim V=2\) and both orthogonal complements have dimension \(r_0\). If \(\dim(U+V^\perp)\le r_0+1\), remove the designated old row i while retaining the new rows and columns. The surviving row ranges span a subspace of \(U+V^\perp\), so by (3) the resulting submatrix has PSD rank at most \(r_0+1\). It has a top-right zero block against the two private columns and lower-right block \(KI_2\), so (4) implies that the submatrix just on old columns and nondesigned old rows has PSD rank at most \(r_0-1\). Appending the designated old row as in the previous paragraph gives the conclusion. The transposed argument handles \(\dim(V+U^\perp)\le r_0+1\).

In the remaining case there are direct sums

\[
 F^d=U\oplus V^\perp=V\oplus U^\perp.
\tag{7}
\]

Let \(\Pi\) be the F-linear projection onto \(V^\perp\) along U, and \(\Psi\) onto \(U^\perp\) along V. These linear maps are matrices over F, obtained by inversion of bases for the direct sums; they are not required to be orthogonal projections. Replace the designated old row factor \(P_i\) by \(\Pi P_i\Pi^T\), and the designated old column factor \(Q_j\) by \(\Psi Q_j\Psi^T\). All other old factors remain unchanged.

To verify preserved old entries, if s is a nondesigned old column, its factor \(Q_s\) has range in \(U^\perp\). For all vectors y in \(U^\perp\), \(\Pi^Ty=y\), because \((I-\Pi)\) has range in U. Thus \(\Pi^TQ_s\Pi=Q_s\) by symmetry. Cyclicity of trace shows \(\operatorname{Tr}(\Pi P_i\Pi^T Q_s)=\operatorname{Tr}(P_iQ_s)\). For a nondesigned old row the dual reasoning uses \(\Psi^T\) on \(V^\perp\). This preserves every old entry except the freed corner, whose new value is the trace product of two PSD F-matrices and is therefore nonnegative in F. All old row factors now have ranges in \(V^\perp\), of dimension \(r_0\), including the designated replacement. Compression (3) gives a factorization of the freed old matrix of order at most \(r_0\) over F.

This proves the deletion step. Starting with rank upper bound r+2h, delete gadgets one at a time with \(r_0=r+2(h-1)\) at the first step and so on; the new freed corner is exactly the missing position of that gadget, and all other old entries, including every remaining gadget, keep their values. After h steps the remaining completion has rank at most r. The applications below use r=3; no negative intermediate rank bound arises.

The argument is a field-valid proof of the Shitov missing-entry mechanism, not a new assertion that all real PSD factorizations have rational vector decompositions.

## 4. Bounded arithmetic with an always-positive real promise

We now construct a finite bounded arithmetic system from any integer polynomial input, and record a uniform numerical bound for all its scalar wires. The idea of a denominator with no rational zero is explicitly due to Shitov's rational-NMF reduction [S2, Theorem 17]. Here we use a common homogenizing scale in a small-gate circuit to obtain a fixed entry palette in the PSD reduction.

Use a polynomial-size arithmetic circuit over constants 0 and 1, additions, negations and multiplications to evaluate the integer polynomial f. Standard binary constant construction uses doubling and addition of one, exponents use repeated squaring, and sparse monomials are summed. Each wire has one variable \(z_i\), including input wires, constants and the final output. Introduce the scale t and variables \(x_i\), interpreted when t≠0 as \(x_i=tz_i\). Impose the following exact equations for every gate:

\[
\begin{array}{ll}
 x_i=0 \ {\rm or}\ x_i=t & \text{constant 0 or 1},\\
 x_i=x_j+x_k & \text{addition},\\
 x_i+x_j=0 & \text{negation},\\
 tx_i=x_jx_k & \text{multiplication}.
\end{array}
\tag{8}
\]

Require \(x_{\mathrm{out}}=0\). Add one variable w and the equation

\[
 t=2w^2-1.
\tag{9}
\]

Finally for each of the primary variables \(u\in\{t,w,x_1,\ldots,x_m\}\), add four fresh scalar variables \(y_{u,1},\ldots,y_{u,4}\) and the equation

\[
 u^2+y_{u,1}^2+y_{u,2}^2+y_{u,3}^2+y_{u,4}^2=1.
\tag{10}
\]

Every real solution of (8)–(10) has every primary variable and every bound slack in [-1,1]. For rational solutions, (9) forces \(t\ne0\) because \(1/2\) is not a rational square. Division by t in (8) exactly recovers the original arithmetic circuit and thus a rational zero of f.

Conversely if f has a rational zero, all original gate values z_i are rational and finite. Rational w can be chosen arbitrarily close to \(1/\sqrt2\) inside [-1,1], so the nonzero rational t from (9) is arbitrarily small in absolute value. Choose it sufficiently small that \(|tz_i|\le1\) for every original wire, and put \(x_i=tz_i\). Equations (8) and the output condition hold. All equations (10) are then solvable over Q: every nonnegative rational \(a/b\) is a sum of four rational squares by applying the classical integer four-square theorem to ab and dividing the integer squares by \(b^2\). This includes zero. Thus we may choose rational bound slacks for each \(1-u^2\).

Regardless of the existence of any rational zero of f, the system always has a real solution: put \(t=0,\ w=1/\sqrt2,\ x_i=0\) for every original wire, and choose real slacks in (10). All scaled gate equations, including constants, hold at this homogeneous zero. In particular no real decision computation is being made when granting the real-feasibility promise.

The equations in (8)–(10) can be implemented once again by additions, multiplications and equality tests with scalar constants 0,1: compare two products for the homogeneous multiplication gate; use \(w^2+w^2=1+t\) for (9); sum the five squares for (10) and compare to 1. No negation gate requires a nonzero input, since negation is expressed as addition yielding 0. **Every scalar wire of this second circuit lies in [-2,2] in every witness of the system.** In fact the variables and slacks lie in [-1,1], each product in (8) uses such variables, and its absolute value is at most 1; each sum of two such variables is at most 2 in absolute value. The sum \(w^2+w^2=1+t\) lies in [0,2], and all partial sums of the five nonnegative squares in (10) lie in [0,1]. The second circuit introduces no other operations. This uniform bound is independent of the input polynomial's coefficients or exponents. In what follows a wire includes each scalar input and output of an addition or multiplication or equality gadget. We need only this bound for the positive witnesses, but it in fact holds for all solutions of the equations.

We have therefore shown a polynomial-size arithmetic instance with exact rational equivalence, always-real positivity, and a uniform scalar bound. The construction uses the original input's bit encoding efficiently and does not compute a rational solution or its height.

## 5. A bounded projective arithmetic rectangle

We pass from the bounded circuit to a finite rectangular incomplete matrix S with entries in \(\{0,1,?\}\). The idea is to encode incidences by specified trace zeros, enforce original row and column factors of rank one by private marker tests, and read rational directions without square roots. We give all details; the projective affine arithmetic is the same zero-safe construction developed for the distinct rational orthogonal support problem in [RO], adapted here to separate point and line families. Shitov's [S1, §§5–6] sqrt condition and projective completion mechanism are important antecedents; our marker tests explicitly implement their rank-one effect on a small bounded projective circuit.

### 5.1. The coordinate frame and point-line constraints

Use two separate finite sets of names: points (matrix rows) and lines (matrix columns). Forward witnesses will have point and line vectors \(p,\ell\) in \(F^3\), with incidence \(p^T\ell=0\). Each original symbolic point and line below has at least one coordinate identically equal to 1; identify one such coordinate for each name. Their assigned coordinate values are not necessarily the actual normalization of an unknown reverse witness, but the incidence/nonincidence relations determine their projective meaning.

Introduce the three coordinate point names

\[
 O=(0,0,1),\quad X_\infty=(1,0,0),\quad Y_\infty=(0,1,0)
\]

and three coordinate line names

\[
 \ell_x=(0,1,0),\quad \ell_y=(1,0,0),\quad
 \ell_\infty=(0,0,1).
\]

The line coefficients refer to the kernel of the displayed vector. Between the three coordinate points and dual coordinate lines, prescribe the identity matrix of squared inner products, ordering rows and columns by the corresponding standard basis vectors. Introduce a point \(F_0=(1,1,1)\), require its three incidences against the coordinate line names to be **nonzero**, specified as squared inner product 1. These frame conditions will enforce independence and permit diagonal rescaling in a reverse rank-one factorization.

Introduce the finite points

\[
 U=(F_0Y_\infty)\cap\ell_x=(1,0,1),\qquad
 V=(F_0X_\infty)\cap\ell_y=(0,1,1),
\]

and the infinite direction \(D_\infty=(UV)\cap\ell_\infty=(1,-1,0)\). Here parentheses mean a fresh line name with required incidences to the defining points; intersections mean a fresh point name incident to the defining lines. The line joins \(F_0Y_\infty\) and \(F_0X_\infty\) have coefficient vectors (1,0,−1) and (0,1,−1), and UV has coefficients (1,1,−1). All frame coordinates, lines and intersections are explicitly bounded.

Represent a scalar wire t by a point \(T=(t,0,1)\) incident to \(\ell_x\) and nonincident to \(\ell_\infty\), with the latter squared dot prescribed exactly 1. This includes zero and one and allows multiple names for the same projective point. Constants may use O,U respectively. Equality requirements need no distinct-name assumption.

### 5.2. Arithmetic gates and quantitative coordinate bounds

Write finite point coordinates as (x,y,1). Transfer \(T=(t,0,1)\) to \(T_y=(0,t,1)\) by the line through T and \(D_\infty\) intersected with \(\ell_y\). The line has coefficients (1,1,−t). The reverse transfer uses the same direction.

For addition of scalar points (t,0,1),(s,0,1), transfer the second to (0,s,1); construct the vertical line through the first with coefficients (1,0,−t), and the horizontal line through the transferred point with coefficients (0,1,−s). Their intersection is \(W=(t,s,1)\). The line through W and \(D_\infty\) has coefficients (1,1,−t−s) and intersects \(\ell_x\) at (t+s,0,1), the output. All are recorded by their two defining incidence pairs.

For multiplication, transfer the second to (0,s,1), meet its horizontal line with the vertical line through U, obtaining \(A_0=(1,s,1)\). The line through O and \(A_0\) has coefficients (−s,1,0). Intersect it with the vertical line through (t,0,1) to get \(B_0=(t,ts,1)\). Its horizontal line has coefficients (0,1,−ts); intersect with \(\ell_y\) and transfer along \(D_\infty\) back to \(\ell_x\), obtaining (ts,0,1). Both addition and multiplication handle zero inputs without degeneracy.

To require equality between scalar wire names T,S, introduce a fresh vertical line through T and \(Y_\infty\), and require S incident to that line. Its unique intersection with \(\ell_x\) forces equality. The vertical line has coefficients (1,0,−t).

Every join defining a line is between distinct points: a finite point and a prescribed infinite point, or in the single special case O and (1,s,1), distinct because their first affine coordinates differ. The frame join UV is between distinct fixed points. Every intersection used above is of distinct lines: coordinate axes with the diagonal direction, horizontal and vertical lines, the nonvertical OA line with a vertical line, and the horizontal line with the vertical y-axis. This verifies uniqueness directly, including at zero wires. Thus these are valid projective gate constraints rather than generic-position identities that might fail at particular algebraic solutions.

All original point and line names in this construction have a displayed coordinate equal to 1. On every satisfying assignment of the bounded arithmetic system of Section 4, every scalar input/output wire has absolute value at most two. The only extra coordinates used in the displayed gate gadgets are t,s,t+s,ts and their negatives, all bounded in absolute value by four even if one uses only the input bounds rather than the stronger output bound. Frame coordinates are at most one. Thus every original symbolic point and line coordinate has absolute value at most four on every such assignment. This uniform bound will also hold for the private marker vectors added next.

### 5.3. Partial entries and private rank-one tests

For every required incidence between original point p and original line \(\ell\), specify \(S(p,\ell)=0\). For the nonincidences in the frame and finite-wire convention above specify their squared dot to be 1. Include the 3-by-3 coordinate identity block. For each original point p and one of its displayed coordinates \(p_k=1\), specify \(S(p,e_k)=1\) against the corresponding original coordinate line; for every original line \(\ell\) with a chosen displayed coordinate \(\ell_k=1\), specify \(S(e_k,\ell)=1\) against the corresponding coordinate point. Here the notation e_k means the coordinate name of the appropriate family.

We then add private markers to force each original point's row factor and each original line's column factor to have rank one in **every** PSD factorization of a completion with dimension at most three. For each original point p, with chosen coordinate k equal to 1, introduce two fresh test column names, one for each j≠k, with forward vectors

\[
 v_j=e_j-p_j e_k .
\tag{11}
\]

Specify \(S(p,v_j)=0\) for both. On the two original coordinate rows \(e_j\) with j≠k, prescribe the 2-by-2 identity block against these new columns. These assignments hold exactly for (11): \(p^Tv_j=p_j-p_jp_k=0\) and \(e_l^Tv_j=\delta_{lj}\) for l,j≠k. For each original line \(\ell\), similarly add two fresh test **rows** with vectors \(u_j=e_j-\ell_j e_k\) and the analogous zeros and identity against the corresponding two original coordinate columns.

Every new test coordinate is bounded by four on the bounded forward assignments, and every new test row or column has a specified 1 in its identity block. The original row and column sets include all named gates and frame representatives. The testing construction is applied once to them; there is no recursive need to test newly added marker names. No other entries are specified: leave them all as ?. The construction is consistent because every specified value is an exact identity of the forward frame and gate vectors on a satisfying assignment. In particular overlapping specifications never demand both 0 and 1. Even if two point names evaluate to the same projective vector, they remain distinct row names with their own fresh markers. All constants specified in S are 0 or 1. Every row and column has a specified 1 by the coordinate condition for original names or the identity condition for markers.

**Lemma 2 (exact completion equivalence).** For F=Q or R the circuit of Section 4 has a solution over F if and only if S has a nonnegative completion over F of PSD rank at most three. Furthermore whenever a circuit solution exists there is such a completion with all entries at most \(K=2304\).

*Forward.* Assign the displayed point and line vectors over F by the explicit affine gate formulas for the satisfying circuit assignment, and the marker vectors by (11). Use their PSD outer products pp^T and \(\ell\ell^T\) as the row and column factors. The trace entry is \((p^T\ell)^2\) and agrees with every specified 0 and 1 by construction. All unspecified entries are now nonnegative and in F. They are bounded by

\[
 (3\cdot4^2)^2=2304
\tag{12}
\]

because both vectors have all three coordinates of absolute value at most four. The bound is independent of the input circuit size. These are genuine F-valued PSD factors, not approximate ones.

*Reverse: force the ranges.* Suppose a completion has PSD rank at most three, choosing factors of order exactly three by padding. For any original point p, the two private tester column factors have ranges whose sum has dimension at least two: otherwise both nonzero column factors would be proportional as symmetric rank-one PSD matrices on the same line, which is impossible because their submatrix against the two coordinate row factors is the 2-by-2 identity. The two specified trace zeros against the row factor of p now force its range into the orthogonal complement of this at-least-two-dimensional span. Hence its rank is at most one. Its specified positive coordinate entry forces it nonzero, so its rank is exactly one. Likewise every original line factor has rank exactly one by the transposed tester. No assumption has been made about the ranks of the test factors themselves.

For every original row factor choose a nonzero F-valued column vector in its range and call it \(p'\); for every original column factor choose such a vector \(\ell'\). This is possible by using a nonzero column of the factor matrix itself. Each nonzero rank-one symmetric PSD matrix over F has the form \(\gamma p'p'^T\) with some positive scalar \(\gamma\in F\): choose a nonzero coordinate of p' and solve for the scalar at that diagonal entry using symmetry and rank one. But the actual value of \(\gamma\) is irrelevant. The trace zero/nonzero constraints are exactly

\[
 p'^T\ell'=0\quad\hbox{or}\quad p'^T\ell'\ne0
\tag{13}
\]

respectively, by the geometric PSD orthogonality identity. In particular when F=Q all extracted directions have rational coordinates; neither a normalized vector nor a rational square root of \(\gamma\) is needed.

*Reverse: decode the frame and gates.* The original 3-by-3 identity block forces its three point-direction vectors to be independent. Indeed each has nonzero pairing with exactly its corresponding coordinate line among the three. Any linear dependence, paired with these three line directions in turn, has every coefficient zero. In their F-valued basis the line directions are exactly the corresponding dual axes up to nonzero scalars. Change coordinates using that rational (or real) basis, and use the three nonincidences of \(F_0\) to see that all three of its coordinates are nonzero. Rescale the basis vectors individually by those coordinates. The coordinate point and line directions remain the corresponding axes and \(F_0\) now has projective coordinates (1,1,1). This is an invertible basis change over F, with the dual inverse change for line coefficients. It preserves all incidences; no nonprojective length assertion is required.

The frame joins and intersections then have exactly the projective locations in Section 5.1. A scalar point is on \(\ell_x\) and is not on \(\ell_\infty\), so it has unique finite representation \((t,0,1)\) over F, including t=0. Since the explicitly specified pairs are points and lines in this coordinate frame and every relevant join/intersection is unique for all input values, induction through the gate constraints in Section 5.2 yields exactly the circuit's scalar additions, products and equalities. Constant zero and one are the fixed O,U. This recovers an F-valued circuit solution. The rational implication uses only finite-dimensional F-linear operations on the factor entries, and never demands that the outer product be a square over F. This proves the lemma.

## 6. Exact constant-palette matrix reduction

Apply Section 4 to the input polynomial f, construct S by Section 5, let h be its number of unspecified positions, and set

\[
 M_f=M(S,2304),\qquad k_f=3+2h.
\tag{14}
\]

All computations are purely symbolic on the finite incidence lists, tester identities, and fixed missing-entry gadget. No witness search or nonrational arithmetic is performed. The entries of \(M_f\) are either a specified 0 or 1 of S, or 0 or 2304 from the new entries of \(2304 P(1)\); the palette is exactly the claimed fixed set (some outputs may use fewer values). Every row and column of S has a specified 1, which remains; every added private row and column has a nonzero corner in its identity block. Hence there are no zero rows or columns.

The point/line system has a constant number of names per scalar gate or equality, including the frame; the marked rank-one tests add just two names for each original name. Thus its rectangular size is polynomial in the input polynomial's bit length. The number of unspecified entries is at most the product of its dimensions, and the completion gadget adds 2h to each dimension. The entire output array can be written in polynomial bit time, even in the unary convention for its three fixed entry values. Its threshold is polynomially bounded and computed explicitly.

Lemma 1 and Lemma 2, together with Section 4, give

\[
 \operatorname{psdrank}_{\mathbb Q}(M_f)\le k_f
 \quad\Longleftrightarrow\quad
 S\text{ has a nonnegative rational PSD-rank-}\le3\text{ completion}
 \quad\Longleftrightarrow\quad f\text{ has a rational zero}.
\tag{15}
\]

For the rational forward direction the completion bound needed in Lemma 1 holds by (12); the reverse direction requires no bound restriction on the completed missing entries. In the real field the same chain of forward implications starts from the always-existing real witness of Section 4, with bounded coordinates and therefore the same K=2304. Thus

\[
 \operatorname{psdrank}_{\mathbb R}(M_f)\le k_f
\tag{16}
\]

for every input f, even if f has no rational zero. This establishes the promised hardness exactly. In particular we do not use a separation between a rationally unattainable minimum and an approximation procedure; the rank and all trace entries are exact.

For the symmetric version, if M has size p by q define

\[
 Z(M)=\begin{pmatrix}
 0_{p\times p}&M\\
 M^T&0_{q\times q}
 \end{pmatrix}.
\tag{17}
\]

This is symmetric nonnegative with zero diagonal and the same entry palette, and has no zero row or column if M has none. Permuting columns turns it into the block-diagonal matrix with the two rectangular blocks M and \(M^T\). By additivity from (4),

\[
 \operatorname{psdrank}_F Z(M)
 =2\,\operatorname{psdrank}_F(M),\qquad F=\mathbb Q,\mathbb R .
\tag{18}
\]

The reduction \(f\mapsto(Z(M_f),2k_f)\) proves the entire symmetric zero-diagonal assertion with the same guarantees. This is a symmetric *PSD rank* question, still allowing independent row/column factor families, not a claim about CPSD factors whose families coincide.

## 7. The reverse reduction and computability consequences

It remains to show the other polynomial-time reduction, taking proper account of what a rational PSD factor means.

Every rational PSD matrix P of order k has a rational rectangular Gram factorization \(P=XX^T\) with X of size k-by-4k. To prove it, perform symmetric Gaussian elimination with rational arithmetic. If P is zero, use zero factors. If not, it has some strictly positive diagonal entry (a PSD matrix with all diagonals zero is zero by its 2-by-2 principal submatrices). Permute that pivot to the first position; the Schur complement after elimination remains rational PSD by completing the square. Iterate to obtain a rational factorization \(P=L D L^T\), allowing a permutation, with D diagonal and its positive entries positive rationals and the remaining entries zero. Each entry of D is a sum of four rational squares by the four-square theorem. Multiplying these four scalars by the corresponding column of L yields the claimed rational rectangular Gram representation, with zero padding if fewer columns are needed. No rational square Cholesky factor of order k is asserted.

Consequently (1) is equivalent to the existence of rational matrices
\(X_i,Y_j\in\mathbb Q^{k\times4k}\) satisfying directly

\[
 M_{ij}=\operatorname{Tr}(X_iX_i^T Y_jY_j^T)
       =\sum_{\alpha=1}^{4k}\sum_{\beta=1}^{4k}
                   (X_{i,\alpha}^T Y_{j,\beta})^2
 \quad\text{for all }i,j,
\tag{19}
\]

where \(X_{i,\alpha},Y_{j,\beta}\) denote columns of these rectangular rational Gram witnesses. The Gram proof uses additional columns only to certify PSD of the k-by-k factors; it does not increase their stipulated order k. Conversely any rational solution of (19) directly yields PSD rational k-by-k factors by those Gram products.

If k exceeds min(p,q), the answer for a nonnegative M is automatically affirmative, since the ordinary row- or column-diagonal factorization supplies PSD factors in dimension min(p,q); if k=0 the zero case is immediate. Thus one may restrict k≤min(p,q), and the polynomial system (19) has polynomial length in the input. Clear denominators in each equality, then combine into one integer-coefficient polynomial by summing their squared left-hand sides. Over Q the sum of squares is zero exactly when every equality holds. The expansion of (19) has polynomial size and degree at most four, and the final single equation has degree at most eight and polynomial size. This proves the unconditional polynomial-time reduction of (2) to \({\rm H10}_{\mathbb Q}\), also when the input problem is restricted to the promised class. Promise testing is not needed for this reverse reduction. It completes Theorem 1.

Both problems are recursively enumerable by enumerating rational tuples and exact checking. The unconditional polynomial-time equivalence transfers any decidability or Turing-degree conclusion about \({\rm H10}_{\mathbb Q}\). In particular if the reported theorem [O] is accepted, the rational PSD-rank threshold problem is undecidable and has Turing degree \(0'\), with the same hardness even when a real factorization of the required order is guaranteed to exist. This is a conditional transfer, not an independent proof of rational Diophantine undecidability. The reported stronger theorem [BB] supplies a fixed Diophantine definition of the integers in Q; its acceptance gives recursively enumerable completeness under computable many-one reductions, since it transfers the integer Hilbert-tenth problem by adjoining the fixed integer-defining equation for each variable. This is distinct from the Turing reduction in [O, Corollary 7.1].

## 8. References and priority scope

[S1] Yaroslav Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27 (2017), [DOI 10.1137/16M1080616](https://doi.org/10.1137/16M1080616), [arXiv:1606.09065v1](https://arxiv.org/abs/1606.09065v1). Actual Theorems 2.3, 7.1 establish the real ETR classification. Example 4.7, Lemma 4.8 and Definition 5.3, Lemmas 5.4–5.5 give the prior missing-entry PSD gadget. Definition 5.1 and Lemma 5.2 give its separate sqrt condition; §§6–7 give the prior rank-three arithmetic and rational-versus-field separation (the last paragraph treats univariate irreducible roots). These are the specific primary mechanisms credited. We do not claim their general real reduction or the first separation example. This manuscript explicitly proves the field-safe missing-entry operations, reads rational projective vectors rather than rational scalar square roots, and obtains the fixed integer palette and always-real promise by its bounded projective circuit.

[S2] Yaroslav Shitov, *A universality theorem for nonnegative matrix factorizations*, [arXiv:1606.09068v2](https://arxiv.org/abs/1606.09068v2), and expanded [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf), January 2021, Question 15, Theorem 17. The expanded theorem explicitly identifies rational nonnegative rank with rational Diophantine decidability; its proof uses the nonsquare denominator \(z^2-1/2\) to convert unbounded rational witnesses into a bounded cube. We credit this exact compactification antecedent, not a novelty claim on rational nonnegative rank. Our common homogenized small-gate circuit is the finite-palette implementation used for PSD rank.

[S3] Yaroslav Shitov, *Further \(\exists\mathbb R\)-complete problems with PSD matrix factorizations*, Found. Comput. Math. 24 (2024), 1225–1248, [DOI 10.1007/s10208-023-09610-1](https://doi.org/10.1007/s10208-023-09610-1). The general real/complex PSD, phaseless and CPSD real-feasibility decision complexities are prior. The accessible primary abstract and the indexed theorem descriptions concern the real-existential classifications, not the promised rational PSD-factor threshold here; no general first real feasibility claim.

[GFR] H. Fawzi, J. Gouveia and R. Z. Robinson, *Rational and real positive semidefinite rank can be different*, Operations Research Letters 44 (2016), 59–60, [arXiv:1404.4864](https://arxiv.org/abs/1404.4864). Earlier rational versus real separation examples credited.

[RO] B. Stone, *Rational orthogonal support is as hard as Hilbert's tenth problem over the rationals*, January 1, 2027, [immutable proof](https://github.com/blakestone-x/math/blob/8b882c8d43e8aa10a5cc853a97f63de14ef27e78/Linear-Algebra/DjokovicSeveriniSzollosi-HallHe-RationalOrthogonalSupport-HilbertTenthEquivalence-RealFeasiblePromise-20270101/paper.md). Its zero-safe affine projective arithmetic is the point-line construction reused in Section 5, adapted to rectangular PSD factors and explicit rank-one tests rather than rational orthogonal support completion.

[CP] Earlier repository result, *Linear-order exact reduction from nonnegative rank to completely positive rank excess: positive definite inputs with supplied rational Gram factors, and real/rational rank transfer*, December 25, 2026, [repository manuscript](https://github.com/blakestone-x/math/blob/main/Computer-Science/Shitov-Linear-Positive-Definite-CP-Rank-Excess-Field-Transfer-20261225/manuscript.md). Theorem C proves rational CP-width undecidability-equivalence via rational nonnegative rank; it is distinct from rational PSD threshold, whose factor dimension and rationality conditions differ. No first rational CP result is claimed.

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, family 004, October 6, 2026, [immutable primary manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf). Theorem 1.1 and Corollary 7.1 state negative decidability and Turing degree \(0'\). Used solely as an announced arithmetic antecedent for explicitly conditional corollaries.

[BB] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, [arXiv:2612.08971v2](https://arxiv.org/abs/2612.08971v2), Theorem A and Corollary 1.1(2). The stated integer-definition theorem is used solely for the conditional recursively enumerable many-one completeness consequence.

Direct primary/source comparison above distinguishes known rational NMF, field-separation and real PSD-rank results from the present real-feasible finite-palette rational PSD threshold reduction. No claim of priority to the compactification insight, projective arithmetic generally, or the missing-entry gadget itself. Three independent internal mathematical reconstructions checked the field-safe gadget deletion, projective circuit, real-feasible promise, palette and reverse Gram encoding. Broad own-repository semantic and untruncated relevant category-tree checks, direct raw WRS/AIRR screening and current primary-source checks found the credited adjacent results but no exact matching rational finite-palette threshold theorem. This is a scoped priority assessment, not an exhaustive external-priority certification.

