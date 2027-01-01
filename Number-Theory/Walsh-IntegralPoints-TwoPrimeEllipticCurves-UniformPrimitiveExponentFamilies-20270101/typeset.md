# Uniform integral-point bounds across all prime exponents in Walsh's elliptic-curve questions

Blake Stone — January 1, 2027

## Abstract

P. G. Walsh's 2023 open-problem survey asks for an absolute bound on integral points on \(y^2=x^3-p^a q^b x\) independent of the two distinct odd primes and the positive exponents, and separately asks for a uniform bound on the union of primitive integral points as one exponent varies. Both existence questions follow unconditionally from the 2018–2022 theorem of Alpöge–Ho and classical 2-isogeny descent. We give explicit (very large) absolute bounds, including the stronger uniform bound on the total number of primitive points over **both** exponent parameters at once for fixed primes. The second argument uses an injective normalization of primitive points into finitely many fixed \(S\)-integral point sets. It removes the abc hypothesis in Walsh's fixed-prime finiteness argument. We also give the corresponding results for arbitrarily many fixed prime factors and the uniform per-model bound for general integral Weierstrass equations with a rational point of order two. These are direct credited consequences of the established integral-point and rank inputs, not new general Diophantine height or counting theorems. The sharp numerical maximum requested in Walsh's main question remains undetermined.

## 1. Exact historical questions

P. G. Walsh, *Integral Points on Elliptic Curves: A Journey into Speculative Number Theory*, December 13, 2023, in William Gasarch's Open Problems Column, [primary manuscript](https://www.cs.umd.edu/~gasarch/open/garyw.pdf). In §3.1, p. 7 of the PDF, Open Problem 3 asks for an upper bound independent of the distinct odd primes \(p,q\) on the number of integral points on \(y^2=x^3-pqx\). Open Problem 5 in §3.2, p. 9, asks the analogous absolute bound for \(y^2=x^3-p^2qx\). In §3.3, p. 9, Open Problem 5a asks whether, for fixed distinct odd primes \(p,q\), the union of the sets of primitive integral points on \(y^2=x^3-p^t qx\), over \(t\ge1\), has cardinality bounded by an absolute constant independent of the primes. Finally Open Problem 9, §6, p. 15, asks whether the number of integral points on the model
\[
 E_{a,b}: y^2=x^3-p^a q^b x,\qquad a,b\ge1
 \tag{1}
\]
is bounded independently of \(p,q,a,b\), and also asks for the correct upper bound. The last numerical optimization question is distinct from existence of an absolute bound.

Walsh's definition in §2, p. 4 of the PDF, calls an integral point on (1) imprimitive if either \(a\ge4\) and \(p^2\mid x\), or \(b\ge4\) and \(q^2\mid x\); all other points are called primitive. This does not mean \(\gcd(x,y)=1\). We use exactly this divisibility definition. The scaling remark immediately after the definition notes that an imprimitive point is inherited from a model with smaller exponent(s). In §6, p. 15, the author derives fixed-\(p,q\) finiteness of the primitive points in the union of models using the abc conjecture. We show instead a uniform unconditional bound.

Let
\[
 C_0=7^{2^7}=7^{128}.
\]
The following statements count every affine integral point \((x,y)\), including both signs of \(y\), so they also bound conventions counting just nonnegative \(y\).

**Theorem A.** For every pair of distinct primes \(p,q\) (even or odd) and every pair of positive integers \(a,b\),
\[
 \# E_{a,b}(\mathbb Z)\le 16 C_0^9=16\cdot7^{1152}.
 \tag{2}
\]
In particular the existence of absolute upper bounds in Walsh's Open Problems 3, 5 and 9 holds unconditionally. We do not assert optimality of (2).

For every pair of fixed distinct primes \(p,q\), counting the exponent pair together with every primitive point,
\[
 \#\{(a,b,x,y):a,b\ge1,\ (x,y)\text{ primitive on }E_{a,b}\}
 \le 256 C_0^9.
 \tag{3}
\]
If \(b=1\) is fixed, the same bound becomes \(64 C_0^9\) instead of \(256 C_0^9\); this settles Open Problem 5a unconditionally, even when counted by exponent and point rather than just the union of point coordinates. These upper bounds do not claim the small maxima suggested by the survey's experiments.

