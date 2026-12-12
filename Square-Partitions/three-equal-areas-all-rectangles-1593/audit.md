# Independent internal audit: the Y–strip transition, 2026-12-12

**Verdict: PASS for the stated scope.** This is an internal adversarial
mathematical review, not external peer review, a proof-assistant check or a
claim of publication priority. The proof was reconstructed independently of
the scalar-checking program; the program cannot certify the geometric steps.

Reviewed SHA-256 digests:

    theorem.md  7e82af095645ae82eca70ef7c20ab6b00b557fd97f575dd72dc322b8a79bc3f9
    check.py    84a6c26aa5c07743ea723c8853f3525c9f11c65301d33111659f64df7a8705b3
    replay.txt  257171e90ce2db510eb31d36a12a36be10758331f690a01f6c925c64f7b60b2e

## Scope and endpoints

All measurable partitions modulo null sets of an open 1 by H rectangle,
H ≥ 1, with three positive prescribed areas summing to H; relative
Euclidean interfaces counted once. For m the smallest area, m ≥ 1/π,
put C = π/6 + √3/4, a₀ = 1 − C/2 and a = min(m,a₀).
The lower bound M = 2a + C is attained by strips when m ≥ a₀, and by
the Y when two areas are exactly a. These tests are inclusive and
independent. They give the complete minimizing list when nonempty, up to
isometries and compatible labels. If m < a₀ occurs only once, the bound
is strict and the minimum is not determined here. Nothing is claimed for
m < 1/π. For equal thirds m = H/3, so both families occur precisely at
H = 3a₀; the minimum for all H ≥ 1 is min(2, 2H/3 + C).
The stability constant is for fixed data and the distance is to the whole
minimizing list. The power, not the constant, is sharp.

## Tests of the proof

1. **Boundary incidence and crossings.** For finite graphs a face meets a
   wall when incident to an interval of positive length. A path between
   two such intervals can be taken inside the face except for its endpoints.
   A crosscut separates the rectangle. Two disjoint crosscuts joining the
   same walls preserve endpoint order; they need not be graphs. An
   uncrossed face can be reflected in at most two adjacent walls, with
   the copies disjoint in their interiors. The planar inequality yields
   the three stated perimeter bounds. After binary merging, each original
   trivalent junction has zero or two separating edges, so the same
   argument applies to components of either color. For a crossing face
   with complement of area ≥ 1/π, use the *proof* of (1): either the
   complement is uncrossed and costs ≥ 1, or both colors cross and
   projection costs ≥ 1. The displayed minimum in (1) alone would not
   imply this for a very small crossing face.

2. **Lens and two crossings.** At a generic abscissa, choose consecutive
   intersections belonging to different paths. Their intervening open
   segment is in the middle band: neither exterior component has both
   paths on its boundary. Off the projections of the middle third-label
   faces the segment must cross an interface of the first two labels.
   Its cost is disjoint from all the third-label edges, even when the
   paths fold back. A middle third-label face avoids the two parallel
   walls and cannot touch both end walls in intervals. Placing any free
   wall at x = 0 kills its flux for the vector field (λx,0).
   Almost every slice in the interval of projection has two or more
   charged boundary points. With λw = √3/2 the integrated vertical
   weight is at least w(1/2 + 2π/(3√3)). After subtracting w, its
   coefficient times √3/2 is π/3 − √3/4. AM–GM gives exactly (2);
   exterior faces cost at least as much per square root of area. The
   argument requires no assumption that a face or path is vertically
   monotone, simply connected or convex.

3. **Disconnected labels and topology.** The excess budget is valid
   also if no label crosses, since s ≥ 1. Two crossing faces in a
   single label would consume at least one unit of excess. For each
   uncrossed label, a largest face of area ≤ a/2, or a satellite total
   ≥ a/2 after the largest face exceeds a/2, costs at least √2 s.
   Trimming to a common total D uses monotonicity, then concavity and
   f(0) = 0 give Σ f(dᵢ) ≥ f(D). The crossing-label excess dominates
   this same bound at its trimmed value. Each connected satellite group
   has positive edge contact with a core. Distinct groups share no
   edges. Relabeling the entire group to a maximizing core erases at
   least one third of its charged outer boundary, makes each chamber
   edge-connected, adds no edges and changes summed label discrepancy
   by at most 2δ. A surviving cycle would isolate an off-wall chamber.
   After adjoining the boundary, Euler's formula gives Σ(k−1) = 2
   over tree components with k tips. Two disjoint cuts, including
   nested ones, isolate two different end chambers. In the remaining
   Y case repeated walls imply a cornerless interval. The scalar
   exclusions cover each of these alternatives and also the possibility
   that repair changes the crossing class.

4. **Calibration and scaling.** From both terminal perimeter inequalities
   one obtains (l_U+l_V)/2 ≤ (L′−t)/W. Horizontal variation then gives
   u_max ≤ .87−d₀ and w_max ≤ .87+d₀. The product on the left is at most
   (1+2d₀)(.87−d₀) ≤ 1.37²/2 < .94; the scaled trunk satisfies
   γl_T ≤ 1. Thus backtracking does not invalidate any field. Integration
   by parts on the side arms contributes −α∫u dv and −β∫(1−u) dv on
   the trunk. Its horizontal contribution is −γxy+γ∫u dv. The coefficient
   γ = α−β cancels the variable integral and β+γx = 1−2kd₀. The Q*
   comparison arguments are ≤ 1/2, with changes ≤ ε/2; the derivative
   bound on [0,.501] controls both terms with factor x²+(1−x)² ≤ 1.
   Concavity in the squared argument gives the stated J bound, also
   at γ = 0 and γy = 1. Restoring scale gives the orientation penalty
   (W−1)(C−2a/W), strictly positive when W = H > 1, and the repair
   surplus ≥ (√π/3 − 1.5√.11)√δ > .09√δ for δ > 0.

