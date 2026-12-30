# Strong metric dimension: sharp bipartite diameter and vertex/bit kernels

Two historical questions from DasGupta–Mobasheri (2017), arXiv:1408.1390v2 §3:

- **Q1:** Exact polynomial algorithm on bipartite graphs of diameter at most three, via false-twin classes and a bipartite minimum vertex cover. At diameter four, an independent exact reduction gives hardness even at radius two without twins, with approximation factors transferred from Vertex Cover up to any prescribed small loss. Broad diameter-four hardness was already stated in the source; the new proof addresses its subdivision shortcut without claiming the hardness result itself false.
- **Q3:** A linear-vertex kernel for target solution size k, even `2k−c log₂ k` vertices for each fixed c and sufficiently large k, using a compact diameter-two realization and known VC kernels. An `O(k²)`-bit encoding is possible, but `O(k^{2−ε})`-bit compressions are excluded conditionally by the Dell–van Melkebeek communication lower bound, even for diameter-two inputs.

No ordinary Metric Dimension result or new unconditional factor-two hardness is claimed. See `manuscript.pdf`, `VERIFICATION.md` and `python verify.py`.
