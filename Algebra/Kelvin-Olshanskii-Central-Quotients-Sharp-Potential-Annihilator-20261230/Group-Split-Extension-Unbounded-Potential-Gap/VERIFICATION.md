# Verification

## Analytical review

Two independent nonauthor mathematical reviews were completed on December 30, 2026: a root-level analytical referee and a separate cold referee. They reconstructed the group law and inverse, normal/minimal-normal subgroup argument, action on N and split identification, upper word-map coefficient count, and lower character separation. The universal square and refined effective-action product upper bounds were separately reconstructed by both referees: named-generator presentations of F_Q(n), N-valued kernel, operator functions on T^n witnessed by restricted ordinary words on D, and product of normal closures. The sharper factor inequality uses Q,D nontrivial; trivial cases give equality. The stronger logarithmic growth order for G was independently checked, including isolation of every unordered pair of input indices and the nonzero factor q² in F_p. The scalar affine split growth uses the corresponding single-index isolation argument, also independently checked by both. These reviews do not constitute external peer review or a formal proof-assistant certificate.

The source's definition of potential and exact Question 5 were checked against the latest available arXiv:2606.04577v3, §5. The earlier parent paper expressly does not assert the answer for arbitrary abelian normal subgroups of finite groups. The general root/ratio limit theorem in Xue–Yang–Yao arXiv:2612.13383v1 is credited, not claimed here. The proof does not depend on that theorem; only the interpretation of top polynomial degrees uses it.

## Independent exact diagnostic

A separate Python 3 standard-library checker was actually executed by the cold referee on these six fixtures:

- (p,q,n)=(3,2,3),(3,2,4),(7,3,3),(7,3,4),(5,4,3),(11,5,3).

The checker evaluates actual group tuples and ordinary commutator words. It tests target character values and off-target identities for each unordered pair and every pure-scalar input pattern in the fixtures, and verifies character orthogonality. It passed:

- 43,836 target exponent evaluations;
- 210,378 off-target identity evaluations;
- 744 pair-character basis labels.

Raw checker SHA-256: `fdc723e6e8fdd578fb2678e5441c31236f8d9efc304b6805476f13fc0e563f94`.

Run `python3 character-checker.py` to reproduce these finite checks. The fixtures include a composite q=4. No claim that finite checking establishes the arbitrary-parameter theorem is made; the proof is analytic.

## Prior-art scope

The source's central and split questions are distinct. The existing parent manuscript answers the group central-quotient question and gives a nonassociative-ring counterexample to splitting. The present group construction is not a central-subgroup counterexample. Targeted current and older literature and repository searches, with a separate full historical overlap screen of 51 research-register/archive records, did not reveal the same group counterexample. The earlier named-generator presentation lemma is credited and restated. Absolute priority is not asserted. Earlier related scalar, dihedral and group-variety results are credited in the manuscript and README.
