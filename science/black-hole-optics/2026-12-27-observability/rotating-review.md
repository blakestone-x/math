# Independent adversarial review: all-subextremal throat fill-in

27 December 2026. Reviewed the all-fixed-subextremal strengthening in rotating-all-subextremal.md and underlying exact formulas in rotating-near-horizon.md. This is an independent mathematical review of a private analytic candidate, not a formal proof-checker verdict nor a global event-horizon result.

## Verdict

No fatal defect found in the construction, provided the final F taper and shell joins are stated as below. The decisive change from a small-spin perturbation is a path through scaled **unit-horizon** Kerr angular coefficients, not continuation in spin of an uncontrolled near-horizon perturbation. This gives strict energy margin all the way to any *fixed* subextremal spin, including high spin where intrinsic horizon Gaussian curvature changes sign.

### 1. Exact E0 and momentum identities

For (h=B^2dr^2/F+\gamma), the radial second fundamental form is (k=\sqrt F k_0), (H=\sqrt F H_0). The scalar identity follows from the lapse formula
(R_h=R_\gamma-|k|^2-H^2-2(\sqrt F/B)\partial_rH-2B^{-1}\Delta_\gamma B). Because F depends only on r, the derivative term contributes (-F'H_0/B-2FH'_0/B), not any (F'') or (F^{-1}).

With (K_{r\phi}=L/\sqrt F, K_{\theta\phi}=\sqrt FN) and diagonal metric, trace is identically zero and

```text
|K|^2=2\gamma^{\phi\phi}(L^2/B^2+F\gamma^{\theta\theta}N^2).
```

The momentum identity correctly places all F dependence in a single overall (\sqrt F); the coordinate derivative terms cancel F via the inverse metric and volume factor. The radial and polar sources vanish because K is offdiagonal and h axisymmetric. This verification is local in regular angular charts; coordinate pole factors cannot be bounded by naively treating (\gamma^{\phi\phi} ) itself as bounded.

