# Binary fradeco singularities in every rank, and the sextic exception to ORS Remark 3.4

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 971323c149ff55e171846b704997b5c3732b4fd16e2c9bcb3fcaf8fc3c9404b7.

## 1. Source and exact result

Oeding, Robeva, Sturmfels, Decomposing Tensors into Frames, arXiv:1504.08049v1, https://arxiv.org/pdf/1504.08049 , Remark 3.4 on printed p.12, explicitly identifies the singular locus by lower minors, asks for further study, and gives the example that the r=4 singular locus is precisely the odeco variety. The displayed M4 is Eq.(20), printed p.10. Direct rendered source pages were inspected. The claim for r=4 has a boundary exception at d=6, which is inside the source's own Theorem 3.1 regime d≥2r−2. We prove an exact all-rank apolar classification, the complete irreducible component structure and degrees throughout the regime, and a concrete real sextic counterexample at the boundary. All component classifications below concern reduced sets; we separately establish generic scheme multiplicity one where needed for the boundary degree, without a blanket radicality assertion.

Let S=C[u,v], with isotropic linear coordinates u=x+iy, v=x−iy; let T be a nonzero homogeneous binary tensor viewed as a linear functional on S_d. Its apolar ideal is
\[
 A(T)_e=\{q\in S_e:T(qb)=0\ \forall b\in S_{d-e}\}\quad(0\le e\le d),
 \qquad A(T)_e=S_e\ (e>d).
\]
Write a=min{e:A(T)_e≠0}, and b=d+2−a. The classical binary apolar complete intersection theorem gives A(T)=(q,g) with degrees a≤b and coprime q,g. For instance see Dimca–Sticlaru, Waring ranks of sextic binary forms via geometric invariant theory, arXiv:2105.12016v4, Theorem 2.3 (their theorem explicitly states the complete intersection and degree sum). When a<b the minimum-degree q is unique up to scale. Write coefficients q_i in q=Σ_{i=0}^a q_i u^{a-i}v^i.

Let r≥3, d≥2r−2, and X=T_{r,2,d} be the binary fradeco variety. The companion all-rank theorem establishes its reduced prime ideal by maximal minors of the matrix of
\[
 W\times S_{d-r}\longrightarrow \mathbb C,\qquad (p,h)\longmapsto T(ph),
 \quad W=\{p\in S_r:p_1=p_{r-1}=0\}.
\]
The exact matrix in ordinary source coordinates and both the prime and Gröbner assertions are established there. Denote it M(T). We prove:

**Theorem A (all-rank exact singularity membership).** A projective tensor [T] belongs to Sing(X) if and only if its apolar data satisfy one of the following disjoint degree cases.

1. a≤r−3.
2. a=r−2, and at least one of
   \[
   (q_0,q_1)=(0,0),\qquad(q_{a-1},q_a)=(0,0),\qquad
   q_1=q_{a-1}=0
   \]
   holds.
3. a=r−1 and q_0=q_1=q_{a-1}=q_a=0.
4. d=2r−2 and a=b=r and the entire two-dimensional apolar pencil A(T)_r lies in W.

All empty conditions at small degrees are interpreted literally, not as formal parameter spaces of negative dimension. No other case is singular.

**Theorem B (components above the minimum degree threshold).** For d≥2r−1:

* r=3: X is smooth.
* r=4: Sing(X) is exactly the binary odeco variety (irreducible of dimension 2).
* r≥5: Sing(X) has exactly five irreducible components, all of dimension 2r−7. Their parametrization by apolar incidence is as follows. In the first column, m is the degree of the indicated apolar form; in the second column, L is its allowed vector space:
\[
\begin{array}{c|l|c}
m&L&\deg(\text{component})\\\hline
r-3&S_m&\binom{d-r+4}{r-3}\\
r-2&v^2S_{m-2}&\binom{d-r+3}{r-4}\\
r-2&u^2S_{m-2}&\binom{d-r+3}{r-4}\\
r-2&\{q:q_1=q_{m-1}=0\}&\binom{d-r+3}{r-4}\\
r-1&u^2v^2S_{m-4}&\binom{d-r+2}{r-5}
\end{array}
\]
For each listed component take all T annihilating q S_{d-m} for some [q]∈P(L). This definition includes smaller apolar degrees in the closure; hence it is not merely a statement about generic points.

