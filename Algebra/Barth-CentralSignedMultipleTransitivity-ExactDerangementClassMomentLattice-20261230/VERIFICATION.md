# Verification

Two independent mathematical reconstructions checked the class-count and odd-degree parity constraints, all local prime cases of the generating lattice, localization-to-integer descent, the two source vectors and the central signed-system consequence.

The supplementary Python script enumerates derangement cycle types, computes class sizes, and reconstructs the exact two-coordinate lattice by Euclidean integer transformations. It independently checks both source vectors. The range n=2,...,40 contains 37,337 classes. A separate replay reproduced the output byte for byte.

```sh
python3 check.py
```

Source comparison: Barth arXiv:1602.05164 Section 6 gives the specified central modules and numerical evidence; the earlier repository paper explicitly leaves those modules outside its unrestricted result. The related integral Schur–Weyl theorem of Bowman–Doty–Martin (DOI 10.5802/alco.214) and Doty (arXiv:2109.00107) is acknowledged. The targeted current and historical searches found no matching central class-moment lattice proof. This is a statement of the checked search scope, not a universal priority certificate.
