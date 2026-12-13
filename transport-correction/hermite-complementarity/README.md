# A standalone Hermite-complementarity continuation theorem

**Status.** Universal continuum theorem in its stated scope; two independent internal reconstructions and exact symbolic checks passed. It has not received external specialist review or proof-assistant verification. Application-specific endpoint matrices, potential envelopes and transport normalization remain separate obligations. See [the fresh referee report](REFEREE-REPORT.md).

**Internally reviewed first-principles reconstruction, 13 December 2026.**  This note
isolates and proves the analytic lemma used by the finite coefficient-two
certificate.  It does not assume the correctness of earlier prose or of a
Galerkin approximation.  The conclusion is a continuum positivity theorem
for every function in the clamped Sobolev space.

## 1. Function space and target form

Use the standard clamped space

\[
 H^2_0(0,1):=\overline{C_c^\infty(0,1)}^{H^2}
 =\{w\in H^2(0,1):w(0)=w'(0)=w(1)=w'(1)=0\}.       \tag{1}
\]

In one dimension every `H^2` function has well-defined value and derivative
traces at every partition point.  Let `V` be a nonnegative measurable potential with

\[
 V(z)={1\over z^2}\quad(0<z<h_L),\qquad
 V(z)={1\over(1-z)^2}\quad(1-h_R<z<1),               \tag{2}
\]

and bounded on compact subintervals.  For `t>0` define

