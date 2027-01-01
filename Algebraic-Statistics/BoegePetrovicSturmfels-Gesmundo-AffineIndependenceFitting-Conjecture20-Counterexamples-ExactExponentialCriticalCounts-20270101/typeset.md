# An exponential family of real affine-distance critical points for strictly positive independent-product fitting

Blake Stone — January 1, 2027

## Abstract

Boege, Petrović and Sturmfels (2022), Conjecture 20, assert that affine Euclidean-distance fitting in marginal independence models has precisely one real critical point for every nonnegative probability tensor. Gesmundo (2023), Problem 13, asks for the possible real critical counts in the full-independence (Segre) model. We disprove the conjecture even for strictly positive data and strictly positive rank-one critical points, uniformly in every format having at least three nontrivial modes. More strongly, if a format has at least \(3g\) nontrivial modes, then it has an open set of strictly positive probability tensors with exactly \(3^g\) simple real critical points, exactly \(2^g\) of which are strict local minima. We give a closed-form finite characterization of all critical points of the constructed family, including signed rank-one candidates, their Morse indices, and a compactness argument proving the counts persist under unrestricted nearby data perturbations. This is a family of attained counts in Gesmundo's wider counting problem, not a claim to enumerate every possible count.

## 1. Exact source question and theorem

Let the tensor format be \(n_1\times\cdots\times n_D\), \(n_i\ge1\). Write \({\cal H}\) for the affine hyperplane of tensors whose entries sum to one, and
\[
 {\cal S}=\{a_1\otimes\cdots\otimes a_D:
          a_i\in\mathbb R^{n_i},\ {\bf1}^{\mathsf T} a_i=1\}.
\]
This is the real affine section of the rank-one cone by \({\cal H}\); in particular its factors are NOT constrained to be nonnegative when defining the critical-point problem. Let \(P\) be a probability tensor, with entries nonnegative and sum one. The function of interest is the squared Frobenius distance \(Q\mapsto\|Q-P\|_F^2\) on \({\cal S}\).

Boege, Petrović and Sturmfels [1], Conjecture 20 (2022), explicitly conjecture uniqueness of the real critical point of their affine Euclidean-distance problem for every such nonnegative tensor and every marginal independence model. Their full-independence model is the Segre model \({\cal S}\) above. Gesmundo [2], Section 2.4 and Problem 13 (2023), repeats the uniqueness conjecture for the Segre model and asks for the possible numbers of real critical points. The Numerical Linear Algebra catalogue [3], TR-41, records the corresponding generic-positive question with signed rank-one candidates included.

**Theorem 1.** For every format with at least \(3g\) nontrivial modes (a nontrivial mode is one with \(n_i\ge2\)), where \(g\ge1\), there exists a nonempty relatively open subset of strictly positive probability tensors on which the affine Euclidean-distance problem on \({\cal S}\) has exactly \(3^g\) distinct real critical points. Every one is nondegenerate and belongs to the strictly positive probability simplex. There are exactly
\[
                \binom gk 2^k
\]
real critical points of Morse index \(g-k\), for \(k=0,1,\ldots,g\). In particular exactly \(2^g\) are strict local minima.