**Theorem C (the boundary).** For d=2r−2 and r≥5 the reduced singular locus is irreducible of dimension 2r−6 and degree
\[
 \frac{(r-1)^2((r-1)^2-1)}{12}.
\]
It is precisely the closure of projective inverse systems of coprime degree-r pencils in W. At r=3,d=4 the singular locus is one point (degree one), and at r=4,d=6 it is the union of the odeco surface (degree five) and an additional projective plane (degree one). An explicit sextic in that plane outside odeco is (X²+Y²)^3. For r=4,d≥7 the odeco surface has degree d−1. These results classify all reduced singular components and their dimensions and degrees in the full source regime.

## 2. Why no smooth rank-defect points are missed

The incidence Y={(q,T):[q]∈P(W), T(qS_{d-r})=0} is the projectivization of a rank-r vector bundle over P(W). Multiplication by a nonzero polynomial is injective, so the annihilator kernel has constant dimension r; Y is smooth. Its proper image is exactly X by the companion theorem.

The subset of X with rank M=r−2 has a unique left-kernel line. On the open patch where any given (r−2)-minor is nonzero, this line is regular in T by Cramer's rule (choose a pivot coordinate equal to one). Its graph is precisely the restriction of Y over that patch. Thus projection is an actual isomorphism of reduced varieties there, not just a bijection or generic smoothness assertion. This subset is smooth, including every possible repeated-direction tensor of that rank.

At a point of rank M≤r−3 all cofactors of every maximal minor vanish. Since matrix entries are linear in T, all first derivatives of the maximal minors vanish by Leibniz. By the proven ideal-generation theorem they generate the reduced ideal of X, so the Zariski tangent space is the entire ambient P^d tangent space. Since dim X=2r−3<d, the point is singular. Consequently
\[
 \operatorname{Sing}(X)=\{[T]:\dim(W\cap A(T)_r)\ge2\}
\]
set-theoretically, agreeing with the source's general lower-minor characterization and yielding an exact test without a generic determinantal transversality assumption.

## 3. Apolar coefficient classification

If a≤r−3, then dim(q S_{r-a})=r−a+1≥4 and two linear restrictions define W, so the intersection dimension is at least two. If a=r−2 or r−1 then b=d+2−a≥2r−a>r, so A(T)_r=q S_{r-a} exactly.

For a=r−2, use the multiplier basis u²,uv,v². The two forbidden coefficient slots of the product give the matrix
\[
 \begin{pmatrix}q_1&q_0&0\\0&q_a&q_{a-1}\end{pmatrix}.
\]
Its kernel has dimension≥2 precisely when rank≤1. If one row vanishes, this is the first or second condition of case 2. Otherwise the rows can be proportional only if both outside coefficients q_1 and q_{a-1} vanish; conversely that condition makes both rows supported in their common middle slot. This proves the three exact alternatives even when the low degree makes their coefficients coincide.

For a=r−1 the multiplier space S_1 has dimension two. The two restrictions must vanish identically, which is equivalent to q_0=q_1=q_{a-1}=q_a=0. In polynomial language q is divisible by u²v².

For a=r, either b>r and apolar degree-r dimension one, so no singular point, or b=r and necessarily d=2r−2. Then apolar degree-r dimension two, so the entire pencil must be in W. Finally a>r gives a zero intersection. These cases exhaust all possibilities and establish Theorem A.

## 4. Closed components and their degrees

