# Fully real singular vector tuples for all three-way tensor formats with a two-dimensional factor

Blake Stone — January 1, 2027

## Abstract

Gesmundo's 2023 Problem 12 asks whether every tensor format admits a real tensor whose entire generic complex singular-vector-tuple count is attained by simple real tuples. We prove this for every three-way format \(2\times n\times m\), with arbitrary \(n,m\). The construction begins with a diagonal matrix pencil whose diagonal entries are inner products with distinct unit vectors on the real circle. Equal singular-value magnitudes give only single or double supports, and equal unit lengths force the latter's singular tuples to be real. We prove all their projective zeros are simple. An extra zero column supplies exactly the missing simple zero-singular-value tuples in the boundary rectangular format. Generic real perturbation makes these singular values nonzero while preserving the real tuples. Wider rectangular formats follow by embedding and another generic perturbation. The result attains the full Friedland–Ottaviani complex count \(2n^2-n\) in format \(2\times n\times n\) and \(2n^2\) in format \(2\times n\times m\) for \(m>n\). It is an affirmative infinite family in the broader all-formats question, not its unrestricted resolution.

## 1. Problem and statement

For a complex three-way tensor \(T\in\mathbb C^{n\times m\times 2}\), a projective singular vector tuple is a triple
\[
        ([x],[y],[z])\in\mathbb P^{n-1}\times
                 \mathbb P^{m-1}\times\mathbb P^1
\]
such that contraction in all modes except one is proportional to the vector in that remaining mode. We use the bilinear contractions, not conjugate-linear contractions, in these complex equations, exactly as in Friedland–Ottaviani [1]. A real tuple has all three projective lines represented by real vectors. A simple tuple means a simple zero of the projective singular-tuple equations, equivalently of their vector-bundle section as in [1]. We will verify simplicity by nonsingular local Jacobians.

Friedland–Ottaviani [1], Theorem 1 and Eq. (1.3), prove that a generic tensor of format \((d_1,\ldots,d_k)\) has exactly \(c(d_1,\ldots,d_k)\) distinct simple projective singular tuples, all with nonzero contractions (their nonzero singular-value condition). Their integer \(c\) is the coefficient of \(\prod_i t_i^{d_i-1}\) in
\[
   \prod_{i=1}^k\frac{\widehat t_i^{\,d_i}-t_i^{d_i}}
                             {\widehat t_i-t_i},
             \qquad \widehat t_i=\sum_{j\ne i} t_j .       \tag{1}
\]
Gesmundo [2], Problem 12 (2023), asks whether this entire count can be realized by real tuples in every real tensor format. The NLA catalogue TR-40 [3] records the exact problem including simplicity. The fully real symmetric-eigenconfiguration theorem of Kozhasov [4] concerns one shared vector, not the independent singular vector tuples here.

**Theorem.** For every \(2\le n\le m\), there is a nonempty real Euclidean open set of real tensors of format \(n\times m\times2\) on which all complex singular vector tuples are simple, real, and have nonzero singular values. Their number is exactly
\[
 c(n,m,2)=
 \begin{cases}
      2n^2-n,&m=n,\\
      2n^2,&m>n.
 \end{cases}                                             \tag{2}
\]
In particular one may choose a generic real tensor with all its complex tuples real. The conclusion is invariant under permuting the three modes. If one of the other mode dimensions is one, the problem is the classical matrix singular-vector-pair problem, so that trivial format reduction is also covered by existing theory.

We give explicit rational seed tensors and a perturbation argument. We do not claim an all-formats result without a two-dimensional factor.

## 2. The generic count for these formats

We compute (2) directly from the established formula (1), rather than assert a new general count. With \(d_1=n,d_2=m,d_3=2\), expand the polynomial as
\[
 \left(\sum_{a=0}^{n-1}t_1^a(t_2+t_3)^{n-1-a}\right)
 \left(\sum_{b=0}^{m-1}t_2^b(t_1+t_3)^{m-1-b}\right)
                   (t_1+t_2+t_3).
\]
We need the coefficient of \(t_1^{n-1}t_2^{m-1}t_3\). The contribution when \(t_3\) comes from the final factor is \(n\): in the first two sums take their \(t_3^0\) terms and set \(b=a+m-n\), with \(0\le a\le n-1\).