Every format also has a nonempty open positive-data set with exactly one simple real critical point. Consequently the counts
\[
                   1,3,9,\ldots,3^{\lfloor D_*/3\rfloor}
\]
are attained on open sets, where \(D_*=\#\{i:n_i\ge2\}\). For \(D_*\ge3\) this disproves the literal Conjecture 20 already in the full-independence model, and for arbitrarily many modes it gives exponential numbers of simple strictly positive critical points. We do not assert that these powers of three are the only attainable counts in the broader Problem 13.

All critical points are counted on the full real algebraic affine section, not just on the probability simplex. We will first construct exact counts at explicit special data and then prove stability under generic perturbations in the full hyperplane of positive probability data.

## 2. The affine rank-one parameterization is global

A real rank-one tensor with entry sum one has a product representation \(b_1\otimes\cdots\otimes b_D\), in which
\[
                  \prod_i({\bf1}^{\mathsf T}b_i)=1.
\]
Thus no factor sum vanishes, and rescaling each factor by its own sum gives the normalized representation in \({\cal S}\). Moreover the normalized factor \(a_i\) is exactly the one-mode marginal of the tensor, obtained by summing over all other indices. This proves uniqueness of the normalized product representation, including tensors with negative entries.

The map from the product of affine hyperplanes \({\bf1}^{\mathsf T}a_i=1\) to \({\cal S}\) is polynomial with polynomial inverse given by the marginals. Hence it is a global smooth isomorphism, and critical points and Hessian nondegeneracy can be computed in these unconstrained affine coordinates. There are no other rank-one points at this affine normalization, and no rank-zero tensor belongs to it. Modes of size one contribute no variable. In particular our subsequent equations do not omit signed candidates or introduce projective scaling duplicates.

## 3. The explicit positive-data family in arbitrary mode sizes

Choose \(g\) disjoint triples of nontrivial modes; call these triples blocks, indexed by \(b\in\{1,\ldots,g\}\). All other modes will be inactive for the data construction. For each mode define its uniform probability vector \(u_i={\bf1}/n_i\).

For each of the chosen \(3g\) modes, choose a centered real unit vector \(e_i\perp{\bf1}\) by placing \(+1/\sqrt{2\lfloor n_i/2\rfloor}\) at \(\lfloor n_i/2\rfloor\) coordinates, its negative at the same number of other coordinates, and zero if one coordinate remains. Then
\[
 \|e_i\|=1,\qquad
 \sqrt{n_i}\|e_i\|_\infty
       =\sqrt{\frac{n_i}{2\lfloor n_i/2\rfloor}}\le\sqrt{3/2}.       \tag{1}
\]
Fix any
\[
                   \frac12<\tau<\frac23.                         \tag{2}
\]
For example \(\tau=9/16\) works for all formats. Let
\[
                 p_i^\pm=u_i\pm\sqrt{\tau}\,e_i/\sqrt{n_i}.
\]
They are strictly positive probability vectors since (1) and (2) give \(\sqrt{\tau n_i}\|e_i\|_\infty<1\).

For a chosen triple \(b\), define the block probability tensor
\[
 P_b=\frac12\bigotimes_{i\in b}p_i^+
                       +\frac12\bigotimes_{i\in b}p_i^-.
\]
Take the full probability tensor to be the product over all \(g\) blocks together with uniform vectors on all unused modes, in the original mode order. Every entry of \(P\) is strictly positive. Its marginals in every mode are uniform. All constructions are for the ordinary unweighted squared Frobenius distance in the original natural cell coordinates.

Parameterize each chosen mode's fitted factor as
\[
       a_i=u_i+(y_i e_i+w_i)/\sqrt{n_i},
       \qquad w_i\perp{\bf1},e_i ,
\]
with arbitrary \(y_i\in\mathbb R\) and arbitrary real \(w_i\) in the indicated linear subspace. For unused modes use \(a_i=u_i+w_i/\sqrt{n_i}\), \(w_i\perp{\bf1}\). These are all real normalized factors, and not restricted to a bounded set or to positive entries. Orthogonality gives
\[
 n_i\|a_i\|^2=1+y_i^2+\|w_i\|^2,\qquad
 n_i\langle a_i,p_i^\pm\rangle=1\pm\sqrt\tau\,y_i
\]
for chosen modes; for unused modes the two expressions are \(1+\|w_i\|^2\) and \(n_i\langle a_i,u_i\rangle=1\).

Multiply the squared distance by the positive constant \(\prod_i n_i\) and omit the data-dependent constant \((\prod_i n_i)\|P\|_F^2\). The remaining objective is
\[
 \widetilde F(y,w)=
 \prod_{i\ {\rm chosen}}(1+y_i^2+\|w_i\|^2)
       \prod_{i\ {\rm unused}}(1+\|w_i\|^2)
       \;-\;2\prod_{b=1}^g H_b,
 \quad
 H_b=1+\tau\sum_{\substack{i<j\\i,j\in b}}y_i y_j.        \tag{3}
\]
The formula for \(H_b\) follows by averaging the plus and minus products over exactly three modes, which cancels the linear and cubic terms. The norm term is positive and the data term is independent of every \(w_i\). Consequently all stationary points have \(w_i=0\), since the derivative in a \(w_i\) direction is twice that vector times a strictly positive product of other norm factors.

At \(w=0\) the Hessian in the orthogonal \(w\)-directions is positive definite and has zero cross derivatives with every other direction. Thus both the stationary count and Morse index are determined by the reduced polynomial
\[
 \begin{split}
      F(y)&=A-2B,\\
      q_i&=1+y_i^2,\qquad N_b=\prod_{i\in b}q_i,\qquad
      A=\prod_b N_b,\qquad B=\prod_b H_b .                
 \end{split}\tag{4}
\]
No approximation has been made.

## 4. Exact classification of every real stationary point

For a mode \(i\) in a chosen triple \(b=\{i,j,l\}\), the stationarity equation from (4) is
\[
 y_i q_j q_l=\tau_b(y_j+y_l),\qquad
       \tau_b=\tau\prod_{c\ne b}\frac{H_c}{N_c}.          \tag{5}
\]
This divides only by positive factors \(N_c\); it does not assume \(H_c\ne0\).

We first control signs and magnitudes globally, including potentially signed factors. For arbitrary real \(y_i\),
\[
 |H_b|\le1+\tau\sum_{i<j}|y_i y_j|
        \le1+\tau\sum_{i\in b}y_i^2
        \le N_b,
\]
using \(2|xy|\le x^2+y^2\) and \(\tau<1\). Thus \(|\tau_b|\le\tau\). From (5) and \(|y|/(1+y^2)\le1/2\) we deduce
\[
 |y_i|
 \le |\tau_b|\left(\frac{|y_j|}{q_j q_l}
                    +\frac{|y_l|}{q_j q_l}\right)
 \le\tau<1.                                             \tag{6}
\]
In particular every stationary point has
\[
 H_b\ge1-\frac{\tau}{2}\sum_{i\in b}y_i^2
       \ge1-\frac32\tau^3>0
\]
by \((\sum_{i\in b}y_i)^2\ge0\) and \(\tau<2/3\). Hence ALL \(\tau_b>0\) at such a point. This step rules out potentially extraneous branches from negative or zero \(H_b\)'s.

For a fixed triple put \(S_b=\sum_{i\in b}y_i\). Multiply (5) by \(q_i\) and rearrange to obtain
\[
             S_b=y_i\left(1+\frac{N_b}{\tau_b q_i}\right)
                       \quad(i\in b).                   \tag{7}
\]
If \(S_b=0\), every coordinate in that triple is zero. Otherwise all three coordinates have the same nonzero sign. For the fixed positive number \(C=N_b/\tau_b\), the function \(x\mapsto x(1+C/(1+x^2))\) is strictly increasing on \([-\,\tau,\tau]\), because its derivative is \(1+C(1-x^2)/(1+x^2)^2>0\) there. Equations (6)–(7) force all three coordinates of the triple to be equal.

Call a triple active if its common coordinate \(z_b\) is nonzero, and write \(k\) for the number of active triples. The case \(k=0\) is the unique origin. For active \(b\), set \(q_b=1+z_b^2>1\); then
\[
              N_b=q_b^3,\qquad H_b=1+3\tau(q_b-1).
\]
Cancelling its nonzero \(z_b\) in (5), or directly in the derivative of (4), gives
\[
             \frac A{q_b}=\frac{2\tau B}{H_b}.           \tag{8}
\]
Since \(B>0\), the ratio \(H_b/q_b=2\tau B/A\) is independent of the active triple. But
\[
          H_b/q_b=3\tau+(1-3\tau)/q_b
\]
is strictly increasing in \(q_b>0\) since \(3\tau>1\). Thus all active triples have the same \(q=q_b\); their signs may differ. Equation (8) reduces to the scalar equation
\[
 q^{3k-1}=2\tau\,H(q)^{k-1},\qquad
               H(q)=1+3\tau(q-1).                     \tag{9}
\]

For every \(k\ge1\) there is exactly one solution \(q_k>1\) of (9), and it lies in \((1,2)\). Indeed the quotient \(q^{3k-1}/H(q)^{k-1}\) is strictly increasing for \(q\ge1\). Its logarithmic derivative is
\[
  (3k-1)/q-\frac{3\tau(k-1)}{H(q)}.
\]
The numerator upon multiplication by \(qH(q)>0\) is positive at \(q=1\), namely \(3k-1-3\tau(k-1)>0\), and has strictly positive derivative \(6k\tau\) in \(q\). The quotient equals one at \(q=1\), strictly less than \(2\tau\). At \(q=2\), it exceeds \(2\tau\), since
\[
  2^{3k-1}=4\cdot8^{k-1}
       >2\tau(1+3\tau)^{k-1}.
\]
This proves existence and uniqueness.

Conversely, for any chosen set of \(k\ge1\) active triples, assign each triple a sign independently and let its three coordinates be \(+\sqrt{q_k-1}\) or \(-\sqrt{q_k-1}\) according to that sign. Set every inactive triple to zero. Substitution into (5), equivalently (8) for the nonzero ones, verifies exact stationarity. There are no further solutions by the preceding classification. Each of these solutions automatically satisfies (6), since it is stationary. In particular every fitted factor is strictly positive: the only perturbations of the uniform vector have magnitude \(|y_i|\|e_i\|_\infty/\sqrt{n_i}\), whose ratio to \(1/n_i\) is at most \(\tau\sqrt{3/2}<1\) by (1), (2), (6). Unused factors are uniform.

The origin and the choices above therefore give exactly
\[
             1+\sum_{k=1}^g \binom gk 2^k=3^g
\]
distinct real critical points, all strictly positive.

## 5. Exact nondegeneracy and Morse indices

We compute the real symmetric Hessian of (4). At a stationary point let \(A,B\) have their values in (4), and if there is an active triple let \(q=q_k\), \(H=H(q)\), \(z=\sqrt{q-1}\). The \(w\)-directions from (3) already contribute positive eigenvalues only.

At an inactive triple, all derivatives linking it to other triples vanish, because each of its first derivatives of \(N_b\) and \(H_b\) vanishes at zero. Its three-by-three Hessian block has diagonal \(2A\) and off-diagonal \(-2\tau B\). It therefore has two positive eigenvalues \(2A+2\tau B\) perpendicular to the equal-coordinate direction, and one eigenvalue \(2A-4\tau B\) on that direction. If \(k=0\), \(A=B=1\) and this last eigenvalue is negative since \(\tau>1/2\). If \(k\ge1\), (8) gives
\[
          A/(2\tau B)=q/H<1
\]
because \(H=1+3\tau(q-1)>q\). Thus the last eigenvalue is negative in this case as well.

For an active triple, whose three coordinates have common sign \(\sigma_b\in\{-1,1\}\) and magnitude \(z\), the diagonal Hessian entries are \(2A/q\). The two different coordinate entries in that same triple are
\[
       4z^2 A/q^2-2\tau B/H=4z^2 A/q^2-A/q,              \tag{10}
\]
where (8) was used. Consequently the two eigenvalues on the transverse subspace (coordinates summing to zero) are
\[
       3A/q-4z^2 A/q^2=A(4-q)/q^2>0
\]
since \(1<q<2\). On the unit equal-coordinate vector of this triple the diagonal quadratic value is
\[
                 d_0=8z^2 A/q^2>0.
\]

Between two different active triples, all nine Hessian entries are the same, namely
\[
  \sigma_b\sigma_c\left(4z^2 A/q^2
                       -8\tau^2 z^2 B/H^2\right)
  =\sigma_b\sigma_c\,4z^2 A/q^2(1-\tau q/H).             \tag{11}
\]
The first term differentiates the product of \(q_i\)'s; the second differentiates the two \(H\) factors, each first derivative being \(2\tau\sigma_b z\). Equation (8) gives the second form in (11). Thus transverse subspaces of distinct active triples do not couple, and in the basis of unit equal-coordinate vectors their off-diagonal entries are \(\sigma_b\sigma_c d_1\), where
\[
                    d_1=12z^2 A/q^2(1-\tau q/H).
\]
This is strictly positive because \(q/H<1\) and \(\tau<1\). Moreover
\[
 d_0-d_1=\frac{4z^2 A}{q^2}\left(\frac{3\tau q}{H}-1\right)>0
\]
since \(3\tau q-H=3\tau-1>0\). Conjugating the longitudinal block by the diagonal sign matrix makes every off-diagonal entry \(d_1\), with diagonal \(d_0\). Its eigenvalues are \(d_0-d_1>0\) (multiplicity \(k-1\)) and \(d_0+(k-1)d_1>0\). For \(k=1\) this just gives \(d_0>0\).

Together these computations show that every active triple's coupled Hessian sector is positive definite, and each inactive triple contributes precisely one negative eigenvalue and no zero eigenvalue. There is no coupling to unused or transverse \(w\)-coordinates. Every stationary point is therefore nondegenerate, with Morse index exactly \(g-k\). In particular the \(2^g\) points with all triples active are strict local minima. At the special symmetric data all these minima have the same objective value, since \(A,B\) depend only on \(k=g\) and not the signs. They are in fact the global minima: a global minimum exists by coercivity of the Frobenius-distance objective in the normalized factors (every factor norm is bounded below by \(1/\sqrt{n_i}\), so their norm product diverges if one factor norm diverges), and any global minimum is one of the stationary points with no negative eigenvalue. We claim equality of global-minimum values only for this special family, not for generic nearby data.

## 6. Stability on open sets of generic positive probability tensors

It remains to show that the exact real count persists under arbitrary small perturbations of the data in all cells, not only within the special symmetric family. Besides the implicit function theorem, we need to exclude new critical points arriving from infinity in the unbounded signed affine factor space.

For ANY probability tensor \(P\) with nonnegative entries and sum one, the stationarity of a normalized factor \(a_i\), on its affine hyperplane, implies
\[
 \left(\prod_{j\ne i}\|a_j\|^2\right)(a_i-u_i)
      =\operatorname{Proj}_{{\bf1}^\perp}
         \big(P\mathbin{\lrcorner}_{j\ne i}a_j\big),       \tag{12}
\]
where the contraction is in all modes except \(i\). This is simply the orthogonal tangent projection of the gradient of \(\|P-\otimes_j a_j\|_F^2\) in that factor. Cauchy–Schwarz gives the bound \(\|P\mathbin{\lrcorner}_{j\ne i}a_j\|\le\|P\|_F\prod_{j\ne i}\|a_j\|\). Since \(\|P\|_F\le1\) on the probability simplex and each normalized factor has norm at least \(1/\sqrt{n_j}\), (12) yields
\[
           \|a_i-u_i\|\le\prod_{j\ne i}\sqrt{n_j}.        \tag{13}
\]
Thus *all real stationary points for all probability data* lie in one fixed compact rectangle of normalized factor space, including factors with negative entries.

At our explicitly constructed data there are finitely many distinct nondegenerate real stationary points. Choose disjoint sufficiently small neighborhoods of them, with strictly positive coordinates throughout. The real implicit function theorem continues each stationary point uniquely in its neighborhood for every sufficiently nearby data tensor in the probability hyperplane. Their Morse indices persist by continuity of the Hessian's nonzero eigenvalues. If any additional stationary points occurred for a sequence of positive data tending to our data, (13) supplies a convergent subsequence in factor space. Its limit is a real stationary point of our data by continuity of the polynomial equations. That limit lies in one of the chosen neighborhoods, contradicting uniqueness of the implicit-function continuation there. Hence no additional real points occur. The original data is strictly positive, so the perturbations can range over a relatively open neighborhood *inside* the full probability hyperplane and remain strictly positive.

This proves the exact counts and indices on open sets as asserted. In particular the counterexamples are generic-positive in the ordinary sense that they occupy nonempty open sets; any prescribed proper algebraic exceptional subset of the probability hyperplane can be avoided. The full affine real space is used throughout, so these are not counts after discarding extraneous signed solutions.

For the one-critical-point assertion in every format take the entirely uniform product data. In normalized coordinates the data term in the scaled objective is constant, and the norm term is \(\prod_i(1+\|w_i\|^2)\). This has precisely one stationary point, the origin, with positive definite Hessian. The same compactness and implicit-function argument proves that count on an open set of strictly positive data.

## 7. Small explicit rational instance and scope

For the smallest three-mode format \(2\times2\times2\), choose \(\tau=9/16\). The data from Section 3 has exactly the two entries
\[
 P_{000}=P_{111}=43/128
\]
and each of the other six entries equal to \(7/128\). All eight entries are strictly positive and have sum one. Equivalently this is the mixture of mass \(9/16\) on the equally weighted two diagonal spikes and mass \(7/16\) on the uniform tensor.

In normalized binary coordinates \(a_i=((1+y_i)/2,(1-y_i)/2)\), the three real critical points are \(y_i=0\) for all three modes and the two common-coordinate vectors \(y_i=\pm z\) for all three modes, where
\[
                        z^2=\sqrt{9/8}-1.
\]
All are strictly positive probability factors. The first is a nondegenerate saddle of index one and the other two are nondegenerate minima. This already gives a simple explicit disproof of Conjecture 20. The arbitrary-format construction proves much greater scope than one counterexample, including exponential real critical counts and exponential strict local minima when the number of modes grows.

The distinction between aED and unconstrained cone ED is essential: the affine normalization is exactly the one used by the source. We make no claim about its maximum likelihood objective, the structure of unconstrained singular tuples, the full possible count list in Gesmundo's Problem 13, or uniqueness of the closest fit for general data. We also do not infer any theorem for other marginal-independence complexes beyond refutation of [1]'s universal conjecture by this full-independence model.

## References

[1] T. Boege, S. Petrović and B. Sturmfels, *Marginal Independence Models*, Proceedings of ISSAC 2022, pp. 263–271, DOI:10.1145/3476446.3536193, arXiv:2112.10287v2, https://arxiv.org/abs/2112.10287 . Actual Conjecture 20 asserts precisely one real aED critical point for every nonnegative sum-one tensor, in every marginal independence model. The product parameterization and affine distance problem are their existing framework.

[2] F. Gesmundo, *Geometry of Tensors: Open problems and research directions*, arXiv:2304.10570, https://arxiv.org/abs/2304.10570 , Section 2.4, Problem 13 (PDF p. 8). Explicitly repeats [1]'s Segre uniqueness conjecture and poses the wider count question.

[3] *Open Problems in Numerical Linear Algebra*, TR-41, “Stationary independent fits to probability data,” status checked December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-41/README.md . It asks for all possible counts on generic strictly positive data, including signed fitted factors. We settle the original uniqueness conjecture negatively and give a family of exact attainable counts, not the entire editorial count classification.

[4] M. Drton and T. S. Richardson, *Binary models for marginal independence*, Journal of the Royal Statistical Society B **70** (2008), 287–309, DOI:10.1111/j.1467-9868.2007.00636.x, arXiv:0707.3794; Z. He, *More than one maximum in a binary marginal independence model*, WRS-P002864-v1, Dec. 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002864/v/1/ . The latter actual paper concerns multiple local **likelihood** maxima in a bidirected-graph marginal-independence model, answering the older Drton–Richardson likelihood question. It does not concern this affine Euclidean distance objective. We explicitly distinguish these prior related nonuniqueness results.

Targeted primary and current-prior searches for Conjecture 20, Problem 13, and the affine Euclidean-distance probability-tensor critical problem recovered [1]–[3], but no matching disproof or exponential real-count construction. Raw WRS 14,045 and AIRR 5,021 indexes returned only the related likelihood paper [4] on the semantic/source query; its actual source was inspected as above.