For a degree m and any nonempty vector subspace L⊂S_m, let
\[
 Z_m(L)=\{[T]: \exists [q]\in P(L),\ qS_{d-m}\subset \ker T\}.
\]
It is the image of the projectivization of the rank-m kernel bundle K over P(L) with exact sequence
\[
 0\to K\to S_d^*\otimes O\to S_{d-m}^*\otimes O(1)\to0 .
\]
Thus Z_m(L) is closed and irreducible. For m< (d+2)/2 it has generic minimum apolar degree exactly m: for any nonzero q∈L choose a coprime polynomial g of degree b=d+2−m. The Artinian homogeneous complete intersection (q,g) is Gorenstein with socle degree d; its dual top-degree functional T has exactly this apolar ideal by perfect pairing into the socle. For clarity, this is the usual inverse-system converse: T is nonzero quotient functional in degree d, and for any nonzero homogeneous quotient element in degree e≤d, Gorenstein duality supplies a complementary element of degree d−e with nonzero top product. Hence no extra annihilators occur. Such a T has minimum degree m, and absence of lower apolar polynomials is a Zariski-open rank condition. The generic q is then unique, so the incidence projection is birational.

Put l=dim P(L). The dimension is m−1+l and the degree is
\[
 \deg Z_m(L)=\int_{P(K)}\xi^{m-1+l}
 =\int_{P(L)}s_l(K)=\binom{d-m+1}{l},
\]
by the same projective bundle line convention as the parent proof.

For d≥2r−1, cases 1–3 of Theorem A cover the singular locus. All in case 1 are exactly Z_{r−3}(S_{r−3}) when r≥4, since an apolar form can be multiplied up to that degree. The other degree cases give the spaces in the table. Conversely each of these incidence images is contained in the singular locus even if the tensor's minimum degree is smaller than the chosen m: any nonzero q in the corresponding space has q S_{r-m}∩W of dimension at least two, directly by the rank matrices above (or dimension in first case). Thus the union is exact, not an assertion that a priori closure stays in the same minimum-degree stratum.

For r≥5 all five vector spaces are nonempty. In the three m=r−2 spaces the respective two coefficients are independent restrictions since m≥3, so l=m−2. The m=r−1 space has four independent restrictions since m≥4, so l=m−4. All dimensions equal 2r−7. Distinct m give distinct images since their dense open minimum degrees differ; at the same m the generic unique q recovers its L and the three L's differ (for example compare u^m, v^m and q with the other endpoint nonzero, or simply compare their distinct omitted coordinate slots). Each image has generic q throughout a dense open of its P(L) by the coprime construction. Therefore they are distinct same-dimensional irreducible varieties, none contained in another. This establishes exactly five irreducible components and their displayed degrees.

For r=3, cases 1–3 have no solution: a≥1, the r−2=1 case forces q=0, and the r−1=2 case also forces q=0. For r=4, case 1 includes only pure powers, and the m=2 case reduces to q_1=0 (the other two alternatives imply that); case 3 is impossible. Incidence from q∈span(u²,v²) includes all pure powers since any linear apolar polynomial divides some such even quadratic (choose a linear factor with reversed sign in one coordinate). On the generic open the two directions are antipodal in z=u/v, i.e. orthogonal in x,y, and have nonzero finite ratios. Their evaluation span is exactly odeco for rank two; the endpoint degeneracies are its closure by irreducibility of the incidence. Hence this is precisely the source's odeco variety, for d≥7. Its degree is d−1 by the projective-bundle formula with m=2 and l=1. The same degree formula gives five for the odeco component at d=6.

## 5. Boundary pencil and exact sextic witness

At d=2r−2, the extra case is parametrized by coprime pencils P⊂W in the Grassmannian G(2,W). The coprime locus is nonempty (span(u^r,v^r) belongs) and open; each coprime pencil is a complete intersection with a unique projective top inverse system of degree 2r−2, as above. Its minimum apolar degree is r, and the pencil is recovered as A(T)_r. The inverse system is regular locally by solving the constant-rank top-degree linear system, and recovery is regular locally by catalecticant kernel. Its closure is therefore irreducible and has dimension dim G(2,r−1)=2r−6. Since singular locus is closed, this closure remains singular. Together with the incidence families valid in cases 1–3, this gives an exact union of closed strata closures at the boundary. The irreducibility in ranks r≥5 will be proved below by deforming every lower family.

