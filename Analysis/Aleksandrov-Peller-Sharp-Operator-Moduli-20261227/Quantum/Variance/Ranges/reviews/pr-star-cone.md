# Geometric test for a one-level extension

I tried a cone supporting condition on one face together with three of the triangle conditions from the diagonal example. The calculations below narrow the search for nine levels at rank two. They do not decide that case.

## Normal determined by six rays

Put the distinguished reading at the origin in three-space. Identify \((x,y,t)\) with the real symmetric matrix
\[
 K(x,y,t)=\frac12\begin{pmatrix}t+x&y\\y&t-x\end{pmatrix}.
\]
Take six labels \(X_s=(-1)^s a_s D_s\), with \(a_s>0\) and \(D_s=(r_s,1)\) for unit circle points \(r_s\) in cyclic order. The remaining three labels have positive definite images. Write \(r_s=(\cos\theta_s,\sin\theta_s)\), so \(K(D_s)=u_su_s^T\) for the half-angle unit vector. The unique alternating relation has the form
\[
 \sum_s(-1)^s\beta_s D_sD_s^T=0,\qquad
 \beta_s=\prod_{j\ne s}|\sin((\theta_j-\theta_s)/2)|^{-1}.
\]
This follows from the moment curve interpolation weights, using the parametrization by \(\tan(\theta/2)\) after rotating the origin of angles away from all six points. Equivalently these are the coefficients for the fourth powers of the half-angle vectors.

The proof of `conic.tex` adapts to this setting. Use rows proportional to \(\sqrt{\beta_s/a_s}\,u_s^T\) and normalize the two columns by the Gram matrix. On the two-dimensional tensor kernel the compressed row weights before multiplying by \(a_s\) are proportional to \(\beta_s/a_s\). Thus every segment from zero to a candidate center must obey
\[
 h(x,y,t)=t-R\cdot(x,y)\ge0,\qquad
 R=\frac{\sum_s (\beta_s/a_s)r_s}{\sum_s\beta_s/a_s}.
\]
Strictly positive additional matrices are absorbed in the error estimate by their positive smallest eigenvalues. Here the orientation of the normal is fixed by the six labels.

## A necessary condition for conflict with three triangle inequalities

Assume the other three inequalities are each negative at at most two of the nine labels. The function \(h\) is negative on the three odd labels and positive on the rest. If the four constraints have no common solution then their negative labels must partition all nine points, with the six remaining labels split into three pairs.

Put \(f_s(x,y,t)=t-r_s\cdot(x,y)\). For odd \(s\), \(f_s\) is negative on just two labels. If \(R\) belongs to the triangle of the odd \(r_s\), then \(h\) is a convex combination of the odd \(f_s\). Any four inequalities from the three triangle constraints and the three odd functionals have a common label, so Helly gives a simultaneous solution. Thus \(R\) must be outside that triangle. Since it lies in the hexagon, it belongs to one of the three triangles cut off by a chord of consecutive odd rays. Let \(t\) now denote the even index between those two odd indices. The same Helly argument applied to the three triangle constraints and this representation of \(h\) shows that replacing \(h\) by \(f_t\) alone still gives an incompatible list. Indeed a choice of four including any other replacement functional misses at least one of the three pairs of nonnegative-cone labels or covers at most eight labels.

Moreover \(X_t\) lies in the strict convex hull of zero, the other two even labels, and the opposite odd label. To see this choose a linear functional \(b\) vanishing on the chord directions, positive on \(D_t\) and negative on the other three directions outside the chord. Apply the displayed alternating relation to \(b\), then replace the \(D_s\) by \((-1)^s X_s/a_s\). This gives
\[
 (\beta_t/a_t)b(D_t) X_t
     =\sum_{s:b(D_s)<0}(\beta_s/a_s)|b(D_s)|X_s .
\]
The coefficient on the left is strictly larger than the sum on the right by the position of \(R\), giving positive weight to zero.

Finally exactly one of the triangle inequalities must be negative at zero. Indeed the origin is realized by convex weights using only any two even labels and two odd labels whose circle chords cross. Such a pair of odd labels exists for each pair of even labels by alternation. Hence an inequality negative at zero must remove at least two even labels. By the last convex representation, \(X_t\) must belong to this pair. In the triangle certificate for this pair, the auxiliary supporting form \(L\) must then isolate the remaining even label or the opposite odd label as its unique negative value. This follows by applying \(L\) to the last representation, since \(L\) is nonnegative at every actual reading, vanishes on the pair, and has only one further zero.

## Scope of computations

In `pr-star-search/`, `cone9.cpp` sampled 12 million configurations in four settings. It imposed three of the earlier tangent constraints, each arising from a five-point segment and triangle crossing and a supporting affine form with one negative value. It found no conflict using the actual \(h\). The companion `cone9c.cpp` tested five million samples with individual even-ray normals. Every apparent fit in that test used the even ray outside the pair excluding zero, contrary to the necessary condition above. Inverse-radius linear feasibility tests for fixed directions in `LP.py` also did not produce an example. The floating-point search restricted the positive interior labels to a cap beyond the odd triangle and used specific combinatorial conditions. It is exploratory and does not exclude a different configuration or a noncommuting example.
