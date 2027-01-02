# Sharp geometric stability for all upper projection-transform stop-loss extrema of convex cones

The established upper convex-order theorem for the metric-projection length of Gaussian and spherical random vectors says that circular cones maximize an increasing transform at a prescribed transformed mean. We strengthen this already known extremal statement to the optimal angular Hausdorff stability rate for each individual interior stop-loss deficit, and more generally for every nonaffine convex test with finite expectations. The proof uses compactness of a finite-dimensional family of analytic chi-square or beta mixtures, together with the exact single-crossing property, to recover individual intrinsic-volume coefficients from any one strict stop-loss deficit. The geometric rates are then those of the companion sharp circular-cone stability theorem.

## 1. Statement and prior scope

Let d≥3. For a nonzero closed convex cone C⊂R^d write v(C)=(v_0,...,v_d) for its conic intrinsic volumes, K=C∩S^{d-1}, and P_C for its Euclidean metric projection. Let g be standard Gaussian in R^d and U uniform on S^{d-1}. We consider either of the two random variables
\[
 X_C=\|P_C(g)\|²\quad\hbox{or}\quad X_C=\|P_C(U)\|² .
\]
In the Gaussian case f:[0,\infty)\to\mathbb R is continuous and strictly increasing, with E|f(\chi_d²)|<\infty. In the spherical case f:[0,1]\to\mathbb R is continuous and strictly increasing. Put Y_C=f(X_C). Prescribe a transformed mean s strictly between the means of a ray and halfspace in the chosen setting. Let C_* be a circular cone of the unique interior angle R∈(0,\pi/2) having E Y_{C_*}=s, and denote its probability vector by q=(q_0,...,q_d). The strict monotonicity and existence of this matching angle are part of the established transform extremum theorem and also follow by strictly increasing inclusion of circular cones.

Write
\[
 I_f=(f(0),f(1))\quad\text{in the spherical case},\qquad
 I_f=(f(0),\sup_{x\ge0}f(x))\quad\text{in the Gaussian case}
\]
with upper endpoint possibly +∞. For any fixed t∈I_f define
\[
 L_t(C)=E(Y_{C_*}-t)_+-E(Y_C-t)_+ .
\]
For any convex real test \varphi on the range of f which is not affine on its interior I_f, define
\[
 L_\varphi(C)=E\varphi(Y_{C_*})-E\varphi(Y_C)
\]
assuming its absolute expectation is finite under each of the conditional chi-square or beta laws in §2. This assumption is automatic for a finite continuous convex test on the compact spherical range, and covers the natural integrable Gaussian tests. The endpoints where all feasible cones are rays or halfspaces are deliberately excluded.

For a fixed target angle R, let
\[
 D_R(C)=\inf_e d_H^s(K,B_R^s(e)),\qquad
 \Psi_d(u)=
 \begin{cases}
 u²,&d=3,\\
 u²/\log(e\pi/u),&d=4,\\
 u^{d/2},&d≥5
 \end{cases}
\quad (0<u≤\pi),\qquad \Psi_d(0)=0.
\]

**Theorem.** At the prescribed mean E Y_C=s, for every fixed interior hinge t and every convex test \varphi as above, there exist positive constants (depending on d,f,s and the chosen test) such that
\[
 L_t(C)\ge c_t\|v(C)-q\|_1\ge c'_t\Psi_d(D_R(C)),                    \tag{1}
\]
and
\[
 L_\varphi(C)\ge c_\varphi\|v(C)-q\|_1
                    \ge c'_\varphi\Psi_d(D_R(C)).                  \tag{2}
\]
All three angular Hausdorff orders are sharp at the exact prescribed transformed mean, even among smooth strictly positively curved spherical cone sections. There is no uniform lower constant over hinges approaching an endpoint, all tests simultaneously, or transformed means approaching their attainable endpoints.

The upper convex-order extremum and strictness for interior hinges were already proved for positive powers in Kabluchko, arXiv:2612.27645v1, Theorem 1.10, and for general increasing transforms in the repository's December 25 upper companion (with the spherical part credited as a direct consequence of the same source). We explicitly use their exact single-crossing theorem. Our contribution is the sharp metric stability, including for an individual hinge, not these antecedent qualitative extrema.

## 2. A finite-dimensional signed-mixture lemma

By the master conic Steiner formula, the law of X_C is the mixture with weights v_j(C) of the following d+1 conditional laws M_j:
* In the Gaussian case M_j is chi-square with j degrees of freedom, with M_0 the atom at zero.
* In the spherical case M_j, 1≤j≤d−1, is Beta(j/2,(d−j)/2), with M_0,M_d the atoms at zero and one.

