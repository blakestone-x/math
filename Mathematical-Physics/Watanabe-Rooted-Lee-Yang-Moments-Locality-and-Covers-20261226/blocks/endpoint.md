## An algebraic alternative in the one-angle step

The convexity calculation in Section 3 of [general.md](general.md)
can equivalently be done with a quadratic directly in the bond
parameter. This is the step partly formalized in [Quadratic.lean](Quadratic.lean).

Set $\Delta=a-b\in(0,\pi)$ and $z=b+x$.
The ordinary zero equation is
$$
 p=-\frac{|A|}{|B|}\frac{\cos(z+\Delta)}{\cos z}
   =\frac{|A|}{|B|}\big(\sin\Delta\tan z-\cos\Delta\big).
$$
Hence $p$ increases strictly with $x$ on the allowed interval,
and $\tan z$ is affine in $p$, of positive slope
$|B|/(|A|\sin\Delta)$. On that interval
$$
 \frac{g}{|B|\cos z}
 =\frac{\operatorname{Re}(A'e^{-ib})
     -\operatorname{Im}(A'e^{-ib})\tan z}{|B|}
     +p(c-d\tan z).
$$
This is a quadratic in $p$ with leading coefficient
$-d |B|/(|A|\sin\Delta)\ge0$. Consequently we may move to one
endpoint with this normalized value nondecreasing. Indeed for
$Q(p)=a_2p^2+a_1p+a_0$ the identity
$$
 Q(q)-Q(p)=(q-p)\big(a_2(q+p)+a_1\big)
$$
shows monotonicity toward larger $p$ when $2a_2p+a_1\ge0$,
and toward smaller $p$ otherwise. These algebraic assertions
hold in any linearly ordered commutative ring and are proved
from the displayed ring and order laws in the Lean file.
Since $p\in[0,1]$, the affine expression for $\tan z$ is bounded
and $\cos z$ remains bounded away from zero. Thus $g$ stays
bounded below by a positive constant as required. The same
quadratic shows in [strict.md](strict.md) that a local maximum
zero at an interior point forces $d=0$.
