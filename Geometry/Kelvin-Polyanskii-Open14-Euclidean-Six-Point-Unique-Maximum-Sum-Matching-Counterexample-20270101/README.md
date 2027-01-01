# Six-point Euclidean counterexample to maximum-sum Tverberg matching

Negative answer to Pirahmad–Polyanskii–Vasilevskii Problem 19 ([arXiv:2108.09795v3](https://arxiv.org/pdf/2108.09795v3)) and Polyanskii's [Open Problem 14](https://arxiv.org/html/2506.13451v1). Six explicit distinct points in ordinary three-dimensional Euclidean space have a **unique** maximum-sum uncolored perfect matching whose three closed diametral balls have empty common intersection. Both dimension and number of points are minimal, by the prior planar theorem and pairwise exchange.

The proof compares all matchings via exact rational Taylor bounds, then uses a strictly positive weighted sum of the three quadratic ball inequalities. The separate exact integer-surd checker compares all 15 matchings and verifies the positive certificate.

This is not a counterexample to existence of a nonmaximizing Tverberg matching; that existence assertion in Euclidean spaces is prior and remains true. The known planar and bichromatic statements are expressly distinguished. Build paper.tex with pdflatex twice and run checker.js with Node.js. No external acceptance claim.