These are the conventions of McCoy–Tropp and the earlier upper theorem. Write Y_j=f(X_j) for X_j distributed according to M_j. All their first moments \mu_j=E Y_j are finite under the above assumptions. For the Gaussian case this follows also by the stochastic domination X_j≤st X_d and monotonicity of f, with the common finite lower bound f(0).

These d+1 laws are linearly independent as finite signed measures. To check the Gaussian statement, on x>0 the signed density for coefficients w_j is
\[
 x^{-1}e^{-x/2}\sum_{j=1}^d
       \frac{w_j}{2^{j/2}\Gamma(j/2)}(\sqrt x)^j.
\]
The displayed polynomial vanishes identically only if all w_j for j≥1 vanish, and the atom at zero gives w_0=0. In the spherical case the signed density on 0<x<1 is
\[
 x^{-1}(1-x)^{d/2-1}\sum_{j=1}^{d-1}
       \frac{w_j}{B(j/2,(d-j)/2)}
       \left(\sqrt{\frac{x}{1-x}}\right)^j ,
\]
again a polynomial in the positive parameter shown. The endpoint atoms then recover w_0,w_d. Since f is injective, the transformed measures are equally independent. Moreover their tail functions, as functions of the original threshold x in (0,\infty) or (0,1), are real analytic: each continuous component has the indicated analytic density, and the endpoint atom components have constant tails on that open interval. Hence a nonzero signed mixture of total mass zero cannot have its tail vanish identically on any open subinterval in the original interior threshold range. If it did, analyticity would force zero on the full interior, the continuous densities and endpoint atoms would then all vanish, and total mass zero would force its remaining endpoint-zero atom to vanish.

We use this observation for normalized coefficient vectors. Let \mathcal W be the set of vectors
\[
 w=\frac{v(C)-q}{\|v(C)-q\|_1}
\]
over all admissible cones at the matched mean s with v(C)≠q. Then \sum_j w_j=0, \sum_j w_j\mu_j=0, and \|w\|_1=1. Its closure is compact and these three identities hold also on it. If \mathcal W is empty, (1)–(2) are immediate from equality with the target law and geometric rigidity in the established upper theorem; otherwise use its nonempty compact closure below.

For each w∈\mathcal W let
\[
 H_w(x)=\sum_j w_j P(X_j\ge x)
\]
on the original open threshold interval. The upper single-crossing theorem, in its exact form before reparametrizing by f, states that the signed tail difference of C minus the matched circular cone has at most one crossing, from nonnegative to nonpositive as x increases. For spherical tails this is Kabluchko's Lemma 2.4, equation (2.3); for Gaussian tails it holds after the radial convolution by the strictly increasing likelihood-ratio kernel, as proved in §3, equations (1)–(3), of the December 25 upper companion. The matched mean is chosen in the appropriate transformed setting, so no assumption of a common matched spherical power is needed. Thus H_w has this same sign property.

The property passes to the compact closure. Indeed crossing thresholds may be chosen in the closure of the original interval, compactified by +∞ in the Gaussian case. Along a convergent sequence of w take a subsequence of these thresholds converging in that compact interval. At each strict interior threshold x different from the limiting crossing, the sign of H_w follows by pointwise convergence of the finite linear combination. The value at the crossing itself is immaterial (and tails there are continuous unless it is an endpoint).

For w in the compact closure, the signed transformed tail
\[
 \widetilde H_w(t)=H_w(f^{-1}(t)),\qquad t\in I_f
\]
has integral zero because the signed total mass and transformed first moment are zero. Here the first moment is finite and the common lower endpoint f(0) finite, so the tail identity for the mean is valid componentwise. It is not zero on any open subinterval: f is a homeomorphism between its open parameter interval and I_f, and the real-analytic original tail did not vanish identically. It follows that both signs occur, and any limiting crossing lies in the interior. On every nonempty open subinterval below it the positive tail integral is strictly positive, and on every such interval above it the negative tail integral is strictly negative. This uses only continuity, sign and absence of an identically zero subinterval, not analyticity of f itself.

Consequently for every t∈I_f,
\[
 -\sum_j w_j E(Y_j-t)_+>0.                                         \tag{3}
\]
Indeed this quantity is minus the integral of \widetilde H_w above t, or the integral below t using its total zero. If t is at or above the crossing, the former integral is strictly negative; if at or below it, the latter integral is strictly positive. Thus the continuous linear map in (3) has a strictly positive minimum on the nonempty compact closure of \mathcal W. Multiplying back by \|v(C)-q\|_1 gives the first inequality in (1).

