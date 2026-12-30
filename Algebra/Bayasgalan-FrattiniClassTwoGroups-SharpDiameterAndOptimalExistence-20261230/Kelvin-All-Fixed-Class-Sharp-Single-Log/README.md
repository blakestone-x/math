# Sharp rank–order diameter bounds in every fixed Frattini class

For every fixed prime p and integer c, write L=log_p |G| and d=d(G), the minimum generator number. Every finite p-group with lower exponent-p central series P_(c+1)=1 satisfies

**diam(G) ≤ C_(p,c) [d + L/log(2+L/d)].**

The maximum is of exactly this order, up to constants depending only on p and c, for **every feasible pair (d,L)**. The statement concerns the worst generating-set diameter and a maximum over groups of given parameters; it does not say that every such group attains the lower bound.

The proof replaces an iterated-logarithm loss by induction on arbitrary projected layer targets. A single projection on a direct power jointly lifts all dictionary arguments, with the sum of their coordinate word lengths controlled by its target rank. Greedy rank tiers and the previously proved arbitrary rectangular bilinear synthesis bound complete the induction. Matching examples use products of relatively free groups whose order is refined exactly by a normal-kernel chain. The construction requires only coarse free order growth, proved using truncated tensor algebras.

It also gives the same single-log upper bound for all finite nilpotent groups of fixed nilpotency class and exponent dividing a fixed integer; the exact sublogarithmic criterion is d/log|G|→0. No matching lower is claimed under the additional fixed-exponent restriction.

This is a same-source generalization of [Bayasgalan, arXiv:2612.47020v1](https://arxiv.org/html/2612.47020v1), whose §4 density question is specifically class two; the preceding class-two exact threshold and arbitrary rectangular synthesis lemma are in [the earlier immutable manuscript](https://github.com/blakestone-x/math/tree/0c980854402f0492bbe5cc580eb2970cf56f911a/Algebra/Bayasgalan-FrattiniClassTwoGroups-SharpDiameterAndOptimalExistence-20261230/Kelvin-Full-Uniform-Threshold). The [earlier fixed-class iterated-log estimate](https://github.com/blakestone-x/math/tree/899fd143503d8536718f013d8b173268293ad4aa/Algebra/Bayasgalan-FrattiniClassTwoGroups-SharpDiameterAndOptimalExistence-20261230/Kelvin-All-Fixed-Class-Uniform-Threshold) is superseded quantitatively here.

- [Compiled proof](manuscript.pdf) · [Manuscript source](manuscript.tex)
- [Verification and scope](VERIFICATION.md)

The upper theorem has three independent internal analytic audits; the matching lower has two. All passed. The manuscript is analytic, with no new finite computational claim. External expert review and priority remain provisional.
