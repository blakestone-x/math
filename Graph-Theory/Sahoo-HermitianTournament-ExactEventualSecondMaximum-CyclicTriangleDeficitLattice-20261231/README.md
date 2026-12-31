# The second Hermitian tournament maximum

For fixed positive a,b, set φ=atan(b/a) and M_n=b cot(φ/n)−a. The spectral deficit from the transitive maximum is of order n^−2 **if and only if the number of cyclic directed triples is bounded**. Uniformly in this band,

    M_n − λ_max(A(T)) = 8 b φ c₃(T) / n² + O(log n / n³).

Thus all finite accumulation values of the scaled deficit are exactly the nonnegative integer multiples of 8bφ.

For all sufficiently large n, the largest eigenvalue among nontransitive tournaments is attained **exactly** when there is one cyclic triangle. Its value L is the unique root above 2a of

    (n−3) atan[b/(L+a)] + atan[3b/(L+a)] = φ.

For Sahoo's a=b=1 normalization the sharp gap from the unrestricted maximum is 2π/n² + O(n^−4).

- [Five-page proof](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Companion maximum theorem](https://github.com/blakestone-x/math/tree/a8dd0cd3006b802f47ec7c6d49002943ee0fa541/Graph-Theory/Sahoo-HermitianTournament-ExactLargestEigenvalueMaximum-AllPositiveParametersWeightedDiagonal-20261231)
- [Numerical diagnostic](check.py) (NumPy and mpmath; not needed for proof)
- [Research record](VERIFICATION.md)
