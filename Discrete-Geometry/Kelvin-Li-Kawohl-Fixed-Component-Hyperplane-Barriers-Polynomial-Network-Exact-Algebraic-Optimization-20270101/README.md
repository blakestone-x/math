# Exact bounded-component opaque barriers: polynomial network certificates

Inspired by Zehua Li's [arXiv:2612.50654v1](https://arxiv.org/abs/2612.50654v1), whose Section 10 asks about a fourth component and larger finite component caps for the interior square barrier.

For any full-dimensional convex polytope in dimension d, with n vertices and component cap k, both the interior and unrestricted-location hyperplane barrier problems have exact minimizing straight-edge networks. The polynomial-size graphic reduction works even for initially nonclosed finite-length barriers.

Define A_d(m)=Σ_{r=0}^d binom(m−1,r). The number of original tree vertex slots and segments needed is at most twice the following mark bounds:

- Interior: n+k+(d+2)(A_d(k)−1).
- Exterior: k+(d+2)A_d(k+n).

The bounds are polynomial for fixed dimension, quadratic in the plane. The proof compresses hull-intersection witnesses across partitions to d+2 total points, then retains only strictly separable dichotomies of anchors (and target vertices in the exterior case). The network replacement never increases summed length; overlapping or merging trees are allowed.

For algebraic input vertices, the exact minimum is effectively real algebraic and an algebraic minimizing network can be constructed. Explicit adaptive normal tests reduce opacity to polynomially many candidate directions and endpoint/midpoint comparisons. With fixed d and unary k, rational-coordinate threshold decision belongs to the existential theory of the reals.

No efficient algorithm, hardness theorem, computed k=4 square value, or solution of the unrestricted component-count conjecture is claimed. Fixed-cap existence, earlier finite audit optimization and computability, linear-separation counting, and geometric tools are credited.

Build: pdflatex twice or latexmk -pdf.