For r=3,d=4 the coprime-pencil family is the unique pencil W=span(u³,v³), giving one singular point. At r=4,d=6 W=span(u⁴,u²v²,v⁴) is even in both isotropic variables. For every tensor supported on the three odd u-exponent monomials in degree 6 (that is, T kills the even exponent monomials), the restricted pairing W×S_2 uses only the single column for uv, so rank≤1. It is therefore a projective plane of singular tensors. Conversely each case-4 coprime pencil consists of even quartics. Write U=u²,V=v²; the two quadrics in U,V form a regular sequence in C[U,V], because a common projective root there would lift to a common projective root in u,v. Its quotient has no degree-3 part (socle degree 2). Hence the original degree-6 even-exponent piece is in the pencil ideal, and its inverse system kills every even monomial. This shows that all case-4 tensors lie in that plane, and the plane already consists entirely of singular tensors. The other cases yield exactly the odeco surface from Section 4. They are distinct since the pencil span(u⁴,v⁴) has minimum apolar degree4 whereas the odeco surface has an apolar quadratic.

A concrete real tensor polynomial in the original x,y tensor variables X,Y is
\[
 F=(X^2+Y^2)^3,\qquad
 (t_0,...,t_6)=(1,0,1/5,0,1/5,0,1).
\]
Under the normalized source tensor-coordinate pairing (binomial factors converting t to polynomial coefficients), contraction with isotropic u,v exhibits A(T)=(u⁴,v⁴): equivalently the tensor polynomial in the dual isotropic basis is a nonzero multiple of the balanced monomial U³V³, and differentiation four times in either coordinate kills it, while its degree-3 catalecticant is nonsingular. For an independent ordinary-coordinate check, directly substitute into the source's Eq.(20):
\[
 M_4=\begin{pmatrix}6/5&0&6/5\\0&0&0\\1/5&0&1/5\end{pmatrix}.
\]
It has rank1; the determinant and its gradient vanish, and the hypersurface X=T_{4,2,6} is reduced by the source Theorem 3.1. Its ordinary full quadratic catalecticant has independent columns for x²,xy,y², because its first two even-coordinate rows on the x²,y² columns, e.g. indices 0 and 2, form the nonsingular 2×2 block [[1,1/5],[1/5,1/5]], and an odd row has nonzero xy coefficient. Hence there is no apolar quadratic whatsoever. In particular F cannot belong to the odeco closure, whose degree-2 catalecticant rank is at most two by ordinary secant rank (closed minors). This disproves the literal all-d r=4 example in Remark 3.4 while recovering it for every d≥7.

## 6. Boundary irreducibility: deformation criterion

Fix r≥5 and d=2r−2. Let T have minimum apolar degree a<r, A(T)=(q,g) with degrees a and b=2r−a, and k=r−a. Assume there are coprime homogeneous multipliers f_1,f_2∈S_k with q f_i∈W, and that
\[
 W\times W\longrightarrow (S/(q))_b,\qquad
 (h_1,h_2)\longmapsto f_2h_1-f_1h_2\bmod q
 \tag{D}
\]
is onto. Choose h_i with f_2h_1−f_1h_2≡g modulo q. Set p_i(ε)=qf_i+ε h_i∈W.

These two forms are coprime for all sufficiently small nonzero complex ε. Otherwise along ε_j→0 choose shared projective roots z_j and a subsequential limit z. Then q(z)f_1(z)=q(z)f_2(z)=0; coprimality of f_1,f_2 gives q(z)=0. But at the shared roots also f_2h_1−f_1h_2=0 by subtracting the perturbed equations and dividing by ε_j. Passing to the limit contradicts g(z)≠0, by coprimality of (q,g). Thus the pencils span a coprime two-dimensional space in W near zero. The projective inverse system T_ε in degree d is unique (the top quotient of the homogeneous degree-(r,r) complete intersection is one-dimensional).

