# Fathom proof batch 3461: Exact planar carries and all optimizers for sufficiently large bases

**Status:** internally audited by two independent mathematical reviews; both exact checker replays passed. No external peer review or formal verification is claimed.

For every sufficiently large integer base b, the maximum number of ordered carry-free sums among all planar digit choices is (21b^4 − b² + 8c_b)/36, with c_b = 0, b+1, or 1−b as b is 0, 1, or 2 modulo three. Every maximizer is a linear image of the oriented hexagonal digit system by an integer matrix invertible modulo b, and every such image maximizes. This is an eventual exact result for the [Diaconis–Shao–Soundararajan problem, §7](https://arxiv.org/pdf/1309.0434v1#page=13). It goes beyond the sharp asymptotic limit and asymptotic rigidity of 3455 and 3460. The checker proves the count of the canonical construction by a residue-polynomial argument; global maximality is analytic. No effective starting base is given, and no all-small-bases claim is made; b=3 already displays a distinction between the construction and another closed-hexagon choice.

- [Theorem and proof](../Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md)
- [Exact checker](../Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/check.js)
- [Independent cold audit](../Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/independent-audit.md)
- [Separate root audit](../Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/root-independent-audit.md)
- [Exact manifest](../Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/3461.sha256)