When \(t_3\) comes from the first sum, the contribution with \(t_1\) from the last factor is \(\sum_{a=0}^{n-2}(n-1-a)=n(n-1)/2\), since \(b=a+m-n+1\). With \(t_2\) from the last factor, use \(b=a+m-n\) and get the same sum. The first sum's total is \(n(n-1)\).

When \(t_3\) comes from the second sum and \(t_1\) from the last factor, again \(b=a+m-n\), but now the coefficient is \(m-1-b=n-1-a\), giving \(n(n-1)/2\). With \(t_2\) from the last factor, \(b=a+m-n-1\), so the coefficient is \(n-a\). The allowed \(a\)'s are \(1,\ldots,n-1\) if \(m=n\), giving \(n(n-1)/2\); if \(m>n\) they are \(0,\ldots,n-1\), giving \(n(n+1)/2\). The second sum's total is therefore \(n(n-1)\) for \(m=n\), and \(n^2\) for \(m>n\). Adding proves (2). These values also agree with the boundary-format stabilization examples in the table following Section 3 of [1].

## 3. Real circle pencil in the square case

Take distinct unit vectors \(w_1,\ldots,w_n\in\mathbb R^2\), no two equal up to sign. Rational choices are available; for example with \(\eta_i=i/(4n)\) take
\[
       w_i=\left(\frac{1-\eta_i^2}{1+\eta_i^2},
                           \frac{2\eta_i}{1+\eta_i^2}\right).
\]
All these lie on an open arc of the unit circle with no opposite pair. Define the rational tensor
\[
                       T_0=\sum_{i=1}^n e_i\otimes e_i\otimes w_i
                       \in\mathbb R^{n\times n\times2}.
\]
For \(z\in\mathbb C^2\) let \(d_i(z)=w_i^{\mathsf T}z\), and let \(D(z)=\operatorname{diag}(d_1(z),\ldots,d_n(z))\). The trilinear form is
\[
                 \Phi(x,y,z)=\sum_i x_i y_i d_i(z).
\]
The projective equations are
\[
       D(z)y=\lambda_1 x,\qquad D(z)x=\lambda_2 y,\qquad
       \sum_i x_i y_i w_i=\lambda_3 z .                    \tag{3}
\]
We will exhibit \(2n^2-n\) distinct real simple tuples.

### 3.1 Singleton supports

For each \(i\), take
\[
                    ([x],[y],[z])=([e_i],[e_i],[w_i]).
                                                               \tag{4}
\]
Because \(w_i\) has unit length, this satisfies all three equations with real nonzero multipliers. These \(n\) tuples are distinct.

### 3.2 Two-coordinate supports

For every unordered pair \(i<j\) and each sign \(\sigma=\pm1\), choose the real unit vector
\[
                    z=\frac{w_i+\sigma w_j}{|w_i+\sigma w_j|}.
\]
The denominator is nonzero by the no-opposite/no-equal assumption. Equal lengths give
\[
                    d_i(z)=\sigma d_j(z)=d>0.            \tag{5}
\]
For each sign \(\epsilon=\pm1\), take the real unit vectors
\[
           x=(e_i+\epsilon e_j)/\sqrt2,\qquad
           y=(e_i+\sigma\epsilon e_j)/\sqrt2.              \tag{6}
\]
Equations (5)–(6) give \(D(z)y=d x\) and \(D(z)x=d y\). The third contraction is \((w_i+\sigma w_j)/2=d z\) (dotting the numerator with \(z\) verifies the last equality). Thus all three multipliers are nonzero and the tuple is singular. For the two signs \(\sigma\), the lines of \(w_i+w_j\) and \(w_i-w_j\) are distinct, indeed orthogonal and nonzero. For the two values of \(\epsilon\) the projective line of \(x\) differs. Different unordered pairs have different supports. So we obtain exactly four distinct tuples per unordered pair, distinct also from (4).

