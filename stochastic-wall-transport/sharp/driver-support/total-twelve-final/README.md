# Proof skeleton: final rank-six total-twelve role

**Status:** internally reconstructed theorem in its exact-support scope. The support arithmetic is replayed by `check_support.py`, a fresh independent checker, and a hostile checker. This closes the last enumerated total-support-12 shell role, not any larger-support pattern. External specialist review and proof-assistant verification remain pending.

## Statement

There is no pointwise orthonormal real eigenframe in \(\mathbb R^6\) with
the following exact antipodal supports:

```text
P, shell 32,   single: (0,4,4)
Q, shell 2466, single: (0,21,45)
D, shell 33,   double: (1,-4,-4), (1,4,4)
A, shell 441,  four:   (11,-16,8), (11,-8,16), (11,8,-16), (11,16,-8)
B, shell 2467, four:   (1,-45,-21), (1,-21,-45), (1,21,45), (1,45,21)
```

Every advertised line is assumed to have nonzero coefficient energy.

## Step 1: fixed coefficient-space decomposition

Write the same letters for coefficient spaces. Exact difference-set checks
give

\[
P\perp Q,\qquad Q\perp D,\qquad Q\perp A,\qquad P\perp B.
\]

The single spaces have dimension two and the two-pair space \(D\) has
dimension four.  For this specific \(D\), the four internal harmonic lines

\[
2p,\quad2q,\quad p+q,\quad p-q
\]

are pairwise distinct up to sign (the checker verifies this).  Writing
\(F_D=A\cos(p\cdot x)+B\sin(p\cdot x)+C\cos(q\cdot x)+D_0\sin(q\cdot x)\),
the \(2p\) and \(2q\) constant-norm equations make each sine/cosine pair
nonzero, equal-length, and orthogonal.  The separate \(p+q\) and \(p-q\)
equations then give

\[
A\cdot C=A\cdot D_0=B\cdot C=B\cdot D_0=0.
\]

Thus its four coefficient vectors are nonzero and mutually orthogonal; no
generic two-pair dimension assertion is needed. Hence

\[
\mathbb R^6=Q\oplus D,\qquad D=Q^\perp.
\]

The two single planes are orthogonal. Put

\[
R=(P\oplus Q)^\perp,
\]

so \(\dim R=2\), \(D=P\oplus R\), the field \(A\) takes values in
\(P\oplus R\), and \(B\) takes values in \(Q\oplus R\).

## Step 2: single-plane projection scalars

Let \(H_P,H_Q\) be the normalized single fields and let \(J_P,J_Q\) be
quarter-turns in their fixed planes. Pointwise orthogonality to a single
field gives unique real scalar trigonometric polynomials \(d,a,b\) and
\(R\)-valued trigonometric polynomials \(r,s,t\) such that

\[
\begin{aligned}
F_D&=dJ_PH_P+r,\\
F_A&=aJ_PH_P+s,\\
F_B&=bJ_QH_Q+t.
\end{aligned}
\]

The single-plane shell-shift lemma says: if \(-\Delta G=sG\),
\(-\Delta H_P=tH_P\), and \(G\perp H_P\), then the scalar in
\(\operatorname{proj}_P G=\alpha J_PH_P\) is either zero or is supported on
the single shell \(s-t\). Therefore

\[
-\Delta d=1\,d,\qquad -\Delta a=409\,a.
\]

The exact shell differences are \(33-32=1\) and \(441-32=409\).

Here is the cancellation-free complex-Fourier proof.  Identify \(P\) with
\(\mathbb C\) and, after a constant phase change, write the normalized
single field as \(H_P(z)=z^p\).  If
\(g=\operatorname{proj}_P G\), pointwise real orthogonality says
\(\operatorname{Re}(g\overline{z^p})=0\).  Therefore

\[
g=i\alpha z^p,
\]

where \(\alpha=-igz^{-p}\) is a real Laurent polynomial.  Multiplication by
the monomial \(z^p\) translates Fourier coefficients bijectively, so no
coefficient cancellation is possible.  If \(\alpha_u\ne0\), reality gives
\(\alpha_{-u}=\overline{\alpha_u}\ne0\); hence both \(p+u\) and \(p-u\)
occur in \(g\).  Since \(g\) lies on shell \(s\),

\[
|p+u|^2=s=|p-u|^2.
\]

Subtracting gives \(p\cdot u=0\), and then
\(|u|^2=s-|p|^2\).  Thus every nonzero coefficient of \(\alpha\) lies on
exactly the difference shell.  The checker also enumerates the possible
\(u\)'s using the stronger support condition that both \(p+u\) and
\(p-u\) occur in the signed advertised support.

## Step 3: the two-dimensional determinant vanishes

The residual \(t\) is not identically zero. Otherwise all values and hence
all coefficients of the four-pair field \(B\) would lie in the fixed
two-plane \(Q\), contradicting the planar-unit lemma.  For completeness,
identify \(Q\) with \(\mathbb C\) and represent the unit field by a finite
multivariate Laurent polynomial \(f(z)\).  Constant norm on the torus gives

\[
f(z)f^*(z)=1,
\qquad f^*(z)=\overline{f(1/\overline z)}.
\]

Fourier uniqueness promotes the torus identity to an identity of Laurent
polynomials.  Hence \(f\) is a unit of
\(\mathbb C[z_1^{\pm1},\ldots,z_m^{\pm1}]\).  Every such unit is \(cz^k\):
the Newton polytope of a product is the Minkowski sum of the two Newton
polytopes, while the product here has singleton Newton polytope \(\{0\}\),
forcing the Newton polytope of \(f\) to be a singleton.  Thus the real
two-plane field has only the antipodal pair \(\{k,-k\}\), contrary to the
exact four-pair support of \(B\).

