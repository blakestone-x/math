# Four heptagonal seam pairs have at most fourteen sites in a diameter forest

Let \(V_j=(\cos(2\pi j/7),\sin(2\pi j/7))\), with indices modulo seven. Work at outer radius one after a similarity. The two largest distinct distances of the full configuration need not equal one; the phrase “unit” below always refers to the second distance when one normalizes that distance to one.

**Theorem.** Suppose a finite planar set with at most ten distinct distances contains the following ten actual sites for some \(0<\lambda<1\):
\[
  V_0,\ldots,V_5,\qquad \lambda V_0,\lambda V_1,\lambda V_4,\lambda V_5 .
\]
Suppose the step-three outer chord is the original diameter and the distance from an inner site to a step-three outer neighbor is the original second largest distance. Suppose also that \((1-\lambda)\) divided by that second distance is at least \(1/13\). Then every site belongs to
\[
             \{V_j,\lambda V_j:0\le j<7\}\ \cup\ \{0\},
\]
and the center can occur only at \(\lambda=2\cos(\pi/7)-1\). If the original diameter graph is a forest, the outer point \(V_6\) is absent, so the set has at most fourteen sites. This upper bound is attained under all the stated hypotheses, including the forest condition.

This applies to any four consecutive equal-displacement selected pivots known to have this heptagonal normal form. It is not a claim about fewer consecutive selected pivots or about the unrestricted order-21 problem.

## 1. The exact palette and the parameter interval

Put \(t=2\cos(\pi/7)\). The identity \(T_7(c)+1=(c+1)(8c^3-4c^2-4c+1)^2\) gives \(t^3-t^2-2t+1=0\). This cubic has no rational root, so \(K=\mathbb Q(t)\) is a cubic field. The applicable root is the largest one: in the cosine parametrization the other two roots are \(2\cos(3\pi/7)\) and \(2\cos(5\pi/7)\), both less than one. The checker brackets \(t\) by the exact rationals \(1.8019377358048<t<1.8019377358049\); the cubic has opposite signs at those ends.

With a squared distance palette scaled to outer radius one, put
\[
 a_0=0,\quad a_1=2+t,\quad a_2=4-t^2,\quad a_3=t^2-t+1,\qquad d=(1-\lambda)^2.
\]
The \(a_h\) are outer chords at lag \(h\) in the step-three traversal; \(a_3/a_1=(t-1)^2\). The known palette, in the order used by the verifier, is
\[
 {\cal F}=(A_1,A_2,A_3,B_1,B_2,B_3,C_0,C_1,C_2,C_3),
 \quad A_h=a_h,\quad B_h=\lambda^2a_h,\quad C_h=d+\lambda a_h.
\]
These ten expressions occur among the named sites: write \(X_j=V_{2+3j}\) for \(0\le j\le5\), and assign the four inner sites to \(X_1,\ldots,X_4\); every listed lag is available. In the natural circular order, lags \(1,2,3\) correspond to \(a_2,a_3,a_1\) respectively. Let \(U=C_1\), the original second largest squared distance. The applied displacement bound is \(169d\ge U\). Also \(a_3\le U\) because \(a_3<a_1\) and \(a_1\) is the original largest squared distance. It follows that
\[
                 59/100<\lambda<87/100.                     \tag{1}
\]
For the lower endpoint, \(t\in(1.8,1.804)\) gives \(a_3=(2+t)(t-1)^2>2.432\) and \(a_1<3.804\). The function \(U=(1-\lambda)^2+\lambda a_1\) increases on \([0,1]\) and at \(59/100\) is at most \(2.41246\). For the upper endpoint, if \(\lambda\ge87/100\), then \(169d\le2.8561<.87(3.8)\le U\).

