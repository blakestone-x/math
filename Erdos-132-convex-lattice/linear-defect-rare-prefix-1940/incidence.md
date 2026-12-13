# Long pairs in a set with a short boundary

This lemma is not restricted to the joint-multiplicity problem. Let $S$ be a finite planar set with distinct points, diameter $D$ and minimum distance $m>0$. Let $d$ be a realized positive distance with exactly $g$ distinct larger distances in $S$. For $V\subseteq S$, use **only** the length-$m$ edges within $V$, and let $H$ count the vertices of this graph of degree less than six. Set
$$
 E=\frac{D^2-d^2}{d^2}+\frac{gm}{d},\qquad
 L=\max(1,\lceil12g\sqrt E\rceil).
$$

**Boundary incidence lemma.** The number of unordered pairs in $V$ at distance $d$ is at most
$$
                   (8g+4+10gL)\,H .                                   \tag{I}
$$
In particular it is $O((g+1)H)$ if $g^2E$ is bounded, with implied constant depending only on that bound. No alignment of components with a common lattice is required. The point is to avoid paying a full rank factor for *each* possible starting point of each straight path to the boundary.

**Degree and exceptional pins.** The shortest-step rays at a vertex make angles at least $\pi/3$ with one another. Call a site of degree six full; its six rays are equally spaced. The other $H$ sites are defects. A full site $Y$ in a $d$-pair $YZ$ has a shortest step $w$ in $V$ within angle $\pi/6$ of $Y-Z$. Therefore $|Y+w-Z|>d$. Call any point with an incident distance strictly greater than $d$ in $S$ high, and the others low. This outward step ensures that $Z$, **not necessarily** $Y$, is high.

Write $V_d$ for sites of $V$ meeting a pair of length $d$ with the other end anywhere in $S$. Then
$$
                         |V_d|\le(1+5g)H.                               \tag{II}
$$
Indeed for a full start $Y$ choose any such partner $Z$ and a step $w$ as above. Continue straight by repeated steps of vector $w$ as long as the current vertex is full: the opposite of the incoming ray is available. Squared distances from $Z$ increase at each step, with increment $2(Y-Z)\cdot w+(2k+1)m^2>0$ after $k$ steps. Thus we reach a defect $O$ at step $1\le t\le g$, or more than $g$ larger distances would be realized. Each start is fixed by $O$, its last incoming edge (at most five choices) and $t$. Including defects gives (II).

We use the following pin count for **any** pin set $P\subseteq S$ and any set $W\subseteq S$ of targets:
$$
   \#\{(X,Y)\in P\times W:|X-Y|=d\}\le(3g+3)|P|+|W|.                   \tag{III}
$$
Use the [pinned degree theorem 1912](../sharp-pinned-rank-degree-1912/theorem.md) only toward high targets: at each pin at most $3g+1$ such targets at length $d$ exist (zero if $g=0$). A low target belongs to every closed $d$-disk centered at a pin. Low targets meeting only one pin contribute at most $|W|$ pairs. If there are at least two pins, on the circle of radius $d$ about $X\in P$ each other pin's disk cuts out the empty set, a point or a closed arc shorter than a semicircle. Their intersection is again empty, a point or a closed arc: within any one such arc the shorter subarc between any two retained points must also be retained by every constraint. Any target on that intersection at distance $d$ from another pin must be an endpoint, since it saturates the corresponding circular constraint. Thus there are at most two such targets at each pin, proving (III), including tangencies and multiple contacts.

With defects as pins and $W=V_d$, (II)–(III) give at most $(8g+4)H$ pairs touching defects. If $g=0$ this completes the proof, since by (II)'s argument no full starts exist. Henceforth $g\ge1$.

**Grouping directed pairs.** For every ordered full-full pair $Y,Z$ of length $d$, fix one such $w$, resolving a tie arbitrarily. From $Y$ march by repeated steps of vector $w$ until the first defect $O$ at step $t$: the antipode of the incoming direction exists at every full site. Distances from $Z$ strictly increase, because the squared increment after $k$ steps is $2(Y-Z)\cdot w+(2k+1)m^2>0$. Thus $1\le t\le g$, or more than $g$ larger distances would be realized. Group the directed pairs by the terminal defect $O$ and last incoming vector $w$. There are at most $5H$ groups. In one group,
$$
        Y=O-tw,\quad 1\le t\le g,\qquad
        \arg(Z-Y)\in\arg(-w)+[-\pi/6,\pi/6].
$$
Use the indicated lift of the arguments in each group. The starts in any one group differ in position by at most $gm$.

**One orientation must be near the top of its group.** Let $\delta=6\sqrt E$. Call a directed pair terminal in angle if its argument is within $\delta$ of its group's **largest** argument. Every unordered full-full pair has at least one such orientation.

Indeed, otherwise take alternatives from both groups, each with argument increased counterclockwise by at least $\delta$, say through angles $\alpha,\beta\le\pi/3$. In complex coordinates sending $Y,Z$ to $0,d$, their targets differ by
$$
       d(e^{i\alpha}+e^{i\beta}-1)+e,\qquad |e|\le2gm ,
$$
by allowing the two starts to move within their groups. The squared modulus of the parenthesized vector is
$$
     1+8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha-\beta)/2)
                         \ \ge\ 1+\tfrac12\delta^2.
$$
Here $\sin(s/2)\ge s/\pi$ on the relevant interval, and $8\cos(\pi/6)/\pi^2>1/2$. Since the vector has modulus at most three, the two target sites are separated by squared distance at least
$$
 d^2(1+\delta^2/2)-12dgm
   =d^2+18(D^2-d^2)+6dgm>D^2 ,
$$
a contradiction. If $\delta$ exceeds the entire angular width the conclusion holds without this comparison.

**Paying only once for all starts.** In a group divide the terminal portion, of length at most $\delta$, into at most $L$ intervals of width at most $1/(2g)$, assigning boundary angles once. In such an interval attach to each directed pair the real label
$$
       a=2(Y-Z)\cdot w/m^2 .
$$
All these labels are at least $\sqrt3\,d/m$, and their oscillation is at most $d/(gm)$ by the angle bound. For each label take the largest step count $t_a$ among its pairs in the interval. The numbers
$$
                 ak+k^2,\qquad 1\le k\le t_a ,
$$
are squared excesses over $d^2$, divided by $m^2$, at actual distances in $S$. They are distinct across **all** $(a,k)$: for a fixed $k$ this is immediate, while for successive $k$ the gap between the lower next level and the upper previous one is at least
$$
       a_{\min}-g(a_{\max}-a_{\min})+2k+1>0.
$$
Therefore $\sum_a t_a\le g$. For each label and each step count the start is fixed and the target is on a circle and a specified line, giving at most two possibilities. The interval thus contributes at most $2g$ directed pairs. Summing over intervals and groups bounds all unordered full-full pairs by $10gLH$. Adding the exceptional count proves (I).