5. **Stability and limiting degeneracies.** With three crossings, a
   vertical traversal from one horizontal wall to the other meets the
   selected paths in their endpoint order as a subsequence, by successive
   separation. Exactly two cuts force this order for the three labels.
   The horizontal projection excess is ≤ ε, the total absolute vertical
   variation ≤ √(4ε+ε²). The vertical projection of all intervening edges
   contains the ordinates on which two generic slices change labels;
   this proves the oscillation estimate. In the Y case (4) forces δ =
   O(ε²), fixes the terminal areas and excludes the wrong orientation.
   If x → 0, J forces y → 0, the strictly positive horizontal left field
   forces l_U → 0, and the nonnegative vertical trunk field forces every
   trunk ordinate to be ≤ y+O(√ε). Its vertical component therefore
   tends uniformly to one and l_T → 0, contradicting the terminal
   perimeter bound. Near x = 1/2, −g′(u) ≥ u/3 yields Q* ≥ d₀²/4.
   The side-arm first integrals have bounded gradients in this regime;
   the tangent defects give O(√ε) uniform arclength control. The area
   integral fixes y using an antiderivative even with backtracking.
   Winding numbers are preserved off the O(√ε) tube around the fixed
   closed chamber boundaries. The argument passes to either family
   at the transition. A single sinusoidal normal perturbation has zero
   signed area, summed distance 4b|η|/π and excess ≤ π²η²/b, precluding
   smaller exponents.

6. **Density and boundary perimeter.** [Braides, Conti and Garroni,
   *Density of polyhedral partitions*](https://arxiv.org/pdf/2105.14530),
   Theorem 2.1 and Corollaries 2.4–2.5, apply to the bounded Lipschitz
   rectangle. Take distinct finite labels and the constant interfacial
   weight 1. Local L¹ convergence is global by boundedness and exhaustion.
   Donor squares at disjoint interior density points allow exact transfers
   by continuity; for any fixed small side the available mass eventually
   exceeds the vanishing demand, hence the chosen sides tend to zero.
   Sector-preserving trivalent trees and ordered wall-tip separation
   cost arbitrarily little for each fixed finite graph. At a corner,
   ordered chords from the entrance points of a small quarter disk to
   points on its two sides suffice. Deleting equal-label edges leaves
   no one-valent interior vertex. Tree flows of the residual errors
   fit in reserved straight-edge neighborhoods by taking the preceding
   changes sufficiently small. No uniform lower bound on the size of
   those neighborhoods is needed. Lower semicontinuity yields length
   convergence and the finite-family distance is continuous. The planar
   perimeter identity also follows without assuming traces: extend the
   sets by zero. Lower semicontinuity along polygonal approximants gives
   ΣP(Eᵢ;ℝ²) ≤ 2L + P(R); on ∂R the variation of the sum of their
   distributional derivatives is P(R), giving the reverse inequality
   by the triangle inequality in addition to the interior 2L.

## Exact scalar audit

Cold execution by Python 3 with isolated imports and assertions enabled
reproduced replay.txt byte for byte. The independent check in
independent.py does not import the submitted checker. It bounds π by
the alternating sums for π/4 = arctan(1/2)+arctan(1/3), uses directed
integer bisection for roots and substitutes lower bounds into the
simplified guard differences. Each difference is concave on each
parameter rectangle (including min(1,t)); evaluation at all eight
corners suffices. The respective lower bounds rounded down in millionths
are 10430, 90712, 5338, 90000, 132107, 280215, 90712, 7266.
These checks do not replace the geometric argument.

## Literature checks and limits of the novelty assessment

- Dania El-Khechen, [*Decomposing and packing polygons*](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=111),
  Concordia University PhD thesis, April 2009, §§5.2–5.3. Figure 44
  reports the square three-way numerical value 1.623278;
  [Figure 45](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=112)
  shows two straight cuts of total length 2 for the 1 by 2 rectangle.
  The experiments do not prove the arbitrary-competitor lower bound.
- Michel Lafond, [« Le plus court chemin »](https://bibnum.publimath.fr/IDI/IDI10022.pdf#page=26),
  *Feuille de Vigne* 115 (March 2010), Figure 7 and accompanying text:
  the square arc calculation explicitly stops short of global minimality.
  Zhao Hui Du's [OEIS A307234, revision 75](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A307/A307234.seq)
  records the value and labels its square interpretation as a claim.
- [Altshuler and Bruckstein](https://arxiv.org/abs/1011.5920) address
  the single-set free-perimeter profile. [Cañete and Ritoré](https://arxiv.org/abs/math/0307207)
  address the disk. [Corneli et al.](https://arxiv.org/pdf/math/0308262),
  Thm. 6.1, Cors. 6.3 and 6.5 and Remark 6.6, treat tori, infinite
  cylinders and strips, and discuss finite cylinders. A doubly reflected
  rectangle in the 2 by 2H torus would see a three-band competitor of
  length 6, so unrestricted torus minimality alone can yield at most
  6/4 = 1.5 for this route. The planar lens results of
  [Alama–Bronsard–Vriend](https://arxiv.org/abs/2307.12200),
  [Bonacini–Cristoferi–Topaloglu](https://arxiv.org/abs/2407.21677) and
  [Benitez](https://arxiv.org/abs/2604.03510) concern other settings.
  None of these classifications is required by the proof.
- The repository's square three-label proofs and four-label near-square
  analysis are antecedents, not fresh claims here. I did not find the
  unrestricted finite-rectangle transition in this search. This is not
  proof of novelty or exclusion of equivalent unpublished work.