The checker excludes roots on this entire parameter interval for 42 of the 45 palette comparisons. The only possibly equal pairs and their equation polynomials are
\[
 \begin{array}{c|c}
  A_3=B_1&E_0=\lambda-(t-1)\\
  C_1=A_3&E_1=C_1-A_3\\
  C_3=B_1&E_2=C_3-B_1.
 \end{array}
\]
For the first pair, the negative root of \(A_3-B_1\) cannot occur on (1). The three equation polynomials are pairwise coprime in \(K[\lambda]\), as checked by exact polynomial reduction. The two quadratic discriminants are \(5t^2-4t\) and \(6+3t\); their field norms are \(-91\) and \(189\), neither a rational square. Thus both quadratics are irreducible over \(K\). At any actual collision parameter the listed nine palette values are distinct; elsewhere all ten are distinct. In the first case the original configuration permits at most one further squared label; in the second no further label is permitted.

## 2. Parameters with ten observed labels

Let \(\beta=2\pi/7\), \(b=2\cos\beta=t^2-2\), \(v=\sin\beta>0\), and put \(r_j=|Z-V_j|^2\) for a point \(Z=(x,y)\) not one of the six known outer points. From
\[
       r_j=x^2+y^2+1-2x\cos(j\beta)-2y\sin(j\beta)
\]
the first differences satisfy the second-order rotation recurrence. In terms of the \(r_j\) this is
\[
       r_{j+3}=(1+b)(r_{j+2}-r_{j+1})+r_j
       \quad (0\le j\le2).                                   \tag{2}
\]
The first three squared distances also fix the coordinates. Write \(g=2(2-b)>0\),
\[
 \xi=r_2-r_0-b(r_1-r_0),\qquad \omega=(2-b)\xi-g(r_1-r_0).
\]
Subtracting the linear equations gives \(x=\xi/g\) and \(2vy=\omega/g\). Hence the exact radius constraint from the first anchor is
\[
  \big((\xi-g)^2-g^2r_0\big)(4-b^2)+\omega^2=0.                \tag{3}
\]

For each of the \(10^3\) ordered choices of \((r_0,r_1,r_2)\) from \({\cal F}\), test (3), followed by the three predicted values of (2). This is a polynomial check over \(K\). Start with the radius polynomial, using the zero polynomial to represent no restriction. For each next predicted distance, if a difference against a known palette polynomial vanishes identically there is no restriction at that anchor. Otherwise take the union over the ten possible matches, intersecting each with the previous restriction by polynomial gcd. A nonzero constant has no roots. There is no division by a quantity depending on \(\lambda\) in this step. In particular a real parameter satisfying all the relations must either lie in a zero-polynomial branch or be a root of one of the nonzero terminal polynomials. Pseudo-remainders multiply by nonzero leading coefficients in the fixed field \(K\); an algebraic leading coefficient does not disappear at specializations of \(\lambda\).

There are eight ordered triples with a zero terminal: exactly the distances to \(V_0,V_1,V_2\) from \(V_6,\lambda V_0,\ldots,\lambda V_6\). The verifier compares with the triple roster obtained by circular lag. Since three noncollinear anchors fix the point, each true assignment in this list gives only its named point. The remaining nonzero terminals are either root-free on (1), or divide the appropriate power (its exponent is the terminal degree) of
\[
 \lambda(\lambda-1)(A_3-B_1)E_1E_2E_3,\qquad
 E_3=t-2+(3-5t+2t^2)\lambda^2 .
\]
The possible roots other than \(E_3=0\) are dead in this ten-observed-label branch. For \(E_3=0\) the sole nonidentity ordered triple is \((B_3,B_3,B_3)\), forcing \(Z\) to be the circumcenter of the first three anchors, namely zero. The squared distance from that center to an inner site is \(\lambda^2\), however, and the verifier checks that each \(\lambda^2-P\), \(P\in{\cal F}\), is relatively prime to \(E_3\). So this extra candidate is not compatible with the full ten known labels.

## 3. Parameters with nine observed labels

