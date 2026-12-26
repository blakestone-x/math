# Actual good-prime weighted Dyck periodicity theorem in Lean

Independent fresh build of exact module and standalone importer, EXIT0. 34 standard-only axiom reports; no sorry, admit or custom axiom. For integer parameters A,a,C and prime p, h>0, if p does not divide A or p divides C(a+C), the actual full weighted Dyck coefficient sequence is eventually periodic modulo p^h. This includes zero numerator via coprimality, prime-divisible step selection, exact cutoff, finite transfer-matrix identity and finite-state modular periodicity.

This formalizes the good-prime sufficiency mechanism of the Martin–Kearney proof. The original Riccati/continued-fraction identity, the bad-prime converse, trace/moments and general automata are separately proved in prose, not formalized here.

[Proof](ModularDyckGoodPrime.lean) · [Check](Check.lean) · [Pinned build](build.sh) · [Root replay](root-build.txt) · [Checksums](SHA256SUMS) · [Parent prose theorem](../../Discrete-Mathematics/Martin-Kearney-SelfConvolutive-Recurrence-Exact-Trace-Moments-Modular-Automata-20261226/README.md).

Set MODULAR_DYCK_GOOD_PRIME_DEPS to pinned compiled Lean packages and LEAN_BIN to Lean 4.30.0-rc1.
