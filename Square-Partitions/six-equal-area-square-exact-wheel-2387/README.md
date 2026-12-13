# The minimum perimeter for six equal areas in a square

Counting each internal divider once and not counting the outside boundary, the unit-square minimum satisfies

```
2.939946251606914297 < L₆ < 2.939946251606914298.
```

The minimizing partition is unique up to rotations or reflections of the square, relabeling, and changes on sets of area zero. It is a reflection-symmetric pentagonal wheel. The [proof](theorem.md) characterizes the exact minimum as the sum of the ten length coordinates of a rigorously isolated root; the displayed decimal interval is not a closed-form expression.

The unrestricted corollary uses the [prior all-minimizer topology and pressure proof](../six-equal-area-square-minimizer-topology-2383/penalty.md). The [independent audit](audit.md) reconstructs the rational and interval verification with separate code and checks the actual embedding and exact areas. The Cox–Flikkema wheel was the prior numerical candidate, not an input to the lower bound.

This readable release includes the proof, audit, checker source, expected outputs and a [checksum manifest](FROZEN-SHA256SUMS). The complete replay data, including the polygon and dual-certificate JSON files, is not attached. The author and independent replays both passed on the frozen inputs. No external peer review or priority claim is made.
