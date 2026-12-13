# A coefficient-two compact-interior coercivity bound

**13 December 2026 · AI-generated computer-assisted proof for independent review**

Let `J=[1/3,2/3]` and

$$
R_k(w)=\frac18\int_0^1\left(\frac{(w'')^2}{k^2}+2(w')^2+k^2w^2\right)dz
-\int_0^1H_a^2w^2\,dz
$$

for real clamped `w in H^2_0(0,1)`. Subject to the inherited optimizer-shape,
residual, projected-low, potential-envelope, averaged-operator,
joint-boundary, collar, Hermite-complementarity and density lemmas, this
certificate proves

$$
\boxed{R_k(w)\ge2\int_{1/3}^{2/3}w^2\,dz}
\qquad(k\ge1\text{ real}).
$$

The coefficient is not asserted sharp. The theorem is internally reviewed
but has not received external specialist review or proof-assistant
verification.

## Exact proof cover

Put `t=k^2` and normalize `int_J w^2=1`.

1. The inherited strict projected estimate covers
   `1<=t<=37973/20000`.
2. Twenty-four consecutive closed tangent cells cover
   `37973/20000<=t<=657`. Their endpoints are

   $$
   37973/20000,4,8,15,25,40,60,90,130,180,230,280,330,
   380,430,455,480,505,530,555,580,600,620,640,657.
   $$

   Exact rational assembly followed by a 300-digit outward-rounded block
   `LDL` recurrence certifies all 48 endpoint matrices. Base meshes rise from
   2,000 to 24,000 cells. Positivity transfers through Loewner concavity of
   the uneliminated Hermite-complementarity lift; no affine Schur-complement
   or sampled-eigenvalue assertion is used.
3. For the high branch, `(rho,sigma)=(323,276)` has exact leading principal
   minors

   $$
   3153/400,\qquad2410541/3600,\qquad62572/75.
   $$

   Under `R_k<=2`, the joint test forces `t<=646+6900/t`. At `t=657`
   the reverse inequality has exact reserve `109/219` and increases
   afterward.

The directed replay's smallest determinant lower endpoint is greater than
`3.5255099973577132e13`, at `t=280`. The terminal `t=657` determinant lower
endpoint exceeds `1.23518914709766896e17`.

## Reproduction

Python 3 with assertions enabled is sufficient for the directed certificate
and exact synthesis. The independent replay additionally uses `mpmath`.

```sh
python3 check_synthesis.py
python3 certify_two.py
python3 check_cleanroom.py
python3 check_endpoint.py
```

The first two commands implement the primary exact/directed certificate. The
clean-room checker uses a separately written explicit Schur recurrence and
replays all 48 endpoints. It also reconstructs the exact branch census. The
last command independently reproduces the correction total in reverse order.

## Conditional correction consequence

Once the previously audited correction limit exists and is physically
identified, pointwise minimization gives

$$
c_*\ge\mathcal B(a)+\frac14\int_J
\left(\sqrt{H_a^2+2}-H_a\right)dz.
$$

Two independent 65,536-band integer calculations agree on the exact
common-denominator total `41517578042670183505794`. The resulting gain is
greater than `0.052792330`, so the safe conditional endpoint is

$$
\boxed{c_*>-2.529060670}.
$$

Together with the existing construction, the proposed internally checked
enclosure is

$$
-2.529060670<c_*<-2.445.
$$

The finite-frequency theorem and decimal endpoint have different dependency
boundaries: the latter additionally imports correction-limit existence,
physical identification, the optimizer-shape baseline, and the insertion
chain.

## Status and prior art

The [review record](REVIEW.md) documents a full 48-endpoint clean-room replay
and a hostile reconstruction of the weakest cells. The [analytic audit](ANALYTIC-AUDIT.md)
lists every inherited lemma and the method-level literature boundary. No
direct collision was found in the bounded search, but no priority claim is
made. Rigorous fourth-order eigenvalue enclosures, Hermite discretization,
complementarity estimates, interval arithmetic, parameter continuation and
Hardy--Rellich density are established methods; the present contribution is
the operator-specific residual and all-real constant certificate.

