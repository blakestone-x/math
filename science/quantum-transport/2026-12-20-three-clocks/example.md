# Sharp clock counts and an exact integer example

## 1. Small state spaces

For two states every irreducible chain is reversible. For three states, exactly two slowdowns are necessary in the worst case. Indeed the [three-state construction](clocks.md) uses positive factors $L_i$, and dividing them by their minimum leaves the same eigenvectors and multiplies all rates by a common scalar. Thus one can leave a state unchanged. The binary observations still work. In the three-state situation each nonempty proper set includes some but not all of the triple.

For necessity, take the three-state jump probabilities $2/3$ clockwise and $1/3$ in reverse with initial exit rates $16,4,1$. Here $a_i=7/9$ in the trace formula. With $x$ the vector of normalized exit rates, a nonreal pair requires
$$
                4Q(x)>1,\qquad \sum_i x_i^2<5/14 .
$$
Every $x_i$ then differs from $1/3$ by less than $1/6$ since $\sum_i(x_i-1/3)^2<1/42$. Thus no two exit rates can have ratio at least three. Changing just one leaves two with ratio at least four. The all-real spectrum precludes infinitely many crossings. For four or more states see the [general lower bound](all.md).

## 2. Four states and three integer factors

Use the explicit $K$ of the [four-state obstruction](two.md). Take
$$
                      H=\operatorname{diag}(7,7,3,1).
$$
All stationary probabilities change from $1/4$ to the respective multipliers divided by 18. Every departure still has the original distribution over destinations. Now
$$
 \det(4K-4tH)=128t\,p(t),\qquad
              p(t)=294t^3-2380t^2+4359t-2313 .
$$
Its cubic discriminant is $-749158452$. There is one real root in $(5,6)$. The other two roots $a\pm ib$ have
$$
             1.16894446<a<1.16894448,\qquad
             0.00752033<b<0.00752035 .
$$
Here $b/a<0.00644$. During one period the oscillatory envelope shrinks by a factor below $10^{-400}$ since $2\pi/0.00644>400\log 10$. This example makes the difference between mathematical crossings and a measurable signal especially severe.

There is no cancellation of the leading term for any rational initial distribution different from stationarity paired with any nonconstant rational-valued observable. To see this, $p$ has no root modulo 13 and its leading coefficient is nonzero there. It is irreducible over the rationals. Put $B=H^{-1}K$. If a rational row $w$ annihilates the spectral projector at one root, every component of $w\operatorname{adj}(tI-B)$ vanishes there and hence at all three roots. This row annihilates the entire nonstationary subspace, so it is proportional to the stationary row. Likewise a rational column annihilated by one such projector is constant. The projector is rank one, proving the claim. In particular the conclusion applies to the stationary covariance of every pair of nonconstant rational observables by subtracting off the means. The new stationary law is rational.

## 3. Exact checks

Run the [standard-library script](three.py) and compare the [output](three.txt). The script evaluates determinants by permutation expansion at five integer points and tests all $6^3$ choices of multipliers from 2 to 7 on the first three states. Only $(7,7,3)$ gives a strictly leading conjugate pair. For a cubic with one real root this requires that the real root exceed a third of the root sum. This is equivalent to negativity of the positive-leading cubic at that third. The checker also bisects the winning real root and uses the root sum and product for the bounds on $a,b$.

Finally it checks the maximum formula on 9,198 irreducible triples of jump probabilities on the grid of twentieths. A closed pair is exactly the failure of irreducibility here since there are no self-loops. These tests check the arithmetic. They do not prove the general results.
