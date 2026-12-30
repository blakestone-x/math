# Uniform sublogarithmic diameter above the $d^{3/2}$ density scale

For fixed prime $p$, let $G$ be a finite $p$-group whose Frattini subgroup is central elementary abelian. Write $d=\dim_{\mathbb F_p}G/\Phi(G)$ and $n=\dim_{\mathbb F_p}\Phi(G)$. We prove that $d\to\infty$, $n/d^{3/2}\to\infty$ imply worst-generating-set diameter $o(\log|G|)$, uniformly for every such group. More explicitly, with $f=\sqrt{n/d^{3/2}}$, the diameter is $O_p(d+n/\log f+d^{3/2}(1+f))$ for sufficiently large $d,f$.

This advances the explicit question in [Bayasgalan, Section 4](https://arxiv.org/html/2612.47020v1) from the sufficient threshold $n\log d/d^2\to\infty$ toward the necessary $n/d\to\infty$. This earlier sufficient bound is now superseded by the [full uniform threshold theorem](../Kelvin-Full-Uniform-Threshold/README.md), retained here as a distinct intermediate method.

The key mechanism is simultaneous short-subset-sum coverage of linear quotient maps by a shared dictionary, using pairwise independence and a union bound. Backward elimination through cumulative commutator spans allows arbitrary relations between commutators; central regrouping gives the word bound.

The earlier [same-source repository manuscript](https://github.com/blakestone-x/math/tree/main/Algebra/Bayasgalan-FrattiniClassTwoGroups-SharpDiameterAndOptimalExistence-20261230) proves a sharp free-group coefficient and optimal parameterwise existence, not this all-groups statement. The source's block biclique construction is also prior. This is a same-source companion, not a claim of a distinct source solution or complete threshold classification.

[Compiled proof](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md). The proof is analytic; no numerical experiments or external peer review are claimed.