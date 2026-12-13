# 2047 independent referee: FINAL INTERNAL PASS

All n≥900, at most three occupied positive radii about one center, which may itself be selected. Two distinct realized lengths each have unordered multiplicity ≤n. Neither sharp onset, smaller three-circle orders, unrestricted planar sets, publication priority, formal verification nor external review are asserted.

astra-discovery-2130/relative-gap-1890/three_v1/ exact freeze:
- theorem.md dde83dcde2d29999cba9632d54bead23d2cfc3aa351797533162a6429a7a46dc
- verify.py 4633b8c9882178de7ec66b1e16206b99ca60a9e06776b614d4535e497e14aa84
- replay.txt 46d332b40bf3ff8c97f6e070734f35301c46a34bbf0d76c5c6e4715631717a00
- concatenation theorem/verify/replay 98fe9372c1a409c8c4ddab743053d634a5c5b855eca673204ebaa530311588b2

Cold python3 -IB verify.py | cmp - replay.txt succeeded. I independently examined both sector cases and the local short-rank transfer of 2037 §§1–4. For at most two occupied radii, the cited 2041 suffices; indeed 2037 consequence 1 already suffices at this order for two, and one circle with optional center is elementary.

## 1. Fixed labels and pin geometry

Normalize shortest length one. At a diameter direction ties would contradict maximality; projection gives ≤2n ordered diameter pairs, and the area packing gives D>2. A most populous circle has q≥(n−1)/3>2, hence R≥q/(2π)>47; this uses no circumference bound on a singleton of tiny radius. Within one positive shell the per-label incidence bound is two per site. Unless a mixed minimum exists or the selected center contributes to the shortest length, that label would also be rare.

For the two band cases, all pin/target radii lie in [r,r+3], r≥44. A moderate target cannot be collinear with the pin and origin: the difference is ≤3 and the sum ≥2r. Consequently equal distance on the same side forces different radii. Along the fixed d-circle the radial derivative has magnitude sin β. The absolute cosine bound is convex in d; its values at 6 and √2r are decreasing in r and at 44 strictly below .76. Thus integrating the inverse radial speed gives z<1.55Δ; equality z=Δ in the lower bound is possible and is not excluded.

To count lengths independently, project onto the chord line XY. Put w=(v²−u²)/(2z), X=(w−z/2,√g), Y=(w+z/2,√g), where g=u²−(w−z/2)². Then the possible pin coordinates are (w,±√h), h=p²−w². This gives exactly the two formal squared lengths z²/4+g+h±2√(gh) when g,h≥0, with coincident branches allowed. A rigid rotation, reflection or target swap changes neither list nor multiplicity bound. In particular the collinear-target case does not add choices.

## 2. Label counts and sectors

A signature implies D≥6, making all realized labels through 4.65 nonrare. The literal two-sided target arc bounds are <10 and <7 at 4.65 and 3.1 respectively. The own shell has the pin already, hence ≤8 and ≤6 other sites by the one-sided estimates; another shell supplies ≤10 and ≤7 total including a possible equal ray. Thus three active shells supply at most 14n and 10n unordered pairs, with no center contribution in these short ranges. Nonrare labels number ≤13 and ≤9 respectively, including strictness at an endpoint. Each z occurs in at most two radial pairs since the largest gap is ≥ twice the smallest and their speed intervals are disjoint. A second pair requires an adjacent gap ≤2, so repeated z is <3.1. Thus ≤22 signatures. For two active shells the off-band count h≤14 includes any center. No cross-band pair contributes; the inactive internal count ≤9h and active ≤9N give ≤8 labels and signatures.

For a nonexceptional moderate label all its pairs are active: inactive distances in the two-shell band case are <4 or >r−2>3r/4; the three-shell case excludes the three possible center distances. Degree sum >2n forces an active pin of degree ≥3, hence an equal pair on one side. The total distinct moderate labels are ≤2kS_*+k+1 even when D is moderate. At one fixed pin and on one chosen side, each pair of targets at a common moderate label uses a signature and one of two formal d values. Each radius permits only one target for that label there. Thus summing t_d−1 costs at most 2S_* additional targets, also for exceptional labels and triples.

At widths 5π/11 and π/5 the squared chord bound 9+2(r+3)²(1−cos θ) is strictly below the respective cutoff at 44 and remains so by scaling. A sector containing the rotation average may be started on its first occupied ray. Multiple sites on that ray cause no extra moderate labels and are included within <7 arc units from that ray on each target shell at short lengths. Including the pin costs ≤7k. At n=900 the forced integer populations are ≥205 vs ≤201 and ≥89 vs ≤65. Both contradictions strengthen with n.

## 3. Separated branches

Both gaps <2 imply r₁>43, hence a mixed minimum and an adjacent gap ≤1, giving total span <3 and r₁>44. Both gaps ≥2 require r₁=1 and a center. The inequality Σ(n_i−e_i)≤n₁−2≤4 holds because the center contributes n₁ pairs. On the most populous circle some point has two unit neighbors; their mutual length 2√(1−1/(4u²)) lies strictly in (1,2) and excludes both mixed and center occurrences. Equality of a separating gap to 2 is harmless.

With one gap ≥2 and r₁≥2, the two closer circles alone realize the global minimum with strict normalized ratio ≤1/2<2sin15°. In 2037 the cardinality 12 was needed for D>2m, not the local label in [m,2m). The two- and three-angle tests and the signed-slot test count solely against a+b=s without a center; singleton and two-point shells use actual gaps. The six-degree resonance forces two consecutive shortest outer gaps even without a cardinality assumption: strict 2g_A<Q≤a excludes a≤2 since the outer step is <30°. Its rational inequality and label test are the same as in 2037. If the isolated pair already has a rare shortest length no further assumption is needed. The remote circle adds at most its population, no cross-circle pair across the large gap or center pair has length <2, and the global D>2 was established separately.

If r₁<2 and g≥2, the two large circles fall in the second band. Otherwise r₂<4 leaves ≤40 off the outer shell. Distances not in [0,8] or [R−4,R+4] must be D or would be outer-only and rare. On each side the first interval has length <9 in arc coordinates and the second span <16 by the stated strict derivative bound. Counting both sides, the pin and the diameter gives ≤51 on the outer shell. This exhausts the radial cases.

Independent check.py SHA256 53328f3a7c3fe86585b43ea0ae39bd8240e1a3964ab13c55fc5e14c63a94ba17 uses exact quadratic comparisons on 18,507 projected tuples at base radii 44 and 97. It checked 1,600 moderate same-side options, including 29 two-root tuples and 90 repeated roots. The angular length bounds also follow from the lower sine inequalities in that check. Finite diagnostics are supplementary to the analytic proof.

Signed: independent mathematical audit lane, 2026-12-13 UTC.
