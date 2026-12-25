# Independent cold mathematical audit: all-dimensional axial equality and deficit

Reviewed exact 17,162 UTF8-byte source SHA256 e4338dc63b0348d689c4e2b6d343521c6388210bf659927fceae7975e8265f49. I audited the separate unconditional-projection counterexample earlier, not this Firey proof. Mathematical PASS.

## Independent reconstruction

Origin inclusion and central symmetry imply C=K−a=−C and ±a∈C. If a=0, the Firey body is S C with S=2^(1/p), ratio S^n. If a≠0, axial coordinates z=t a+y, y⊥a, have full-dimensional Jacobian ||a||, while transverse projection volume is unchanged. In these coordinates write fiber [l(y),u(y)] with u concave, l convex, u(0)=−l(0)=h≥1. Their width w is concave and nonnegative. Projection Q full transverse dimension, symmetric, radial gauge well-defined.

Hölder duality with λ,μ≥0 and λ^q+μ^q≤1 gives union λK+μ(−K); this is exactly the union s C+t a for s=λ+μ, t=λ−μ. Convexity of union follows by rescaling convex-combination coefficients by s and using C convex, handles s=0 where t=0; compactness clear. Support identity legitimate because K and −K contain0 and supports are nonnegative. Feasible s in [0,S] by Hölder and choosing λ=μ; at fixed s feasible t interval symmetric ±T(s). Projection S Q. For y with gauge r≤S, each feasible s>0 satisfies s≥r. Concavity and convexity comparing y/s to y/S through 0 imply:

    s u(y/s)+T(s) ≤ S u(y/S)+s+T(s)−S,
    s l(y/s)−T(s) ≥ S l(y/S)−[s+T(s)−S].

This uses h≥1 with correct signs. At s=0 possible only y=0 and fiber point0, covered. Taking maxima/minima over all s≥r gives original width S w(y/S)+2H(r). H(r)≥0 from (S,0), H(r)=2−S for r≤1 from maximum s+t=2λ≤2 and (s,t)=(1,1). H measurable nonincreasing. Integrate exact radial-volume distribution r^{n−1}|Q| to obtain V(F)≤S^nV(C)+2|Q|J. Independently w(y)≥2h(1−γ_Q(y)) from concavity along rays to nonnegative boundary width, giving V(C)≥2h|Q|/n. No limit assumptions on boundary endpoints.

For cube C=[−1,1]^n and a=(1,...,1), projected Q is precisely coordinate spread ≤2. Endpoints u=1−max y_i, l=−1−min y_i radially affine; h=1. Thus every pointwise fiber inequality and width integral is equality, identifying coefficient κ−S^n=nJ>0. The direct cube orthant calculation is correct: in mixed orthant with i positive coords and n−i negative, supnorms t,s in each group satisfy t^q+s^q≤1. Integrating i t^{i−1}(1−t^q)^((n−i)/q) yields beta-gamma ratio Γ(1+i/q)Γ(1+(n−i)/q)/Γ(1+n/q). Empty sign classes give volume1. Combining gives the exact deficit (1), with θ=2||a|||Q|/(n|C|) and bound θ≤1.

For necessity of equality, strict positivity κ−S^n forces θ=1 and h=1. Since the nonnegative integrated width difference is continuous in the interior, it vanishes everywhere there; any boundary fiber with positive width would contradict interior equality by radial concavity. Consequently w=2(1−γ) throughout. Separate radial endpoint deviations each nonnegative and sum to zero, hence both endpoints radially affine at every ray, including endpoints. Thus all pointwise volume inequalities attain equality whenever θ=1. This is genuinely iff, independent of finite p>1, without requiring smoothness, polyhedrality, or Hessian rigidity. In dimension two Q interval endpoints lifts are singleton antipodes, along with axial antipodes forming a full parallelogram, and ray-affinity implies exactly their convex hull. In arbitrary dimensions double cone examples with centrally symmetric Q indeed fit even nonpolyhedral disks.

Classical ∞ difference conv(C+a,C−a)=C+[−a,a], numerical fiber widths increase by2 on Q, so R∞=1+2|Q|/V(C)=1+nθ, edge a=0 also clear. Algebraic deficit comparison exact. This is a quantitative integrated axial-volume statement, not Hausdorff stability. No mathematical correction required.

## Prior and actual scope

Direct source arXiv:2607.03582v1 p.4 Conj4 and p.39 Conj5 match, and Theorem7 explicitly covers zonoids and cube/parallelotope vertex-origin equality. Direct Kotrbatý–Mouamine arXiv:2607.20387v2 p.12 Proposition5.3 proves sharp symmetric inequality for finite p>1 and p=∞ by Lemma5.2, and notes cube and parallelotope equality. It does not there classify arbitrary-dimensional equality. Original inequality therefore exact prior. Direct raw immutable code https://raw.githubusercontent.com/KitaKen1/lp-rogers-shephard-conjectures-lean/c646c668c0568b8533bf5534abcf02aab4d2df72/lean/LpRogersShephardFC.lean lines 62–88 contain source-facing Conj4 statement/proof, lines 99–119 contain exact planar necessity Conj5 statement/proof with original FormalConjectures import. I did not compile, so no formal-build verification implied. These results credited. The arbitrary-dimensional axial equality and explicit deficit bridge are substantively distinct candidates from those statements; priority provisional pending broader expert review. No original conjecture first-resolution claim.

Optional geometry remark not needed for proof: at equality g(y)=1−u(y) on Q is convex and radially homogeneous, hence extends by scaling to a sublinear function on the transverse space, with g(y)+g(−y)=2γ_Q(y). Thus polar/prismatoid parameterization is available, but not required for the already adequate fiber classification and not an additional audited theorem here.

Exact mathematical PASS, internal audit only.
