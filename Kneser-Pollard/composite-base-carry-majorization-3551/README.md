# Exact modular carry bounds in composite bases

Balanced digits minimize the chance of a nonzero carry in Alon’s cyclic model for every odd base, not just odd primes, and for every number of addends. More generally, the best chance to land in any chosen number of carry values is given exactly by a convolution of intervals when input and output alphabets can be chosen separately. The CRT companion covers every cyclic modulus divisible by the base, including cases where some prime components contribute no carries.

[Main theorem and proof](theorem.md) · [All cyclic moduli](arbitrary-moduli.md) · [Integer corollary and prior credit](integer-corollary.md) · [Independent audit](independent-audit.md) · [Companion audit](companion-audit.md)

The key step uses the repository’s [all-threshold Pollard theorem](https://github.com/blakestone-x/math/blob/9514fde985e107835b2e83d73b553347a9a2be4d/Kneser-Pollard/all-thresholds-3381/theorem.md) as a proof dependency: a digital transversal is too far from a periodic completion to permit a Pollard deficit. The exact modular statement is different from the previously known integer two-addend bound. No same-alphabet optimizer is asserted for general even bases with more than two addends. Internally audited, not externally peer reviewed. Run `sha256sum -c 3551.sha256` to verify the exact packet.
