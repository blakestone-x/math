# A three-halves compact-interior coercivity bound

**13 December 2026 · AI-generated computer-assisted proof for independent review**

Let `J=[1/3,2/3]` and

$$
R_k(w)=\frac18\int_0^1\left(\frac{(w'')^2}{k^2}+2(w')^2+k^2w^2\right)dz
-\int_0^1H_a^2w^2\,dz
$$

for real clamped `w in H^2_0(0,1)`. Subject to the frozen optimizer-shape,
residual, projected-covariance, potential-envelope, averaged-operator,
joint-boundary, Hermite-complementarity and density lemmas, the certificate
proves

$$
\boxed{R_k(w)\ge\frac32\int_{1/3}^{2/3}w^2\,dz}
\qquad(k\ge1\text{ real}).
$$

This strengthens the preceding coefficient `1`. It is not asserted sharp.

## Exact proof cover

Write `t=k^2` and normalize `int_J w^2=1`.

1. The strict projected estimate handles
   `1<=t<=37973/15000`.
2. Fifteen closed tangent cells cover
   `37973/15000<=t<=499`, with endpoints

   $$
   37973/15000,5,10,20,35,60,100,150,200,250,280,320,360,390,450,499.
   $$

   Exact rational assembly and a 160-digit outward-rounded block `LDL`
   recurrence certify all 30 endpoint matrices. Meshes grow from 2,000 to
   10,000 base cells. Positivity transfers across each parameter cell through
   Loewner concavity of the uneliminated complementarity lift, not by assuming
   affine Schur complements or sampling eigenvalues.
3. For the high branch, the exact multiplier pair `(rho,sigma)=(323,276)`
   gives leading principal minors

   $$
   3153/400,\qquad2410541/3600,\qquad62572/75.
   $$

   Under `R_k<=3/2`, the joint test forces
   `t<=969/2+6900/t`. At `t=499` the reverse inequality has exact reserve
   `671/998` and increases afterward.

The matrix subtracts the fixed boundary rank-one form, whose first diagonal
entry is `1`; the target `3/2` enters through the residual budget. Keeping
those two roles separate is essential.

## Reproduction

Python 3 with assertions enabled is sufficient:

```sh
python3 check_synthesis.py
python3 check_branches.py
python3 certify_three_halves.py
python3 check_independent.py
```

The last two commands independently replay the 30 directed endpoint matrices.
The independent checker also performs two separately implemented exact
512-band endpoint calculations.

## Conditional correction consequence

Once the correction limit `C=lim(P(T)-4T)` and its physical identification
are established, pointwise minimization gives directly

$$
c_*\ge\mathcal B(a)+\frac14\int_J
\left(\sqrt{H_a^2+3/2}-H_a\right)dz.
$$

The two exact 512-band implementations give a gain exceeding `0.041461780`,
and therefore

$$
\boxed{c_*>-2.540391220}.
$$

Together with the existing construction, the proposed internally checked
enclosure becomes

$$
-2.540391220<c_*<-2.445.
$$

The insertion, rounding, trace and reciprocal estimates are dependencies of
correction-limit existence; they are not invoked a second time in this
compact-potential corollary.

## Status

[Fresh reviews](REVIEW.md) re-derived the analytic inputs, tail normalization,
continuum cover, singular density passage and correction factor. The potential
is singular at the walls: `H_a` is not bounded. Density instead uses the
Hardy--Rellich inequalities for clamped `H^2_0` functions. External specialist
review, formal verification and priority confirmation remain pending.

