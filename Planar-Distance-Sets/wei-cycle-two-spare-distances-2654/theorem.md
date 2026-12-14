# Two spare distances force a regular odd diameter cycle

**2654 · planar distance sets.** Both the cycle rigidity theorem and the ambient-set classification are analytic; the optional finite diagnostics are not proof premises.

## Statements

For a finite planar set $X$ of distinct points, let $D$ be its diameter and $X_D$ the set of endpoints of pairs at distance $D$. Its active diameter graph $DG(X_D)$ joins exactly those pairs. All distances below are positive Euclidean lengths between distinct sites, without multiplicity. Write $R_h$ for the vertices of a regular $h$-gon, up to similarity.

**Theorem 1 (cycle rigidity).** Let $m\ge5$ and $h=2m+1$. If $DG(X_D)$ is a cycle on $h$ vertices and the points of $X_D$ determine at most $m+2$ distances **among themselves**, then $X_D$ is $R_h$. In particular a nonregular such cycle determines at least $m+3$ distances.

**Published conjecture.** In [X. Wei, G. Li, Y. Cong and F. Gao, *Distance Sets with Diameter Graph Being Cycle*, Taiwanese J. Math. **18** (2014), 1981–1990, Conjecture 6, p. 1989](https://projecteuclid.org/journals/taiwanese-journal-of-mathematics/volume-18/issue-6/DISTANCE-SETS-WITH-DIAMETER-GRAPH-BEING-CYCLE/10.11650/tjm.18.2014.4030.pdf), the ambient set determines exactly $k$ distances, $k\ge7$, and the active graph is $C_{2k-3}$. They ask for regularity of $X_D$, not necessarily of the whole ambient set. Theorem 1 gives that conclusion by setting $m=k-2$. No bound on distances involving the other points is needed for this implication. The authors' Theorems 4 and 5 address the preceding five- and six-distance cases $C_7$ and $C_9$.

**Theorem 2 (ambient classification).** Under the hypotheses of Theorem 1, if the **whole** set has at most $m+2$ distances then it consists of $R_h$ alone or $R_h$ and its center. Both occur, respectively with $m$ and $m+1$ distances. In particular there is no example with exactly $k$ distances under the hypotheses of Conjecture 6. This last strengthening is not used in Theorem 1.

Our geometric starting point is the monotone-chain and angle-word analysis in [A. Amit and Claude (Anthropic), *The Largest Planar Seven-Distance Sets*, v3, Lemma 11](https://hexagonmath.org/pdf/2610.00534v3), which treats thirteen cycle vertices with **seven** distances. The one-spare-distance class ($m+1$ rather than $m+2$) is easier; we do not assume a result for that class. Below we allow two spare ranks, using both the growth of upper-rank chords and complementary pairs of angular positions. The proofs from the diameter hypothesis are included. Literature check 2026-12-14; no claim of publication priority, external review or formal verification.

## 1. Geometry, ranks and angular positions

For Theorem 1 work only with $X_D$. Number its points $p_j$ in counterclockwise hull order, with all indices modulo $h$, and normalize $D=1$. This order is strictly convex: each endpoint is exposed by a tangent to a closed unit disk about its mate containing the whole set. Two disjoint diameters cross; otherwise they would be opposite sides of a convex quadrilateral whose diagonals have strictly larger total length. Deleting the two endpoints of any cycle edge leaves a path alternating across its line. The other $2m-1$ vertices therefore divide into $m$ and $m-1$ on the two sides. Hence diameter neighbors of $p_j$ have indices $j+m$ and $j+m+1$.

### Strict chains

A chord of step $s$ from $j$ joins $p_j$ to $p_{j+s}$, $1\le s\le m$. Its length strictly increases with step from either end. Indeed the perpendicular bisector of the side from $b$ to $b+1$ cuts the polygon from its midpoint to the opposite vertex $p_{b+m+1}$, which is equidistant from the two ends. These are the endpoints of the section since the side is supporting and the vertex is extreme. The open section lies in the interior. The vertices from $p_{b+m+2}$ through $p_{b+2m+1}=p_b$ lie strictly on the $p_b$ side of the bisector, including $p_j$ when $b=j+s$ and $1\le s<m$. Reverse orientation for the other end.

Rank the cycle distances $\delta_1<\cdots<\delta_d=1$. The chains have $m$ distinct entries, so $m\le d\le m+2$. Define the **excess**
$$
e_s(j)=\operatorname{rank}|p_{j+s}-p_j|-s\ \in\ \{0,1,2\}.
$$
The upper bound follows by extending the chord to step $m$. Extending either end by one edge increases rank by at least one, hence never decreases excess:
$$
e_{s+1}(j)\ge \max(e_s(j),e_s(j+1)).
\tag{1}
$$
Thus all subchords of a zero-excess chord along its shorter boundary chain have excess zero. For $V_s=\{j:e_s(j)=2\}$ one has $V_{s+1}\supseteq V_s\cup(V_s-1)$. Whenever $V_s$ is nonempty and proper, $|V_{s+1}|\ge |V_s|+1$, since translation by one generates the whole cyclic group. This uses ordinary polygon indices, even for a periodically repeating angular word.

### Angle word

Write vectors as complex numbers. Put $w_j=p_{j+m}-p_j$ and let $\gamma_j$ be the positive counterclockwise angle from $w_j$ to $p_{j+m+1}-p_j$. These are unit vectors in convex cyclic order, and their tips form a side of length less than one. Hence $0<\gamma_j<\pi/3$. We have
$$
w_{j+m+1}=-e^{i\gamma_j}w_j,\qquad
p_{j+1}-p_j=(e^{i\gamma_{j+m+1}}-1)w_{j+m+1}.
\tag{2}
$$
Write $\ell(A)=2\sin(A/2)$. The side from $j$ has length $\ell(\gamma_{j+m+1})$ and direction $ie^{i\gamma_{j+m+1}/2}w_{j+m+1}$. Taking the ratio of successive directions and using (2) twice gives the exterior angle at $p_j$ as
$$
\epsilon_j=\gamma_j+\tfrac12(\gamma_{j+m}+\gamma_{j+m+1}).
$$
Both sides lie in $(0,\pi)$, so there is no ambiguity modulo $2\pi$. Summation gives $\sum_j\gamma_j=\pi$. If all angles $\gamma_j$ agree then all sides and exterior angles agree and the polygon is regular.

Read $A_t=\gamma_{(m+1)t}$ in cyclic order of $t$, and put $u_t=w_{(m+1)t}$. This change of order is bijective because $2(m+1)\equiv1\bmod h$. Equation (2) and telescoping the sum of the vectors $p_{j+m}-p_j$ give
$$
u_{t+1}=-e^{iA_t}u_t,\qquad \sum_t u_t=0.
\tag{3}
$$
The side from $j$ is represented by letter $A_{2j+1}$, so there are at most three distinct letters. Consecutive polygon sides use letters two slots apart in this word.

Two complementary chord scales will be used:

* For step two from $j$, use the triple beginning at $t=2j+1$. With $(A,B,C)=(A_t,A_{t+1},A_{t+2})$, squaring the sum of two sides gives
$$
F(A,B,C)=\ell(A)^2+\ell(C)^2+2\ell(A)\ell(C)\cos E,\qquad E=B+(A+C)/2.
\tag{4}
$$
This decreases strictly with $B$. While $E\le\pi/2$ it increases strictly with either outer argument since
$$
F_C=2\cos(C/2)\big(\ell(C)+\ell(A)\cos E\big)-\ell(A)\ell(C)\sin E
\ge\ell(C)(2\cos(C/2)-\ell(A))>0.
$$
* For step $m-1$ from $j$, use the pair beginning at $x=2j-2$. Its squared length is
$$
f(A_x,A_{x+1})=1-8\sin(A_x/2)\sin(A_{x+1}/2)
                     \cos((A_x+A_{x+1})/2).
\tag{5}
$$
Indeed $3m\equiv m-1\pmod h$, so the chord vector is $w_j+w_{j+m}+w_{j+2m}$. Divide by $w_j$ and use (2) to obtain $1-e^{-i\gamma_{j+m}}+e^{-i(\gamma_{j+m}+\gamma_{j+2m})}$; these two angles are $A_{x+1},A_x$. Squaring gives (5). Both partial derivatives are negative: $f_A(A,B)=-4\sin(B/2)\cos(A+B/2)<0$.

Here and below a pair means consecutive letters in this angular word, not a pair of points. Both formulas count all starting positions, including wraparound.

### Complementary pairs

The step-$(m-1)$ chord in (5), called a penultimate chord, contains along its shorter boundary chain precisely the sides with angular indices
$$
x+3,\ x+5,\ \ldots,\ x+h-2.
\tag{6}
$$
Indeed these are $2(j+r)+1$ for $0\le r\le m-2$. In particular:

* If the side at $t$ has excess two, the penultimate chords containing it all have excess two. Their angular pairs partition the consecutive string $t+2,\ldots,t+h-2$ into $m-1$ disjoint pairs, starting at $t-3-2r$ for $0\le r\le m-2$. This leaves only the three positions $t-1,t,t+1$ outside the string.
* If the step-two chord for a triple starting at $t$ has excess two, the same holds with $0\le r\le m-3$. The $m-2$ pairs now partition $t+4,\ldots,t+h-2$, leaving precisely $t-1,t,t+1,t+2,t+3$.

In both cases the leftmost pair in the displayed consecutive string is obtained by using the largest $r$. These consequences of (1) will constrain the angular word globally.

## 2. No penultimate chord has excess zero in a nonregular cycle

Assume from now on that the cycle is nonregular. Let $a$ be its smallest letter, so $0<a<\pi/h\le\pi/11$.

Suppose a penultimate chord has excess zero. All its subchords have excess zero. Thus its $m-1\ge4$ sides have letter $a$, and all its internal step-two chords have length $\delta_2$. By strict decrease of $F(a,B,a)$ in $B$, the intervening letters are identical, say $\theta$. The consecutive angular string is therefore
$$
a\,\theta\,a\,\theta\,a\,\theta\,a\,\cdots\,a.
$$
The successive sides have length $L=\ell(a)$ and common turn $a+\theta<\pi/2$. Put $z=\cos((a+\theta)/2)$. Summing unit directions in geometric progression gives
$$
\delta_2=2Lz,\qquad \delta_4=4Lz(2z^2-1).
$$
If $\theta>a$, then $\ell(\theta)\ge\delta_2$. The triple $\theta a\theta$ also occurs, so by (4) some step-two chord has length
$$
2\ell(\theta)z\ \ge\ 4Lz^2\ >\ 4Lz(2z^2-1)=\delta_4,
$$
where $z-(2z^2-1)=(1-z)(2z+1)>0$. This is impossible for a step-two chord. Thus $\theta=a$.

There is now a long all-$a$ string. For $j=1,2,3,4$ the regular subchains of our original zero-excess chord give
$$
\delta_j=L\frac{\sin(ja)}{\sin a}=\frac{\sin(ja)}{\cos(a/2)}.
\tag{7}
$$
Since the word is nonconstant, a maximal run containing the string ends in a triple $aab$ with $b>a$. Its last letter is a side of rank $j=2$ or $3$. By (7),
$$
\ell(b)=\delta_j=2\sin(ja/2)\frac{\cos(ja/2)}{\cos(a/2)}<\ell(ja),
$$
so $b<ja$ since $ja<\pi$. In (4) for $aab$ the angle between the summands of lengths $L,\delta_j$ is $(3a+b)/2<(j+1)a$. In the original regular subchain of $j+1$ sides, the first side and the sum of the remaining $j$ sides have the same two lengths but angle $(j+1)a$: the latter sum has direction midway from $2a$ to $2ja$ relative to the first side. Both angles lie in $(0,\pi)$. Consequently
$$
\sqrt{F(a,a,b)}>\delta_{j+1}.
$$
For $j=3$ this exceeds the largest possible step-two length. For $j=2$ it is strictly between $\delta_3$ and $\delta_4$, since
$$
\sqrt{F(a,a,b)}\le L+\delta_2<3L<4L\cos a\cos(2a)=\delta_4.
$$
Indeed $a<\pi/11<2/7$ and $\cos x\ge1-x^2/2$ give $4\cos a\cos(2a)>4(1-2/49)(1-8/49)>3$. This too is impossible.

We conclude that every penultimate chord has excess one or two. Both occur: a nonconstant odd cyclic word gives at least two $f$ values, since if $f$ were constant, (5) and symmetry would force $A_t=A_{t+2}$ for every $t$. The larger $f$ value is thus precisely excess two.

## 3. Reduction to a binary word

Suppose three letters $a<b<c$ occur. Each has a different side rank, so $c$ has excess two. The graph of adjacent letter types is connected, and at least two mixed pair types occur. By (5),
$$
f(a,a)>f(a,b)>\{f(a,c),f(b,b)\}>f(b,c)>f(c,c),
$$
meaning both middle entries are strictly between the indicated neighbors, with no order assumed between them. All three mixed types would already give three values. With just two mixed types, a loop (equal-letter pair) is needed: without it the adjacency graph would be bipartite and could not support this odd closed walk. Thus the only possibilities for the unordered pair types are
$$
\{ab,ac,bb\},\qquad \{ac,bc,bb\},
$$
with the potential coincidence $f(a,c)=f(b,b)$ explicitly allowed.

* In the first case, only $ab$ gives the larger $f$. Start at a letter $c$ at position zero. Both its neighbors are $a$. The side rule of Section 1 partitions positions $2,\ldots,h-2$ into $ab$ pairs in either order. Since $aa$ is forbidden, each pair starting at position $2,4,\ldots,h-3$ has to read $ba$, inductively from the preceding $a$. The final $a$ then abuts the neighbor at $h-1$, impossible.
* In the second case only $bc$ gives the smaller $f$. Since $a$ has only $c$ neighbors and $b$ occurs, some run of alternating $a,c$ ends in $acb$ (travel from an $a$ to the next $b$). With $cb$ at positions $0,1$, the preceding $a$ at $-1$ has a $c$ at $-2$. But $-2=h-2$ lies in (6), so a penultimate chord of excess one contains a side of excess two.

Therefore exactly two letters $a<b$ occur. Both $aa$ and $bb$ cannot occur together with the mixed pair, by the three distinct values of (5). One of them must occur by oddness. Call a letter *isolated* if its repeated pair is absent. Exactly one letter is isolated.

We will also use the following closure test. Summing (3) and using $\sum u_t=0$ gives
$$
\sum_{A_t=a}u_t=\sum_{A_t=b}u_t=0
$$
because the two coefficients $e^{ia},e^{ib}$ are distinct. Neither letter can have all its occurrences at positions of the same parity in some linear cut of the word: the corresponding $u_t$ would lie in an open semicircle. Indeed from the first such position to the last the signs in (3) cancel for even differences and the accumulated positive angle is strictly less than $\pi$. In particular each letter occurs at least three times: one is impossible, and for two positions on an odd cycle one of their two cyclic separations is even.

## 4. The binary obstruction

A run is a maximal cyclic string of one letter. For a triple word $ABC$ write $F(ABC)$ for (4); reversing a triple preserves its value. Every step-two length has rank two, three or four. Whenever three different triple values occur, the largest therefore has excess two.

### Case I: $b$ is isolated

Here $aa$ gives the larger $f$ and $ab$ the smaller. The possible triples up to reversal obey
$$
F(aba)<F(aaa)<F(aab)<F(bab).
$$
The first comparison uses strict middle decrease, the others outer increase with middle $a$ and $E\le a+b<\pi/2$.

Both $aba$ and $aab$ occur. If some $a$-run is a singleton and another has length at least three, $bab$ and $aaa$ also occur, impossible. Apart from the uniform length-two case, this leaves two alternatives:

1. Every $a$-run has length at least two, some at least three. The largest of the three realized values is $F(aab)$.
2. Every $a$-run has length one or two, with both lengths occurring. The largest is $F(bab)$.

Take a triple of that largest type. Its complementary pairs from Section 1 must all be $aa$, so every $b$ lies in the five positions from one before the triple to one after it. In alternative 1 these positions contain at most two $b$'s by spacing at least three. In alternative 2 the triple $bab$ and isolation forbid any other $b$ in the five positions. Both contradict the closure test.

### Case II: $a$ is isolated

Here $ab$ gives the larger $f$ and $bb$ the smaller. There are at least $m+1$ letters $b$, so $b<\pi/(m+1)\le\pi/6$. The possible triples obey
$$
F(aba)<F(abb)<F(bbb)<F(bab).
$$
The first two comparisons use outer increase with $E\le 2b<\pi/2$, and the last strict middle decrease. Both $abb$ and $bab$ occur. As before, the simultaneous occurrence of a singleton $b$-run and one of length at least three is impossible.

If the $b$-runs do not all have length two, there are exactly three triple values and every $bab$ has excess two. Thus the $m-2$ complementary pairs of **each** such triple must all be mixed.

1. If every $b$-run has length at least two and some has length at least three, these pairs put $m-2$ letters $a$ in $2m-4$ consecutive positions. Spacing at least three requires at least $1+3(m-3)=3m-8$ positions, too many since $m\ge5$.
2. Otherwise the $b$-runs have lengths one and two, both occurring. The difference $\#b-\#a$ is the number of double $b$-runs and is odd and positive. Complementary pairs are mixed, so the difference is entirely accounted for within the five positions around any $bab$. The central letter is $a$, hence the difference is at most three. If it is three, these five letters read $bbabb$ about **every** $a$, contradicting a singleton $b$-run. If it is one, there is just one $bb$ pair. Cutting between its two letters leaves an alternating linear word; all $a$'s have the same parity, contrary to closure.

### The two period-three words

In the remaining cases one letter is isolated and the other always occurs in runs of two. Thus $h=3r$ with $r$ odd and $r\ge5$ (since $h\ge11$), so $m\ge7$. The word and the ordinary side and exterior-angle sequences have period three; multiplying indices by two permutes the three residue classes.

* For $aab$ repeated cyclically, $|V_{m-1}|=r$ from the $aa$ pairs. Every three consecutive sides contain a $b$, whose side excess is at least one. By (1) each step-three excess is at least one. If step-three lengths differ, the larger has excess two and occurs at least $r$ times by periodicity. Then $|V_3|\ge r$ and strict growth up to $m-1$ contradicts $|V_{m-1}|=r<h$.
  
  If all step-three lengths agree, the map $p_j\mapsto p_{j+3}$ is realized by one rotation. Indeed the sum of three consecutive exterior angles is $2\pi/r$, so rotating by that angle and translating to send $p_0$ to $p_3$ matches each successive side. A direct isometry with this nonzero angle is a rotation; the common displacement length is $2\sin(\pi/r)$ times the distance to its center. Thus all points are concyclic. At each vertex there are two distinct diameter neighbors, which on this circle must be at fixed angular offsets $\pm\psi$ (the antipodal case has just one). Following the graph cycle without backtracking traverses a single orbit of rotation by $\psi$, of size $h$, hence a regular $h$-gon.
* For $abb$ repeated cyclically, $|V_{m-1}|=2r$ from mixed pairs. Every step-two chord contains at least one $b$ side, so has excess at least one. Its two possible lengths are distinct, the larger from $bab$, hence the $r$ starts of $bab$ have excess two. They form a single residue class modulo three in ordinary indices. By (1) the starts and their shift by one force $|V_3|\ge2r$, again contradicting strict growth.

This ends the nonregular case and proves Theorem 1. No word enumeration or numerical root-finding is used.

## 5. Extra sites: proof of Theorem 2

The following one-point observation gives a stronger quantitative obstruction. It uses the cyclotomic doubling map, independently of the rank argument above.

**Lemma.** For odd $h=2m+1\ge11$, adjoining one new noncentral point to $R_h$ without increasing the diameter gives at least $h-2$ distinct distances.

Normalize the regular cycle vertices to the unit circle centered at zero. Put $\zeta=e^{2\pi i/h}$ and $s_i=\zeta^i+\zeta^{-i}$ for $0\le i\le m$. These real numbers are strictly decreasing. The old squared distances are $2-s_j$ for $1\le j\le m$, with diameter squared $D^2=2+2\cos(\pi/h)<4$.

If all distances from the new site to the vertices differ there are already at least $h$ lengths. Otherwise two agree and the site is on the perpendicular bisector of a chord, a symmetry axis of the regular polygon. For odd $h$ each such axis passes through a vertex: the bisector of vertices with indices $a,b$ has direction $(a+b)\pi/h$ modulo $\pi$, and $2c\equiv a+b\bmod h$ has a solution. Rotate that vertex to 1. The site now has a real signed coordinate $\rho\ne0$.

In fact $|\rho|<1$. If $\rho\ge1$, its squared distance to $\zeta^m$ is $1+\rho^2+2\rho\cos(\pi/h)\ge D^2$, strictly greater unless $\rho=1$, an already occupied vertex. If $\rho<0$, its distance to 1 is $1+|\rho|\le D<2$.

There are $m+1$ distinct new-site squared distances $1+\rho^2-\rho s_i$, $0\le i\le m$. A match to an old label means
$$
s_j=\rho s_i+1-\rho^2,\qquad 1\le j\le m.
$$
If there are at least two matches, subtract two such equations with different $i$ to get $\rho\in\mathbb Q(\zeta)$.

For odd $h$ the automorphism $\sigma:\zeta\mapsto\zeta^2$ of this field satisfies $\sigma(s_i)=s_i^2-2$. To see the automorphism directly, write $X^h-1=f(X)g(X)$ with $f$ the monic minimal polynomial of $\zeta$, both factors integral by Gauss's lemma. If $f(\zeta^2)\ne0$, then $f(X)$ divides $g(X^2)$ and modulo two $\overline f$ divides $\overline g^{\,2}$. This contradicts squarefreeness of $X^h-1$ modulo two, since $h$ is odd. Thus $\zeta^2$ is a root of $f$, and generates the same field.

Applying $\sigma$ to every match and substituting its original equation shows that each matched $s_i$ solves the same equation in $x$:
$$
(\rho x+1-\rho^2)^2-2=\sigma(\rho)(x^2-2)+1-\sigma(\rho)^2.
$$
Its difference polynomial has degree at most two and nonzero linear coefficient $2\rho(1-\rho^2)$. Hence at most two distinct $s_i$ can match. This also holds trivially when the initial number of matches was below two. The union of the two palettes has at least $m+(m+1)-2=h-2$ labels, proving the lemma.

By Theorem 1 the diameter vertices are regular. Since $h-2=2m-1>m+2$ for $m\ge5$, the lemma excludes every additional site except the center. The center adds just the length one, not a chord because $6\nmid h$, and preserves the active cycle since $1<D$. Conversely in the regular polygon the longest chords have step $m$, which is coprime to $2m+1$, so these two configurations indeed have the stated diameter graph. This proves Theorem 2.

For instance, a twenty-site planar set with at most eight distances cannot have active diameter graph $C_{13}$: putting $k=8$ gives at most fourteen sites. This corollary addresses only that graph type.

## Optional checks

Use Python 3.10+ with assertions enabled, standard library only:

```sh
python3 -B diagnostics.py > words.txt
cmp words.txt diagnostics.txt
```

`diagnostics.py` is optional adversarial testing, not a premise. For odd $11\le h\le21$ it checks abstract words after the exclusion of zero-excess penultimate chords. Letters are indexed from 0 by size, starting with a minimum. With two or three symbols, different adjacent index sums give strictly ordered $f$ values by (5); only $ac$ and $bb$ can tie in the ternary case, and they have the same sum. Thus two different sums suffice in the search: one sum would force period two, and three would give three values. The smaller sum corresponds to upper excess. The program checks ordinary-index subchord bounds, the binary parity obstruction, the rank possibilities for step-two lengths ordered as in Section 4, and whether a period-three word is forced to have equal step-three lengths. It uses the most permissive rank for the larger binary side. The five counts in a row are words generated, parity survivors, side-bound survivors, admissible word/step-two-rank assignments, and survivors of the period-three test. This is a finite consistency check of the case analysis, not an exhaustive test of arbitrary real polygons.
