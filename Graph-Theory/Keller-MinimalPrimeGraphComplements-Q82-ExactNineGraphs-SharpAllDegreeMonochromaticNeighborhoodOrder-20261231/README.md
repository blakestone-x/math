# Keller Question 8.2: exact nine graphs and the sharp all-degree order bound

[Manuscript PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

Exactly nine twin-free minimal prime graph complements of minimum degree 3 have a degree-3 vertex with a monochromatic neighborhood in some proper three-coloring. Their orders are **8, 9, 10, 10, 12, 14, 14, 15, 16**. The manuscript lists each graph explicitly by neighborhood types, and two independent dependency-free exact checkers reproduce the classification.

For every d≥3, a twin-free minimal prime graph complement with a degree-d monochromatic-neighborhood vertex has order at most **2^(d+1)+d−3**. This is sharp, with a unique attaining full-type graph of minimum degree d. The proof gives an effective type reduction for this restricted class at every fixed d.

Source: [Keller, arXiv:2612.46338v1, Question 8.2](https://arxiv.org/html/2612.46338v1). Neighboring Question 8.3 is already covered by the stronger [Kelvin sharp-logarithmic-overhead result](https://github.com/blakestone-x/math/tree/2faed5b1635ae748112a627e2200a87685463213/Graph-Theory/Kelvin-Keller-Twin-Free-Exact-Far-Count-Sharp-Logarithmic-Order-20261230), not a new claim here.

Run python check.py and python cold.py for independent verification; saved logs accompany both.