A candidate \(Z\ne0\) can be at any one distance from at most two outer vertices: its circle of that radius and the unit circle have different centers. Thus even if the possible additional label is unknown, at least four of the six outer-circle contacts of any new \(Z\ne0\) lie in the nine known labels. In particular there exists a triple of known contacts. The verifier uses all \(\binom{6}{3}\) choices of outer anchors and every ordered assignment from the nine known labels.

For the parameter root of \(E_i\) use the exact field \(K[\lambda]/(E_i)\), valid by the irreducibility proved above. Write \(Y=vy\), \(\alpha_j=\cos(j\beta)\), \(\zeta_j=\sin(j\beta)/v\), which are computed by the rotation recurrence over \(K\). Subtracting the three contact equations determines \(x,Y\) through a nonsingular two-by-two system over this field; the determinant is nonzero because three distinct circle points are not collinear. For an outer site (\(h=1\)) or a measured inner site (\(h=\lambda\)) the exact squared contact is
\[
   x^2+\frac{Y^2}{v^2}+h^2-2h(x\alpha_j+Y\zeta_j).
\]
Check the assigned radius at one of the three outer anchors; the other two then follow from the linear equations. Deduplicate surviving coordinate pairs by exact field equality. Zero contact to a measured site gives no new point. A candidate requiring two or more different new labels on its ten contacts is impossible. For all three parameter roots the only four remaining non-center candidates are \(V_6,\lambda V_2,\lambda V_3,\lambda V_6\); all their contacts use known labels. No candidate can survive with just one unknown label. The center, treated separately, has two distinct contacts \(1,\lambda^2\). Both are new at roots of \(E_1,E_2\), so those roots exclude it. At the root of \(E_0\), one contact is known and the other is not, which proves the necessary center restriction in the theorem.

## 4. Reproduction, the forest conclusion and sharpness

Run \(\texttt{node verify.js}\) and compare [replay.txt](replay.txt). The checker uses \(K\) coefficient triples modulo \(t^3-t^2-2t+1\), native integer pseudo-gcd, and rational coefficient triples and exact remainders for the three collision fields. To check absence of real roots on (1), it encloses each coefficient and evaluates Horner's rule with outward dyadic interval endpoints using scale \(2^{-50}\); subdivision retains both closed parameter halves. A box that still contains zero at the depth limit is reported as possibly containing a root, never as root-free. Of the 304 nonzero terminal polynomials in §2 (raw coefficient deduplication), 172 divide the stated powers and the others are certified root-free. The three collision cases each have 14,580 ordered triple assignments and give 55, 29, 14 distinct radius-valid coordinates, respectively. Removing the ten initial measured sites leaves four known-label candidates and 41, 15, 0 rejected candidates, respectively. All equality, interval and scope checks run without a floating-point estimate.

With the step-three distance the original diameter, seven outer points would have the diameter seven-cycle. Thus \(V_6\) is forbidden in a diameter forest, leaving at most six outer, seven inner and one center. For equality, take these fourteen sites with \(\lambda=t-1\). Every pair within the two rings belongs to \({\cal F}\), because the full heptagonal lag roster has only three nonzero chord types, and the mixed roster uses lags 0 through 3 up to symmetry. Direct substitution gives \(A_3=B_1\) and \(\lambda^2=C_2\); the strict order of all actual squared labels is
\[
   C_0<B_2<C_2<A_2<1<B_3<C_3<A_3<C_1<A_1 .
\]
The value \(1\) in this line is the outer-radius squared contact to the center, not the normalized original second rank. The verifier checks this strict list and \(169C_0>C_1\) with rational outward arithmetic at \(\lambda=t-1\). The second rank is \(C_1\), the diameter is \(A_1\), and its graph is precisely the six-vertex step-three path with the remaining vertices isolated. The four stated inner sites are indeed selected from that retained path. This is an exact sharp local ten-palette example, not a claim about rare-distance multiplicities.
