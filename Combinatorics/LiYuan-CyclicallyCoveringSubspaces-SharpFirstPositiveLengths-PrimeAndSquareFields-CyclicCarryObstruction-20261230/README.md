# First positive cyclic-covering lengths over prime and square fields

For every odd prime p, prove h_p(n)=0 for all n < 2(p+1). Together with the previously established positive boundary for primes p = 3 mod 4, this determines the first positive length exactly for half the odd primes. The full boundary value is recovered by an elementary argument.

The proof introduces a cyclic base-q carry test for a homogeneous product of trace linear forms. It forces every positive length n < 2(q+1) over any odd prime-power field q=p^f to satisfy q+1 <= n <= 2q-1, n = 1 mod p, and gcd(n,q-1)=1.

A geometric companion proves the universal first-positive lower bound q+sqrt(q)+1 for odd fields. For all odd square fields q=s² the threshold is attained iff s is not 1 mod 3, using a cyclic Baer subgeometry. Classical Bruen blocking-set bounds, the established trace criterion, Cameron–Ellis–Raynaud orbit constructions, and Li–Yuan's prior boundary results are explicitly credited.

See manuscript.pdf / manuscript.tex for proof, check.py / check-output.txt for a finite exact arithmetic diagnostic, and VERIFICATION.md for scope and source checks.

[Lean: finite cyclic carry normalization and coefficient arithmetic](Lean/CyclicCarry/README.md).