\[
 Q_t(w)=\int_0^1\left((w'')^2+2t(w')^2+t^2w^2
                    -8tVw^2\right)dz.                \tag{3}
\]

In the transport application `V=H_a^2+alpha*1_J`; the partition contains
the endpoints of `J`, and `J` is disjoint from both wall cells.

Fix a parameter cell `[a,b] subset (0,infinity)` and a tangent center `tau`.
Since

\[
 t^2\ge2\tau t-\tau^2,
 \qquad t^2-(2\tau t-\tau^2)=(t-\tau)^2,             \tag{4}
\]

it is enough to prove positivity of the form obtained by replacing `t^2` by
`2 tau t-tau^2`.

Take a spatial partition

\[
 0=x_0<x_1<\cdots<x_N=1.                              \tag{5}
\]

The first and last cells lie in the exact wall regions (2).  On every other
cell `K_j=[x_j,x_{j+1}]`, choose a constant `W_j` satisfying

\[
 V(z)\le W_j\quad\text{for almost every }z\in K_j.   \tag{6}
\]

No regularity of `V` inside an interior cell is required beyond (6).

## 2. Exact cubic decomposition

On a cell `K=[x,x+h]`, set `q=(z-x)/h`.  For nodal data

\[
 X_K=(w(x),w'(x),w(x+h),w'(x+h))^T,
\]

let `p=H_Kw` be the cubic Hermite interpolant

\[
 p=\sum_{r=0}^3 X_{K,r}B_r(q),                        \tag{7}
\]

with

\[
\begin{aligned}
B_0&=1-3q^2+2q^3,& B_1&=h(q-2q^2+q^3),\\
B_2&=3q^2-2q^3,& B_3&=h(-q^2+q^3).
\end{aligned}                                        \tag{8}
\]

The remainder `v=w-p` lies in `H^2_0(K)`: both its value and first derivative
vanish at both endpoints.  Cubicity and two integrations by parts give

\[
 \int_Kp''v''=0.                                      \tag{9}
\]

For `v in H^2_0(K)`, the Dirichlet and mean-zero Poincare inequalities give

\[
 \|v'\|_K\le {h\over\pi}\|v''\|_K,qquad
 \|v\|_K\le {h^2\over\pi^2}\|v''\|_K.              \tag{10}
\]

Indeed, `v` vanishes at both endpoints and `int_K v'=0`.  Any certified
rational lower bound `pi_0<pi` may be used, with

\[
 \eta_K={h^2\over\pi_0^2}\ge {h^2\over\pi^2}.       \tag{11}
\]

The released arithmetic takes `pi_0=314159/100000`; an alternating-series
Machin calculation proves this strict lower bound.

## 3. Interior-cell complementarity bound

On an interior cell define the affine mass coefficient

\[
 C_K(t)=(2\tau-8W_j)t-\tau^2.                         \tag{12}
\]

The potential upper bound and tangent (4) imply

\[
 Q_t|_K(w)\ge
 q_{K,t}(w):=\int_K\bigl((w'')^2+2t(w')^2+C_K(t)w^2\bigr)dz. \tag{13}
\]

Expanding `w=p+v`, using (9), and integrating `p'v'` once gives the exact
identity

\[
 q_{K,t}(p+v)=q_{K,t}(p)+q_{K,t}(v)+\langle f_{K,t},v\rangle_K, \tag{14}
\]

where

\[
 f_{K,t}=-4t p''+2C_K(t)p.                            \tag{15}
\]

The positive derivative term and (10)--(11) give

\[
 q_{K,t}(v)\ge\gamma_K(t)\|v''\|_K^2,qquad
 \gamma_K(t)=1+\min\{C_K(t),0\}\eta_K^2.             \tag{16}
\]

Assume `gamma_K(t)>0`.  Cauchy--Schwarz, (10), and scalar square completion
then prove

\[
\begin{aligned}
q_{K,t}(p+v)
&\ge q_{K,t}(p)+\gamma_K(t)\|v''\|^2
                 -\eta_K\|f_{K,t}\|\|v''\|\\
&\ge q_{K,t}(p)-{\eta_K^2\over4\gamma_K(t)}
                    \|f_{K,t}\|_K^2.                \tag{17}
\end{aligned}
\]

This is a continuum inequality.  The last expression is a quadratic form in
the four exact nodal traces; it does not restrict `w` to cubic polynomials.

For exact assembly, define

\[
 M_{rs}=\int_KB_rB_s,quad (K_1)_{rs}=\int_KB_r'B_s',
 \quad(K_2)_{rs}=\int_KB_r''B_s'',                    \tag{18}
\]

and

\[
 (S_{20})_{rs}=\int_K(B_r''B_s+B_rB_s'').             \tag{19}
\]

Then the nodal form in (17) is

\[
 L_K(t)=K_2+2tK_1+C_K(t)M
 -{\eta_K^2\over4\gamma_K(t)}F_K(t),                 \tag{20}
\]

where the exact cross Gram is

\[
 F_K(t)=16t^2K_2-8tC_K(t)S_{20}+4C_K(t)^2M.           \tag{21}
\]

Equations (18)--(21), or equivalently the four explicit polynomials (8), are
a complete exact specification of every local matrix.

## 4. Wall cell and the singular constant `4/3`

Consider the left wall cell `[0,h]`.  The boundary traces at zero vanish, so
the Hermite interpolant uses only

\[
 B_2=3q^2-2q^3,qquad B_3=h(-q^2+q^3).                \tag{22}
\]

In particular, `p/z^2` is a polynomial.  Set

\[
 m(t)=2\tau t-\tau^2.                                 \tag{23}
\]

Keeping the singular potential exactly rather than replacing it by a
constant gives

\[
 q^\mathrm{wall}_t(w)=\int_0^h
 \left((w'')^2+2t(w')^2+m(t)w^2-{8t\over z^2}w^2\right)dz. \tag{24}
\]

For every `v in H^2_0(0,h)`, the identity

\[
 v(z)=\int_0^z(z-s)v''(s)ds
\]

and Cauchy--Schwarz imply

\[
 |v(z)|^2\le {z^3\over3}\int_0^z|v''(s)|^2ds.
\]

Fubini therefore gives the exact elementary bound

\[
 \int_0^h{|v|^2\over z^2}dz
 \le {h^2\over6}\int_0^h|v''|^2dz.                  \tag{25}
\]

Using (10) for a negative mass and discarding the positive derivative term,

\[
 q^\mathrm{wall}_t(v)\ge\gamma_\mathrm{wall}(t)\|v''\|^2,
\]

\[
 \gamma_\mathrm{wall}(t)=1-{4\over3}th^2
              +\min\{m(t),0\}\eta_K^2.              \tag{26}
\]

The factor `4/3` is exactly `8*(1/6)`; it is not a numerical safety factor.
The cross function is

\[
 f^\mathrm{wall}_t=-4t p''+2m(t)p-{16t\over z^2}p,   \tag{27}
\]

which is polynomial by (22).  The same completion proves

\[
 q^\mathrm{wall}_t(p+v)
 \ge q^\mathrm{wall}_t(p)
 -{\eta_K^2\over4\gamma_\mathrm{wall}(t)}
    \|f^\mathrm{wall}_t\|^2.                         \tag{28}
\]

The exact singular nodal Gram is

\[
 Z_{rs}=\int_0^h{B_rB_s\over z^2}dz
 =\begin{pmatrix}4/(5h)&-3/20\\-3/20&h/30\end{pmatrix}_{r,s=2,3}. \tag{29}
\]

Thus the wall nodal form before complementarity subtraction is

\[
 K_2^{\rm act}+2tK_1^{\rm act}+m(t)M^{\rm act}-8tZ,  \tag{30}
\]

and the cross Gram in (28) is obtained by integrating the two polynomial
functions (27).  The right wall follows by the inward coordinate `1-z`; in
global slope coordinates its `2 x 2` matrix is conjugated by
`diag(1,-1)`.

## 5. The parameter-continuation theorem

Let `mathsf L_a` and `mathsf L_b` be the global matrices obtained by
assembling (20) and (28) at the two parameter endpoints.  Boundary nodal
variables are eliminated by the clamped conditions.  Assume:

1. every interior and wall `gamma` is positive at `t=a,b`;
2. both assembled endpoint matrices are positive definite.

Then

\[
 \boxed{Q_t(w)>0\quad\text{for every }t\in[a,b]
 \text{ and every }0\ne w\in H^2_0(0,1).}            \tag{31}
\]

### Proof

For each cell retain the **uneliminated** lower lift

\[
 \mathcal B_{K,t}(p,v)=q_{K,t}(p)+\langle f_{K,t},v\rangle
                    +\gamma_K(t)\|v''\|^2,           \tag{32}
\]

with the wall analogue.  The first two terms are affine in `t` because
`C_K(t)` and `m(t)` are affine.  Since the minimum of zero and an affine
function is concave, both (16) and (26) are concave in `t`.  Consequently,
for `t=(1-theta)a+theta b`,

\[
 \mathcal B_t\succeq(1-\theta)\mathcal B_a+\theta\mathcal B_b \tag{33}
\]

as quadratic forms on the product of global nodal traces and all cell
remainders.  This is the Loewner transfer.  It occurs before any Schur or
square-completion elimination; no claim that the reduced matrices (20) are
affine is used.

At either endpoint, cellwise completion (17), (28) and assembly give

\[
 \mathcal B_e(w)\ge X^T\mathsf L_eX,qquad e\in\{a,b\}, \tag{34}
\]

where `X` is the vector of all interior value/slope traces.  If `X` is
nonzero, positive definiteness makes the right side strictly positive.  If
`X=0` but `w` is nonzero, every interpolant vanishes and

\[
 \mathcal B_e(w)=\sum_K\gamma_K(e)\|w''\|_K^2>0.     \tag{35}
\]

Equations (33)--(35), together with the tangent and potential lower bounds,
prove (31), including both closed parameter endpoints.  This also proves that
a positive block-`LDL` decision is a continuum certificate, not a sampled
Ritz test.

## 6. Density and singular-wall closure

The form (3) is continuous on `H^2_0(0,1)`.  Indeed, the one-dimensional
Hardy inequality gives

\[
 \int_0^1{|w|^2\over z^2}dz\le4\int_0^1|w'|^2dz,     \tag{36}
\]

with the reflected inequality at the upper wall.  Hence any potential
bounded by `C(1+z^{-2}+(1-z)^{-2})` defines a continuous quadratic form on
the clamped space.  The Hermite trace map and every nonsingular local term
are also continuous in `H^2`.

Thus one may prove the integrations by parts first for smooth clamped
functions and pass to (1) using `C_c^infty(0,1)` density and (36).
Alternatively, the decomposition is already valid directly for `H^2`
functions because the cubic interpolants are smooth and the remainder has
zero traces.

For the broader residual identities used elsewhere in the heat project, the
stronger terms are controlled by the Hardy--Rellich bounds

\[
 \int{|w'|^2\over z^2}\le4\int|w''|^2,qquad
 \int{|w|^2\over z^4}\le{16\over9}\int|w''|^2,       \tag{37}
\]

and their reflections.  No false assumption that the wall potential belongs
to `L^infinity` is required.

## 7. Application to a compact spectral target

For the transport residual, take

\[
 V=H_a^2+\alpha\mathbf1_J.
\]

If the partition includes both endpoints of `J`, the interior constants are
`W_j=U_j+alpha*chi_j`, where `U_j` is any rigorous upper bound for `H_a^2`
and `chi_j` is exactly zero or one.  The first and last cells lie in the exact
outer arcs (2).  The theorem then certifies

\[
 Q_{t,\alpha}(w)=8t\left(R_{\sqrt t}(w)-\alpha\|w\|_J^2\right)>0. \tag{38}
\]

Thus endpoint block positivity plus this lemma proves the claimed continuum
spectral inequality over the entire parameter cell.

## 8. What is and is not imported

This theorem uses only cubic Hermite interpolation, the two Poincare
inequalities, the elementary wall estimate (25), Cauchy--Schwarz, scalar
square completion and concavity before elimination.  It does not import an
eigenfunction expansion, finite-element convergence theorem, sampled
eigenvalues, or affine Schur complements.

An application still has to verify its potential upper envelopes, exact wall
arcs, positive local `gamma` values, and endpoint global matrices.  Those are
finite obligations, not hidden hypotheses of the universal lemma.