Any limit [T_0] of these projective inverse systems annihilates q f_i S_{d-r}. Since f_i are coprime degree k, their ideal equals the entire graded piece in every degree ≥2k−1 (complete intersection socle 2k−2). We have d−a=a+2k−2≥2k−1 (a≥1). Consequently T_0 annihilates q S_{d-a}. In addition, each T_ε annihilates
\[
 (f_2p_1(ε)-f_1p_2(ε))/ε=f_2h_1-f_1h_2
\]
and its degree-d multiples (b≤d here since every lower family has generic a≥2). Subtracting its q-multiple gives annihilation by g. Therefore T_0 belongs to the one-dimensional projective inverse system of (q,g), hence [T_0]=[T]. Compactness shows the whole family converges projectively to T. This proves membership in the pencil closure under (D).

For applying (D) it suffices to use generic q in each of the five lower incidence families: Section 4 proves these images are closed irreducible, with generic minimum apolar degree m and generic q in the indicated space, via the coprime second-generator construction. If all such generic tensors belong to the closed pencil closure then the entirety of every lower family does. In the following checks the generic q conditions are all Zariski-open and nonempty, explicitly witnessed by forms with freely chosen generic remaining coefficients.

## 7. Quotient evaluation convention

For any homogeneous nonzero q of degree a, regard the graded quotient (S/(q))_e for e≥a−1 as the space of values, with jets at repeated roots, of sections of O(e) on the degree-a projective divisor D_q. Its dimension is a, and restriction is surjective, directly from polynomial division in a linear chart avoiding all roots. If needed choose one linear form ℓ nonzero at every root and divide degree-e sections by ℓ^e; this identifies all these spaces with the fixed Artinian coordinate algebra R of the divisor. In a chart with only finite roots this is C[z]/(Q(z)). Homogeneous multiplication becomes ordinary multiplication after these divisions. The image U of W inside the degree-r quotient has
\[
 \dim U=(r-1)-\dim(W\cap qS_k).
\]
Thus the image of (D) is the sum of the two multiplier products f_1 U+f_2 U in the degree-b quotient (with local section identifications understood).

## 8. Deformation of all five families

### A: a=r−3, arbitrary generic q

Here k=3. The forbidden coefficient equations on a multiplier h of degree 3 have form q_1 h_0+q_0 h_1=0 and q_a h_2+q_{a−1} h_3=0. For generic q these are independent, and a basis is
\[
 f_1=u^2(q_0u-q_1v),\qquad f_2=v^2(q_{a-1}u-q_av).
\]
These are generically coprime: resultant nonzero is open, and q=u^a+v^a gives f_1=u³,f_2=−v³ (also for a=2). Thus W∩qS_3 has dimension two and U has dimension r−3=a, the whole quotient. Coprime f_i have no shared zero anywhere, in particular none on D_q, so generate the unit ideal in R (evaluation at every closed point, or direct Bezout in the finite algebra). Therefore (D) is onto.

### B1: a=r−2, q divisible by v²

