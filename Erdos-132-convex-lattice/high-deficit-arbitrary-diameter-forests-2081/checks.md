# Exact local fixtures and supplementary checks

Run Python 3.10+ with the standard library:

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

The [proof](theorem.md) does not infer geometric completeness from any of these checks.

## Three actual high-valence overlaps

Take $D^2=401/400,\ d^2=199/200,\ Q=(0,0),\ X=(1,0)$ and take $P$ above the horizontal with $QP=1/10,\ XP=d$. Let $U_0$ be the right-hand intersection $QU_0=PU_0=D$. In each example $U_0,\ldots,U_{m-1}$ are the diameter mates of $Q$ in angular order and $XP=XR=d$, $QX=1$.

1. **Mixed, $m=3$.** Take the right-hand intersection $QU_1=D,\ PU_1=d$. Take the nearer-to-$Q$ intersection $RX=d,\ RU_1=1$, and then the right-hand intersection $QU_2=RU_2=D$. The $d$-diagonal on the initial side and the unit diagonal on the final side admit the same inward assignment $X$. The latter side can use the spare at $U_1\to U_2$.
2. **Ordinary, $m=3$.** Take instead $QU_1=D,\ PU_1=1$ on the right. Reflect $P,U_1$ in the horizontal to get $R,U_2$. Thus $RU_2=1$, not $D$. Add $R'=R+D(99,20)/101$. The initial unit turn and the terminal good ordinary direction have simultaneous assignments to $X$. Use the spare at $U_1\to U_0$.
3. **Double, $m=4$.** Use the same $P,U_0,U_1,R,U_2$ as for the ordinary example. Instead of $R'$ add the reflection $U_3$ of $U_0$, so $RU_3=D$. Here both unit turns have the same assignment $X$. The outer directions $U_1\to U_0$ and $U_2\to U_3$ are unused.

For each example add the six endpoints of three diameters centered at $(1/2,0)$ in directions $(1,1),(0,1),(-1,1)$. There are at least four nontrivial components and each required unit and third-rank contact is literal. These examples test the geometry of the overlap and local spare, **not** richness of the unit length or sharpness of (1).

The checker uses the exact two-circle intersection formula: for centers $v,w$, squared radii $r,s$, put $c=w-v$, $m=c\cdot c$, $u=(m+r-s)/(2m)$, $t=\pm\sqrt{r/m-u^2}$. The point $v+uc+t\,\mathrm{rot}_{90}(c)$ has the two required squared distances by direct substitution. The stated choice in each case is the branch in the code; equivalently take the orientation from the ordered centers $(Q,X)$ positive for $P$, $(Q,P)$ negative for $U_0,U_1$, $(X,U_1)$ positive for the mixed $R$ and $(Q,R)$ positive for the mixed $U_2$. The other equalities follow by reflections and specified length vectors. All strict separations of other pairs use rational endpoint intervals with outward integer square roots. Checking an interval contains the required value is only a consistency check for each equality, not the proof of equality.

## Abstract diagnostics

The script evaluates the equal-deficit lower comparison (S3) on a rational mesh through the allowed $x^2$ endpoint. It then constructs 8,200 ordered diagrams (4 or 5 components) with independent runs of repeated diameter steps and mixed cut stairs. It builds the basic neighbor sets directly and recovers the one- and two-slot possibilities by mutual flank tests without using the short-word classification. Cut-cut contacts not in the input cut list are disallowed. Counts are occurrences, not isometry or realizability classes. In particular the diagrams test the mixed ordinary-and-inward pair when the active contact is an intermediate leaf. The final loop checks the interval indices and availability of distinct donors for degrees from 3 through 1,000. No upper degree limit is needed in the proof.
