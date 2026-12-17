# How two equal chambers can share constant-length fibers in the cubic torus

[The theorem](theorem.md) gives the exact minimum and all equality geometries when the total occupied length is constant along one coordinate direction. At the crossover, a double slab and a two-ramp exchange geometry tie. Below the crossover only the ramp geometry minimizes in this class; above it only the double slab does.

A second theorem is a test for variable occupied lengths near the slab crossover. An interleaving competitor that beats the models must have genuinely low or completely filled fibers in every axis direction. The theorem does **not** rule out such competitors and does not settle the unrestricted phase diagram from [Corneli et al.](https://arxiv.org/abs/math/0208120).

Run `python verify.py` with NumPy and assertions enabled. [Original transcript](replay.txt); [root audit](root-audit.md); [independent mathematical and computational audit](independent-audit.md). Both full rectangular checks are deterministic and use integer-verified bounds.