In exact Kerr factorization after writing (\Delta=Fr(r-r_-) ) with (F=F_K ), the coefficients are smooth real-analytic in r across (r_h ) for each fixed subextremal spin (choose an interval staying above (r_- )). Thus affine vacuum identities extend, without asserting existence of a real BL spacelike slice below (r_h ). At (r_h ),
(E_0=-F'_K E_2=H_0/(r_h B)>0).
Here (H_0=A_r/(2BA)), and (A_r=4r(r^2+a^2)-2a^2(r-M)\sin^2\theta>0 ) at (r_h ). This is a strict pointwise identity, not a Gaussian-curvature assumption.

### 2. Unit-horizon interpolation and axes

For mass (M_b=(1+b^2)/2), spin parameter b, horizon r=1, (E_0^H>0 ). Every b between 0 and target (\beta=a/r_h ) lies in a compact subinterval of (-1,1). Angular coefficient bounds and the positive minimum of (E_0^H ) are therefore uniform in b for each fixed target spin only. At b=0, C=1, gamma round, L=N=0.

For (\gamma=r^2\gamma_b^H, B=B_b^H, L=L_b^H, N=rN_b^H ), both (R_\gamma-2\Delta_\gamma B/B ) and (2\gamma^{\phi\phi}L^2/B^2 ) scale as (r^{-2} ) at fixed r. Independent r variation of b cannot enter (E_0 ). Angular volume (P=r^2(1+b^2) ) has (P'>0 ) if (b b'\ge0 ). Thus all sphere mean curvatures positive irrespective of spin sign.

The patch to exact Kerr at radii just below (r_h ) uses angular area P rather than linearly interpolating both diagonal metric coefficients. For (r\le r_h ) and above (r_- ), (\Delta\le0 ), hence (P_K=\sqrt A\ge r^2+a^2\ge r^2(1+\beta^2)=P_H ). Each endpoint P derivative is positive in a sufficiently small horizon collar. A monotonic cutoff makes the cross term (\xi'(P_K-P_H) ) nonnegative. At poles both endpoint P=E=\gamma_{\theta\theta}; interpolate these two independent quantities then set (\gamma_{\phi\phi}=P^2\sin^2\theta/E ). All underlying axisymmetric functions E,P are smooth in (\cos^2\theta ), and their difference vanishes at poles. Consequently (\gamma=E d\Omega^2+[(P^2/E-E)/\sin^2\theta](\sin^2\theta d\phi)^2 ) extends smoothly. Positivity of (E_0 ) on patch follows from angular C² closeness to common target horizon data, not radial derivatives of rapidly changing cutoff. L dφ and N dθ dφ have the correct smooth pole factors, directly inherited from Kerr coefficients and radial interpolation.

### 3. F regularization and strict energy/current inequality

Choose (F=1 ) near center, decrease smoothly to (\eta ) while b=0, then hold (F=\eta ) through the unit-horizon and horizon-to-Kerr patches. Spherical inner energy is (16\pi e=2(1-F-rF')/r^2\ge0 ), j=0. On the compact deformed region, the fixed-spin (E_0 ) has positive minimum while (E_1 ) and invariant axial (j/\sqrt F ) are bounded (possibly very large for nearly extremal spin or narrow fixed patch). Thus small (\eta ) makes energy strictly positive and invariant current/energy arbitrarily small; no need for F uniform across delta.

For outer exact coefficients let (s=F_K(r) ), (s_0=F_K(R_0)>0 ). A C∞ monotone p flat and zero for x≤0 and flat and one for x≥1 defines

```text
F=g(s)=s+\int_s^{s_0}(1-p(v/s_0))dv,\quad \eta=g(0)= s_0\int_0^1(1-p(x))dx>0.
```

Then F=η for s≤0, F=s for s≥s0, with smooth joins; F>0 everywhere. For (0<s<s_0 ), difference d=g-s satisfies

```text
0\le d\le s_0(1-p(s/s_0)),\qquad \partial_r d=-(1-p)F'_K.
```

Exact Kerr vacuum cancellation gives (16\pi e=E_1d+E_2d'\ge(1-p)(c-C s_0) ), where (c=\min(-E_2 F'_K)>0 ) on fixed horizon neighborhood and C bounds |E1|. It is nonnegative and strictly positive where p<1, and all current exactly vanishes on this collar. The smooth flat edge does not require differentiating d/e. Absolute conclusions use sufficiently small s0 relative to constants at fixed spin, not a universal near-extremal threshold.

Use fixed smooth velocity bump ψ with small compact support and radial covariance σ²; (W=(e+j\cdot v/\sigma^2)\psi(v) ) (physical orthonormal frame) is nonnegative by requiring |j|/e below a fixed threshold wherever e>0. This moment formula remains smooth across vacuum since it never divides by e. Set (f=(1-|v|^2)^3 W ), where (v=p/\sqrt{1+|p|^2} ) and d^3p denotes frame momentum measure. Then (p^0d^3p=(1-|v|^2)^{-3}d^3v ) gives exact e,j. K trace remains zero and the tangential trace on every coordinate sphere is zero including Kerr region.

### 4. Initial trapped barriers and physical limitations

The maximum-r point of any embedded closed surface with outward orientation lies tangent to the positive-mean-curvature coordinate sphere and has the same tangential trace K=0; the Laplacian comparison gives (H_S\ge H_{sphere}>0 ). Its outgoing expansion is positive there, excluding MOTS and strictly future-trapped surfaces **on that slice**. Exterior causal gate remains valid in two-sided development by common exact vacuum Cauchy data and domain of dependence. No property of the inaccessible interior future is asserted.

As η→0, volume density (B P\sin\theta/\sqrt\eta ) on any fixed r interval along the deformed region diverges like η^-1/2. There e is uniformly positive for fixed spin and velocity support bounded away from light speed; particle rest mass (number integral) and radial proper length therefore diverge at least like η^-1/2. Not a hidden contradiction: ADM mass is fixed by exact Kerr end, not proper-volume matter integral. It does, however, disqualify interpreting the sequence as a moderate-resource stable astrophysical star. A horizon may already enclose interior points despite no initial MOTS or may form later; exact finite exterior experiment recurrence is **not** a horizon-presence versus horizon-absence counterexample.

The extremal limit is outside the theorem: C grows singular and E0 margin may vanish as r_h-r_-→0. The construction assumes all data smooth at each fixed positive delta, not uniform high-order estimates in delta or spin. No stationary equilibrium, coupled nonlinear exterior probe with modified Cauchy constraints, or global escape/dispersal proved.
