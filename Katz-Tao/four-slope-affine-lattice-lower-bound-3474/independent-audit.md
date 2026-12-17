# Independent review: the four-slope lower bound

**2026-12-17. PASS, internal mathematical review.** I checked the complete manuscript *A lower bound of log₁₀ 50 for the four-slope Katz–Tao exponent*, SHA-256 `8ad31dc4190e602afe73b2fc9057314afa852b74079343a119fdb074946474be`.

## Definition and comparison

[Terence Tao's entry 3c](https://teorth.github.io/optimizationproblems/constants/3c.html) uses slopes \(0,1,2,\infty\), target \(-1\), and the maximum cardinality of the two coordinate sets and the two restricted sums. Replacing the two ambient sets by the coordinate projections is legitimate. The catalogue lists lower witnesses reaching \(1.67489421130711623\ldots\), including entries marked pending review. The proposed \(\log_{10}50=2-\log_{10}2\) exceeds \(27/16=1.6875\) already by \(2^{16}<10^5\). This comparison is to the listed lower bounds; I am not certifying other authors' submissions or making a priority claim. This is the four-test problem, distinct from the three-test sum–difference problem.

## Geometry and residues

The substitution \(x=s-t,\ y=t\) is unimodular. The four tested forms are \(s-t,t,s,s+t\), and the target is \(D=s-2t\). The pair \((D,W)\) has coordinatewise determinant \(1+4=5\) and inverse
\[
 s=(D+2W)/5,\qquad t=(W-2D)/5 .
\]
In particular \(W\equiv2D\pmod 5\) everywhere. On the first \(n\) coordinates \(W-D=s+3t\) is even, so CRT specifies \(W\bmod10\) there. The index of this companion coset is \(10^n5^n=50^n\). This is not the cost of the original parity condition: that condition is one independent congruence in each of the first \(n\) coordinate pairs and costs just \(2^{-n}\).

In units of \(R^2\) the two long tests have squared norms at most \(2+2/d\); the companion has squared norm at most \(5+4/d\). With \(d=2n\), volume \(\theta p\,10^n\) and fixed \(n\), the retained fraction of the continuous pair domain contributes the multiplier \(q_d\). The grid count has leading term \(q_d(\theta p\,10^n)^2/2^n=q_d\theta^2 p^2 50^n\). Boundary-nullity and finitely many cosets suffice here, with no uniformity in growing \(n\). The long tests have multiplier at most \((1+1/d)^n<2\) after parity. In a fixed companion coset division by \(50^n\) leaves at most \(\theta p(1+4/(5d))^n<2\theta p\) at leading order.

The slab in the direction of each nonzero first vector is contained in the dot-product test because the first vector has norm at most one in normalized units. The Gaussian slice bound and Bernoulli give \(q_d\ge\sqrt{d-1}/(d\sqrt{2\pi})\ge1/(4\sqrt d)\) since \(16(1-1/d)\ge12>2\pi\).

## Selection and encoding

For each candidate pair and every fixed linear form there is exactly one admissible offset pair, with probability \(p^{-2}\). Conditioning on admission therefore leaves the form uniform, including in degenerate cases. In the resulting conditional space, each designated vector has its required label; any different vector in the same test domain matches it with probability \(1/p\), since all relevant displacements have norm \(o(p)\) at fixed \(n\). No independence is required either among displacements or between test-region counts and the companion test.

Discarding the entire graph on overflow costs conditional probability at most \(4\cdot10^{-n}+8\theta+o(1)\) by the four first-moment inequalities. Excluding every competing companion in the designated coset costs at most \(2\theta+o(1)\). Even at \(n=2\) the limiting retention lower bound is \(1-4/100-10/32=259/400>1/2\). The resulting expected count has limiting lower bound \(50^n/(2\cdot32^2\cdot4\sqrt d)\). A finite realization attaining at least this number follows from integrality and the uniform \(10^{2n}\) bound; the prime limit is taken before changing \(n\).

Two equal differences force the same companion coset and the same prescribed label. The singleton test forces equal companions and hence the same ordered input. An integer base larger than twice the coordinate bound on the selected differences prevents collisions of their codes, including for signed digits, by successive reduction and division. Additivity preserves every test and cannot increase the projection sizes.

Thus the asserted finite inequality and the limit \(\log_{10}50\) follow without any unproved structural or entropy assumption. The argument gives no matching upper bound, formal proof or external peer review.
