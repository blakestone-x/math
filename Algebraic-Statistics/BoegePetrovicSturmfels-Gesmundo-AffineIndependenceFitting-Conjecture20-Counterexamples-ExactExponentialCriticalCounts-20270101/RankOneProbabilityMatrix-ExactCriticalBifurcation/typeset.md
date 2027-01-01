# An exact bifurcation criterion for real affine-distance fitting of rank-one probability matrices

Blake Stone — January 1, 2027

## Abstract

Boege, Petrović and Sturmfels' 2022 uniqueness conjecture for real affine Euclidean-distance critical points fails even when the strictly positive input probability matrix itself already has rank one. We give a complete exact classification of the real critical points for every such rank-one matrix input in every rectangular format. A single explicit quartic discriminant criterion in the centered marginal norms separates one, three, and at the transition two distinct real critical points. In the three-point regime the data matrix is the unique global minimizer, a second strict local minimum has signed entries, and the remaining point is a nondegenerate saddle. The three-point regime persists for unrestricted nearby positive data. We determine exactly which matrix formats permit this phenomenon from strictly positive rank-one input and supply a particularly simple rational \(6\times6\) example. This complements the preceding all-format three-mode counterexamples, where the competing fit points themselves are strictly positive.

## 1. Statement and source scope

Let \(m,n\ge2\), \(p\in\mathbb R^m,q\in\mathbb R^n\) be strictly positive probability vectors, and let the data matrix \(P=pq^{\mathsf T}\). Write \(u={\bf1}/m\), \(v={\bf1}/n\). Fit \(P\) in squared Frobenius distance on the full real normalized rank-one matrix variety
\[
 {\cal S}=\{xy^{\mathsf T}: {\bf1}^{\mathsf T}x
                     ={\bf1}^{\mathsf T}y=1\}.
\]
As in the preceding paper [P], this is precisely the affine section by total sum one of the rank-one cone; it includes matrices with negative entries. Every normalized factorization is unique, its factors being the row and column marginals. Thus it is a global smooth parametrization, and we may count critical points in its affine factor coordinates. Rank zero does not occur in this section.

Let
\[
       a=\sqrt m\|p-u\|,\qquad b=\sqrt n\|q-v\|,\qquad
       A=a^2,\quad B=b^2 .
\]
Define
\[
 \Delta(A,B)=\frac{27}{256}A^2B^2-\frac98AB-1-A-B.        \tag{1}
\]

**Theorem.** For every such rank-one strictly positive probability input, the number of distinct real affine-distance critical points is exactly one when \(\Delta<0\), exactly two when \(\Delta=0\), and exactly three when \(\Delta>0\). The data matrix itself is always a nondegenerate strict global minimum. In the three-point regime the other two points are signed matrices, one a second nondegenerate strict local minimum and the other a nondegenerate saddle of index one. In the two-point regime the additional critical point is degenerate with one-dimensional Hessian kernel. In the three-point regime the count, nondegeneracy, and Morse indices persist on a relatively open neighborhood of \(P\) in the full positive probability-matrix hyperplane, not merely among rank-one data.

In particular, a format \(m\times n\) admits a strictly positive rank-one input in the three-point regime if and only if
\[
          \Delta(m-1,n-1)>0.                            \tag{2}
\]
Up to transposition the minimal formats under coordinatewise order satisfying (2) are \(2\times23,\ 3\times10,\ 4\times7,\ 5\times6\). The smallest square format is \(6\times6\). This is an exact classification for **rank-one inputs**, not a claim to characterize all possible counts for arbitrary matrix data outside this subfamily.

The original affine-distance uniqueness conjecture of Boege, Petrović and Sturmfels [1], Conjecture 20, explicitly includes all real critical points, not only nonnegative fitted matrices. Gesmundo [2], Problem 13, and the NLA catalogue [3], TR-41, ask the broader real-count question on probability data, including signed candidates. The preceding paper [P] disproves the conjecture with competing strictly positive fitted tensors in every format with at least three nontrivial modes. The present companion shows a different mechanism already in two modes, and gives its exact threshold.

