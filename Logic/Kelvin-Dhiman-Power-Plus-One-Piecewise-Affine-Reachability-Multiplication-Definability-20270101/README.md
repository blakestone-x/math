# Multiplication from reachability for power-plus-one maps

For fixed integers (dge2,tge1,cge1) with (gcd(c,d)=1), the map divides by (d) on multiples of (d) and otherwise sends (n) to ((d^t+1)n+c). Its reachability relation and addition first-order define multiplication; its complete first-order theory is effectively many-one equivalent to true arithmetic.

The proof extends Dhiman's canonical Collatz result using tagged transient division cores, exact (t)-division seed interleavings, modular collision exclusion, and local forced transience to recover powers of (d^t+1). The coprime additive constant is handled by an invariant scaling. The canonical (d=2,t=1,c=1) case is explicitly prior. This is not a proof of the Collatz conjecture, independence of any specific sentence, or undecidability of reachability considered as a binary relation.

Primary: [Dhiman arXiv:2612.47247v1](https://arxiv.org/abs/2612.47247v1), §§4–8 and 9.2; related [Dhiman–Pandey arXiv:2602.06066v2](https://arxiv.org/abs/2602.06066v2), §6/Theorem 7.1, is nonautomaticity for an accelerated parity family. Classical Bès and later explicit powers formulation are credited.

`paper.tex` contains the proof. `check.py` and `out.txt` are bounded exact arithmetic diagnostics. See `VERIFICATION.md`.

Additional theorem (dual independent audit): reachability of every positive odd-coefficient accelerated or unaccelerated parity map is nondefinable in Büchi arithmetic of every base multiplicatively independent of 2, including the multiplier q. More generally the corresponding divide-d unaccelerated map has this nondefinability for independent bases whenever the multiplier has a prime factor not dividing d. This removes the restricted sum-of-coefficients hypothesis in Dhiman–Pandey (2026), §8.2, by an exact tagged p-adic core argument and Cobham's theorem. It makes no complete-theory classification for arbitrary parameters and does not exclude the division base itself.
