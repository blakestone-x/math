# Hostile audit of the final total-support-twelve rank obstruction

**Hostile internal audit, 13 December 2026.** I reconstructed the
proposed proof in `README.md`, including the
two premises not checked by its original support script. I found no
counterexample. The proof is valid for the stated exact-support role after
making `P perp Q` and the nonzero `B_R` residual explicit.

## Verdict

**PASS, scoped to the exact total-support-12 role.** The argument proves that
the supports

\[
 (P,Q,D,A,B)=(1,1,2,4,4)
\]

on shells `(32,2466,33,441,2467)` admit no pointwise-orthonormal realization
of total real coefficient rank at most six, assuming every advertised line
has nonzero energy. Together with the earlier role elimination, this closes
the enumerated total-support-12 cases. It does **not** eliminate arbitrary
larger supports and does not by itself prove an unrestricted seven-driver
lower bound.

## 1. Coefficient-space orthogonality

For two finite real Fourier fields, a collision

\[
 p_1+q_1=p_2+q_2
\]

is equivalent to `p_1-p_2=q_2-q_1`. If all signed cross sums are unique,
each complex coefficient inner product occurs alone in the Fourier expansion
of the pointwise dot product and must vanish.

The original checker verified

\[
 Q\perp D,\qquad Q\perp A,\qquad P\perp B,
\]

but did not test the sentence `P perp Q`. The independent checker verifies
complete signed cross-sum uniqueness for `P,Q` as well. Hence

\[
 P\perp Q.
\]

The single fields have two-dimensional real coefficient planes. For the two
lines of `D`, the doubled, sum and difference frequencies are four distinct
nonzero signed keys. Pointwise unit length therefore forces four mutually
orthogonal nonzero real coefficient directions, so `dim D=4`.

Under total rank at most six,

\[
 V=Q\oplus D.
\]

Since `P subset D`, defining `R=D cap P^perp` yields

\[
 V=P\oplus Q\oplus R,
 \qquad\dim P=\dim Q=\dim R=2.
\]

The remaining collision-free relations give

\[
 A\subset P\oplus R,
 \qquad B\subset Q\oplus R.
\]

## 2. Moving-plane carrier factorization

Choose an oriented orthonormal basis of `P`. A normalized single-pair field
then has complex coordinate `exp(i p dot x)`. If `G` is pointwise orthogonal
to it, its `P` projection has complex coordinate

\[
 i\alpha(x)e^{ip\cdot x}
\]

with `alpha` a real trigonometric polynomial. If `G` lies on shell `s` and
`p` on shell `t`, each frequency `u` of `alpha` makes `u+p` a frequency of
`G`. Reality also makes `-u` a frequency of `alpha`, so both

\[
 |u+p|^2=s,\qquad|-u+p|^2=s.
\]

Subtracting gives `u dot p=0`, and hence `|u|^2=s-t`. This proves the
single-plane shell-shift lemma without assuming away cancellations.

For the actual supports the stronger exact carrier identities are

\[
 \begin{aligned}
 p&=(0,4,4),&r&=(1,0,0),\\
 r_1&=(11,-12,12),&r_2&=(11,12,-12),
 \end{aligned}
\]

with

\[
 D=\{r-p,r+p\},
 \qquad
 A=\{r_1-p,r_1+p,r_2-p,r_2+p\}.
\]

Thus the scalar carriers satisfy

\[
 \operatorname{supp}d\subset\{\pm r\},
 \qquad
 \operatorname{supp}a\subset\{\pm r_1,\pm r_2\},
\]

and lie on shells `1` and `409`, respectively. The checker verifies the
reality pairing directly from the signed supports.

## 3. The `B_R` residual is nonzero

The primary proof invokes the valid planar-unit lemma: a positive-eigenvalue
constant-norm trigonometric map into a fixed real two-plane is a Laurent
monomial and therefore has only one antipodal frequency pair. If `B_R=0`,
the four-pair field `B` would lie in `Q`, contradicting its four advertised
nonzero lines.

There is also a direct finite-support proof. The full `Q x B` cross table is
not globally collision-free, but every key involving either outer line

\[
 (1,-45,-21),\qquad(1,45,21)
\]

has multiplicity one even after the middle lines are included. Their
coefficient vectors are therefore orthogonal to `Q`; `P perp B` makes them orthogonal
to `P` as well. Their advertised nonzero energies therefore give nonzero
coefficients in the fixed residual plane `R`. Hence `B_R` is not the zero
Laurent polynomial.

## 4. Laurent determinant at zeros

Write the residuals in a fixed orthonormal basis of `R`:

\[
 B_R=(t_1,t_2),\quad D_R=(r_1,r_2),\quad A_R=(s_1,s_2).
\]

Pointwise orthogonality gives `t dot r=t dot s=0`. Pure polynomial identities
give

\[
 \begin{aligned}
 t_1\det(r,s)&=(t\cdot r)s_2-r_2(t\cdot s),\\
 t_2\det(r,s)&=r_1(t\cdot s)-(t\cdot r)s_1.
 \end{aligned}
\]

At least one component of `t` is a nonzero Laurent polynomial. The real (or
complex) Laurent-polynomial ring in three variables is an integral domain,
so `det(r,s)=0` identically. No division by `|t|` occurs, and zeros of the
field cause no gap. The hostile checker expands both identities symbolically.

Unit norms and `D dot A=0` now give

\[
 |D_R|^2=1-d^2,\quad |A_R|^2=1-a^2,
 \quad D_R\cdot A_R=-da.
\]

Lagrange's identity in the two-plane `R` yields

\[
 d^2+a^2=1.
\]

## 5. Highest-frequency contradiction

The doubled frequency `2r_1=(22,-24,24)` has the unique decomposition
`r_1+r_1` among all signed carriers of `d` and `a`. Its Fourier coefficient
in `d^2+a^2` is therefore the square of the `r_1` coefficient of `a`, which
must vanish. The same argument at

\[
 2r_2=(22,24,-24)
\]

kills the other carrier of `a`. Finally the unique doubled frequency
`2r=(2,0,0)` kills `d`. This contradicts the constant right side.

This is a concrete version of the highest-shell sum-of-squares lemma. It is
immune to cancellations because strict convexity makes `p+p` the unique
same-shell representation of `2p`, and the explicit support enumeration
also excludes lower-shell cross cancellation.

## 6. Independent affine check and presentation corrections

The standalone affine Gram reconstruction reproduces:

\[
 24\times24\text{ Gram matrix},\quad300\text{ variables},
 \quad\operatorname{rank}A=\operatorname{rank}[A|b]=241,
 \quad\dim=59.
\]

This does not prove rank-six infeasibility by itself, but it independently
confirms the exact Fourier system used by the projection proof.

Before promotion, the primary proof/checker should explicitly add:

1. the signed cross-sum check establishing `P perp Q`;
2. either the outer-line proof that `B_R` is nonzero or a proof of the
   planar-unit lemma;
3. the exact carrier pairing, not only shell subtraction.

These are presentation omissions already supplied by the independent
package, not failures of the mathematical obstruction.

## Reproduction

```bash
python -B check_hostile.py
python -B check_support.py
python -B check_referee.py
```