Pointwise orthogonality of \(B\) to \(D\) and \(A\), together with the
orthogonal fixed splitting \(P\oplus Q\oplus R\), gives

\[
t\cdot r=0,\qquad t\cdot s=0.
\]

Choose an orthonormal basis of \(R\), and write
\(t=(t_1,t_2)\), \(r=(r_1,r_2)\), \(s=(s_1,s_2)\). Pure polynomial
algebra gives

\[
t_1\det(r,s)=(t\cdot r)s_2-r_2(t\cdot s)=0,
\]

and similarly \(t_2\det(r,s)=0\). At least one of the trigonometric
polynomials \(t_1,t_2\) is nonzero. The Laurent-polynomial ring is an
integral domain, hence

\[
\det_R(r,s)=0
\]

identically. This avoids division by \(|t|\) and any issue at its zeros.

## Step 4: exact pointwise sum of squares

The fields \(D,A\) are pointwise unit and orthogonal. Hence

\[
|r|^2=1-d^2,\qquad |s|^2=1-a^2,\qquad r\cdot s=-da.
\]

In the two-dimensional Euclidean space \(R\), Lagrange's identity gives

\[
\det_R(r,s)^2=|r|^2|s|^2-(r\cdot s)^2.
\]

Using the previous step,

\[
0=(1-d^2)(1-a^2)-d^2a^2=1-d^2-a^2,
\]

so the exact pointwise identity is

\[
d^2+a^2=1.
\]

## Step 5: distinct-shell contradiction

The real scalar trigonometric polynomials \(d,a\) lie on the distinct
positive shells 1 and 409. Put \(f=d+ia\).  The identity just proved says

\[
ff^*=1,
\qquad f^*(z)=\overline{f(1/\overline z)}
\]

in the Laurent-polynomial ring (the torus identity is promoted by Fourier
uniqueness).  The only units in
\(\mathbb C[z_1^{\pm1},\ldots,z_m^{\pm1}]\) are nonzero constants times
monomials, so \(f=cz^k\) with \(|c|=1\).  Consequently the real and
imaginary parts of \(f\), if nonzero, are supported on the same antipodal
frequency pair and hence on the same Laplace shell.  They cannot instead
occupy the distinct positive shells 1 and 409.  The remaining cases, in
which one part is zero, would make the other equal to the constant \(\pm1\),
also impossible on a positive shell.  This contradicts \(d^2+a^2=1\).

Therefore the displayed rank-six role is impossible.

## Proof-assistant-ready lemmas

1. **collision_free_coeff_orthogonal**  
   For finite signed supports of two pointwise-orthogonal fields, disjoint
   signed-difference sets imply orthogonal real coefficient spaces.

2. **nonresonant_two_pair_coeff_dim**  
   If the four harmonic lines \(2p,2q,p+q,p-q\) are pairwise distinct up to
   sign, an exact normalized real two-pair eigenmap has four nonzero mutually
   orthogonal sine/cosine coefficient vectors.  Apply this only to the
   checker-verified support \(D\).

3. **single_projection_factorization**  
   If a field is pointwise orthogonal to a normalized single-pair field in
   plane \(P\), its projection onto \(P\) is \(\alpha JH\) for a unique real
   scalar trigonometric polynomial \(\alpha\).

4. **single_projection_shell_shift**  
   Under eigenvalues \(s>t\), the scalar above is supported on shell \(s-t\).
   Writing the single field as \(z^p\), reality forces both translated
   frequencies \(p+u,p-u\); their equal norms give \(p\cdot u=0\) and
   \(|u|^2=s-t\).  Monomial multiplication prevents cancellation.

5. **planar_unit_is_single_pair**  
   A positive-eigenvalue constant-norm real torus eigenmap into a fixed
   two-plane has one antipodal pair.  In complex coordinates Fourier
   uniqueness gives \(ff^*=1\), then the multivariate Laurent-unit theorem.

6. **laurent_det_zero_of_common_orthogonal**  
   For Laurent-polynomial \(R^2\)-valued maps \(r,s,t\), if
   \(t\not\equiv0\) and \(t\cdot r=t\cdot s=0\), then
   \(\det(r,s)\equiv0\). Proof: each component of \(t\) annihilates the
   determinant, and the Laurent ring is an integral domain.

7. **lagrange_residual_identity**  
   If \((d,r),(a,s)\in\mathbb R\oplus\mathbb R^2\) are orthonormal and
   \(\det(r,s)=0\), then \(d^2+a^2=1\).

8. **laurent_unit_is_monomial**  
   Every unit of a Laurent-polynomial ring over a field is a scalar times a
   monomial.

9. **two_distinct_shell_circle_impossible**  
   If real scalar Laurent polynomials \(d,a\) are supported on distinct
   positive Laplace shells, then \(d^2+a^2\ne1\).  Apply lemma 8 to
   \((d+ia)(d-ia)=1\); the real and imaginary parts of a monomial have the
   same shell.

No analytic-continuation theorem is needed: lemma 6 is an integral-domain
calculation in a Laurent-polynomial ring.

## Scope

Together with the frozen cycle-15--17 partition replays, this closes every
total-support-12 multiplicity partition in rank six. A global statement that
six drivers are impossible still needs either a support-minimality reduction
to total support 12 or treatment of all larger support patterns. No global
\(M\ge7\) claim is made here.
