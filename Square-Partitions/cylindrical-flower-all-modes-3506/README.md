# Which cylindrical bubble flowers go unstable first?

[The theorem](theorem.md) classifies the first infinitesimal instability of a regular one-ring cylindrical flower with any number of petals, including odd rings. The planar test depends only on the central pressure. The vertical test reduces to two possible winners: the central oscillation or the highest cyclic mode that actually fits the ring.

At the exact seven-petal buckling volumes, with petal volume one, the first vertical height lies between 1.628107 and 1.628109. [The 2002 Brakke–Morgan table](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6) lists 1.62029; an alternating mode would yield that number to printed precision but is not admissible in a seven-petal ring. The agreement does not prove which calculation produced the table. At buckling, odd and even heights approach the same limiting height from opposite sides.

Run `python3 -B check.py` to reproduce the exact rational seven-petal brackets, or read the [transcript](replay.txt). The [root audit](root-audit.md) and [independent audit](independent-audit.md) check the general analysis. This is a second-variation result, not nonlinear stability at a neutral mode, a classification of all foam equilibria, or external peer review.
