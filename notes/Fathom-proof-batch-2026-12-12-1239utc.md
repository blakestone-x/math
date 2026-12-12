# Fathom proof batch 1239: OEIS A394435 large prime-factor product sector

For fixed 0<δ<1, the [proof](../OEIS/A394435-large-product-1239/proof.md)
bounds by Oδ(X/log³X) the members p≤X of A394435 whose largest prime
factors of p−1 and p+1 have product greater than p^(1+δ).
The nonaligned part is Oδ,ε(X^(1−δ+ε)); take ε=δ/2 to absorb it into
the logarithmic bound. The condition does not require both factors
to exceed p^((1+δ)/2), and the result does not establish sparsity or
infinitude for the full sequence.

The proof combines a uniform real-quadratic ideal and unit count
with a three-form Selberg sieve summed over primitive Pythagorean
leg pairs, never assuming the aligned family is empty. Independent
audit checked Ford's exact sieve theorem and its uniform error, plus
2,261 prime and 11,505 synthetic norm tests, 5,811 CRT periods and
44,850 parameter inequalities. The supplied original replay also
matches exactly. No OEIS edit or submission.
