# Perimeter-scaled first Robin eigenvalue: unbounded below for negative coupling and thin-cone counterexamples to Laugesen's Conjecture D

26 December 2026. Candidate for independent mathematical and priority review. Richard S. Laugesen, *The Robin Laplacian — spectral conjectures, rectangular theorems*, arXiv:1905.07658, https://arxiv.org/pdf/1905.07658, printed p9 Conjecture D proposes that the disk minimizes the scaled first Robin eigenvalue λ₁(Ω; α/L(Ω))A(Ω) among convex bounded planar domains for every real α, explicitly allowing both signs. The same page raises a possible higher-dimensional normalization λ₁(Ω; α V^(1−2/d)/S)V^(2/d) for boxes. We disprove the planar conjecture for **every fixed α<0**, indeed prove the sharp extended-real infimum is −∞ even among triangles, and for every 0<α≤2π. The negative result extends to every dimension d≥2 under the analogous normalization on arbitrary convex domains; the positive thin-cone limiting upper bound also extends. These are candidate new mathematical results, no claim of established novelty or accepted erratum. The results for boxes alone are not contradicted.

## 1. Definitions and statements

For a bounded convex open set Ω⊂R^d with nonempty interior, let V=|Ω| and S=H^{d−1}(∂Ω), and define
\[
F_α(Ω)=V^{2/d}\lambda_1(Ω; αV^{1-2/d}/S),
\]
where for a real Robin parameter β the lowest eigenvalue has Rayleigh characterization
\[
\lambda_1(Ω;β)=\inf_{0\ne u\in H^1(Ω)}
\frac{\int_Ω |\nabla u|^2+β\int_{\partial Ω}|u|^2}{\int_Ω |u|^2}.
\]
All domains in the proof are bounded Lipschitz convex bodies with nonempty interior; boundary trace is the usual one. By scaling, F_α is invariant under dilation. In dimension two it equals the exact source quantity.

**Theorem A.** For each d≥2 and each α<0, the infimum of F_α over bounded convex open sets is −∞. Explicitly for right circular cones of volume one and axial length L→∞,
\[
F_α(C_L)\le -\frac{α^2 L^2}{d^2}\frac{1+t_L^2}{(\sqrt{1+t_L^2}+t_L)^2},
\qquad t_L=\left(\frac d{\omega_{d-1}L^d}\right)^{1/(d-1)}.
\]
Here ω_{d−1} is volume of the Euclidean unit ball in R^{d−1}. In particular C_L is an isosceles triangle for d=2. The bound tends to −∞ quadratically in L.

**Theorem B.** For each d≥2 and fixed α>0, the same cone family satisfies
\[
\limsup_{L\to∞} F_α(C_L)\le \frac{d-1}{d}α.
\]
In d=2, the unit-area disk B satisfies F_α(B)>α/2 whenever 0<α≤2π. Thus for every such α a finite sufficiently slender triangle has F_α strictly smaller than the disk, disproving the literal source conjecture on this entire interval. More generally the ball's F_α=α+O(α²) near zero for fixed dimension, so the same comparison disproves a ball-minimal analogue in all dimensions for sufficiently small positive α. No claim for the planar interval α>2π is made. The ordinary square independently beats the disk for sufficiently small nonzero α of either sign.

## 2. Right circular cones, volume and surface

Fix L>0, t=t_L as above, and use coordinates (x,y)∈R×R^{d−1}:
\[
C_L=\{0<x<L,\ \|y\|_2<t x\}.
\]
This is open, bounded, convex, Lipschitz. Its volume equals \(\omega_{d-1}t^{d-1}L^d/d=1\). Its boundary consists modulo surface-null seams of the lateral cone and the base x=L. Cross-sectional volume at x is ω_{d−1}t^{d−1}x^{d−1}; lateral surface density in dx is (d−1)ω_{d−1}t^{d−2}x^{d−2}√(1+t²), since slope t and (d−2)-sphere area. For d=2 this is exactly the two straight equal sides. The base measure is ω_{d−1}t^{d−1}L^{d−1}. Hence
\[
S=\omega_{d-1}t^{d-2}L^{d-1}(\sqrt{1+t^2}+t),\qquad
St=\frac d L(\sqrt{1+t^2}+t).
\]
The Robin parameter β=α/S, since V=1.

