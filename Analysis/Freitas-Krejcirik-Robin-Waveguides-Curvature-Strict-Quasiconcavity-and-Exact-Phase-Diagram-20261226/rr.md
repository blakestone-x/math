# Complete curvature phase diagram for the Robin–Robin annulus

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `f07ed5930d77caceb2014625d93d9040f8e1ecfdb9e6c0d24aab29e0559215cd`. No external review or settled priority.

Companion to the Freitas–Krejčířík uniform disc bound and strict quasiconcavity theorem. Primary source P. Freitas, D. Krejčiřík, *Waveguides with combined Dirichlet and Robin boundary conditions*, Math. Phys. Anal. Geom. 9 (2006), 335–352, DOI 10.1007/s11040-007-9015-6, arXiv:math-ph/0701075v1 §7 suggests treating both walls with Robin conditions. Main companion proves the general uniform lower bound and endpoint limits in this setting; here we complete the curvature-monotonicity classification for arbitrary finite couplings. Same research program, not a separate named conjecture count. Source and prior credit as in main; exact priority provisional.

Fix a>0 and R=2a. For a real outer coupling b let ν_R(b) be the lowest Robin eigenvalue on the disc of radius R. For any real λ define the regular solution of radial equation
 -(r φ')'=λ r φ, φ(0)=1, φ'(0)=0
by its convergent entire power series
 φ(λ,r)=Σ_{n≥0}(-λr²/4)^n/(n!)².
At λ_b=ν_R(b), write φ_b(r)=φ(λ_b,r), I_b=∫_0^R r φ_b(r)² dr>0. The principal eigenfunction is positive radial by simplicity and rotational symmetry, so φ_b(R)>0. (A finite Robin eigenfunction cannot vanish there, or its derivative would also vanish.) Define the explicit threshold function
 T_R(b)=[R(λ_b+b²)−b] φ_b(R)² = −I_b ∂_R ν_R(b).                  (A)
The derivative is at fixed b. This threshold is computable through the unique lowest regular radial equation, allowing negative eigenvalues and Neumann zero as well as positive Bessel roots.

Theorem. Let α_− and α_+ be arbitrary finite real boundary couplings on t=−a and t=+a. For the associated annulus transverse ground eigenvalue λ_RR(κ;α_−,α_+), κ∈(−1/a,1/a), precisely the following cases occur:

* If α_−=α_+=0, the eigenvalue is identically zero.
* Otherwise it is strictly increasing throughout the interval iff α_+≤T_R(α_−).
* Otherwise it is strictly decreasing throughout the interval iff α_−≤T_R(α_+).
* In all remaining cases it is strictly increasing to a unique interior maximum and strictly decreasing thereafter.

The two monotone criteria cannot both hold outside the pure Neumann case. There are no local minima or flat intervals. At each finite critical equality in these criteria the indicated strict global monotonicity still holds. This theorem is for the actual transverse curvature function; it does not classify discrete spectrum of arbitrary embedded infinite strips.

## 1. Uniform radial singular solution for all real spectral signs

On a small interval r>0 where φ(λ,r) stays nonzero for λ near λ_b, define
 χ(λ,r)=φ(λ,r)[log r+∫_0^r(1/(s φ(λ,s)²)−1/s)ds].
The series for φ gives φ=1+O(r²), φ'=O(r), so the integrand in the correction is O(s), uniformly for λ near λ_b. This is the usual second solution by reduction of order. It satisfies the same ODE and Wronskian φχ'−φ'χ=1/r, with
 χ=log r+O(r²|log r|), χ'=1/r+O(r|log r|).
These expansions and smooth λ dependence hold on a uniform small interval; extend χ to every positive r by the regular ODE with data at a fixed small radius. No zero of φ later causes a singularity of the extended solution. Thus χ and its derivatives are smooth in λ,r on neighborhoods of the outer boundary R. This construction bypasses case distinctions between J/Y and I/K Bessel functions, and works through λ=0.

## 2. Small inner hole expansion with arbitrary finite outer Robin

Consider an annulus with inner radius ε, outer radius R+ε; finite inner Robin coupling α and outer coupling b. The main companion's weighted trace proof gives λ_ε→λ_b. Its radial solution is A φ(λ_ε,r)+B χ(λ_ε,r). Inner outward condition u'(ε)=αu(ε). Since χ'(ε)−αχ(ε)=1/ε−α log ε+O(ε|log ε|), nonzero for small ε, A≠0. Therefore normalize A=1 and set
 q=B/A=[αφ(λ_ε,ε)−φ'(λ_ε,ε)]/[χ'(λ_ε,ε)−αχ(λ_ε,ε)].
Uniformly as ε↓0, numerator α+O(ε) and inverse denominator ε[1+αε log ε+O(ε² log² ε+ε²|log ε|)], yielding
 q=α ε+α² ε²log ε+O(ε²).                                      (1)

At the outer boundary put H(λ,r)=φ'(λ,r)+b φ(λ,r) and G(λ,r)=χ'(λ,r)+bχ(λ,r). The condition is H(λ_ε,R+ε)+q G(λ_ε,R+ε)=0. At λ=λ_b,r=R, H=0. To compute its λ derivative, set w=∂_λ φ. Differentiate the radial equation to obtain (r w')'+λrw=−rφ. Multiply by φ, subtract w times the homogeneous equation, and integrate:
 [r(φw'−φ'w)]_0^R=−∫_0^R rφ² dr=−I_b.
The term at zero vanishes from the regular series. Since φ_b'(R)=−b φ_b(R), we get
 H_λ(λ_b,R)=−I_b/(R φ_b(R))≠0.
The Wronskian gives G(λ_b,R)=1/(R φ_b(R)). Also the radial equation and boundary condition give
 H_r(λ_b,R)=(b/R−λ_b−b²) φ_b(R).
By the implicit function theorem the root λ_b for a disc varies smoothly with R at fixed b, and derivative is −H_r/H_λ. This immediately yields identity (A).

The simple outer root, q=O(ε), and λ_ε→λ_b imply λ_ε−λ_b=O(ε), by a first-order Taylor lower bound on H in λ and bounded r derivatives. Expand outer condition to terms of order ε²log ε, with the remaining products and quadratic perturbations O(ε²):
 λ_ε−λ_b=−(H_r/H_λ) ε−(G/H_λ) q+O(ε²).
Inserting the derivatives and (1) proves the exact signed expansion
 λ_ε−ν_R(b) = [(α−T_R(b))/I_b] ε + [α²/I_b] ε²log ε+O(ε²).      (2)
All constants are at fixed R,b,α. This logarithmic second term resolves the critical case α=T_R(b) whenever α≠0.

## 3. The sign of the threshold

T_R(0)=0, since the Neumann disc ground state is constant and ν_R(0)=0. If b>0, scaling the radius to one gives ν_R(b)=R^−2 μ(bR), where μ(t) is the unit-disc radial Robin eigenvalue. The Hellmann–Feynman formula in its fixed weighted Hilbert space gives μ'=boundary trace squared of the normalized ground state. If E denotes its bulk gradient energy, then μ=E+(bR)μ'. Hence R³∂_Rν_R(b)=−2μ+bR μ'=−2E−bR μ'<0: the boundary trace is nonzero. Thus T_R(b)>0.

If b<0, the constant test function shows ν_R(b)<0. Write λ_b=−k² with k>0 and φ_b=I_0(kr), where I_0 is the modified Bessel function, I_1=I_0'. Its boundary condition is k I_1(kR)/I_0(kR)=−b=:B>0. Let z=kR and m(z)=I_1(z)/I_0(z). For z>0, m(z)>0 and m'(z)>0: by the integral representation I_0(z)=(1/π)∫_0^π exp(z cosθ)dθ, m is the tilted expectation of cosθ, with positive derivative equal to its variance, and m(0)=0. The identity z m(z)=B R then implies z strictly increases with R with positive derivative, as z m(z) derivative is m+z m'>0. But k=B/m(z) strictly decreases with R with negative derivative. Thus ν_R(b)=−k² strictly increases with R with positive derivative, and T_R(b)<0. This proves sign(T_R(b))=sign(b), including the unique zero case. In particular equality α=T_R(b)=0 occurs only when α=b=0, where annulus energy equals zero identically.

## 4. Curvature monotonicity from endpoint signs

The main companion's affine-Rayleigh argument proves strict quasiconcavity except pure Neumann, and continuity to both endpoint limits ν_R(α_+) on the left and ν_R(α_−) on the right. At the right curvature endpoint κ→1/a, shrinking-hole parameters are α=α_+, b=α_−. Formula (2) and Section 3 show that, except pure Neumann, the function is strictly below its right endpoint limit for all sufficiently close points iff α_+≤T_R(α_−). Equality of nonzero parameters has negative ε²log ε term. If the inequality reverses it is above the right limit sufficiently close.

At the left curvature endpoint κ→−1/a, the roles interchange: α=α_−, b=α_+, and the identical expansion shows values are below the left endpoint limit iff α_−≤T_R(α_+). Otherwise they are above the left endpoint limit.

A continuous strictly quasiconcave function on an interval that dips strictly below its right endpoint limit arbitrarily close to that endpoint must be strictly increasing: if f(s)≥f(t) for some s<t, triple strict quasiconcavity forces f strictly decreasing after t and those values exceed its right limit. Similarly a dip below the left limit implies strictly decreasing globally. The converses follow because strict monotonicity with endpoint continuity ensures the corresponding near-end inequalities, and here the opposite sign cases are exhaustive. Thus the two monotonicity criteria are mutually exclusive outside pure Neumann. If neither holds, function values exceed each endpoint limit nearby, so its continuous compact extension attains a maximum in the open interval; strict quasiconcavity makes it unique and gives strict increase before and decrease after. This proves the full classification.

## 5. Scope and connection to the mixed result

The threshold function is explicit in the radial disc ground energy and its regular solution. It is not a numerical fit; it includes all real α_−,α_+, including mixed signs and zero. The strict-critical classification takes account of the logarithmic correction, not only first-order sign. The mixed Dirichlet–Robin threshold in the main companion uses an outer Dirichlet root, for which its Bessel expansion is justified separately; we do not invoke the finite-b formula at b=∞ without a limit argument. Prior source already suggested the Robin–Robin annulus problem and gave the geometry reduction. The regular/singular fundamental-pair method, weighted trace convergence and principal-eigenvalue perturbations are standard techniques. Claims here are the exact full parameter monotonicity phase diagram and endpoint expansion, not a new fundamental ODE result. No further claim of arbitrary embedded strip bound-state existence, physical observations, or independently confirmed priority.