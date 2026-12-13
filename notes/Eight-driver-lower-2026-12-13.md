# Five certified shells require at least eight real coordinates

The internally reviewed theorem and three independent exact replays in
[`stochastic-wall-transport/sharp/driver-support/eight-driver-lower`](../stochastic-wall-transport/sharp/driver-support/eight-driver-lower/README.md)
prove that pointwise orthonormal real eigenmaps on the five squared shells

\[
32,33,441,2466,2467
\]

of `T^3` require target dimension `M>=8`, with no restriction on Fourier
support size.  This strengthens the previous unrestricted `M>=7` theorem.
Ten coordinates suffice by using five separate cosine--sine planes;
existence in eight or nine coordinates remains open.

The proof uses a codimension-two Laurent-polynomial completion, parity on
the torus, exact midpoint and cross-sum exclusions, and a nondegenerate
four-coefficient Gram block.  A clean-room reconstruction and a fresh
hostile objection review both passed, along with three standard-library
full-shell computations.  The work is ready for specialist review but has
not been externally peer reviewed or proof-assistant checked.
