# Uniform Legendre approximation, fine convex approximation and sharp graph distances

**Research draft · 26 December 2026**

[19-page paper](paper.pdf) · [Editable source](paper.tex) · [Proof guide and handoff](HANDOFF.md) · [Companion paper on sharp gap estimates](Area/README.md) · [Parent study](../README.md)

## Preserving a convex function and its dual

Take a proper lower semicontinuous convex function on a real Hilbert space. Suppose the effective domains of the function and its convex conjugate both have nonempty interior. [Theorem 1](paper.tex) gives uniform approximation from below, preserving both effective domains exactly, with real-analytic interiors and locally positive Hessian lower bounds for the approximant and its conjugate. The gradients are inverse diffeomorphisms between the two interiors. No separability assumption is needed.

The original function can have corners, and it can take infinite values. The approximant keeps exactly the same finite values at the boundary of the original domain. The gap inside can be made proportional to any power strictly between zero and one of the distance to the boundary, capped at one. This lets the approximant grow arbitrarily steep at the boundary while changing the function by an arbitrarily small amount. Preserving all boundary values also on the conjugate side can fail even for absolute value on the line.

## Other conclusions

* [Theorem 2](insert.tex) characterizes when a real-analytic function with locally positive Hessian lower bounds can be inserted strictly between two continuous convex functions. On Hilbert space the upper function must dominate an affine function plus a positive multiple of the norm, and this suffices. [Theorem 11](fine-insertion.tex) gives exact conditions for arbitrarily small point-dependent tolerances, including gradient control for continuously differentiable inputs.
* [Theorem 12](fine-geometric.tex) gives a geometric criterion on reflexive spaces. Approximation strictly from above within every continuous positive tolerance is equivalent to the Kadec property and absence of an affine line relative to the domain. The Kadec property requires norm convergence whenever points converge weakly to a point of the domain and their values converge to the value there. For a Fréchet differentiable function the analogous lower criterion excludes affine rays and requires the same Kadec property. Without differentiability there is a different compactness test.
* [Theorem 3 and its corollaries](graph.tex) approximate entire subdifferential graphs and all proximal maps at once. In particular any nearest-point projection onto a closed convex set with interior is uniformly approximable by firmly nonexpansive analytic gradient diffeomorphisms onto that interior. Enlarging the primal and dual domains by radii \(r,s\) has sharp leading proximal cost \(\sqrt{r^2+\lambda^2s^2}\) at parameter \(\lambda\). The bound is sharp among all competitors with the prescribed interiors.
* [Theorem 6](bounds.tex) gives an exact test for uniform approximation with both strict Hessian bounds, including for nonconvex functions. [The boundary section](domains.tex) treats a question discussed by Borwein and Vanderwerff, with a positive analytic theorem under a growth hypothesis and an obstruction to twice differentiable vanishing-boundary functions on a particular unbounded Hilbert body. It also characterizes pairs of open convex gradient domains.
* [Theorem 13](angle.tex) gives the sharp inequality
\[
 \operatorname{osc}(f-g)\ge C(\theta)\,d_{\rm H}(\operatorname{gra} A_f,\operatorname{gra} A_g)^2.
\]
Here \(m<L\le+\infty\) are common curvature bounds, \(\theta=\arctan L-\arctan m\), and \(A_f=\partial(f-mq)+mI\), with \(q(x)=\|x\|^2/2\). Use the Hilbert product metric. For \(\theta\le\pi/2\), \(C(\theta)=\cot\theta+\theta/2\). For larger angles \(C(\theta)=(\pi-\theta)/2\). Equality is possible on the line. In the general convex case the constant is \(\pi/4\).

These are proposed mathematical proofs with [internal reviews](reviews). The Lean results for the parent paper concern its negative theorem. They do not certify the approximation, domain or graph theorems here. Priority is open.
