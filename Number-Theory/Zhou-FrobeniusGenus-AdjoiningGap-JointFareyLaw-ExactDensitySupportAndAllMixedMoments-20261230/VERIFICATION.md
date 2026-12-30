# Verification

Two independent mathematical reconstructions checked the new Apéry coordinate sums and genus formula, the exact joint CDF discrepancy, both triangle Jacobians (including zero coefficient cases), finite support envelope, discrepancy density and boundary asymptotics, normalized mean, and the mixed-moment zeta-sum prescription. The source's actual L-shape proposition, monotone section argument and Tornheim evaluations were directly checked and are credited.

An exact independent finite diagnostic computes membership in the original and enlarged semigroups by integer dynamic programming, evaluates the resulting genus and Frobenius number directly, then checks the Farey formulas using rational arithmetic. Reproduce with:

```sh
python3 checker.py
```

The default range checks every coprime pair 2≤a<b≤30 and all 27,697 corresponding gaps. This is a sanity check; the proofs of the infinite theorems are analytic. No Lean or exhaustive proof of finite-field cases is claimed or required.

The existing repositories, live research registry, actual current primary source and targeted historical searches were checked for this specific joint-variation question. Source marginal Frobenius results are prior; the distinct genus and joint results are proved here.

Seven pages compiled twice without warnings and were visually inspected.

Artifact integrity:
    fb46e4ace75a423ae44bc6b9d60c23c3a6a5fef319a93c7bdb64ea9df305f8fb  manuscript.tex
    b1d1a930519a6d22600a0c45215c68f1244489969b192c50e21605d67214b2d8  manuscript.pdf
    c36b3c9df38093497bd3bf7525f7f74688bc0a3dbde7abb440a5b1644bc8cd8f  checker.py
    54ea59a14f28d08f5152356388e283bac2e6148e647c81d357a01f01fd75df58  checker.out