## 3. Negative α: explicit Rayleigh test with exact sign

Set α<0. For k>0 choose the smooth trial u(x,y)=e^{−kx}. The gradient quotient is exactly k². Write I_j=∫₀ᴸ x^j e^{−2kx}dx for integers j≥0. The boundary to volume ratio from lateral surface alone is
\[
R_{\rm side}=\frac{(d-1)\sqrt{1+t^2}}{t}\frac{I_{d-2}}{I_{d-1}}.
\]
Integration by parts gives
\[
2k I_{d-1}=(d-1)I_{d-2}-L^{d-1}e^{-2kL}
\le(d-1)I_{d-2},
\]
so R_side≥2k√(1+t²)/t. The extra base boundary term is nonnegative and the sign β<0 means it can only decrease the Rayleigh quotient. Consequently
\[
\lambda_1(C_L;β)\le k^2+βR_{\rm side}
\le k^2-2|β|k\sqrt{1+t^2}/t.
\]
Take k=|β|√(1+t²)/t, an admissible finite positive number for each L. The last expression equals −β²(1+t²)/t². Insert exact St above to obtain Theorem A. Since t_L→0, the displayed bound is asymptotic to −α²L²/d² and forces unbounded infimum. No spectral wedge asymptotics, numerical eigenvalue, or assertion about a limit varying α on a fixed domain is used.

Each fixed cone's vertex is sharp but perfectly Lipschitz, as admitted by source. For any specified negative target finite bound it also gives a smooth strictly convex counterexample if desired: approximate the closure of each fixed C_L by smooth strictly convex bodies in Hausdorff metric, e.g. convolve its support function on the rotation group and add a decreasing ball, then normalize volume. Standard weak continuity of convex-body support/curvature measures under Hausdorff convergence yields convergence of integrals of any fixed continuous function on the boundary against surface measure, and volume integrals converge because boundaries have volume zero. For the globally smooth fixed u and ∇u above, these facts imply convergence of its Rayleigh quotient with β=α/S. Thus the strict bound for each sufficiently long fixed cone persists on a nearby smooth strictly convex normalized body. This uses continuity of a test quotient only, not convergence of Robin eigenvalues. The original domain class already permits the exact cones, so this optional approximation is not needed for the disproof.

## 4. Positive α: base localization and disk comparison

For α>0 fix 0<δ<1. Choose a nonzero smooth g on [0,1] with support contained in [1−δ,1]; one may choose compact support strictly within that interval, avoiding the base altogether. Test with u_L(x,y)=g(x/L). By the exact volume normalization its squared mass is d∫₀¹ s^{d−1}g(s)²ds>0, and the interior gradient quotient is L^{-2} times the corresponding ratio of weighted ∫g'² to ∫g². It tends to zero for fixed g. The lateral numerator multiplied by β is
\[
α\frac{\sqrt{1+t²}}{\sqrt{1+t²}+t}(d-1)\int_0^1 s^{d-2}g(s)^2ds.
\]
If g does not vanish at1 the corresponding base contribution is α t/(√(1+t²)+t)g(1)²→0; if compactly supported it is zero. Dividing by the squared mass, then letting L→∞ for fixed g, gives
\[
\limsup_L F_α(C_L)
\le α\frac{d-1}{d}
\frac{\int s^{d-2}g²}{\int s^{d-1}g²}
\le α\frac{d-1}{d(1-δ)}.
\]
Let δ↓0 after the limsup, proving Theorem B's cone bound.

For d=2, take the area-one disk radius R=1/√π. For positive α its lowest Robin eigenvalue λ>0 and first eigenfunction is strictly positive, radial by rotation invariance and simplicity. Constant trial gives λ≤α. Set a=R√λ∈(0,√(α/π)]. The radial eigenfunction normalized value at center is J₀(√λ r), the usual analytic regular Bessel solution, and Robin condition λ₁(Ω;α/P) gives
\[
\frac{a J_1(a)}{J_0(a)}=\frac{α}{2π},\qquad λ=π a².
\]
For 0<α≤2π we have 0<a²≤2. Standard alternating power series
\[
J_0(a)=\sum_{j≥0}\frac{(-1)^j(a²/4)^j}{(j!)²},
\qquad
J_1(a)=\frac a2\sum_{j≥0}\frac{(-1)^j(a²/4)^j}{j!(j+1)!}
\]
have strictly decreasing absolute terms in this range after the first. Thus J₀(a)>1−a²/4≥1/2 and J₁(a)≤a/2. It follows α/(2π)=aJ₁/J₀<a², so λ>α/2. Together with thin-cone bound, this gives infinitely many sufficiently long finite triangles with strict violation for any fixed α in the claimed interval. To extend the small-positive analogue to d>2, ordinary analytic perturbation of the simple Neumann ground eigenvalue at α=0 gives F_α(ball)=α+O(α²): constant normalized eigenfunction has derivative V^(2/d)·(V^(1−2/d)/S)·S/V=1. Alternatively expand its regular radial ODE solution in λ to first order and use the Robin boundary equation. Hence the ball exceeds α(d−1)/d for sufficiently small positive α, fixed dimension.