## 2. Exact reduction to two real scalars

If \(a>0\), set \(e=(p-u)/\|p-u\|\); otherwise choose any centered real unit vector \(e\perp{\bf1}\). Likewise choose \(f\) using \(q-v\), or any centered real unit vector if \(b=0\). Write all normalized factors as
\[
  x=u+(s e+w)/\sqrt m,\qquad
  y=v+(r f+z)/\sqrt n,\qquad
  w\perp{\bf1},e,\quad z\perp{\bf1},f .
\]
These coordinates are not restricted by cellwise positivity. We have
\[
 m\|x\|^2=1+s^2+\|w\|^2,\qquad m\langle x,p\rangle=1+a s,\qquad
 n\|y\|^2=1+r^2+\|z\|^2,\qquad n\langle y,q\rangle=1+b r.
\]
Multiply the squared Frobenius-distance objective by \(mn>0\) and omit the additive data constant. It becomes
\[
 (1+s^2+\|w\|^2)(1+r^2+\|z\|^2)
                      -2(1+a s)(1+b r).                \tag{3}
\]
Every real critical point has \(w=z=0\), because the orthogonal derivatives are those variables times strictly positive factors. Their Hessian sector at zero is positive definite and has zero mixed derivatives to the other variables. Thus the count and nonpositive Hessian eigenvalues are determined entirely by
\[
     F(s,r)=(1+s^2)(1+r^2)-2(1+a s)(1+b r).
\]
Its stationarity equations are
\[
       s(1+r^2)=a+ab r,\qquad
       r(1+s^2)=b+ab s.                                 \tag{4}
\]
This reduction remains valid when \(a=0\) or \(b=0\), by the arbitrary centered directions chosen above.

## 3. The scalar quartic gives all signed critical points

Put \(h=ab\ge0\) and \(t=h-sr\). Equations (4) become the two linear relations
\[
                        s=a+t r,\qquad r=b+t s.         \tag{5}
\]
The singular values \(t=\pm1\) of this two-by-two linear system must be checked directly.

If \(t=1\), (5) implies \(a+b=0\); since \(a,b\ge0\), they would both be zero and \(s=r\). But \(sr=h-t=-1\) would then equal \(s^2\), impossible over the reals. If \(t=-1\), (5) implies \(a=b\) and \(s+r=a\). The defining equality would require \(sr=a^2+1\), impossible for real numbers with sum \(a\) (their product is at most \(a^2/4\)). Thus no real stationary point has \(t=\pm1\).

For all remaining \(t\), solve (5):
\[
                 s=\frac{a+t b}{1-t^2},\qquad
                 r=\frac{b+t a}{1-t^2}.                \tag{6}
\]
The remaining equation \(sr=h-t\) is equivalent to
\[
             (h-t)(1-t^2)^2=(a+t b)(b+t a).
\]
The difference of the two sides factors as \(-t R(t)\), where
\[
 R(t)=t^4-h t^3-2t^2+3h t+1+a^2+b^2
      =(t^2-1)^2-h\,t(t^2-3)+a^2+b^2.                  \tag{7}
\]
Hence \(t=0\) always yields the stationary point \((s,r)=(a,b)\), the data itself. Every other real stationary point is given by a real root of (7) different from \(\pm1\), with (6), and conversely every such root yields a real stationary point. Distinct \(t\)'s give distinct points because \(t=h-sr\) is recovered from their coordinates.