Here k=2. Take generic q=v² q' with q_a and q_{a−1} nonzero and q' nonzero at both isotropic endpoints. Such choices exist even for a=3 (q' generic linear); generically the other roots are simple, though not necessary. Work in u=1 chart z=v/u with finite roots since q_a≠0. The first forbidden slot vanishes automatically on qS_2; the second imposes q_a h_1+q_{a−1} h_2=0. Choose
\[
 f_1=u^2,\qquad f_2=q_av^2-q_{a-1}uv.
\]
They are coprime, since f_2 is nonzero at u=0. The image U is the hyperplane of quotient polynomials with first derivative at z=0 equal to zero: all W sections satisfy this condition, which descends modulo q because q is divisible by z²; dim U=(r−1)−2=a−1, so containment is equality. Constant one belongs to U, f_1 acts by one, and f_2·1 has derivative −q_{a−1}≠0 at zero. Hence f_1 U+f_2 U=R, proving (D). 

### B2: a=r−2, q divisible by u²

Exactly the B1 argument after exchanging u and v; W is invariant under that exchange. Thus again (D).

### B3: a=r−2, q_1=q_{a−1}=0

For generic q with these linear restrictions choose simple nonzero finite roots and q_0q_a≠0; the binomial q=u^a+v^a witnesses nonemptiness. The multiplier constraints for k=2 reduce to h_1=0, so f_1=u², f_2=v² are a coprime basis. U has dimension a−1. In u=1 chart R is the direct product of value fields at the roots z_1,...,z_a. Suppose U+z²U were proper. Since U is a hyperplane, this would force z²U⊂U. Then any nonzero linear functional annihilating U is an eigenvector of the transpose of multiplication by z²: writing it as a linear combination of coordinate evaluations, its nonzero coefficients must be supported on one common eigenvalue z_i². Each such group consists of a single root or two opposite roots.

But W contains both u^r and u^{r−3}v³ because r≥5. Their value vectors are 1 and z³, which span the values on any one of these groups (on an opposite pair the nonzero values are opposite). Thus U projects surjectively onto every group. No nonzero evaluation combination supported on one group can annihilate U. This contradiction proves (D). This argument is precisely where r=4 fails: exponent 3 is forbidden there, consistent with the separate odeco component in the sextic boundary case.

### C: a=r−1, q divisible by u²v²

Here k=1, and q is generically u²v² q' with q' having no isotropic roots and all other roots simple (q' may be constant when r=5). The multipliers f_1=u and f_2=v are coprime, both satisfying the restricted coefficient conditions. U has dimension (r−1)−2=a−2. Restriction to each isotropic double root imposes one independent local jet equation: in its natural chart u=1 or v=1 the first derivative of W sections is zero. These conditions descend to the quotient since q has the indicated double roots. They are independent since the quotient restriction map is onto all local jets. Thus by dimension U is exactly the direct sum of the one-dimensional allowed local jet lines at those two roots and the arbitrary jets at all remaining roots. In a common trivialization by ℓ, these two local lines may have a different derivative relation, but each has nonzero value generator (e.g. the corresponding constant section in its natural chart divided by a nowhere-zero local unit).

Multiplication by u and v generates the entire two-dimensional local jet algebra at either double root from its line: at u=0, v is a unit and u has a simple zero, so multiplying a nonzero-value generator by v gives a nonzero value and by u gives a nonzero first-order term with zero value; they are independent. At v=0 the roles reverse. For every other root at least one multiplier is a unit. The direct-sum independence of U across roots allows independent choices in each component, proving f_1U+f_2U is the whole quotient. This establishes (D) in the fifth case.

## 9. Boundary conclusion

Theorem A says that every singular tensor with a<r lies in the union of the five incidence families just treated, also at d=2r−2. Every generic tensor of each family satisfies (D), independently of its second coprime generator g, so the deformation proves its membership in the closure of coprime pencils. The full families belong by closedness. Every singular tensor with a=r belongs itself to a coprime degree-r apolar pencil in W, by complete-intersection structure and the exact classification. Conversely the pencil locus is singular and its closure is singular. Thus equality holds. The coprime pencils form a nonempty open subset of G(2,W), irreducible of dimension 2(r−3), and inverse-system construction is injective with regular local inverse on its image as established earlier. Therefore the singular locus is irreducible of dimension 2r−6, as asserted. No count of components of an auxiliary frame variety is asserted or inferred.


## 10. Exact boundary degree, with generic multiplicity one

Put m=r−1 and continue with d=2r−2. The square m×m matrix defines a bundle morphism
\[
 \Phi: S_{r-2}\otimes O\longrightarrow W^*\otimes O(1)
\]
over P^d. Consider its degeneracy scheme D cut out by minors of size m−1 (rank≤m−2). Its reduced support is the singular locus, by Section 2. For r≥5 the preceding section proves this support is irreducible and codimension four, exactly the expected codimension for the square matrix rank≤m−2.

We must distinguish the scheme cycle from its reduced support. At a point from a coprime pencil q_1,q_2∈W, the left kernel has dimension exactly two because A(T)_r is precisely that pencil. The right kernel in S_{r−2} also has dimension exactly two, say with independent basis h_1,h_2. In a nonzero (m−2)×(m−2) pivot chart, invertible row/column elimination identifies the local lower-minor ideal with the four entries of the 2×2 Schur complement. At our point their differential is, up to invertible basis changes, the linearization
\[
 \Delta T\longmapsto (\Delta T(q_i h_j))_{1\le i,j\le2}.
\]
To justify the differential independently, choose constant changes of bases putting the matrix at T into an identity block and a zero block. In a neighborhood the Schur complement is lower-right block minus off-diagonal blocks times inverse pivot. Both off-diagonal blocks vanish at T, so their product contributes no first derivative; the lower-right variation pairs left and right kernels exactly as stated.

The four products q_i h_j are linearly independent in S_d. A relation can be written q_1 H_1+q_2 H_2=0 with H_i∈span(h_1,h_2). Since q_1,q_2 are coprime, q_1 divides H_2, whose degree r−2 is strictly smaller than r. Hence H_2=H_1=0, and independence of h_1,h_2 makes all coefficients zero. Therefore the differential onto four matrix coordinates is surjective on S_d^*. Each product is annihilated by T itself, so it is also surjective on the projective tangent (restrict to any affine chart tangent complementary to the line CT). By the Jacobian criterion for the four local generators, the lower-minor scheme is smooth of codimension four at every coprime-pencil point. Such points form a dense open subset of the irreducible support: minimum apolar degree r is open and then the rank conditions recover the pencil. In particular the fundamental cycle has multiplicity exactly one along its unique top-dimensional component. This is an actual scheme-theoretic local reducedness argument; merely knowing expected codimension would not suffice.

The standard Thom–Porteous formula (Fulton, Intersection Theory, 2nd ed., §14.4) for a morphism of vector bundles on a smooth base in expected codimension gives the cycle class of D:
\[
 [D]=\big(c_2^2-c_1c_3\big)\cap[P^d],
 \qquad
 c_j=c_j(W^*\otimes O(1)-S_{r-2}\otimes O)
     =\binom mj H^j ,
\]
where H is the hyperplane class. The Chern determinant is the 2×2 determinant because both rank deficits are two. Thus the coefficient of H⁴, which is the degree of the reduced singular support by the proven generic multiplicity one, is
\[
 \binom m2^2-m\binom m3
 =\frac{m^2(m^2-1)}{12}.
\]
No assertion about possible embedded scheme structure away from that dense open is needed or made. At r=3,4 the previously determined reduced component degrees already give one and six respectively, agreeing with this expression for m=2,3; those degrees are obtained directly, not by assuming multiplicity one on both r=4 components.

## 11. Scope and priority

This concerns precisely binary fradeco, all r≥3 and d≥2r−2. The lower-rank singular criterion is explicitly credited to source Remark 3.4, not presented as novelty by itself. Binary apolar complete intersections, inverse-system duality, projective-bundle Segre degree and the Thom–Porteous formula are standard; compare Dimca–Sticlaru arXiv:2105.12016v4 Theorem 2.3 and Fulton §14.4. The proposed companion contribution is the exact all-rank membership, entire component/dimension/degree classification, including the actual sextic exception and boundary pencil deformation. Exact direct ordinary searches for fradeco singular locus/odeco/apolar classification did not locate a subsequent matching theorem or correction. Parent all-rank manuscript's live repository exact-ID check (1504.08049) found no initial duplicate; this is one coherent companion to that same program, not separate solved-conjecture counts. No first-priority assertion is made; two independent cold mathematical audits passed; priority remains provisional. Reduced singular sets only; generic lower-minor scheme reducedness at coprime-pencil points is proved for boundary degree, not a blanket assertion of radicality of every lower-minor ideal.
