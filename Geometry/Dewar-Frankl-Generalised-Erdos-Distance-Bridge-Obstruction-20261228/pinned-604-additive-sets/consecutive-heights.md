# Heights from consecutive rotations and repeated chords

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation spaces](rotation-spaces.md) · [Dilate height](dilate-height.md) · [Consecutive chords](arcs.md) · [Effective lines](effective-lines.md) · [Checks](check_consecutive_heights.py) · [Output](consecutive-heights-results.txt)

## 1. Statement

Take $n\ge3$ distinct sites $P\subset\mathbb C$. Let $D_x$ count positive distances at $x$ and put
$$
          L=\log(2n),\qquad \rho=n^{-2}\sum_x D_x,\qquad
          B=\{x:D_x\le n/10\}.
$$
Fix a list $\mathcal U$ of at most $m\ge1$ rotations for the entire configuration and write $k=\log(2m)$. Use an integer $1\le j\le1/\rho$. Draw an ordered pair of distinct sites $x,y$ uniformly. On the circle centered at $x$ through $y$, if it has at least $2j$ sites, draw a uniform integer $d\in[j,2j)$ and take $z$ the $d$-th site after $y$ in counterclockwise order. Count a hit if
$$
                              u=\frac{z-x}{y-x}\in\mathcal U .
$$
Smaller circles count as misses. In particular $j=1$ tests the next site. Normalize by any distinct $p,q\in B$, setting
$$
            w_a=(a-p)/(q-p),\qquad K_B=\mathbb Q(w_a,\overline{w_a}:a\in B),
                       \qquad D=[K_B:\mathbb Q] .
$$
The field is independent of this choice and may initially have infinite degree.

Use absolute logarithmic Weil heights $h$, with infinite height for transcendental numbers. For a finite set $A$ of algebraic numbers, take a number field containing them, absolute values extending the usual ones on $\mathbb Q$, weights $\omega_v$ given by local degrees divided by field degree, and put
$$
                  h_*(A)=\sum_v\omega_v\max_{a\in A}\log^+|a|_v .
$$
Take $\log^+0=0$. Thus $h(a)=h_*(\{a\})$ and $h_*(A)$ is independent of the containing field. We use the product formula.

**Claim.** For every fixed $0<\delta<1$, suppose
$$
                         \rho\le c_\delta,\qquad L\ge C_\delta k^3          \tag{1}
$$
with sufficiently small and large constants respectively. If the hit probability is at least $\delta$, then

* $D\ll_\delta k$, and the probability of a hit with $D h(u)>C'_\delta k^3$ is less than $\delta/2$,
* for some $A\subseteq B$ with $|A|\gg_\delta n$ we have
$$
        \max_{a\in B} D h(w_a)\ll_\delta kL^2,\qquad
        D h_*(\{w_a:a\in A\})\ll_\delta kL(L+m)                            \tag{2}
$$
in every normalization above.