We will use the elementary property that at each tuple (6) no third \(l\ne i,j\) has \(|d_l(z)|=d\). Indeed if such an \(l\) existed, choose its sign so that the signed vector \(w_l\) has dot product \(d\) with \(z\). The three distinct real unit vectors \(w_i,\sigma w_j,\pm w_l\) would then lie on the same line \(\{w:w\cdot z=d\}\) and the same unit circle. This is impossible since a line meets the circle in at most two points. At the singleton tuples, similarly \(|w_l\cdot w_i|<1\) for \(l\ne i\). No additional angular genericity assumptions are needed.

The number of exhibited tuples is
\[
                         n+4\binom n2=2n^2-n.
\]

## 4. Simplicity at every exhibited square-case tuple

We prove nonsingular local projective Jacobians by working in normalized local coordinates on the product of unit spheres at the displayed real tuples. This is sufficient for projective simplicity: near any unit real vector \(u\), the complex bilinear equation \(v^{\mathsf T}v=1\) defines an analytic local section of projective space by choosing the square-root branch near \(1\). In these local coordinates the projective singular equations become the tangent-gradient stationarity of the holomorphic trilinear form restricted to the product of these spheres. Their Jacobian is the complex extension of its ordinary real constrained Hessian. In particular an invertible real Hessian at the tuple proves its simple projective zero. This argument is also valid for a zero multiplier.

At any normalized real stationary tuple with common value \(\lambda=\Phi(x,y,z)\), the Hessian of the function on the tangent-space product has its three diagonal blocks equal to \(-\lambda I\). This follows from the usual Lagrange-multiplier Hessian of the sphere constraints: contraction in a mode is \(\lambda\) times its unit vector, by taking its dot product with that vector. Each off-diagonal block is the mixed bilinear contraction of the trilinear form with the fixed third factor, restricted to the two tangent spaces. All formulas below follow from this description.

### 4.1 Singleton

At (4), with the indicated representatives, \(\lambda=1\). In the tangent directions of \(x\) and \(y\) corresponding to each other coordinate \(l\ne i\), the Hessian block is
\[
                   \begin{pmatrix}-1&d_l(w_i)\\d_l(w_i)&-1\end{pmatrix}.
\]
Its determinant is \(1-d_l(w_i)^2>0\). These two-dimensional blocks are separate because the pencil is diagonal. None couples to the tangent of \(z\): mixed differentiation in coordinate \(l\ne i\) and \(z\) involves the zero corresponding coordinate of the other factor. The tangent direction of \(z\) has diagonal Hessian entry \(-1\ne0\). This proves nonsingularity.

### 4.2 Pair