**Theorem B.** More generally, for \(D>0\) with \(t=\omega(D)\) distinct prime factors, the model \(y^2=x^3-Dx\) has at most
\[
 2^{2t} C_0^{2t+5}
 \tag{4}
\]
affine integral points. For a fixed set of \(t\) distinct primes \(p_1,\ldots,p_t\) and every vector of exponents \(a_i\ge1\), let \(D=\prod_i p_i^{a_i}\). Extend Walsh's definition of primitive to require that \(p_i^2\nmid x\) whenever \(a_i\ge4\). The total number of tuples \(((a_i)_i,x,y)\) with a primitive integral point over all positive exponent vectors is at most
\[
 4^t 2^{2t} C_0^{2t+5}.
 \tag{5}
\]
This is uniform in the actual primes. For each fixed prime set and each residue class of the exponents modulo four, the sets of normalized integral points increase with the exponents and eventually stabilize, when all exponents are sufficiently large within that class, at exactly the full \(S\)-integral point set of the reduced model with denominators supported on the fixed prime set.

For an arbitrary nonsingular integral model \(E:y^2=x^3+A x^2+B x\), \(A,B\in\mathbb Z\), write \(t=\omega(B(A^2-4B))\). Here \(\omega(N)\) always counts distinct primes dividing \(|N|\ne0\). Then
\[
 \#E(\mathbb Z)\le 2^{2t} C_0^{2t+7}.
 \tag{6}
\]
Thus every such integral model with a rational point of order two at the origin has a uniform bound depending only on the number of primes dividing the cubic discriminant. These are coarse consequences of the existing general counting theorem.

## 2. Exact established inputs

