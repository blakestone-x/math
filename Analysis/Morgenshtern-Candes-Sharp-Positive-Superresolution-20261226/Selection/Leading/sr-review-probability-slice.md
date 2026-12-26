# Independent review of the fixed-mass selection theorem

26 December 2026

I checked probabilities.tex (156 lines) and the supporting papers in Selection/Leading, including paper.tex (209), interpolation.tex (324), circle.tex (115), interval.tex (228), checks.tex (57), references.tex and verify.py. This is an internal mathematical review. My first excerpt request ran past the probability theorem because that section has no separate proof environment, so this was not a blinded proof reconstruction. I give independent derivative and dual-certificate arguments below. I checked the principal-representation convention against Dette and Schorning, Section 2, arXiv:1306.4872v1. I have not independently established priority.

**Verdict.** I found no substantive gap in the probability-slice result or the supporting full-cone arguments. The interval probability constant is
\[
 \frac{4^{n-1}(n-1)^{n-1}}{2(2n-2)!\,n^n}.
\]
For **odd** input degree \(n=2m-1\), every endpoint reference charging both endpoints selects precisely the classical upper principal representation on the interior, with the unique boundary representative elsewhere. For even \(n=2m\), the interior output has \(m\) distinct interior nodes and both endpoints. Its endpoint masses are in the ratio specified by the reference. The latter has index \(m+1\), above the principal index \(m+1/2\).

Two editorial clarifications would help.

* In the sentence excluding asymptotic optimality of full-support references one can add “fixed.” This is already implicit in the definition. Sequences of full-support references varying with \(H\) can in fact attain the optimal leading value.
* At the derivative in line 75, specify “the derivative of \(2G_n(a)\) on \(a>1/2\)” or “the right derivative at the junction.” The formula there is for twice the half-range on the right-hand branch. The two-sided derivative at \(1/2\) need not exist.

## Probability slice and its quotient norms

For any low direction \(d\) with \(d(1)=0\),
\[
    |d(v)|\le \|d\|_{V^*}\operatorname{dist}_\infty(v,\mathbb R1),
    \qquad \operatorname{dist}_\infty(v,\mathbb R1)=q(v)
                           =(\max v-\min v)/2 .
\]
The supremum over such unit directions is exactly this distance by finite-dimensional quotient duality. It is attained, for example, by half the difference of evaluations at a maximum and a minimum. Only real polynomials are needed. Restricting both compared outputs to have mass one does not change the use of ordinary high unit tests, since their difference annihilates constants too.

The finite approximations in the upper bound keep the masses since the reference is always a probability and the original residual masses are unchanged. On a segment the scalar lengths of the pieces sum to one, and all derivatives in the low data lie in the kernel of \(d\mapsto d(1)\). Hence each segment difference is bounded using \(q\). For the lower bound with the reference selection, fix \(0<t<1\) and residual coefficients positive with sum \(1-t\). Varying them, \(t\), and the interior sites gives the full low direction space before restriction, by the confluent interpolation system with its integral condition. Its intersection with \(d(1)=0\) is obtained by imposing zero derivative on the sum of the mass parameters. The sum then stays constant along the entire small linear motion. This is genuine attainability of the restricted derivative, including at endpoint sites where only weights move.

For the universal bound, use zero reference coefficient throughout, with residual coefficients positive summing to one. The forced paths realize every direction in the common annihilator of \(1\) and \(P_Z\). The polynomial \(P_Z\) is nonconstant, and continuity of the quotient follows, for example, by the uniform lower bound on the minimum singular value of the two-column map \((a,b)\mapsto a+bP_Z\) near any fixed limiting list. This yields
\[
       \inf_{a,b\in\mathbb R}\|I_Z^\omega g+a+bP_Z\|_\infty
          =\inf_{b\in\mathbb R}q(I_Z^\omega g+bP_Z) .
\]
Coincident sites cause no need to move distinct nodes with singular coefficients in a single path. One first takes the derivative for a fixed admissible list of simple endpoints and double interior sites, then uses continuity in the list at **fixed** \(H\). The inequality is independent of the selection, so one may then take the infimum over all selections separately at each \(H\).

## Circle