At (6), sign-flip the \(j\)-th coordinate of the \(y\) basis if \(\sigma=-1\), which changes the corresponding \(w_j\) in the tensor to \(w'_j=\sigma w_j\). All other entries are unchanged; these are orthogonal coordinate changes. We may then take
\[
        x=y=(e_i+\epsilon e_j)/\sqrt2,\qquad \lambda=d.
\]
The remaining coordinate blocks \(l\ne i,j\) have Hessian
\[
                   \begin{pmatrix}-d&d_l(z)\\d_l(z)&-d\end{pmatrix},
\]
and are nonsingular by the no-third-collision observation. They do not couple to the active coordinates or to \(z\), again by diagonality and zero inactive factor entries.

The active tangent directions of \(x\) and \(y\) may both be taken as \((e_i-\epsilon e_j)/\sqrt2\). Let \(\zeta\) be either real unit tangent vector to \(z\) in its circle. The mixed derivatives between either active tangent and \(\zeta\) are the same number
\[
                     e=\tfrac12(w_i-w'_j)\cdot\zeta .
\]
It is nonzero: \(w_i-w'_j\) is nonzero and perpendicular to \(z\), hence parallel to \(\zeta\). The \(x,y\) mixed derivative in those active tangent directions equals \(d\). Thus the remaining three-by-three Hessian block is
\[
             \begin{pmatrix}
                     -d & d & e\\
                      d &-d & e\\
                      e & e &-d
               \end{pmatrix}.                            \tag{7}
\]
The antisymmetric first-two-coordinate direction has eigenvalue \(-2d\ne0\). On its orthogonal two-dimensional complement the determinant is \(-2e^2\ne0\), from the block \(\left(\begin{smallmatrix}0&\sqrt2 e\\\sqrt2 e&-d\end{smallmatrix}\right)\). Hence (7) is invertible. This proves simplicity at every pair tuple.

We have exhibited \(2n^2-n\) distinct simple real tuples, all nonzero and matching the generic count (2). To obtain a truly generic tensor, continue these finitely many different simple zeros by the implicit function theorem in disjoint neighborhoods under real tensor-entry perturbation. Each continued tuple remains real: this follows from the real implicit function theorem on the normalized sphere coordinates, or uniqueness of the local complex solution and conjugation. Simplicity and nonzero common value persist by continuity. Choose a real tensor in this neighborhood in the generic open set of [1, Theorem 1]. Such a choice exists because the real points of an affine complex tensor space are Zariski dense, and a proper algebraic exceptional set cannot contain any nonempty real Euclidean open ball. Its entire singular-tuple count is exactly (2), so the exhibited continuations account for all tuples. Taking a still smaller Euclidean neighborhood inside the generic set proves the square-case open-set assertion. No assumption that our original diagonal pencil itself is generic is needed.

## 5. Boundary format: one extra column gives all missing solutions

Now take the \((n,n+1,2)\) rational tensor obtained from \(T_0\) by appending one identically zero column in every matrix slice. All previously exhibited tuples persist with zero extra \(y\)-coordinate. Their simplicity also persists at this embedding: the additional \(y\) tangent coordinate has diagonal Hessian entry \(-\lambda\ne0\), and every mixed derivative involving it vanishes because the additional tensor column is zero. Thus the same Hessian blocks and this additional nonzero scalar give simplicity.

The generic count has increased from \(2n^2-n\) to \(2n^2\), and the missing \(n\) tuples arise exactly as the following simple zero-contraction points. For each \(i\), take a real unit \(z_i^\perp\) perpendicular to \(w_i\) and let
\[
               ([x],[y],[z])=([e_i],[e_{n+1}],[z_i^\perp]).
                                                               \tag{8}
\]
All three contractions are zero: the extra column is zero, \(d_i(z_i^\perp)=0\), and \(y\) has no nonzero coordinate among the first \(n\) columns. Thus (8) is a singular tuple. The \(n\) tuples are distinct by their first coordinates and distinct from the old tuples by the extra coordinate in \(y\).

We check simplicity explicitly despite their zero contractions. At (8), the normalized common value is \(\lambda=0\). Tangent directions of \(x\) consist of coordinates \(l\ne i\). Tangent directions of \(y=e_{n+1}\) consist of all first \(n\) coordinates. For each \(l\ne i\), the mixed derivative between the \(l\)-th coordinates of \(x,y\) is \(d_l(z_i^\perp)\ne0\), since \(w_l\) is not parallel to \(w_i\). Their two-by-two Hessian is
\[
                     \begin{pmatrix}0&d_l(z_i^\perp)\\
                                      d_l(z_i^\perp)&0\end{pmatrix},
\]
which is nonsingular. No such directions couple to the tangent of \(z_i^\perp\), since their corresponding coordinates in the other factor vanish. The remaining two tangent coordinates are \(y_i\) and the unit tangent \(\zeta\) to \(z_i^\perp\); their mixed derivative equals \(w_i\cdot\zeta=\pm1\). Thus their block is again a nonsingular matrix \(\left(\begin{smallmatrix}0&\pm1\\\pm1&0\end{smallmatrix}\right)\). All diagonal blocks are zero and there are no other couplings by the diagonal pencil form. This exhausts the \(2(n-1)+2=2n\) tangent coordinates, proving simplicity at each (8).

Consequently this boundary seed has at least \((2n^2-n)+n=2n^2\) distinct real simple singular tuples. Under small real perturbations they all continue as distinct simple real tuples, including the \(n\) originally zero-contraction tuples. Choose the perturbation in the generic set of [1, Theorem 1]; all contractions of all tuples are then nonzero and their total number is exactly \(2n^2\). Hence every one is real. As before the property persists on a neighborhood of such a generic tensor. This proves the boundary format.

## 6. All wider rectangles

Let \(m>n+1\). Take a generic boundary-format tensor \(T_*\) from Section 5, with its \(2n^2\) distinct, simple, real and nonzero-contraction tuples. Embed \(T_*\) into format \((n,m,2)\) by appending \(m-(n+1)\) zero columns to every slice. Embed each of its tuples by appending zeros to its \(y\)-vector. The singular equations remain true, and after choosing normalized real representatives the common value \(\lambda\ne0\) is unchanged. Their Hessians gain the block \(-\lambda I\) on the extra \(y\)-coordinate directions, with zero mixed derivatives to all original directions by the identically zero columns. Therefore all \(2n^2\) old tuples remain simple real tuples in the larger parameterization.

Apply the same real implicit-function argument to a generic real perturbation in the full larger tensor format. Its total number from (2) is still \(2n^2\); all the exhibited continuations thus exhaust its tuples and are real, simple, and nonzero. We do not need to characterize any other possibly degenerate singularities of the padded seed, because the generic count already equals the number of continued simple zeros. This establishes the theorem for every wider rectangular format.

## 7. Scope and references

The construction proves an affirmative infinite family for the actual Problem 12, covering every three-way tensor with one mode dimension two and the other dimensions arbitrary, in contrast to only isolated small numerical examples. It is a proof of existence on a full real open set; it does not claim that every tensor of these formats has only real singular tuples. The proof does not rely on a numerical enumeration or statistical approximation. The common circle-length condition is what forces the sparse double-support solutions to be real and nondegenerate.

The full question for all three-way formats with every dimension at least three and for arbitrary higher tensor order remains open here. We make no claim about the full-real symmetric problem, the generic complex count itself, or signed affine probability-fitting criticality (a different problem).

[1] S. Friedland and G. Ottaviani, *The number of singular vector tuples and uniqueness of best rank one approximation of tensors*, Found. Comput. Math. **14** (2014), 1209–1242, arXiv:1210.8316, https://arxiv.org/abs/1210.8316 . Theorem 1 and Eq. (1.3) give the exact generic complex count and nonzero/simple conditions; our proof uses this theorem directly. Their discussion of diagonal tensors, low-dimensional counts and boundary stabilization is prior and credited. We claim only the new fully real family.

[2] F. Gesmundo, *Geometry of Tensors: Open problems and research directions*, arXiv:2304.10570, https://arxiv.org/abs/2304.10570 , PDF p. 8, actual Problem 12. The paper notes the symmetric fully real eigenconfiguration result and that little is known in the nonsymmetric setting beyond matrices.

[3] *Open Problems in Numerical Linear Algebra*, TR-40, “Fully real singular tuples in every format,” status checked December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-40/README.md . The all-format target remains broader than our affirmative family.

[4] K. Kozhasov, *On fully real eigenconfigurations of tensors*, SIAM J. Appl. Algebra Geom. **2** (2018), 339–347, DOI:10.1137/17M1145902. Its fully real result is for symmetric eigenvectors, not independent projective factors.

Targeted current searches for all-real singular tuples, binary-mode matrix pencils and Gesmundo Problem 12 recovered [1], related diagonal tensor examples, the symmetric result [4] and the open-problem sources, but no matching all-\(2\times n\times m\) construction. Raw WRS (14,045 records) and AIRR (5,021 records) source IDs and fully-real singular-tuple semantic searches returned no hits.
