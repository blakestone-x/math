# From a sublinear heavy circle to the linear case

This proves [Theorem B](theorem.md). Fix $C\ge1$ and $0<\epsilon<1/4$. Assume $L\le Cn$, and suppose some circle about $O$ contains at least $n^{3/4+\epsilon}$ sites. Let $m$ be the largest population of a shell about $O$. We prove
$$
                         m\ge c_C n                                  \tag{1}
$$
for some $c_C>0$ independent of $\epsilon$, once $n$ is sufficiently large depending on $C,\epsilon$. The entire-set shell bound then follows from Theorem A. For the rarity conclusion one can take $C=1$ since $L>n$ already gives more than $n/2$ rare lengths. Thus the linear rarity constant in Theorem B can be absolute.

Write $X_i$ for the population at radius $r_i>0$, $m_i=|X_i|$, $A_i$ for its angular set and $Y=S\setminus\{O\}$. Set $q=n/m\ge1$. Constants in the next estimates may depend on $C$ and the indicated fixed population fractions, but not on the actual radii.

## 1. Each large shell has many partners with large energy

Fix $a>0$ and a shell with $m_i\ge a m$. Count the ordered equalities
$$
         |x-p|=|x'-p'|,\qquad x,x'\in X_i,\quad p,p'\in Y .
$$
There are at least $c_0 m^2 n$ such equalities for $c_0=a^2/(4C)$, by applying Cauchy–Schwarz to the at least $m_i(n-2)$ positive pairs for $n\ge4$.

The count with $|p-O|\ne|p'-O|$ is $o(m^2n)$ uniformly. Here we need the **unbalanced** version of the calculation in [1973 §3](../near-nine-sevenths-superlinear-rarity-1973/theorem.md). After rescaling the shell to radius one, that proof gives one incidence per equality between at most $m^2$ parameter points and at most $n^2$ degree-four curves lying in a projective linear family of dimension four and complexity one. No two of these curves share an irreducible component, by the component check there: the two coefficient vectors are nonzero and the constant in their linear circle relation is nonzero precisely because the radii differ. This step does not require $X_i$ and $Y$ disjoint. The original energy split is from [Sheffer–Zahl–de Zeeuw §4](https://arxiv.org/pdf/1308.5620#page=8).

Using [Sharir–Zahl, Theorem 1.3, §3.2](https://arxiv.org/pdf/1604.07877#page=14) with exponent parameter $\epsilon/4$ gives
$$
 O_\epsilon\big(m n^{7/4+\epsilon/2}
                  +m^{4/3}n^{4/3}+m^2+n^2\big).
$$
After division by $m^2 n$ the first term is at most $n^{-\epsilon/2}$ and the second at most $n^{-1/6-2\epsilon/3}$; the others also vanish. This is where the hypothesis $m\ge n^{3/4+\epsilon}$ enters.

Write $E_{ij}$ for the equalities with both $p,p'$ in $X_j$. We now have
$$
                  \sum_j E_{ij}\ge c_0m^2 n/2,\qquad
                  E_{ij}\le 2m m_j^2.                               \tag{2}
$$
For the upper bound fix $x,p,p'$: the circle at $p'$ of radius $|x-p|$ meets the circle at $O$ containing $X_i$ in at most two points since $p'\ne O$.

Put $b=c_0/16$. Those $j$ with $m_j<bm$ contribute at most $2bm^2n$ in total. At most $n/(bm)$ others remain. Of these, those with $E_{ij}<\gamma m^3$, $\gamma=b c_0/8$, contribute at most $c_0m^2 n/8$. Consequently at least $(c_0/8)q$ different $j$ satisfy both
$$
                     m_j\ge b m,\qquad E_{ij}\ge\gamma m^3,           \tag{3}
$$
since each contributes at most $2m^3$.

Apply this first to a largest shell ($a=1$), then to every shell found in that application (use the first value of $b$ as the new $a$). Forgetting order costs a factor of at most two. There are at least $c_1 q^2$ different **unordered** pairs of radii, repetitions permitted, admitting an ordering $i,j$ with
$$
                              E_{ij}\ge c_2 m^3,                     \tag{4}
$$
for constants $c_1,c_2>0$ depending only on $C$. No large collection of radii is assumed in advance.

## 2. A small angular destination set without a doubling hypothesis

Fix one such ordered pair. In $\mathbb T$ let
$$
              h(\theta)=|\{(x,y)\in A_i\times A_j:x-y=\theta\}|.
$$
The equality of squared distances determined by differences $\theta,\theta'$ requires $\theta'=\pm\theta$. Therefore by $2ab\le a^2+b^2$,
$$
         c_2m^3\le E_{ij}\le2\sum_\theta h(\theta)^2,\qquad
            \sum_\theta h(\theta)\le m^2,\qquad h(\theta)\le m.
$$
Put $\beta=c_2/4$. The set
$$
                      V=\{\theta:h(\theta)\ge\beta m\}
$$
has size at most $m/\beta$ and carries at least $\beta m^2$ pairs: all other differences together contribute at most $\beta m^3$ to the sum of squares, and $h^2\le m h$. Regard the pairs with differences in $V$ as edges of a bipartite graph, using two copies if $i=j$. Discard left vertices having fewer than $\beta m/2$ neighbors and their incident edges; at least $\beta m^2/2$ edges remain. Some right vertex $y_*$ has at least $\beta m/2$ remaining neighbors.

Let $X$ consist of $x-y_*$ for those remaining neighbors $x$. Then $X$ contains at least $\beta m/2$ differences and gives at least $\beta m/4-1$ distinct positive squared distances via $f_{r_i,r_j}$. For **each** such $x-y_*$ there are at least $\beta m/2$ available shifts $u-y_*$ with $u\in A_j$ and
$$
                    (x-y_*)-(u-y_*)=x-u\in V.
$$
Thus this domain satisfies [the angular overlap condition (2)](theorem.md) with size parameter $m$, shift pool $A_j-y_*$ and destinations $V$. It does not matter that the choices of $X,y_*,V$ may be different for every radius pair.

## 3. Counting the lists

For all large $n$ we have at least $c_1q^2$ lists of at least $\delta m$ distinct positive squared distances each, where $\delta=\beta/8$. They have pairwise intersections at most $K m^{2/3}$ by [the angular overlap estimate (3)](theorem.md), with $K$ depending only on $C$.

Choose a fixed $B>2C/\delta$, and let $t=\lceil B q\rceil$. If $q\ge (B+1)/c_1$ there are at least $t$ lists. The union of any $t$ would give
$$
             L\ \ge\ t\delta m-Kt^2m^{2/3}
                    \ \ge\ B\delta n-O_C(n^2/m^{4/3}) .
$$
But $n^2/m^{4/3}\le n^{1-4\epsilon/3}=o(n)$, contradicting $L\le Cn$ for large $n$. Thus $q<(B+1)/c_1$, proving (1).

This argument gives a threshold with a fixed positive exponent margin. It does not establish the endpoint $m\asymp n^{3/4}$, an optimal exponent, or a sufficient threshold for every finite $n$.
