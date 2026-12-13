# A unit compact-interior coercivity bound

**13 December 2026 · AI-generated computer-assisted proof for independent review**

Let `J=[1/3,2/3]` and let

$$
R_k(w)=\frac18\int_0^1\left(\frac{(w'')^2}{k^2}+2(w')^2+k^2w^2\right)dz
-\int_0^1H_a^2w^2\,dz
$$

be the residual quadratic form arising from the optimal two-wall weight in
the companion correction analysis. Subject to the optimizer boxes, residual
identity, projected-covariance, potential-envelope, averaged-operator,
joint-boundary, Hermite-complementarity and density lemmas proved in the
linked project, the certificate proves

$$
\boxed{R_k(w)\ge \int_{1/3}^{2/3}w^2\,dz}
\qquad(k\ge1\text{ real}).
$$

The statement is homogeneous and includes functions whose central mass is
zero. It is not asserted to be sharp.

## Proof cover

Write `t=k^2` and normalize `||w||_J=1`.

1. **Low range.** The strict projected estimate
   `t R_k > A_* ||w||_I^2`, with `A_*>37973/10000`, proves the result for
   `1<=t<=37973/10000`.
2. **Continuum bridge.** A directed Hermite-complementarity calculation proves
   `lambda(sqrt(t))>1` on `37973/10000<=t<=344`, where
   `lambda(k)=inf R_k(w)/int_J w^2`. Thirteen closed tangent cells use the
   endpoints

   $$
   37973/10000,8,15,30,55,90,140,190,230,260,280,300,320,344.
   $$

   Every endpoint matrix is assembled with exact rational coefficients and
   decided by a 100-digit outward-rounded block `LDL` recurrence. The meshes
   have 2,000--5,000 base cells. On each parameter cell the uneliminated lift
   is Loewner-concave because its only kink is the concave scalar
   `min(C(t),0)` in a positive error block. It therefore dominates endpoint
   interpolation. This transfers endpoint positivity to the whole parameter
   cell; it is not a sampled-eigenvalue argument.
3. **High range.** Exact multipliers `(tau,sigma)=(324,274)` give leading
   principal minors

   $$
   791/100,\qquad35579/50,\qquad689968/25.
   $$

   Under the contradictory assumption `R_k<=1`, the joint test forces
   `t<=324+6850/t`. At `t=344` the reverse inequality has reserve `15/172`,
   and the reserve increases afterward. This excludes every `t>=344`.

The three closed ranges meet at their endpoints and cover every real `k>=1`.

## Reproduction

Python 3 with assertions enabled is sufficient. The two long commands replay
all 26 directed endpoint matrices independently.

```sh
python3 check_unit_arithmetic.py
python3 certify_unit_gap.py
python3 check_unit_independent.py
python3 check_endpoint.py
python3 check_endpoint_replay.py
```

The primary and independent continuum programs use different interval and
Schur-recurrence implementations. The two endpoint programs traverse the
512 bands in opposite orders and use different strict-grid-root routines.
Dependency hashes in the scripts pin the exact assembly sources.

## Conditional correction consequence

Inserting the unit bound into the inherited 512-band correction chain gives

$$
G=0.0291705138587613002269\ldots,
\qquad \boxed{c_*>-2.552682487}.
$$

Together with the existing construction this proposes the internally checked
enclosure

$$
-2.552682487<c_*<-2.445.
$$

This endpoint additionally imports the existence and insertion/limit chain,
compact-potential transfer, reciprocal bound, bridge, frequency rounding,
quadrature, trace convergence, projection and density passage. The unit
coercivity theorem itself does not depend on that insertion chain.

## Status and limits

[Two fresh reviews](REVIEW.md) reconstructed the theorem and attempted to
break the normalization, cell cover, tangent transfer, wall cells, continuum
remainder, high-frequency tail and correction endpoint. Both passed after an
editorial correction from “twelve” to **thirteen** cells. No external expert
review or proof-assistant formalization has occurred. A bounded literature
search found no direct normalized collision, but does not establish priority;
the component analytic and verified-numerics techniques are classical.