The limiting column for total multiplicity \(2r\) at \(a\) is
\(\pi^{-j}(R_a-c_\omega(a)P_a)\) with \(j=2r-1\). Its leading coefficient and integral normalization are unchanged by taking the quotient. If \(t_*\) has \(\sin^2(\pi t_*)=j/(j+1)\) with \(0<t_*<1/2\), the low functional
\[
                 \tfrac12(\delta_{a+t_*}-\delta_{a-t_*})
\]
has norm at most one and annihilates both \(1\) and \(P_a\). It evaluates \(R_a\) at its positive maximum. Thus the universal lower bound indeed equals the uniform reference upper leading bound. For \(c\ne0\), the two reflected values of \(R_a-cP_a\) still differ by \(2\|R\|_\infty\), but at each point the derivative equals \(-cP_a'\ne0\). The maximum and minimum therefore strictly enlarge that range. Equality in the leading limit requires \(c_\omega(a)=0\) at **every** center. Differentiation of the shifted reference integral and the binomial expansion of \(\sin^{2r}\) yield precisely the vanishing moments in the statement.

## Interval

Write \(j=n-1\) and \(y=1-x\). Applying the endpoint derivative scale to \(T_H\) at \(x=1\), the scaled quotient limit for the universal lower bound is the distance of \(y^j\) to \(\operatorname{span}\{1,y^n\}\), up to a harmless sign. A direct dual certificate for its exact value is particularly short. Put \(z_0=j/n,\ y_*=2z_0\) and take the functional on \([0,2]\)
\[
      \Lambda=\tfrac12\left(\delta_{y_*}
                   -(1-z_0^n)\delta_0-z_0^n\delta_2\right).
\]
It has total variation one and annihilates \(1,y^n\). It gives
\[
   \Lambda(y^j)=2^{j-1}z_0^j(1-z_0)=2^{j-1}j^j/n^n .
\]
The function \(y^j(1-y/2)\) is nonnegative, zero at both endpoints and maximal at \(y_*\). Subtracting half its maximum attains this distance. In fact equality forces the two endpoint values of a best error to be identical, since both endpoints have strictly negative mass in \(\Lambda\). This forces the coefficient of \(y^n\) to be \(-1/2\), giving uniqueness independently of the calculus proof. Multiplication by \(2^j/(2j)!\) gives the displayed constant.

The calculus proof agrees. For \(a<1/2\), evaluating at \(0\) and \(y_*\) gives a strictly larger half-range. For \(a\ge1/2\), the positive extremum is at \(j/(na)\), and the minimum is at \(2\). The derivative of \(2G_n\) on the right-hand branch is \(2^n-(j/(na))^n>0\). Every fixed full-support probability has both ratios strictly larger than \(1/2\), since \(y_\epsilon^j(2-y_\epsilon)\) is strictly positive throughout the interior. The coalescing-list argument for the full-support formula thus excludes equality. For \(n=1\), the endpoint selection has norm one on the slice by the explicit representation. If desired, the full-support formula on this slice is also elementary. Its limit is
\[
 \max_{\epsilon=\pm1}
      \frac{2(1-\omega(\{\epsilon\}))}{\omega(1-\epsilon x)}>1 .
\]
Indeed take half the absolute difference of the two affine interpolant values and use the variation norm of \(\delta_\epsilon-\omega\) by polynomial density.

## Audit of the endpoint reference proof

At a maximal removal the residual is on the cone boundary. Otherwise a further small positive multiple could be removed. This also includes the zero residual. A nonzero supporting polynomial on the compact interval forces a finite residual support on its zeros, and independence of evaluations determines the residual weights. Compactness can be expressed simply as closedness of the feasible subset of \(0\le t\le1\). One never needs the unbounded normalized dual section on the full interval to attain its infimum.

For an input pair, the finite set containing both endpoints and both residual supports contains a maximizing decomposition for each of the two inputs. Its moment cone is contained in the original one, so the same removal amounts and outputs are selected. On the finite cone the normalized section may again be unbounded. Its underlying polyhedral cone of nonnegative tests is pointed by injective restriction and is generated by finitely many extreme rays. A ray with \(\eta(p)=0\) is automatically satisfied along the original moment segment, because the segment lies in the finite moment cone. There is at least one ray with strictly positive integral, as one sees from the constant polynomial. Minimization of the normalized ratios over those rays gives the correct finite piecewise-affine formula. A ray with fewer than \(n\) distinct zeros can be split in the finite cone by a nonproportional perturbation preserving its zeros. More than \(n\) zeros are impossible. Thus the residual on each piece is again determined by a list of \(n\) sites. These facts validate the segment estimate in lines 91–110 even when the reference has very small support.

For the augmented interpolation trick, write an arbitrary interpolant on \(Z\) as \(B\), and write each \(J_{Z,\epsilon}g\) as \(B+c_\epsilon P_Z\). The scalar is \((g(\epsilon)-B(\epsilon))/P_Z(\epsilon)\) when \(P_Z(\epsilon)\ne0\). Multiplying by the proposed weights and summing enforces exactly the reference constraint, since the omitted endpoints already have \(B(\epsilon)=g(\epsilon)\). The two endpoint evaluations of \(P_Z\) have the same weak sign by the inclusion of both endpoints in the finite set. Individual terms are convexly weighted even if the denominator tends to zero. For fixed \(H\), ordinary Newton interpolation at \(n+1\) distinct points is uniformly bounded by the finitely many derivative suprema divided by the factorials and the basis bounds \(2^l\).

For varying \(H\), if the limit of \(Z\) omits at least one endpoint, the two positive reference weights ensure a nonzero limiting denominator. Inverse-matrix convergence on the fixed space applies. Only full coalescence at an endpoint can reach order \(H^{2j}\), with limiting ratio \(1/2\). The earlier proof uses only the nonzero limiting integral, and so remains valid for these finite vertex lists even though the products may change sign between consecutive finite nodes. If both endpoints occur in the limit, use the augmented interpolants separately. Every limit of an augmented list has both endpoints, so at most \(n\) entries can coalesce. To have a divided-difference row as large as \(H^{2j}\), it must have \(n\) entries at one endpoint and one at the other. The inverse column is uniquely fixed by its zero lower derivatives at \(\epsilon\), order-\(j\) Taylor coefficient one there and zero at the opposite endpoint. It equals \((-\epsilon)^j y_\epsilon^j(1-y_\epsilon/2)\). If neither column contributes at leading order, the estimate only improves. Convexity of \(q\) controls the combined result with no condition on the rates of collapse. This covers the apparent singularity in the argument.

## Independent classification by principal representations

Let \(b\) be an interior probability moment vector in the degree-\(n\) interval problem. Its maximal removable amount \(t\) is strictly positive because \(b\) is interior relative to the mass hyperplane, equivalently interior in the full cone at this positive mass. The output contains both endpoints. If the residual has \(L\) interior sites and \(e\) endpoint sites, its supporting polynomial forces \(2L+e\le n\). Meanwhile the output with \(L\) interior sites and both endpoints must have \(2L+2\ge n+1\). Otherwise
\[
                     (1-x^2)\prod_{i=1}^L(x-a_i)^2
\]
would be a nonzero nonnegative degree-\(n\) test with zero integral against \(b\), contradicting interiority.

* If \(n=2m-1\), these inequalities force \(L=m-1\). The output has index \(m\) when each endpoint counts \(1/2\). It is precisely the **upper principal representation** in the convention of Dette and Schorning, Section 2, with \(k=n+1=2m\). It is the Gauss–Lobatto representation associated to the given moment vector. Equality with this classical choice can also be proved without importing existence or uniqueness theorems. Any two measures with this node pattern have a difference on at most \(2+2(m-1)=2m\) sites, and are equal by the low evaluations. The output maximizes the next moment \(\int x^{2m}\,d\mu\), since the displayed nonnegative polynomial is of leading coefficient minus one in degree \(2m\), vanishes on the output and has fixed lower-moment integral apart from that leading term. Thus **all** choices of the two positive endpoint weights yield the same selection. At boundary inputs every positive selection already agrees.
* If \(n=2m\), the same inequalities give \(L=m\) and \(e=0\). The full output consists of \(m\) interior points and \(t\eta\) at the endpoints. Its index \(m+1\) exceeds the principal index by \(1/2\). The endpoint ratio is exactly that of \(\eta\). Conversely any such measure with all weights positive has an interior moment vector and is selected, since \(\prod_i(x-a_i)^2\) certifies maximality of \(t\) and has positive reference integral. Distinct choices of \(\eta\) give distinct outputs on each interior input.

This classification gives a second proof of the derivative bound, avoiding finite cones for the endpoint choice. In the odd case use the endpoint weights, the \(m-1\) positive interior weights and their \(m-1\) distinct sites as parameters. The mass constraint removes one coordinate. The unconstrained Jacobian has as columns the two endpoint evaluations and the interior evaluations and their positive multiples of first derivatives. They form a basis by confluent Vandermonde invertibility. The even case uses the \(m\) distinct sites and their positive weights plus \(t\), with the additional Jacobian column \(M\eta\) replacing the two endpoint columns. The vanishing line of the double interior sites is generated by \(\prod(x-a_i)^2\), whose \(\eta\)-integral is positive. Again the Jacobian is invertible. The inverse function theorem works locally with the sites ordered and all indicated positive parameters free. In the odd case every such measure is the selected one by uniqueness of the pattern.

Consequently for each fixed \(H\), the exact Lipschitz constant on the slice equals the supremum of \(q\) of the Hermite interpolant on unit high tests. In odd degree its data are the two endpoint values and the values and first derivatives at \(m-1\) distinct interior sites. In even degree its data are the values and first derivatives at \(m\) distinct interior sites and the reference integral. The necessity follows by taking derivatives at every interior configuration. For sufficiency integrate the scalar derivative along the segment between two interior moment vectors. Continuity up to the boundary follows because every weak limit of positive representatives along a sequence converging to a boundary moment vector must equal its unique representative. Approximate boundary endpoints of the comparison segment by interior inputs. This argument includes ties in the removal parameter in odd degree, since the selected measure there is determined by the Lobatto pattern even if \(t\) itself has a corner. In particular the asymptotic result for odd \(n\) is a sharp norm calculation for a classical selection.

## Why “fixed” matters in the exclusion of full-support references

Suppose \(n\ge2\) and a sequence of full-support laws \(\omega_H\) converges weakly to an endpoint law \(\eta\) charging both endpoints. Then the same optimal leading constant holds along this sequence. Indeed the exact finite formula on the slice applies at each \(H\), using \(Z_H\) with \(P_{Z_H}\) of constant weak sign on the entire interval. If the limiting list omits at least one endpoint, the integral row converges to that of \(\eta\) and the same nonzero-denominator argument works. If it contains both endpoints, use the continuum version of the convex decomposition,
\[
 I_Z^{\omega_H}g
    =\int_{\{t:P_Z(t)\ne0\}} J_{Z,t}g
                    \frac{P_Z(t)}{\omega_H(P_Z)}\,d\omega_H(t).
\]
Here \(J_{Z,t}\) interpolates the Hermite data on \(Z\) and the value at \(t\). Terms omitted in the integral have zero weight and already agree at their value. This identity follows by the same one-dimensional affine interpolation calculation. The weighted integral is a convex average. Taking a sequence of nearly maximizing additional nodes and a convergent subsequence, the limiting \(n+1\) entries still include both endpoints. The same augmented-column bound therefore applies. Together with the universal lower bound this proves asymptotic optimality, with no rate of convergence assumption on \(\omega_H\). In particular one may take \((1-1/H)\eta+(1/H)\omega_{\rm arc}\) for \(H\ge2\). This observation is consistent with the fixed-selection definition in the paper.

## Checks on the supporting manuscript

* In interpolation.tex the maximum removable coefficient for a full-support reference follows from closedness of the cone, its nonnegative-polynomial dual and compactness of the normalized dual section. Full support gives a strictly positive minimum integral on the compact nonnegative unit sphere. A minimizing test forces the residual support and evaluation independence determines all weights. On the circle multiplication by \(e(rt)\) and nonzero derivative of the coordinate \(e(t)\) preserve local multiplicities. The product of \(2r\) real sine factors is periodic, and the ambiguity of lift affects only the overall sign.
* The divided-difference continuity lemma concerns inverses of a matrix on the **fixed** low-degree space. Coalescing rows must be normalized by the factorial, as done in the text. Equivalence of the rows, including repeated real coordinates, follows by Newton interpolation or the simplex formula. The compactness argument for finite faces uses fixed \(H\) until the finite-set approximation is removed. The supported minimizers for \(\omega_i\) are certified by the original supporting polynomials, since a nonzero low test cannot vanish on all \(n+1\) fixed distinct points charged by \(\omega_i\). A convergent subsequence of the finite products can be signed to be nonnegative on the nested dense union. The resulting limiting integral is nonzero by full support.
* The paths for the necessary estimates use all weights positive, simple fixed endpoints, and freely moving double interior zeros. This gives exactly \(n\) independent evaluation or derivative columns plus the integral column, also on the circle. Splitting higher even multiplicities into nearby double sites and retaining one simple endpoint at odd endpoint multiplicity approximates every admissible list. Uniform expansion in the low space validates the quotient lower estimate also at collisions.
* In circle.tex the Bernstein proof uses a comparison sinusoid crossing the stipulated value with positive derivative, with the difference changing sign in the unexpected direction there. This forces two additional zeros in that one half-period beyond the usual single zero. The Taylor scale \((2\pi H)^j/j!\) times the inverse-column normalization \(\pi^{-j}\) gives precisely \((2H)^j/j!\). The odd sine test reaches the bound at every coalescence center. The full-cone strict inequality for a nonzero even correction follows from the pair of opposite reflected values. On the mass slice one also needs the derivative test as supplied in probabilities.tex.
* In interval.tex the Chebyshev product \(2^l\prod_{i=0}^{l-1}(H^2-i^2)/(2l)!\) is the endpoint derivative divided by \(l!\). The alternate elementary argument uses evenness at zero and \(t^{-1}d/dt\). Each application multiplies the previous integrand by the square of the existing product of barycentric variables, giving the reciprocal odd double factorial. The bounded lower coefficients in \((-(t/\sin t)D)^l\) follow by even analyticity. Compact interior intervals cost \(O(H^l)\). More than one limiting cluster leaves maximal order \(n-2\), so the two endpoint columns control the full leading constant when \(n\ge2\).
* The arcsine moment ratio is \(n/(2n-1)\) by the central binomial formula. The first-to-second lobe comparison at that value is strictly below one, since \((1-1/n)^{n-1}\le1/2\) and the extra factors are strictly below the reciprocal threshold. Equating the two lobes gives \(\delta_n(1+\delta_n)^{n-1}=(n-1)^{n-1}/n^n\). Solving the ratio condition for the symmetric arcsine and endpoint mixture yields exactly the displayed weight. At \(n=1\) the endpoint representation is an isometry for differences because the two signs can be interpolated by an affine unit function. For a fixed full-support law the limiting variation of the other endpoint functional is \(4(1-\omega\{\epsilon\})/\omega(1-\epsilon x)-1\), consistent with the proposition.
* The current main file includes probabilities.tex and identifies the separate fixed-mass norm in the introduction. The tables explicitly concern the full cone. I ran verify.py and its rational checks passed. These tests exercise the full-cone columns and their normalizations. They do not prove the optimization statement.

## Additional exact checks for the probability constants

The following supplementary calculation ran successfully for \(2\le n\le20\). It uses the rational solver in verify.py. The additional interpolation condition is the opposite endpoint value, so the leading column is recovered directly from its linear system.

~~~python
from fractions import Fraction as Q
from math import comb, factorial
from verify import solve

for n in range(2, 21):
    j = n - 1
    rows = [[comb(l, k) for l in range(n+1)] for k in range(n)]
    rows.append([(-1)**l for l in range(n+1)])
    c = solve(rows, [0]*j + [1, 0])
    y = [sum((-1)**k * comb(l, k) * a for l, a in enumerate(c))
         for k in range(n+1)]
    assert y == [0]*j + [(-1)**j, Q((-1)**(j+1), 2)]
    z = Q(j, n)
    t = 2*z
    def dual(l):
        return (t**l - (1-z**n) * Q(0)**l - z**n * 2**l)/2
    assert dual(0) == dual(n) == 0
    assert dual(j) == Q(2**(j-1)*j**j, n**n)
    scale = dual(j)*Q(2**j, factorial(2*j))
    assert scale == Q(4**j*j**j, 2*factorial(2*j)*n**n)
~~~

For \(n=2,3,4,5,6\), respectively, the coefficients of \(H^{2n-2}\) are \(1/4,\ 4/81,\ 3/640,\ 256/984375,\ 125/13226976\). The values agree with the separate dual certificate and the augmented interpolation computation.
