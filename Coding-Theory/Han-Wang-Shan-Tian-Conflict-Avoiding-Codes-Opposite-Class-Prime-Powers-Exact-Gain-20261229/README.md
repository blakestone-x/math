# Exact gain for opposite-class prime-power conflict-avoiding codes

[Four-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

Let the reduced odd length for weight-three conflict-avoiding codes be N=p^r q^s with distinct opposite-sign-class primes p,q, each odd-orbit contribution ω in {1,3}, and each repeated retained prime non-Wieferich. Then the exact optimum gain over equi-difference codes is

M(L)−Mᵉ(L) = r·1_{ωp=3} + s·1_{ωq=3}.

In particular gain is zero for two unit-contribution opposite-class primes at arbitrary exponents. The computation-free upper bound uses an XOR-subadditive parity norm on the rectangular valuation grid, and attainment uses known prime witnesses and their prime-power lifts. This extends the composite family obstruction in [the complete five-odd-orbit classification](../Han-Wang-Shan-Tian-Conflict-Avoiding-Codes-Five-Odd-Doubling-Orbits-20261229/README.md) to arbitrary exponents and mixed one/three contributions.

Fu–Lo–Shum Theorem8 already supplies the single-prime formula and lifting, explicitly credited. The new scope is exact mixed-prime upper and matching lower; no first prime-power lift, all-primes or arbitrary contributions claim. Two independent hard audits, priority provisional, AI-assisted.

[Lean-checked arbitrary-grid parity norm and repeated-minimum L-mask obstruction](lean/README.md): 22 local declarations and independent importer replay; source prime/orbit and construction arguments remain prose.