We exclude all roots of (7) with \(t\le\sqrt3\), except possibly the already excluded singular values. For \(0\le t\le\sqrt3\), the term \(-h\,t(t^2-3)\) is nonnegative, as are the other two terms in (7). If it vanishes jointly with the others, then \(a=b=0,\ t=1\), already excluded. For \(t<0\), the scalar function \(t(3-t^2)\) is at least \(-2\), its minimum on that half-line occurring at \(t=-1\), as is verified by its derivative \(3-3t^2\). Therefore
\[
 R(t)=(t^2-1)^2+h\,t(3-t^2)+a^2+b^2
           \ge (t^2-1)^2+(a-b)^2\ge0.
\]
Equality in this region requires \(t=-1\) and \(a=b\), also excluded. This proves that every nontrivial real stationary point arises from a root \(t>\sqrt3\) alone. In particular the zero-contrast cases \(a=0\) or \(b=0\) cannot supply other stationary points, as is also immediate from (7).

On \(t>\sqrt3\) the derivative factors exactly:
\[
                   R'(t)=(t^2-1)(4t-3h).                \tag{8}
\]
If \(T=3h/4\le\sqrt3\), the quartic is strictly increasing on this interval and starts at \(R(\sqrt3)=4+a^2+b^2>0\). Hence it has no root there. If \(T>\sqrt3\), it decreases strictly to \(T\) then increases strictly to infinity, so it has no root when \(R(T)>0\), a unique double root when \(R(T)=0\), and exactly two distinct simple roots when \(R(T)<0\), one on each side of \(T\). Direct substitution gives
\[
 R(T)= -\frac{T^4}{3}+2T^2+1+a^2+b^2
      =-\frac{27}{256}A^2B^2+\frac98AB+1+A+B
      =-\Delta(A,B).                                   \tag{9}
\]
If \(\Delta\ge0\), then \(T^4/3\ge2T^2+1+a^2+b^2\) implies \(T^2>6\), so \(T>\sqrt3\). Therefore the root classification is valid for *all* \(a,b\ge0\) just in terms of the sign of (1). At \(\Delta=0\), \(R''(T)=4(T^2-1)>0\), confirming multiplicity exactly two. This proves the announced real critical counts, including the transition.

## 4. Exact Hessian, sign of the factors, and stability

The Hessian of \(F\) divided by two is
\[
 \begin{pmatrix}
        1+r^2 & 2sr-h\\
        2sr-h & 1+s^2
 \end{pmatrix}.
\]
Both diagonal entries are positive. At the data point \(s=a,r=b\), its determinant is \((1+a^2)(1+b^2)-h^2=1+a^2+b^2>0\). The data matrix is moreover the unique global minimizer because its distance is exactly zero.

For \(t\ne0\) at a stationary point, use (5) in the form \(a=s-t r,\ b=r-t s\). Multiplication gives
\[
 h=(1+t^2)sr-t(s^2+r^2).
\]
Substitution of \(sr=h-t\) and cancellation of \(t\) yields \(s^2+r^2=th-1-t^2\). The determinant of the half Hessian is then
\[
 \begin{split}
  (1+s^2)(1+r^2)-(2sr-h)^2
  &=1+s^2+r^2+(h-t)^2-(h-2t)^2\\
  &=t(3h-4t).                                          
 \end{split}\tag{10}
\]
All nontrivial roots have \(t>\sqrt3>0\). The smaller of the two roots in the three-point case has \(t<T=3h/4\), and thus positive Hessian determinant. This is a strict local minimum. The larger has \(t>T\) and hence negative determinant, so it is a saddle of index one. At the double root the determinant is zero but the diagonal is positive; the two-by-two Hessian has precisely one zero eigenvalue and one positive eigenvalue. As the orthogonal factor sector in (3) is positive definite, these classifications hold for the full normalized rank-one variety. At the transition we make no further claim about a higher-order minimum or saddle type.