The estimates concern the original configuration. On a failure of the sharp maximum estimate in [Erdős 604](https://www.erdosproblems.com/604) eventually $B=P$. On a failure of the sum estimate $|B|=(1-o(1))n$. A list of size polynomial in $\log n$ achieving positive constant success then forces degree $O(\log\log n)$ and individual logarithmic heights $O(L^2\log L/D)$.

For the consecutive experiment there may be only **one** successful partner at a starting arm $x,y$. We will instead use other pins giving the same chord $y,z$. To compare the coefficients at those pins we use a linear system on additive pieces, then a projective incidence bound. For (2) we use a second system with individual sites in place of pieces.

## 2. A supply of coefficients of small height

Work with any sublist giving at least $\eta n(n-1)j$ hit triples for a fixed $\eta>0$. Throughout the construction constants may depend on $\eta$. Assume (1) with suitably chosen constants for this $\eta$. By [Rotation spaces (1)](rotation-spaces.md) (RS), $D\ll_\eta k$, using its window version and taking the constant in (1) large enough that $k$ is sufficiently small compared with $\sqrt L$.

We use [Dilate height §3, equation (6)](dilate-height.md) (DH). Suppose for a finite set $F\subset\mathbb C$ and nonzero $\lambda$ that $|F+\lambda F|\le H |F|$. Suppose $4F-4F$ contains a box
$$
                v_0+\sum_i [0,N-1]_{\mathbb Z}\,v_i,\qquad
                r_0=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{v_i\}>0 .
$$
For $\log N\ge C\log(2H)$ with $C$ large enough, DH gives algebraicity and
$$
                            h(\lambda)\ll 1+\log(2H)/r_0 .                 \tag{3}
$$
We will apply this with $\log(2H)=O_\eta(k)$ and $r_0\ge D/16$.

### Extracting pieces

Use [Rotation spaces §3](rotation-spaces.md) with $K=C_\eta m$ for a sufficiently large constant. That extraction partitions part of $P$ into at most $4K$ disjoint pieces of size at least $n/(4K)$ with difference sets of size $n\exp(O_\eta(k))$ or smaller. Discard hits meeting the residual set and combinations of rotation and three pieces with fewer than $n^2/K^4$ hits, counting for this threshold **all** comparisons of the sublist before restricting to windows. The cost is $O(mn^2/K)$ triples, at most $\eta n^2 j/10$. For each remaining hit, write $A_a$ for the piece of $a$. We have
$$
                  |(1-u) A_x-A_z|,\quad |u A_y-A_z|
                                        \le n\exp(O_\eta(k)).              \tag{4}
$$
Indeed fixing the second input in $z=(1-u)x+uy$ gives a translate of $(1-u)A_x$ meeting $A_z$ in at least $n/K^4$ elements, for some such input. Apply the Ruzsa triangle inequality through the intersection, and similarly fix the first input.

### First targets with many long directions

Fix $N=\lceil\exp(C_2(\eta)k)\rceil$ for a large constant to be specified below. For each piece $F$ take the progression of [Dyadic sampler (1)](dyadic-sampler.md) in $4F-4F$ as in DH §4, fixing all axes of length below $N$ at zero. Let $W_F$ be the rational span of the surviving directions. The box in (3) on these directions is available by restricting each surviving axis to $N$ consecutive digits. To count the cosets, **keep the full lengths** of the surviving axes. As in DH (10) this gives
$$
                         \log|F\bmod W_F|\ll_\eta k^3 .
$$
Indeed the original proper progression has rank $O_\eta(k^2)$ and log size at least $\log n-O_\eta(k^2\log(2+k))$. Deleting the short axes costs only $O_\eta(k^3)$ in the logarithm. Adding one representative of each occupied coset to this remaining progression gives disjoint translates in $5F-4F$, of size together at most $n\exp(O_\eta(k))$ by Plünnecke–Ruzsa.

Discard hits with $\dim W_{A_y}<D/16$ at their **first** target. They cost at most $\eta n^2 j/10$. Here is the argument of DH §4 adapted to windows. Take the entropy parameter $s$ of RS (3) uniformly in $[2L/D,4L/D]$. On a piece of this low rank, for a uniform variable $Y$ on the piece the coset bound gives $f_Y(W_{A_y})\ge L/2$, taking the constant in (1) sufficiently large. The objective $f_Y(W_{A_y})-s\dim W_{A_y}$ is positive. Thus the maximizing subspace $V_y$ from RS has dimension between one and $L/s\le D/2$.

For each such hit (4) and the entropy estimate RS (5) give
$$
                      (1-u)V_x=u V_y=V_z
$$
except with probability $O_\eta(kD/L)<1/2$ in $s$. Indeed apply RS (5) to independent uniform variables on $(1-u)A_x,-A_z$, then on $uA_y,-A_z$. Some fixed $s$ therefore keeps at least half these hits with exact transport and all three dimensions positive and below $D$. On this family apply RS §§4–5. Each stabilizer field has degree strictly below $D$, so a line over its conjugation-stable subfield has at most $8\rho n+2$ sites by the circumcenter argument there. Each projective line with different spaces has at most $4K\le\sqrt n$ sites. RS §5 bounds the retained probability by $O((j\rho^2)^{1/4})$, sufficiently small since $j\rho^2\le\rho$. This proves the discard estimate.

### Pruning

Prune the remaining triples to obtain a nonempty family $\mathcal H$ satisfying

1. each used pin and each used target occurs in its role in at least $\gamma n j$ triples, counting the two target roles together,
2. at least $R$ distinct pins witness each used ordered chord.

Here $\gamma>0$ is small depending only on $\eta$, and $R$ is a large fixed integer depending on $\gamma$, chosen in §4. Repeatedly delete all triples at a deficient pin, target or chord until none qualifies. The two site deletions cost at most $2\gamma n^2 j$. The triples deleted at chords form a single subfamily of multiplicity at most $R$ per ordered chord. By [Consecutive chords (3)](arcs.md) they cost
$$
                 O\big(n^2j(R/n+(Rj\rho^2)^{1/3})\big)
$$
in total. Since $j\rho^2\le\rho$, at least $\eta n^2j/4$ triples remain for the choices above. At one pin a target occurs at most $2j$ times, by the $j$ possible steps and the two target roles.

### Scaling along short paths

Form a graph on the pieces used by $\mathcal H$. For each triple add three directed edges with coefficients as follows.
$$
       A_x\xrightarrow{\,1-u\,} A_z,\qquad
       A_y\xrightarrow{\,u\,} A_z,\qquad
       A_x\xrightarrow{\,(1-u)/u\,} A_y .
$$
Include reverse edges with reciprocal coefficients, permitting loops and multiple edges. Every edge $G\xrightarrow{\lambda} F$ satisfies
$$
                       |\lambda G-F|\le n\exp(O_\eta(k)).
$$
This is (4) or follows by composing two such estimates. Indeed for a path of two edges with intermediate piece $F$, multiply the first difference set by the second coefficient, then apply the Ruzsa triangle inequality through that same multiple of $F$. The loss from $n/|F|$ is at most $4K$. Thus a path of bounded length depending on $\eta$ satisfies the same estimate with coefficient the product along the path.

Every component has diameter $O_\eta(1)$. The neighboring pieces of each vertex, counting itself in case of a loop, have total size at least $\gamma n/2$. In fact take any used site of the piece. If used as pin, its hits reach at least $\gamma n/2$ distinct targets, and as a target it is reached by at least that many pins. On a shortest path the neighborhoods at every third vertex are disjoint, proving the assertion. Retain one component with $\gg_\eta n^2j$ triples and keep the notation $\mathcal H$. Such a component exists since the same neighborhood bound gives $O_\eta(1)$ components. The two pruning properties persist since no participating site or ordered chord is split.

Choose as root a piece $F_0$ containing the first target $y$ of a triple in this component, so $\dim W_{F_0}\ge D/16$. Give each piece a nonzero scalar $v$ equal to the product on a shortest path from $F_0$, using one fixed path for that piece. Write $v_a$ for the scalar of the piece of a site $a$. No bound on these scalars is assumed. For each hit put
$$
                   \alpha=u v_y/v_z,\qquad \beta=(1-u)v_x/v_z .
$$
Each is the coefficient of a closed path at $F_0$ of bounded length. Hence $|\alpha F_0-F_0|,|\beta F_0-F_0|\le n\exp(O_\eta(k))$. Since $|F_0|\ge n/(4K)$ we can take $\log(2H)=O_\eta(k)$ in (3) for $-\alpha,-\beta$. Choose $C_2(\eta)$ large enough for this application. The path length depends only on $\gamma$, which can be fixed in terms of $\eta$ before choosing $C_2$. The piece estimates (4) likewise precede the choice of $C_2$. We then choose the constants in (1) to justify the preceding low-rank discard.

Apply (3) with $r_0=\dim W_{F_0}\ge D/16$. Since $D\ll_\eta k$, the additive constant in (3) is $O_\eta(k/D)$. We obtain
$$
              D h(\alpha),D h(\beta)\ll_\eta k,\qquad
              \frac{(1,z)}{v_z}=
                   \alpha\frac{(1,y)}{v_y}+\beta\frac{(1,x)}{v_x}.        \tag{5}
$$
The coefficients are nonzero algebraic numbers. Later we use the first coordinate alone and then both coordinates.

## 3. Growing expressions and lifting the sites

Use one of two versions of the following construction.

* **Pieces.** The unknown is $1/v_a$, the same on a whole piece. Start with the used targets in a piece containing the most of them. Its size among used targets is $\gg_\eta n/K$, by the triple count and the bound $2nj$ per target. This one piece supplies one formal variable. In this version put $J=k$.
* **Sites.** The unknown is the vector $(1,a)/v_a$. Start with one used target and one formal vector variable. Put $J=L$.

The known target set $T$ here consists of used targets whose unknowns have been expressed as linear forms in the formal variables, with coefficient rows over $\overline{\mathbb Q}$. In the pieces version whenever a target piece is added we include all used targets in that piece, with a common expression. Equalities of expressions in this construction are required at the actual values of the formal variables. They need not hold identically.

Write $s=|T|$. At least $\gamma nsj$ target occurrences are in $T$. If at least $\gamma nsj/2$ occurrences have the other target outside $T$, choose a pin receiving at least $\gamma sj/2$ of these crossing triples. Take its unknown as one fresh variable, allowing repeated copies of actual values. Express the other targets by (5) from this variable and one previous expression each, solving for either target as appropriate. Each new site occurs in at most $2j$ triples at the pin. Thus $s$ grows by a factor at least $1+\gamma/4$. Choose just one expression per new target or per new piece as required. Repeat. There are $O_\eta(J)$ steps and variables.

When this stops take **all** internal triples of $\mathcal H$, meaning both targets lie in $T$. There are at least $\gamma nsj/4$ of them. Each participating pin can now be expressed from two targets of an internal triple by (5). Choose a single expression for each participating label, keeping an existing expression when present. In the pieces version choose once per piece for the pins also, so any two sites of the same piece have identical coefficient rows. This is valid since all earlier expressions agree with their actual unknowns. In both versions let $e_a$ be the resulting row for a used pin or target at this stage, and take the quotient of the complex row space of the formal variables by the span of the rows
$$
                            e_z-\alpha e_y-\beta e_x                       \tag{6}
$$
on every internal triple. Write $E_a$ for the image of $e_a$. Evaluation at the actual unknowns descends to this quotient.

In the sites version use the projective points represented by $Q_a=E_a$. In the pieces version use the quotient with one further complex coordinate and take
$$
                               Q_a=(E_a,a/v_a).
$$
In both versions evaluation maps these representatives to $(1,a)/v_a$. In particular distinct sites give distinct projective points. Every internal triple lies on one projective line by (5)–(6). The extra coordinate of the pieces version is used only in the incidence argument. We will solve equations involving $E_a$ alone, without height assumptions on this coordinate.

## 4. One line carrying many pins

We show that a single projective line carries $\gg_\eta n$ participating pins, in either version. Use the [complex point-line theorem of Tóth](https://arxiv.org/abs/math/0305283), with a generic linear projection to three complex coordinates preserving the finitely many dependence and independence tests on pairs and triples of representatives. Choose a projective chart avoiding points at infinity. This argument projects only for incidence counts.

For each line supporting an internal triple let $a,b$ count its participating pins and members of $T$, respectively. A site may play both roles. Each line supports at most $2jab$ triples. Also $b\ge2$, and $a\ge R$ because every witness in $\mathcal H$ of a given ordered chord in $T$ gives an internal triple on the same line. Therefore
$$
                              \sum ab\ge \gamma ns/8 .                     \tag{7}
$$
Here the sum is over distinct lines.

If $s$ is bounded in terms of $\gamma$, there are at most $s^2$ lines, giving the claim. Otherwise we bound the contribution from $b\le\sqrt s$. For a large fixed $B_0$, on $B_0\le b\le\sqrt s$ use [Effective lines §4](effective-lines.md). In a dyadic range $t\le b<2t$ there are $O(s^2/t^3)$ lines by the incidence theorem on the targets. Apply the same theorem on these lines with the pins and multiply by $2t$. The range costs
$$
                     O(n^{2/3}s^{4/3}/t+nt+s^2/t^2).
$$
Summing the ranges gives $O(ns/B_0)$ since $s\le n$ and $s\ge B_0^2$ whenever the range is nonempty. Choose $B_0$ sufficiently large depending on $\gamma$.

For $2\le b<B_0$ there are two bounds.

* Using just $s^2$ lines in the incidence estimate with the pins gives $O(B_0(n^{2/3}s^{4/3}+n+s^2))$. This costs at most $\gamma ns/32$ for $s$ sufficiently large and $s/n$ sufficiently small in terms of $B_0,\gamma$.
* When $s/n$ is bounded below in these terms, use $a\ge R$. By the incidence theorem on the pins there are $O(n^2/R^3+n/R)$ such lines. One more application bounds the sum of $a$ by $O(n^2/R^2+n)$. Multiplying by $B_0$ gives at most $\gamma ns/32$ by taking $R$ sufficiently large and then $n$ large. This specifies the threshold for §2.

Thus in the unbounded range a fixed fraction of (7) remains on $b>\sqrt s$. These lines number $O(\sqrt s)$ by the incidence theorem, with total target population $O(s)$ by one further application. Hence some line has $a\gg_\eta n$ as desired.

## 5. Heights on the line

For a coefficient row $e$ use the height of its set of entries in the convention of §1, so a unit coordinate vector has height zero. The individual rows in §3 and (6) have height $O_\eta(Jk/D)$. Indeed each growth step combines one previous row and one unit vector with two scalars of height $O_\eta(k/D)$, using (5) or its rearrangement. At each place take the maximum of the absolute entries and one. Multiplication by a scalar costs its positive log and addition costs at most $\log 2$ at infinite places, in addition to the larger log bound. Thus the height increases by $O_\eta(k/D)$ per step, as $1\ll_\eta k/D$. The final pin expressions and relation rows combine only boundedly many previously bounded rows.

In the quotient, express any given $E_a$ in the span of one or two independent specified images when such membership is known. Cramer's rule in the original row space gives coefficients of height $O_\eta(J^2 k/D)$. Indeed choose independent rows spanning (6), adjoin the specified representatives, select a nonsingular column minor, and use the replaced rows for numerators. Row count is $O_\eta(J)$. Each determinant costs at most the sum of its row heights plus the log factorial of its order by the local triangle inequality. The log factorial is $O_\eta(J^2)$, absorbed since $1\ll_\eta k/D$. Reciprocation preserves height by the product formula. All entries used in these equations are algebraic, even when the initial sites have no height bound.

### Pieces give small relative scalings

Let $X$ consist of the participating pins on the line found in the pieces version. There are at most $4K=o(n)$ pieces by (1), so two different pins $p,q$ on that line belong to one piece. Hence $E_p=E_q\ne0$. Every representative $Q_x$ on their line has first block $E_x$ a scalar multiple of $E_p$. Evaluation gives the scalar $v_p/v_x$. The preceding determinant bound with $J=k$ now gives
$$
                   D h(v_x/v_{x'})\ll_\eta k^3 \qquad(x,x'\in X).           \tag{8}
$$

Each pin of $X$ supports at least $\gamma nj$ triples in the **whole** $\mathcal H$. Among these $\gg_\eta n^2j$ triples there is a common ordered chord at two distinct pins of $X$. In fact deleting all chords used only once within this restriction costs $O(n^2j(1/n+(j\rho^2)^{1/3}))$ by [Consecutive chords (3)](arcs.md), negligible for the choices in (1).

On this chord $y,z$ write $u,u'$ for the two rotations at $x,x'$ and set $r=u/(1-u)$, $r'=u'/(1-u')$. By (5),
$$
             r=\frac{\alpha}{\beta}\frac{v_x}{v_y},\qquad
             r'=\frac{\alpha'}{\beta'}\frac{v_{x'}}{v_y}.
$$
Therefore $\lambda=r/r'$ has height $O_\eta(k^3/D)$ by (8). Since $y\ne z$, different pins give different rotations. Also $r+\bar r=r'+\bar r'=-1$. Thus $\lambda$ cannot be real, since equal real parts would then imply $\lambda=1$. Substitution gives
$$
                  r'=\frac{\bar\lambda-1}{\lambda-\bar\lambda},
                             \qquad r=\lambda r' .
$$
Complex conjugation preserves height, so $D h(u),D h(u')\ll_\eta k^3$ by $u=r/(1+r)$ and the analogous relation. The additive constants in the height inequalities are absorbed by $1\ll_\eta k/D$. All denominators used are nonzero.

We have shown that **any** sublist supplying probability at least $\eta$ has a hit satisfying $D h(u)\le C_\eta' k^3$. The full list has hit probability at least $\delta$, so $D$ is finite and $D\ll_\delta k$. Take $\eta=\delta/2$ and set $C'_\delta$ in the claim at least as large as the bound just obtained for this $\eta$. Applying the argument to the sublist above the threshold shows that its hit probability is less than $\delta/2$. Retain the complementary list, of hit probability at least $\delta/2$ and heights $O_\delta(k^3/D)$.

## 6. Individual sites and simultaneous heights

Run §§2–4 on the retained list of height $O_\delta(k^3/D)$ with the **sites** version, so $J=L$. The coefficients $\alpha,\beta$ still have the sharper individual bound $O_\delta(k/D)$ from (3) and (5). Let $A$ be the participating pins on the resulting line intersected with $B$. We have $|A|\gg_\delta n$ since only $10\rho n$ sites at most are outside $B$. Choose $p_0,q_0$ distinct in $A$ in the same piece. For every $a\in A$ write
$$
                         E_a=c_a E_{p_0}+d_a E_{q_0}
$$
in the quotient. This is possible since $Q_a=E_a$ in this version. Evaluation of both coordinates in (5) gives
$$
        \frac{a-p_0}{q_0-p_0}=d_a\,\frac{v_a}{v_{q_0}} .                  \tag{9}
$$
The corresponding height is $O_\delta(kL^2/D)$ by §5 and the shortest paths, whose scalars have height $O_\delta(k^3/D)$ since each uses boundedly many $u,1-u$ and their inverses.

This individual bound propagates to $B$. Each pin with $D_x\le4\rho n$ has three sites of $A$ on one positive circle by pigeonholing. In the normalized coordinates the circumcenter is given by boundedly many field operations on those sites and their conjugates, as in [Rotation spaces §4](rotation-spaces.md). Noncollinearity makes the two bisector equations nonsingular. This recovers at least $3n/4$ sites. Applying the same argument from them to each pin in $B$ gives the individual bound there.

### Simultaneous coefficient control

For the set $\mathcal F$ of all $\alpha,\beta$ from (5) we have
$$
                             D h_*(\mathcal F)\ll_\delta m k .              \tag{10}
$$
Indeed these numbers belong to the multiplicative group generated by the at most $2m$ nonzero numbers $u,1-u$ on the retained list. In a common number field form the real vectors $(\log|f|_v)_v$ for $f\in\mathcal F$, using just the finite set of places with a nonzero entry. Their real span has dimension at most $2m$ by additivity. Choose from them a basis of maximum volume in that span. The coefficients of any vector on this basis have modulus at most one by replacing one basis element at a time. The zero-dimensional case needs no basis. Therefore
$$
          \max_{f\in\mathcal F}\log^+ |f|_v
               \le\sum_{b\ {\rm in\ basis}} |\log|b|_v| ,
$$
where the $b$ denote corresponding field elements. After summing over places the right side costs twice the sum of the heights by the product formula. This proves (10). The same order holds for the set of scalar factors used to solve (5) in any direction since they use boundedly many products and inverses of elements of $\mathcal F$ and signs. For reciprocals the same basis argument applies, or one can include all negatives of the log vectors at the outset.

Across all expression rows $e_a$, taking the maximum of the entry magnitudes and one at each place now gives simultaneous height $O_\delta(Lmk/D)$. Indeed at each growth step at most a bounded number of scalar factors is used in any single new row. Locally take the old maximum times the maximum scalar bound to a fixed power, allowing bounded factors at infinite places. The final pin recovery also costs only boundedly many such factors. Sum the logs using (10).

In computing $d_a$ use the same basis of (6) with the two adjoined rows for $p_0,q_0$ and the same invertible minor for every $a$. The denominator determinant and the fixed rows in the numerator determinants cost $O_\delta(kL^2/D)$ by the individual bounds of §5. In the varying row use the simultaneous bound $O_\delta(Lmk/D)$. The local determinant expansion thus gives
$$
                            D h_*(\{d_a:a\in A\})\ll_\delta kL(L+m).
$$
Finally $D h_*(\{v_a/v_{q_0}:a\in A\})\ll_\delta m k^3$ directly by the bounded path lengths and summing the heights of all $u,1-u$ and their inverses. This fits the same bound by (1), since $k^2\ll_\delta L$. Apply (9). Changing normalization to any $p,q\in B$ uses one subtraction and division by a fixed nonzero difference, with the extra individual heights bounded as above. This proves (2).

As in DH §4, the progression theorem of Sanders suffices instead under the stronger hypothesis $L\ge C_\delta k^5$. Only the short-axis cost in the coset count changes, to $O_\eta(k^5)$.

## 7. Checks and limitations

Run [the exact diagnostic](check_consecutive_heights.py) and compare with [the saved output](consecutive-heights-results.txt). It checks the short cycle coefficients, the quotient rows in both versions, the use of two pins on one chord, and the finite-place calculation in (10). It does not verify the asymptotic incidence, sampling or dilate estimates.

The proof concerns one list for the whole configuration. The simultaneous height estimate applies to a positive fraction of the sites. Circumcenters preserve individual bounds but can introduce new denominators at each pin. Neither a sufficiently small global list nor a sharp sum estimate for arbitrary sites of the resulting heights has been established. The unrestricted sharp question in [Erdős 604](https://www.erdosproblems.com/604) remains open.
