# Erdős–Pach #132: exclusion of the saturated seven-edge, three-chord-component branch

**Theorem.** Let a putative 17-point counterexample to Erdős–Pach #132 have one nontrivial diameter component, a tree with seven diameter edges. Among second-largest-distance pairs whose two endpoints are diameter-isolated, the graph has **at most two nonempty components**. In particular the saturated three-component branch cannot occur.

This is a scoped exclusion. It does not rule out a single seven-edge diameter tree with zero, one, or two such components, a different diameter tree, or a general counterexample to #132.

## Proof chain

1. [Saturation and chord structure (803)](../altman-isolated-chords-803.md) give $c\le3$; at equality the components are the three individual chords and the two banks each have four active endpoints.
2. [Fourteen-hull necessity (817)](../saturated-hull-817/proof.md) excludes every fifteenth-point insertion; all fourteen cyclic hull slots are therefore fixed.
3. [Mirror reduction (818)](../saturated-three-spoke-symmetry-818.md) forces symmetric placement about the middle spoke, with two positive bank parameters $a,b$. The far mixed distance is globally fourth largest.
4. [Seven-distinct palette (818)](../three-spoke-seven-818/proof.md) rejects all 941 parameter boxes without repeated anchor lengths.
5. [Asymmetric repeated palette](asymmetric/proof.md) excludes all $a\ne b$ still allowed by step 4. The three exact-six curves require 2,130 interval cells. The 15 pairwise resultant tests for multiple coincidences leave only three legal five-label boxes, whose candidate graphs have no edges.
6. [Equal-bank closure](symmetric/proof.md) eliminates the two extra-collision endpoints analytically. The remaining interval has five known lengths and two shared unknowns. The small-scale solver uses an equilateral-triangle obstruction as a certified stronger rank gap; across six rank orders it rejects 3,518 cells. The upper solver rejects 3,105 cells. No cell remains unresolved.

All the interval filters are necessary conditions: sites are represented by enclosing boxes and pair tests allow every consistent shared unknown, with outward-enclosed arithmetic. Rejected cliques rule out the exact geometry. The interval certificate does not assume that individual relaxed candidates correspond to any actual plane configuration.

## Replay

Run from this directory with Node.js and Python 3 (SymPy for the resultants). Every recorded output was independently reproduced before publication.

```sh
set -eu
python3 ../saturated-hull-817/verify.py | diff - ../saturated-hull-817/replay.txt
python3 ../verify-three-spoke-caps-818.py
node ../three-spoke-seven-818/verify.cjs | diff - ../three-spoke-seven-818/replay.txt
node asymmetric/verify_six.cjs | diff - asymmetric/six-replay.txt
python3 asymmetric/verify_joint.py | diff - asymmetric/joint-replay.txt
node symmetric/verify_lower.cjs | diff - symmetric/lower-replay.txt
node symmetric/verify_upper.cjs | diff - symmetric/upper-replay.txt
```