The two additional critical points in the three-point regime, and the additional point at the transition, necessarily have \(a,b>0\) by \(\Delta\ge0\). Since \(t>\sqrt3\), equation (6) gives \(s<0,r<0\). By (4), \(s<0\) forces \(1+b r<0\), and \(r<0\) forces \(1+a s<0\). These are the scaled inner products \(\langle y,q\rangle\) and \(\langle x,p\rangle\), respectively. Because \(p,q\) are strictly positive, each fitted factor must therefore have a negative entry; each also has a positive entry since its sum is one. Their product matrix has negative entries (take a negative entry in one factor and a positive entry in the other). The additional points are genuine real *signed* rank-one matrices, not artifacts of choosing a representative of a positive rank-one tensor. The conjecture explicitly counts them.

For \(\Delta>0\), all three critical points are nondegenerate. The global compactness/perturbation argument is the one in [P], Section 6; for completeness it is short here. For any positive probability matrix data \(P'\), stationarity in normalized factors satisfies
\[
 \|y\|^2(x-u)=\operatorname{Proj}_{{\bf1}^\perp}P'y,
 \qquad
 \|x\|^2(y-v)=\operatorname{Proj}_{{\bf1}^\perp}(P')^{\mathsf T}x.
\]
Since \(\|P'\|_F\le1,\ \|y\|\ge1/\sqrt n,\ \|x\|\ge1/\sqrt m\), every real stationary factor pair obeys \(\|x-u\|\le\sqrt n,\ \|y-v\|\le\sqrt m\), uniformly over all probability data. The real implicit function theorem continues the three nondegenerate points uniquely in disjoint small neighborhoods under arbitrary small perturbations of the data, preserving indices and the strict signed-entry inequalities of both new points. If additional real stationary points were created arbitrarily close to \(P\), their uniformly bounded factors would have a subsequential limit stationary at \(P\), contradicting the local unique continuations. This gives exactly three real points on an open probability-data neighborhood, including points with no special rank-one structure. The same argument applies to the one-point regime. No claim of equal local-minimum values is made for arbitrary nearby data.

## 5. Exact format threshold

For strictly positive probability vectors, the squared contrast ranges are
\[
        0\le A=m\|p-u\|^2<m-1,\qquad
        0\le B=n\|q-v\|^2<n-1.
\]
Every interior value in each interval is attained independently, for example by moving from the uniform vector along a straight segment toward a point mass without reaching the point mass. The function \(\Delta\) in (1) is separately convex in \(A\) and \(B\) on the nonnegative rectangle. The maximum over the closed rectangle \([0,m-1]\times[0,n-1]\) thus occurs at a corner, by maximizing one coordinate at a time. Its three corners with at least one coordinate zero have strictly negative values, since \(\Delta(0,B)=-1-B\), \(\Delta(A,0)=-1-A\). Consequently an interior \(\Delta>0\) is possible if and only if the fourth corner \((m-1,n-1)\) has strictly positive value: necessity follows from the corner maximum bound, and sufficiency by continuity and attainable interior contrasts. This proves (2).

For clarity multiply the corner inequality by 256:
\[
 27(m-1)^2(n-1)^2
    -288(m-1)(n-1)-256(m+n-1)>0.                        \tag{11}
\]
For fixed \(m\), the left side as a quadratic in \(n-1\) has positive leading coefficient and negative constant term, hence exactly one positive threshold, and remains positive beyond it. Direct substitution shows that the smallest admissible \(n\ge m\) for \(m=2,3,4,5\) is respectively \(23,10,7,6\). For example the first positive corner values of \(\Delta\) are \(2.296875,\ 1.921875,\ 3.921875,\ 9.6875\), all exact terminating rationals; the immediately preceding integer corners have nonpositive values. For \(m=n=5\) the corner value is precisely zero. For \(m=6,n=6\) it is positive. If a format admits a three-point rank-one target, so does any larger format: the same contrast pair can be realized as interior values in that larger range. Thus all \(m,n\ge6\) satisfy (2), and the minimal coordinatewise formats, up to interchange, are exactly the four listed above.

This threshold concerns strictly positive rank-one input data. In formats where (11) fails, no such input has the three-point regime; it does not exclude multiple critical points for other full-rank probability inputs in those formats.

## 6. Explicit rational \(6\times6\) example

In the smallest square format take
\[
       p=q=(11/12,\ 1/60,\ 1/60,\ 1/60,\ 1/60,\ 1/60).
\]
The strictly positive data \(P=pp^{\mathsf T}\) is already a rank-one probability matrix. Here
\[
            a=b=\frac9{2\sqrt5},\qquad a^2=81/20>4.
\]
For equal contrasts \(a=b=c\), the relation \(s=a+t r,\ r=a+t s\) implies \(s=r\) at every nonexceptional \(t\). Then (4) reduces to
\[
             s^3+(1-c^2)s-c=(s-c)(s^2+cs+1)=0.
\]
Its three distinct real roots in this instance are \(c,\ -2/\sqrt5,\ -\sqrt5/2\). Translating the centered coordinates back into normalized factors, the three stationary matrices are their outer squares:
\[
 \begin{array}{ll}
      p p^{\mathsf T}, &\text{unique global minimum},\\[2pt]
      vv^{\mathsf T},\quad v=(-1/6,7/30,7/30,7/30,7/30,7/30),
                  &\text{index-one saddle},\\[2pt]
      ww^{\mathsf T},\quad w=(-1/4,1/4,1/4,1/4,1/4,1/4),
                  &\text{strict additional local minimum}.
 \end{array}
\]
All normalized factors have rational entries and sum to one. The last two matrices are signed, as required by the theorem. Their labels can be read directly from (10), or from the equal-contrast longitudinal and transverse half-Hessian eigenvalues \(1+3s^2-c^2,\ 1-s^2+c^2\), respectively. At the negative root of smaller magnitude the first is negative and the second positive; at the larger magnitude both are positive. This provides a small fully reproducible rational example of the matrix-side counterexample.

## References and priority scope

[1] T. Boege, S. Petrović and B. Sturmfels, *Marginal Independence Models*, ISSAC 2022, DOI:10.1145/3476446.3536193, arXiv:2112.10287v2, https://arxiv.org/abs/2112.10287 , Conjecture 20. Its exact assertion includes all real affine-distance critical points for nonnegative normalized input, not just fitted points in the probability simplex.

[2] F. Gesmundo, *Geometry of Tensors: Open problems and research directions*, arXiv:2304.10570, https://arxiv.org/abs/2304.10570 , Section 2.4, Problem 13. This asks the broader possible-count question for the affine rank-one section.

[3] *Open Problems in Numerical Linear Algebra*, TR-41, “Stationary independent fits to probability data,” https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-41/README.md , status checked December 30, 2026.

[P] Blake Stone, *An exponential family of real affine-distance critical points for strictly positive independent-product fitting*, January 1, 2027, https://github.com/blakestone-x/math/blob/4889ad2f9fea7460914ccee6c6ee303c8d339d54/Algebraic-Statistics/BoegePetrovicSturmfels-Gesmundo-AffineIndependenceFitting-Conjecture20-Counterexamples-ExactExponentialCriticalCounts-20270101/paper.md . The companion establishes the full uniqueness disproof and exact counts \(3^g\) with all fitted points strictly positive from three-mode blocks, and gives the global affine normalization and compactness/perturbation arguments. The present paper's rank-one-data matrix threshold, complete scalar classification and signed local-minimum mechanism are distinct.

The adjacent binary marginal-independence likelihood nonuniqueness problem of Drton–Richardson (2008) and its recent answer by Z. He, WRS-P002864-v1, https://worldresearchstate.com/research/papers/WRS-P002864/v/1/ , concern the maximum likelihood objective rather than affine Frobenius distance, as discussed in [P]. Targeted current searches for affine-distance rank-one matrix probability-data critical points and Conjecture 20 returned the source and related unconstrained cone Euclidean-distance theory, but no matching rank-one-data matrix bifurcation criterion.
