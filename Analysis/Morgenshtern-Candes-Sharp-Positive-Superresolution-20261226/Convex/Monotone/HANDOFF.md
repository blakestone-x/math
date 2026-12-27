# Research handoff · 27 December 2026

[Paper](paper.pdf) · [Summary and main formulas](README.md) · [Finite-order comparison](Area/README.md)

## Two independent arguments

The graph-angle theorem is independent of the companion approximation results. Rotate both graphs through the midpoint of their allowed slope angles. Taking a quadratic infimum or supremum implements the rotation on potentials, so oscillation cannot increase. The transformed gradients have Lipschitz constant \(a=\tan(\theta/2)\). Normalize an omitted ball to radius one. The gradient along the normalized ascent and descent curves must exceed the upper semicircle, followed if necessary by its tangent of slope \(-a\). The other potential changes by at most \(at^2/2\) in either direction. Integrate to the first meeting with \(at\). That meeting switches from tangent to circle at \(a=1\). The extremal one-dimensional derivatives trace these two curves and then agree. An inverse conjugate transform works even for the infinite upper bound.

The domain theorem instead needs two companion results, [the positive curvature criterion](../coercive.tex) and [fine analytic approximation at arbitrary Hilbert density](../../Moments/Rio/Whitney/analytic-all.tex). Inserting a strongly curved analytic function between convex inputs first requires only uniform errors on successive mixtures. Their smooth maxima stabilize locally because one eventually exceeds the lower input at each point while later mixtures return to the lower input. This allows prescribed boundary decay by inserting between two multiples of the negative distance power added to the potential. Closing the epigraph then preserves the boundary values and rules out all boundary supports. The dual statement follows from coercivity after tilting inside the conjugate domain.

The [fine criteria](fine-insertion.tex) require compactness of almost supporting points for lower approximation, and local concentration of nearly minimizing barycentric measures for upper approximation. In the two-sided test the tolerance also has to control the measures after being moved a short distance towards their barycenter. Dropping this step gives only one inequality at the barycenter. The conditions force lower linear growth by themselves, so a separate hypothesis about the conjugate is unnecessary in that theorem. Positive Hessian lower bounds at a single point rule out the diffuse near-equality sequence in the two-sided necessity proof. Ordinary strict convexity alone would give the wrong criterion.

## Geometric criterion added on 27 December

[Theorem 12](fine-geometric.tex) reduces the upper test in reflexive spaces to a weak convergence property and absence of relative affine lines. Integrating the usual probability measures directly can lose mass or first moments. Instead put a probability on the unit sphere of the cone over the domain, weighting each atom in proportion to one plus its norm. A sequence of near-minimizers must concentrate near the zero cone of the homogenized potential. Its unit section is norm compact by the Kadec property. The absence of relative affine lines makes that cone pointed and keeps sums of its boundary directions in the boundary of the domain cone. The barycenter contradicts one of these two properties, according as the original first moments are unbounded or bounded. The lower test uses a local condition on supporting planes. Fréchet differentiability converts this to the same Kadec property.

Reflexivity cannot simply be deleted from the upper criterion. On real ℓ₁ use the entire space and the strictly convex continuous function given by the sum of 2⁻ʲ times the squared jth coordinate. The Schur property gives the Kadec implication. Equal point masses at the two signed jth unit vectors violate (B) at zero. The upper criterion therefore fails.

The [additional audit](reviews/analytic-continuation.md) checks the analytic input and the Legendre argument. The angle theorem is now Theorem 13.

## Scope and review

* The [first review](reviews/monotone-audit.md) concerns the earlier four-file draft. Its formula for sharp Hausdorff stability and its stronger lower examples are now included. [Earlier steepness construction](reviews/previous/steep.tex) concerned the interiors and effective domains. It did not force the primal boundary values.
* The [second review](reviews/trace-audit.md) checks the strengthened boundary theorem, [previous direct proof](reviews/previous/trace.tex), shorter insertion proof, boundary obstruction, domain pairs and slope-angle formula. It distinguishes norm convergence to a boundary point from approaching the boundary while escaping to infinity. A three-dimensional example in that file rules out a uniform claim in the latter setting.
* The [independent angle proof](reviews/angle-check.md) was obtained from the statement before comparing proofs. The [prior discussion](prior.tex) distinguishes Azagra–Stolyarov's finite-dimensional analytic fine approximation, Azagra–Mudarra's Banach-space first-order theorem, and the preceding graphical convergence estimates of Davis and Drusvyatskiy. The question discussed by Borwein and Vanderwerff is addressed for the dual renorming hypotheses stated. The results here do not classify every smooth renormable Banach space.
* [Area and staircase bounds](Area/README.md) concern a gap at one point, which differs from the oscillation between two functions. They include a separate Banach-space sharpness theory and a reflexivity criterion.

~~~sh
mkdir -p /tmp/legendre-proof
latexmk -pdf -halt-on-error -outdir=/tmp/legendre-proof paper.tex
python3 -B verify.py | diff -u checks.txt -
(cd Area && bash check.sh && python3 -B verify.py | diff -u checks.txt -)
~~~

The scripts check the finite rotations, vertical endpoint, monotonicity inequality for proximal triples, tangent integrals and finite profile optimizations with rational arithmetic. No infinite-dimensional inference depends on a finite search.

## Next operations

For graph stability, determine whether equality enforces a common one-dimensional arc through a farthest graph pair, or only separate ascent and descent arcs, when the Hausdorff distance is attained. The proof determines the gradient norms along both curves. Equality in the ball exclusion on the circular part forces the arc-length parameter to equal distance from the initial point, hence the corresponding curves to be straight there. Investigate the remaining tangent part and then the case of a nonattained supremum.

For approximation, attempt to match the two prescribed open convex images while approximating a given maximal monotone graph that is not cyclically monotone. The barrier cone test solves existence of a graph with those images. The simple unconstrained approximation by a Minty rotation does not itself preserve both. Check first a skew linear relation with both closures proper and whose symmetric part has nontrivial kernel.

The owner has authorized publication of dated mathematical checkpoints directly to main under [AGENTS.md](../../../../AGENTS.md). Refresh before integrating, preserve simultaneous work and verify the remote. No authorization for external correspondence or submission.