For a convex test \varphi as in the statement, the same conclusion holds with -\sum w_j E\varphi(Y_j) in place of the left side of (3). One can see this by decomposing the signed weights into their positive and negative parts, each with the same nonzero mass. Dividing by that mass gives two probability mixtures with equal means, whose stop-loss differences are strictly ordered at every interior point by (3). For a convex test, the expectation gap is the integral of these nonnegative stop-loss differences against its distributional second derivative on the interior, after cancellation of the affine part. This is the standard call/put representation of convex functions (one may anchor at any interior point to use nonnegative terms on the two sides). A convex test which is not affine on the interior has a nonzero positive second-derivative measure on some compact subinterval of the interior. For a continuous convex test on the closed attained range, the gap is thus strictly positive, and all expectations are finite by hypothesis. If a finite convex test is defined only on that range and has an upward jump at an attained finite endpoint, separate its endpoint jump from its continuous one-sided extension on the interior. A finite convex function has such finite one-sided limits at attained endpoints: it is bounded above by a finite chord and bounded below by an interior supporting affine function there. By convexity an endpoint jump can only be upward. The signed tail order gives the needed sign of the endpoint mass differences too: the limit of the original signed tail as x decreases to zero is -w_0≥0, and in the spherical case its limit as x increases to one is w_d≤0. Thus either endpoint jump only adds a nonnegative term to the target-minus-comparator expectation. An unattained finite upper endpoint in the Gaussian transformed range requires no endpoint contribution. Equivalently for the continuous part one may subtract a finite supporting affine function at an interior point, express the remaining nonnegative function in interior hinges on either side of that point, and use Tonelli. The same compactness argument yields a uniform c_\varphi>0 and the first inequality in (2).

## 3. Geometric transfer and sharpness

The second inequalities in (1)–(2) are a direct transfer of the geometric part of the companion *Sharp Hausdorff stability for the circular-cone intrinsic-volume variance extremum*, KabluchkoLotz-CircularConeVariance-SharpHausdorffStability-CriticalDimension, §§2–4, with the matched reference cap now of fixed angle R determined by the transformed mean. Immutable parent: https://github.com/blakestone-x/math/blob/4b3a09d47f0eb35b00267c728f5952ddf788a7e1/Geometry/KabluchkoLotz-CircularConeVariance-SharpHausdorffStability-CriticalDimension-20270102/proof.md.

We spell out why the fixed-statistical-dimension condition in that parent is not required for this transfer. Its geometric proof uses only:
1. compactness of the conic truncations and convergence to the circular class when the coefficient vector tends to q;
2. the bounds on the volume and perimeter differences to the reference cap, controlled by the chosen scalar deficit;
3. local convex radial Lipschitz control, exact radial centering and volume normalization, spherical perimeter expansion and spectral gap, followed by the peak estimate.

For the first item, if v(C_j)→q, the cones have a Hausdorff-convergent subsequence of truncations, and continuity of intrinsic volumes gives a limit with the same q. This limit cannot be trivial since q corresponds to an interior cap. The Kabluchko equality theorem at fixed statistical dimension, or the transform upper equality theorem, forces the limit cone to be circular with this angle. Thus near-coefficient equality implies near-cap geometry exactly as in the parent. For the second item, v_d gives spherical volume divided by \omega_{d-1} and v_{d-1} gives perimeter divided by 2\omega_{d-2} for a proper solid cone. Therefore the volume and perimeter differences are both O(\|v-q\|_1)=O(L_t) or O(L_\varphi), and matching the actual spherical volume changes the radius by the same order. All geometry from §3 onward of the parent is independent of the matched statistical dimension and applies verbatim to this reference radius: it proves the three rates \Psi_d for the angular Hausdorff distance to the circular class. Outside a sufficiently small deficit regime use the boundedness of D_R≤\pi, exactly as there. This proves the second inequalities.

To verify sharpness under the actual transformed-mean constraint, use the same smooth mean-zero radial witnesses f_\varepsilon from §5.1 of the parent, with their energy E_\varepsilon and affine-fit distance lower bounds. Here f_\varepsilon is a geometric radial perturbation, not the fixed increasing transform f. They generate proper spherical bodies K_{\varepsilon,z} of radius R+z+f_\varepsilon with cone C_{\varepsilon,z}, satisfying uniformly for z small
\[
 |v_j(C_{\varepsilon,z})-v_j(C_{R+z})|\le C E_\varepsilon .
\]
This is the full parallel-volume and Steiner coefficient estimate of §5.2 of the parent; it includes the critical logarithmic example.

