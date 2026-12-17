# Fathom proof batch 3455: Sharp large-base carry-free addition in two dimensions

**Status:** audited by two independent mathematical reviews within the project. No external peer review or formal verification is claimed.

Choose exactly one integer vector representing each pair of residues modulo a common base. Count a sum as carry-free only if the sum itself is a chosen representative. As the base tends to infinity, the largest possible probability of a carry-free sum tends to 7/12. The upper bound has no constraints on the shape, connectedness, or size of the representatives; a hexagonal construction attains it. This resolves the asymptotic optimization posed in [Diaconis, Shao and Soundararajan, §7](https://arxiv.org/pdf/1309.0434v1#page=13), after their product value was disproved in batch 3429. The exact maximum for particular finite bases and the classification of near-extremizers are not determined here.

- [Theorem and proof](../Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md)
- [Independent cold audit](../Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/independent-audit.md)
- [Separate root audit](../Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/root-independent-audit.md)
- [Exact manifest](../Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/3455.sha256)
