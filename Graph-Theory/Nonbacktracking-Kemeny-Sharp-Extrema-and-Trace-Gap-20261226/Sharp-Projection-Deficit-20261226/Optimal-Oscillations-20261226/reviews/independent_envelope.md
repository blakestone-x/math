# Independent check of the 45-cluster envelope

26 December 2026. Run `python3 independent_envelope.py` with the standard library. The transcript is `independent_envelope.txt`. The check takes the reduction to 45 clusters and the phase formula in `oscillation.md` as inputs. It imports no project code and uses no input table of degree plans.

**Findings.** All 25 reported profiles have strict dyadic witnesses. There are exactly **29 switches** in the minimizing plan on the open interval $(45,90)$, all at quadratic irrationals. Exactly one is a three-way tie. The profile $(4^9,13)$ minimizes only at $X=48+16\sqrt6$, alongside $(4^{12},13)$ and $(4^6,13)$. The minimizing degree profile is consequently unique at **every rational phase**. In particular the derivative jump of $P$ at every noninteger dyadic $a/2^k$ in lowest terms is $2^{3-k}/x^2$, with no exceptions. At the 29 switches the jumps are downward because the difference of the outgoing and incoming costs crosses simply from negative to positive and $U$ is differentiable there. These statements do not imply uniqueness of a tree shape or transfer by themselves to the full walk objective.

## Counting and certifying the plans

At a prefix with $m$ clusters, one completion closes the tree at degree $m$. For a nonfinal degree $d$ the new cluster count $m-d+2$ must be at least $d$, since degrees are nondecreasing. Visit every $d$ from the previous degree (initially 3) to $\lfloor m/2\rfloor+1$ and recurse. The bound is sufficient because closure at the next step is possible. Each prefix therefore accounts for exactly one completion by immediate closure. This counts 63,261 plans in each of 45 cells.

On $[s,s+1]$, keep the sorted masses doubled at $x=s+1/2$ and reinsert by binary search after each merge. A mass is integral and constant or integral plus $r=x-s$. Different slopes can exchange order only at an endpoint, where tied weights give the same numerical cost. For a doubled midpoint mass $y$, the constant side of the edge is $u=y/2$ for even $y$ and $u=(2s+1-y)/2$ for odd $y$. Charge $2u(x-u)$ for every initial mass and every nonfinal output, plus $x^2 A(d)$ for every degree, including the closing degree. This constructs the full polynomial directly, with the common denominator cleared.

For the difference $at^2+bt+c$ on a closed subinterval rescaled to $[0,1]$, use the Bernstein coefficients $c,c+b/2,a+b+c$. A plan loses strictly throughout if both outer coefficients are positive and the middle coefficient is nonnegative. Compare against both endpoint winners. Bisect only when the survivors do not already certify a single winner or a single crossing. In the latter case the two endpoint winners have differences of opposite strict signs at the ends and a nonsquare discriminant. Hence they cross exactly once inside, at an irrational phase. Any further survivor must be their polynomial arithmetic mean, verified coefficient by coefficient. The only such case has difference proportional to $r^2+78r-15$ on $[87,88]$.

The check terminates on 65 closed subintervals of depth at most six relative to their unit cells. It confirms matching winners at all boundaries, including the identified phases 45 and 90. The witnesses in the transcript are endpoints of these certified intervals.

## All derivative jumps

On a unit cell let $B=x^2H-2S$, where $S$ is the frontier square sum. Near an integer endpoint use the unique winning plan for that endpoint. The check verifies $B'(s+)-B'(s-)>0$ at every integer $46\le s\le89$. This equals $s^2(P'(s+)-P'(s-))$, since $B$ is continuous and $U'(s)=0$. At the identified endpoints, $B(90)=4B(45)$ and differentiating with the left phase rescaled by two gives
$$
45^2\big(P'(45+)-2P'(90-)\big)=90+B'(45+)-B'(90-)/2=20.
$$
The 90 comes from the term $-180/x$. Off the dyadics, the summands of $U$ are differentiable with summable Lipschitz bounds, so $U$ is differentiable. Combined with the simple irrational switches, this identifies the entire nondifferentiability set in $(45,90)$ as the dyadics and the 29 switches. The jumps are upward precisely at the dyadics.

## Extrema using endpoint tests

Write $G=G_{D,C}$ as in `oscillation.md`. For the plans that can minimize in a given cell the leading coefficient of $x^2H_D$ satisfies $0\le a<3$. Thus $-28<G''<-4$ for $-4.4\le C\le-4.25$, using $5<\log_2 x<7$ and $1/2<\ln 2<1$.

* For the minimum, $U(x)\le b(x)=r(1-r)$ follows by iterating $b(x)=\tau(x)/2+b(2x)/4$ and using $\tau^2\le\tau/2$. At $C=-37039/8448$ all relevant $G$ have nonnegative endpoint values, with equality possible only at 64 and attained there. The function $G-2b$ is strictly concave, so $G-2U>0$ in each open cell.
* For the maximum, at $C_0=-4.2534$ each cell other than $[87,88]$ has one plan with both endpoint values of $G$ below $-6$. Since $G-14r(1-r)$ is convex, $G<-6+14/4<0$ throughout that cell for the selected plan.
* At $X$ the rational bounds give $-4.25329358709949<P(X)<-4.25329358709948$. At $C=P(X)$ the slopes of $G$ for $(4^{12},13)$ and $(4^6,13)$ are respectively greater than 4 and less than $-4$. Their tangents bound the envelope from above on the left and right. Strictly away from $X$ this gives $\min_D G_{D,C}(x)<2U(X)-4|x-X|\le 2U(x)$ on $[87,88]$, since $U$ is 2-Lipschitz. Both extrema are unique.

The numerical enclosures use rational arithmetic. For $1\le y\le2$, put $t=1-1/y$ and truncate $\ln y=\sum_{k\ge1}t^k/k$ after 96 terms. The tail is at most $t^{97}/(97(1-t))$. Enclose $X$ by integer square root, evaluate the first 32 terms of $U$ at the lower endpoint, and use the Lipschitz bound together with the remaining tail $4^{-32}/4$ from $U\le b\le1/4$.