Now the transformed mean is exactly \sum_j v_j(C)\mu_j. The sequence \mu_j is strictly increasing: the chi-square distributions are strictly stochastically increasing by adding independent squared Gaussian variables, and the spherical beta variables are strictly stochastically increasing by coupling the squared projection onto nested spans of j versus j+1 coordinates of a uniform unit vector. The monotone transform is strictly increasing, and conditional means are finite. Endpoints of these sequences obey the same strict inequalities.

Along the circular family the differentiability identity of Kabluchko, Lemma 4.1, equation (4.3), applied to the fixed finite sequence \mu_j gives
\[
 \frac{d}{d\alpha}\sum_j q_j(\alpha)\mu_j
    =\sum_{j=1}^{d-1} b_j q_j(\alpha)(\mu_{j+1}-\mu_{j-1})>0
\]
for interior angles, with the positive b_j defined in that source equation (4.1). This derivative is continuous and strictly positive in a neighborhood of R. Hence, just as in §5.3 of the parent, there is an exact constant radius correction z_\varepsilon=O(E_\varepsilon) for which E Y_{C_{\varepsilon,z_\varepsilon}}=s. The coefficient difference to the fixed circular target is then O(E_\varepsilon), since circular coefficient functions are smooth. Every fixed test expectation is linear in the probability vector with finite conditional coefficients, so L_t and L_\varphi of these witnesses are O(E_\varepsilon). Their Hausdorff distance to the circular class remains of order \varepsilon by the affine-fit argument of the parent, which is unaffected by a small constant radius correction. The explicit energy orders are \varepsilon², \varepsilon²/\log(e/\varepsilon), and \varepsilon^{d/2} in the three stated regimes, so the upper witness bounds match (1)–(2).

This proves the complete stability statement for the full transformed upper theorem and for every individual fixed interior hinge.

## 4. Sources and boundaries

* Z. Kabluchko, *Extremal properties of circular cones*, arXiv:2612.27645v1, https://arxiv.org/html/2612.27645v1, Theorem 1.10, §2 and Lemma 4.1 equation (4.3). The positive-power maximum and strict hinge/equality scope are prior.
* The repository's earlier *Circular cones give the upper convex-order extremum for every increasing Gaussian projection transform*, immutable https://github.com/blakestone-x/math/blob/2515151ee0d48ee21401bc397996bee5d3dde4c8/Geometry/Kabluchko-Circular-Cone-Upper-General-Gaussian-Transforms-20261225/manuscript.md, §2 for spherical crossing, §3 for Gaussian radial-convolution crossing, §4 for matching transformed means. We use rather than reprove that qualitative theorem.
* M.B. McCoy and J.A. Tropp, *From Steiner formulas for cones to concentration of intrinsic volumes*, arXiv:1308.5265, Theorem 3.1 and Corollary 3.2, Proposition 3.4. The mixture laws are established.
* Immediate geometric parent: *Sharp Hausdorff stability for the circular-cone intrinsic-volume variance extremum*, cited and pinned in §3; all sharp geometric rates and radial witnesses are imported from that theorem. The new step is the compact analytic-mixture crossing estimate (3), which yields control of the entire intrinsic-volume vector for each interior hinge at its own matched transformed mean. No dimension-uniform constants or lower-minimizer geometry are claimed.

## Verification and scope receipt, 2 January 2027

The 17,809-byte mathematical manuscript was independently reconstructed by three peers and the research director. All four checked the beta and chi-square mixture independence including endpoint atoms, compact normalized crossing and strict stop-loss for every interior hinge, the nonaffine convex test and endpoint-jump signs, the full metric-rate transfer and exact transformed-mean correction. All found no mathematical gap. The prior upper crossing theorem is directly pinned and credited; the geometric parent is now published immutably at main 4b3a09d47f0eb35b00267c728f5952ddf788a7e1 and cited in §3. Fresh targeted current-source searches returned the cited qualitative transforms and a different subspace projection metric, not sharp Hausdorff stability. Full-record live registry checks at 06:48 UTC among 14,045 World Research State and 5,356 AIRR records yielded no matching projection-transform Hausdorff stability theorem. The canonical earlier transform manuscript was directly read and concerns the qualitative maximum only. These are independent internal cold proof checks and scoped literature searches, not external refereeing or Lean verification.