Levent Alpöge and Wei Ho, *The second moment of the number of integral points on elliptic curves is bounded*, [arXiv:1807.03761v3](https://arxiv.org/abs/1807.03761v3), November 3, 2022, [HTML with exact theorem notation](https://arxiv.org/html/1807.03761v3), Theorem 1.2, assert the following. Let \(K\) be a number field and \(S\) a finite set of places containing all infinite places and all primes \(\mathfrak p\) with \(\mathfrak p^2\mid\Delta\), for the integral short Weierstrass model \(\mathcal E:y^2=x^3+\alpha x+\beta\) with \(\Delta=-16(4\alpha^3+27\beta^2)\ne0\). Then
\[
 |\mathcal E(\mathcal O_{K,S})|
 \le 2^{\operatorname{rank}E(K)}
    C_0^{2|S|+1}
    |\mathrm{Cl}(\mathcal O_{K,S})[2]|.
 \tag{7}
\]
The constant is exactly \(C_0=7^{2^7}\), as printed. Their Remark 1.3 deduces the corresponding integral-point bound by taking \(S\) as small as possible, and Remark 1.5 explicitly discusses the case of nonminimal integral models \(y^2=x^3+d^4\alpha x+d^6\beta\), so there is no quasi-minimality requirement that would interfere with large exponents in (1). Over \(\mathbb Q\) the ring of \(S\)-integers is a localization of \(\mathbb Z\), hence a principal ideal domain, with trivial class group. We use only (7) for this field. Their theorem predates Walsh's survey and receives full attribution for the substantive integral-point estimate.

The second established input is classical descent by a 2-isogeny, e.g. D. Clark, *An arithmetical function associated with the rank of elliptic curves*, Canad. Math. Bull. 34 (1991), 181–185, [DOI 10.4153/CMB-1991-029-4](https://doi.org/10.4153/CMB-1991-029-4), §2 equation (2), or Silverman, *The Arithmetic of Elliptic Curves*, second edition, §X.4. For \(E:y^2=x^3+A x^2+B x\) nonsingular, let
\[
 E':y^2=x^3-2A x^2+(A^2-4B)x.
\]
The maps to rational square classes are given by
\[
 \alpha_E(O)=1,\quad \alpha_E(0,0)=B,\quad
 \alpha_E(x,y)=x\quad(x\ne0),
\]
and the corresponding map on \(E'\) with \(B'=A^2-4B\). The rank identity is
\[
 2^{\operatorname{rank}E(\mathbb Q)}
 =\frac{|\alpha_E(E(\mathbb Q))|\,|\alpha_{E'}(E'(\mathbb Q))|}{4}.
 \tag{8}
\]
This includes the case of additional rational two-torsion. No new 2-descent theorem is asserted in the present note.

## 3. Uniform rank bounds from the prime support

For any rational point \((x,y)\) with \(x\ne0\) on \(E\), and prime \(\ell\nmid B\), the valuation \(v_\ell(x)\) is even. Indeed if it is negative, the monic leading term \(x^3\) has strictly smallest valuation among \(x^3,Ax^2,Bx\) (integral coefficients); hence \(2v_\ell(y)=3v_\ell(x)\), which forces even \(v_\ell(x)\). If \(v_\ell(x)>0\), the term \(Bx\) is uniquely of smallest valuation because \(B\) is an \(\ell\)-adic unit; thus \(2v_\ell(y)=v_\ell(x)\), again even. If \(v_\ell(x)=0\) the assertion is immediate. The possible value \(y=0\) does not affect these cases: uniqueness of a smallest valuation prevents a zero sum whenever the valuation of \(x\) is strictly positive or negative. The two special images \(1,B\) are also supported only on primes of \(B\).

It follows that each square class in \(\alpha_E(E(\mathbb Q))\) is represented by a signed squarefree divisor of \(B\), and the image has cardinality at most \(2^{\omega(B)+1}\). Applying the same argument to \(E'\), with \(B'=A^2-4B\), equation (8) proves
\[
 \operatorname{rank}E(\mathbb Q)
 \le \omega(B)+\omega(A^2-4B)
 \le2\,\omega(B(A^2-4B)).
 \tag{9}
\]
All integers in the arguments of \(\omega\) are nonzero by nonsingularity.

For \(E_D:y^2=x^3-Dx\) with \(D>0\), the dual is \(E_D':y^2=x^3+4Dx=x(x^2+4D)\). Every real point on this dual with \(x\ne0\) has positive \(x\); the special images \(1,4D\) are positive too. Hence its image has size at most \(2^{\omega(4D)}\), with no extra factor two for sign. The original image has size at most \(2^{\omega(D)+1}\). By (8),
\[
 \operatorname{rank}E_D(\mathbb Q)
 \le\omega(D)+\omega(4D)-1\le2\omega(D).
 \tag{10}
\]
This elementary refinement gives rank at most four for the two-prime models even at arbitrary exponents. It requires no rank conjecture.

## 4. Per-model integral bounds

For the short model \(E_D\), its model discriminant is \(64D^3\). If \(t=\omega(D)\), the set of primes with square dividing the discriminant is contained in \(\{2\}\cup\{p:p\mid D\}\). Choose \(S\) to consist of the real place and these primes, so \(|S|\le t+2\). Then \(\mathbb Z\subseteq\mathbb Z[S^{-1}]\). Applying (7), triviality of the class group, and (10) gives
\[
 \# E_D(\mathbb Z)
 \le\# E_D(\mathbb Z[S^{-1}])
 \le 2^{2t}C_0^{2(t+2)+1}.
\]
This is (4), and at \(t=2\) is exactly (2). It works without requiring that \(D\) be fourth-power-free or the equation minimal.

For \(E:y^2=x^3+A x^2+B x\) as in Theorem B, apply the injective integral-coordinate substitution
\[
 X=9x+3A,\quad Y=27y,
\]
which gives the short Weierstrass model
\[
 Y^2=X^3+27(3B-A^2)X+27(2A^3-9AB).
\]
It is isomorphic over \(\mathbb Q\) to the original curve and has the same rational rank. The discriminant of the original displayed model is \(16B^2(A^2-4B)\); the new model has discriminant \(3^{12}\) times this value, as follows either by the standard change-of-variables discriminant formula or direct substitution. Thus all relevant square-dividing primes are in \(\{2,3\}\cup\{p:p\mid B(A^2-4B)\}\), so the set \(S\) including the real place has size at most \(t+3\). By (7), (9), and injectivity of the coordinate map on integral points,
\[
 \#E(\mathbb Z)\le2^{2t}C_0^{2(t+3)+1},
\]
proving (6). We do not claim a bound in terms of only the primes of the minimal discriminant of an arbitrary nonminimal model, since extra prime factors can enter the displayed equation.

## 5. Primitive normalization across the full exponent family

Fix distinct primes \(p_1,\ldots,p_t\), with \(t\ge1\). Every positive exponent \(a_i\) is uniquely written
\[
 a_i=r_i+4k_i,\qquad r_i\in\{1,2,3,4\},\quad k_i\ge0 .
\]
Set \(D_{\mathbf r}=\prod_i p_i^{r_i}\) and \(u_{\mathbf k}=\prod_i p_i^{k_i}\). The map
\[
 (x,y)\longmapsto (X,Y)=(x/u_{\mathbf k}^2,y/u_{\mathbf k}^3)
 \tag{11}
\]
takes every integral point of \(y^2=x^3-D_{\mathbf r}u_{\mathbf k}^4x\) to a point on
\[
 E_{\mathbf r}:Y^2=X^3-D_{\mathbf r}X
\]
whose denominators have prime factors only among the \(p_i\). Let \(S_0\) denote the real place and these \(t\) primes, and \(S=S_0\cup\{2\}\). Then \(S\) contains all the primes required in (7) for each representative short model. Together with (10), the same bound as (4) applies to each finite set
\[
 \# E_{\mathbf r}(\mathbb Z[S^{-1}])\le2^{2t}C_0^{2t+5}.
 \tag{12}
\]

The key additional fact is that **primitive** points map injectively into the disjoint union of these reduced point sets labelled by \(\mathbf r\), even when distinct exponent vectors are allowed in the domain. Suppose two tuples yield the same reduced \(\mathbf r\) and the same point \((X,Y)\). If they have the same \(\mathbf k\), (11) is invertible and the original tuples coincide. If their vectors \(\mathbf k,\mathbf k'\) differ, there is an index \(i\) with \(k_i'>k_i\), interchanging the two tuples if necessary. Their original first coordinates satisfy
\[
 x'=x\prod_{j=1}^t p_j^{2(k_j'-k_j)}.
\]
For \(x\ne0\), as both originals are integral,
\[
 v_{p_i}(x')=v_{p_i}(x)+2(k_i'-k_i)\ge2,
 \qquad a_i'=r_i+4k_i'\ge5.
\]
Consequently the primitivity condition fails for the second tuple. If \(x=0\), then \(x'=0\) is divisible by \(p_i^2\) and again the second tuple fails primitivity. This handles the affine two-torsion point \((0,0)\) as well as every other point. The same contradiction proves injectivity without any ordering assumption on the other exponent coordinates. Distinct residue vectors are separated by their label.

There are only \(4^t\) residue vectors; multiply (12) by \(4^t\) to prove (5). For \(t=2\) this gives \(4^2\cdot2^4C_0^9=256C_0^9\), proving (3). If the second exponent is fixed at one, there are only four representative labels, which gives \(64C_0^9\) for the primitive tuples in Open Problem 5a. In particular the unlabelled union of primitive-coordinate pairs also satisfies that bound. This argument generalizes Walsh's imprimitive scaling observation and does not invoke abc.

Finally fix one residue label \(\mathbf r\). After applying (11), the integral point set for a vector \(\mathbf k\) is exactly the subset of \(E_{\mathbf r}(\mathbb Z[S_0^{-1}])\) satisfying
\[
 u_{\mathbf k}^{2}X\in\mathbb Z,\qquad
 u_{\mathbf k}^{3}Y\in\mathbb Z .
\]
These subsets are nested under coordinatewise increases of \(\mathbf k\). Their union over all nonnegative \(\mathbf k\) is the entire indicated \(S_0\)-integral point set: each pair has denominators involving only the fixed primes, which can be cleared by sufficiently large exponents. That set is finite by (12). Taking coordinatewise maxima of clearing exponents over the finite set proves eventual stabilization exactly, not just bounded cardinality. It also proves eventual absence of primitive points in any unbounded direction for fixed primes, and the uniform total primitive count above is stronger. No numerical effective upper bound for the largest required exponent is inferred from the cardinality theorem.

## 6. A further quartic consequence

Walsh's Open Problem 1 (PDF p. 6) asks whether there is a finite maximum number of positive integer solutions of
\[
 x^2-py^4=-q
\]
as \(p,q\) range over distinct odd primes, and whether any such equation has more than three solutions. The existence part follows immediately from (2): send each solution to
\[
 (X,Y)=(py^2,pyx)
\]
on \(Y^2=X^3-pqX\). Indeed \(Y^2=p^2y^2(py^4-q)=X^3-pqX\); the map is injective on positive solutions, since \(y\) is recovered from \(X/p=y^2\) and \(x=Y/(py)\). Thus the number of such solutions is bounded by \(16C_0^9\) uniformly in \(p,q\), so the set of integer solution counts is bounded and has a finite maximum. Walsh gives examples attaining at least three, but the exact maximum and the existence of more than three solutions are not resolved by this argument.

## 7. Scope

The proof gives explicit uniform upper bounds for Walsh's Open Problems 3 and 5 and the existence portions of Open Problems 1 and 9. Its simultaneous primitive-family bound settles Open Problem 5a and strengthens the fixed-prime finiteness assertion in §6. The sharp optimum in Open Problem 9, the much smaller empirical suggested bounds for these subfamilies, and the separate open questions concerning explicit classification or existence of specific points are not settled.

The essential existing ingredients are the 2-isogeny descent identity and Alpöge–Ho's general theorem for arbitrary affine integral Weierstrass models. We credit both, and claim only their direct application to the survey questions together with the explicit exponent-normalized primitive-family injection. The note is unconditional; it does not depend on any reported 2026 foundational theorem, nor claim novelty for the general \(S\)-integral estimate or standard descent. All source links refer to the actual author manuscripts stated above.

