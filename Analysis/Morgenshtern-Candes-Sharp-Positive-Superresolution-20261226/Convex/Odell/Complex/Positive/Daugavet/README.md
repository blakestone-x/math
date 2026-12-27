# Octahedrality and the Daugavet property in free Banach lattices

**27 December 2026 · proposed answers to three 2020 questions**

**27 December 2026** · [Sharp composition for general profiles](Powers/Domination/Composition/README.md) includes [one matrix detecting the operator Lipschitz seminorm](Powers/Domination/Composition/universal-band.tex) of every continuous function on the unit interval. [Manuscript](Powers/Domination/Composition/paper.pdf) · [Companion Markov estimate](Powers/Domination/Composition/../real-diagonal.tex) · [Sharp weighted vanishing threshold](Powers/Domination/Composition/../real-vanishing-counter.tex)

**27 December 2026** · [Real polynomial domination on JB*-triples](Powers/Domination/real-triples.tex) includes operator spaces. [Positive contractions](Powers/Domination/real-positive.tex) and [bounded Walsh degree](Powers/Domination/real-walsh.tex) admit the quadratic order. Two obstructions explain the limits of the [last derivative estimate](Powers/Domination/real-barrier.tex) and the [matching formula](Powers/Domination/real-walsh.tex). [Paper](Powers/Domination/paper.pdf) · [Open questions](Powers/Domination/HANDOFF.md)

**27 December 2026** · [Real polynomial domination](Powers/Domination/real-near.tex) gives a quadratic upper bound up to a squared logarithm, with a [quadratic lower bound](Powers/Domination/real.tex). [Noncommuting rotations](Powers/Domination/Constants/odometer-sparse.tex) attain the Little Grothendieck endpoint for the whole twisted test family. The general endpoint is open here.

**27 December 2026** · [An inherited L₁ example](Powers/rs-Lone-strong.tex) has the Daugavet property with strongly exposed points in every ordinary and symmetric injective power of degree at least two. The [paper](Powers/paper.pdf#page=50) also gives failures for both iterated natural symmetric associates. [Audit](Powers/reviews/rs-iterated-analysis.md).

**27 December 2026** · [Quadratic domination](Powers/Domination/README.md) gives sharp degree and rank bounds on complex triples, joint continuity for nets, an absolute continuity threshold and both Daugavet equations in Problem 4.3. [Manuscript](Powers/Domination/paper.pdf) · [Partial Lean verification](Powers/Domination/formal/README.md).

**27 December 2026** · [Little Grothendieck bounds](Powers/Domination/Constants/README.md). We propose solutions of Kalenda, Peralta and Pfitzner Questions 8.1, 8.7, 1.1 and 7.4. The single-functional infimum is √2, attained for atomic triples, while the one-state minimum on algebras is 2. The general single-functional endpoint remains open here. [Manuscript](Powers/Domination/Constants/paper.pdf) · [Partial Lean proof](Powers/Domination/Constants/formal/README.md).

**27 December 2026** · [A second tensor construction](Powers/rs-double.tex) gives simultaneous projective smoothness and injective strong exposure. [Theorem 30](Powers/rs-assoc-double.tex) adds two real symmetric associates on the same space in every degree. [Manuscript](Powers/paper.pdf) · [Partial Lean check](Powers/formal/README.md).

**27 December 2026** · [Simultaneous failure of the Daugavet property for every ordinary and symmetric projective and injective power of degree at least two](Powers/README.md) over both fields. [Paper](Powers/paper.pdf) and [internal reports](Powers/reviews).

[Paper](paper.pdf) · [Source](paper.tex) · [Lean proof for Question 5.4](formal/README.md) · [Exact checks](rs-dp-verify.py) · [Internal reviews](reviews) · [Continuation](HANDOFF.md)

The free Banach lattice over E lets us form maxima, minima and norm limits starting with linear functions. How large a norm can one common unit vector give when added to each of finitely many unit vectors? Arbitrary closeness to two is called octahedrality. The stronger Daugavet property asks to approach two with a specified unit vector even when the added vector is constrained to lie in a given slice of the ball.

[Dantas, Martínez-Cervantes, Rodríguez Abellán and Rueda Zoca, Section 5](https://arxiv.org/pdf/2007.05288v1#page=15) ask about the ordinary free lattice of a real Banach space. Use dimension at least two throughout the table.

| Generator E | Free lattice octahedral exactly when | Free lattice has the Daugavet property exactly when |
| --- | --- | --- |
| Finite dimensional | E has a one-dimensional ℓ₁ summand | E is isometric to ℓ₁ⁿ |
| C(K) | K has at most two isolated points | Same |
| L₁ predual | At most two relatively weak-star isolated antipodal pairs of extreme points in the dual ball | Same |
| Infinite-dimensional Lₚ for finite p | p ≤ 2 | p = 1 |

* **Question 5.1.** Yes for L₁ preduals with the Daugavet property. The free lattice even retains the Daugavet property.
* **Question 5.3.** There are examples with the property and examples without it. Theorem 4 gives a necessary and sufficient test on any generator. For generators with the Radon–Nikodým property, the answer is affirmative precisely on isometric ℓ₁ spaces. [Theorem 19](rs-hamad.tex) gives a Daugavet subspace of C[0,1] of finite codimension whose free lattice even fails octahedrality.
* **Question 5.4.** No. [Theorem 8](cube.tex) gives the exact common guarantee 7/4 on the cube. Four explicit tests suffice for the obstruction. [Lean](formal/Answer.lean) proves this counterexample, including simultaneous attainment for those tests, in the four-coordinate function model. The identification of the model and the lower bound for arbitrary test families are written arguments.

The bridge in Theorem 4 is to control a whole interval of functions by one absolute evaluation. Local changes of sign let us meet finite norm tests while staying arbitrarily near a prescribed element in the weak topology. An exact generator that works in every test forces translation of every parallelogram of a dual ball into one common face. That implies a one-dimensional ℓ₁ summand.

Two separate necessity proofs for the predual classification use [twelve rows](twelve.tex) and [five rows](isolated.tex). Other consequences include a [criteria for nonidentical and infinite blocks](blocks.tex), [classification on Lₚ](rs-lp-oct.tex), and [diameters of convex combinations](rs-diameter.tex) with [formulas without denting hypotheses](all-slices.tex). In particular for a uniformly convex generator, half the least diameter of convex combinations of slices equals the reciprocal of the least linear distortion into L₁.

These are proposed results for external scrutiny. The broad classifications are written mathematics. The finite checks support two explicit configurations. Originality and specialist assessment remain open.