## 5. Independent square and disk expansions at zero

These provide particularly simple bounded-aspect-ratio planar witnesses, with no slender geometric degeneration. On the unit square the first eigenfunction separates. Write w=λ₁ of the unit interval, centered at0, with Robin parameter α/4 on both endpoints. Near α=0 the positive even solution is cos(√w x) by continuation to negative w; derivative boundary condition gives √w tan(√w/2)=α/4. This is real analytic as a function of w near0, with series w/2+w²/24+O(w³). Inversion by the implicit function theorem gives w=α/2−α²/48+O(α³); the square eigenvalue is twice w. The separated product is strictly positive for small positive or negative α, so it is the first eigenfunction by positivity and simplicity of the ground state. Thus
\[
F_α([0,1]^2)=α−α²/24+O(α³).
\]
On the area-one disk put q=λ/π; its analytic radial solution at the center has J₀(√q r/R) continued as a power series in q near0 for either sign. Robin equation √q J₁(√q)/J₀(√q)=α/(2π) expands q/2+q²/16+O(q³). Hence q=α/π−α²/(8π²)+O(α³), and
\[
F_α(B)=α−α²/(8π)+O(α³).
\]
The same analytic branch is strictly positive on the closed disk near α=0, identifying the ground eigenvalue for both signs. Since π>3,
\[
F_α([0,1]^2)-F_α(B)
= -\left(\frac1{24}-\frac1{8π}\right)α²+O(α³)<0
\]
for all sufficiently small nonzero real α. This directly contradicts source conjecture even with a fixed square. It is consistent with the source's square minimization **within rectangles**, which remains valid.

## 6. Prior art and scope

Primary arXiv:1905.07658 printed p9 exact Conj D says convex bounded planar and all real α. The source itself gives nonconvex spike counterexamples (for α positive driving λ→0 and negative driving λ→−∞), and notes the fixed smooth-domain α→−∞ asymptotic under which the conjecture holds asymptotically shape by shape. Our fixed α<0, varying convex cones are genuinely different geometry and order of limits. The source's fixed-parameter Bareket maximization and its fixed-perimeter variants are not the stated Conj D. See Bucur–Dai–Ferone–Freitas–Laugesen–Lotoreichik–Nitsch–Trombetti–Zhao, arXiv:2612.34539, Theorem A and Corollary B, https://arxiv.org/pdf/2612.34539: recent **maximization** for fixed perimeter at fixed negative boundary parameter, and Bareket volume-fixed weak **unscaled** coupling, neither contradicted nor claimed. See also Krejčiřík–Lotoreichik–Vu, *Reverse Isoperimetric Inequality for the Lowest Robin Eigenvalue of a Triangle*, Appl. Math. Optim.88 (2023)63, DOI10.1007/s00245-023-10033-1, fixed negative parameter and fixed area, local equilateral maximization. Robin corner localization and sharp-angle sector ground states are established classical mechanisms; the proof here uses an elementary explicit test rather than asserting new discovery of that principle.

Conventional exact title, ID, Conjecture D, perimeter-scaled negative triangle and square disk Taylor searches on 26 December 2026 found source and adjacent fixed-parameter work, no direct matching proof. Internal repository exact ID 1905.07658 returned no results. Further priority audit required before any originality claim. The source's Conj E separate second eigenvalue higher-dimensional comparison recently addressed arXiv2612.28981 and not pursued here; ratio conjectures distinct. No statement about optimal positive α beyond proved interval, exact lowest cone limit, fixed-perimeter maximization, or any external acceptance.