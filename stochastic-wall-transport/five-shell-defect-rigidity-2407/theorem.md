# Two high-shell rigidity tests in five coordinates

Let $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$, empty for negative $m$, and $e_q(x)=\exp(iq\cdot x)$ on the standard torus $\mathbb R^3/(2\pi\mathbb Z)^3$. A shell-$m$ field has Fourier support in $S_m$. The rank of a real field is the dimension of the fixed real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients.

## 1. The result

**Theorem.** Let $P$ be a real unit field on shell 32 of rank at least four in $\mathbb R^5$. Let $Y$ in the same space be a real field on $n=2466$ or $2467$, perpendicular pointwise to $P$, and suppose
$$
              |Y|^2=1-\sum_{j\in I_n} c_j^2,\qquad
 I_{2466}=\{2433,2025\},\quad I_{2467}=\{2434,2026,1\}.
$$
Here the $c_j$ are arbitrary real scalar shell-$j$ fields, possibly zero. Then every $c_j$ vanishes, and $P,Y$ both span the same real four-space $V$. In complex coordinates on $V$, after signed permutations of the torus coordinates, their full forms are
$$
  P=e_u(a e_v,b e_{-v}),\qquad Y=\zeta e_w(b e_v,-a e_{-v}),
      \qquad a,b>0,\quad a^2+b^2=1,\quad |\zeta|=1,
                                                                    \tag{1}
$$
where
$$
\begin{array}{c|cc}
 n&u&v\\ \hline
2466 &(4,0,0)&(0,0,4)\\
2467 &(2,2,4)&(2,-2,0)
\end{array}
\qquad w\perp v,\quad w\in S_{n-|v|^2}.
$$
Conversely all the displayed choices work with zero defects. For each $m\in\{33,441,2466,2467\}\setminus\{n\}$, **every** real shell-$m$ field $Z$ pointwise perpendicular to both $P,Y$ takes values in the fixed line $V^\perp$, **except** when $(n,m)=(2466,33)$. In that case its full form is
$$
                  Z=iP g+K e,\qquad
                     \operatorname{supp}g\subseteq\{\pm(0,1,0)\},
$$
with $e$ any fixed real unit vector spanning $V^\perp$, $K$ a real scalar on shell 33 and $g$ real. Multiplication by $i$ here acts on both complex coordinates of $V$. In all cases the component in $V^\perp$ is an arbitrary real scalar on shell $m$ times $e$. No norm or nonvanishing hypothesis is imposed on $Z$.

**Application.** In a real pointwise orthonormal frame in nine coordinates on shells $32,33,441,2466,2467$, the following five pairs cannot both be singletons (fields supported on exactly one antipodal pair):
$$
        \{33,441\},\quad\{33,2466\},\quad\{441,2466\},
              \quad\{33,2467\},\quad\{441,2467\}.
$$
The pair $\{2466,2467\}$ and cases involving shell 32 are not asserted here. This does not decide whether a nine-coordinate frame exists.

The abstract theorem is self-contained. Its methods include the [five-coordinate two-term argument, §2](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/stochastic-wall-transport/five-shell-low-triple-sharp-six-2404/theorem.md) and high-shell matching as in the [shell-32 interaction argument](https://github.com/blakestone-x/math/blob/7dd384df92766eb65bfa2706faa440d1a968c9d4/stochastic-wall-transport/five-shell-oblique-interaction-2390/theorem.md). The only earlier result needed in the application is specified in §6.

## 2. Matching and rigidity of the low column

Use bilinear products on complexifications; opposite coefficients of a real field are conjugate. Interpreting ordered pairs of real axes as complex coordinates, the real metric is the real part of the Hermitian product. A star denotes conjugation of values and reverses frequencies. We use that nonzero scalar Laurent polynomials have nonzero product, so their top heights in any direction add by multiplying their extreme layers. In particular constant positive modulus forces a scalar to be a monomial times a constant.

A sum of squares of real scalar fields on pairwise distinct positive shells cannot equal 1. If any field is nonzero, take an occupied frequency on the largest occupied shell. The doubled coefficient there is nonzero by strict convexity and beyond the radii from the other squares. If all fields vanish the assertion is immediate. In particular $Y$ cannot be identically zero.

Join different vertices of $S_n$ when their difference lies in $S_{32}-S_{32}$. The [checker](verify.py) gives the following matchings, with absolute types sorted.

| $n$ | Isolates | Half-difference $s$ of an edge | Number of edges |
|---:|---:|---|---:|
| 2466 | 600 | $(0,0,4)$ | 36 |
| 2466 | same | $(0,4,4)$ | 24 |
| 2467 | 120 | $(0,2,2)$ | 24 |

All half-differences are integral. Every edge sum is unique up to order in the full shell, of squared length $4(n-|s|^2)>4\max I_n$. Thus the two endpoint coefficients of $Y$ are perpendicular by the given squared norm: the scalar terms cannot reach this sum. Also every individual coefficient is isotropic, by the same radius comparison at the unique doubling.

Each component polynomial of $Y$ annihilates $P$, since no mixed sum can repeat between different components. A nonzero isotropic vector cannot annihilate $P$ identically: the fixed real span of $P$ has codimension at most one. Hence isolates vanish. On every occupied edge the endpoint coefficients $H_+,H_-$ are independent; otherwise its polynomial is a nonzero scalar times a fixed isotropic vector, impossible by Laurent cancellation. Thus each occupied edge gives a totally isotropic plane $E$ and
$$
                     (H_+e_s+H_-e_{-s})\cdot P=0,                  \tag{2}
$$
after removing the center exponential.

Here are the details of the five-coordinate restriction. The plane $E$ meets its conjugate trivially by positivity of $z\cdot\bar z$ for $z\ne0$. The sum $E+\bar E$ complexifies a real four-space $W$. Use a Hermitian orthonormal basis of $E$, representing a complex two-vector in $W$ by $(U+\bar U)/\sqrt2$ for its lift $U$ in this basis. Write $h_\pm$ for the two coordinate vectors of $H_\pm$ in $E$, and $Z_q$ for the complex-coordinate Fourier coefficients of $P_W$. Then (2) reads
$$
          \sum_{q\in S_{32},\ \sigma=\pm} Z_q^\dagger h_\sigma
                                           e_{\sigma s-q}=0.
$$
Pairs of colliding terms use $q=l\pm s$ with
$$
              l\in T_{32}(s),\qquad T_t(d)=S_{t-|d|^2}\cap d^\perp.
$$
No point can serve in both shifted sets, by height. On each such pair the two coefficients annihilate $h_-,h_+$ respectively and their two remaining products sum to zero. At all other points both products vanish. Therefore
$$
           P_W=F L,\quad F=C_+e_s+C_-e_{-s},\qquad
                                 \operatorname{supp}L\subseteq T_{32}(s),
$$
where $C_\pm$ are the columns of the inverse Hermitian transpose of $(h_+,h_-)$ with the second column negated. Here $L\ne0$ by rank. We also have $|s|^2<32$: equality would give just $\pm s$ in the real projection, and with one extra coordinate rank at most three. This excludes every edge of half-difference type $(0,4,4)$.

For the remaining real coordinate $r$ of $P$ write
$$
             1=r^2+(d+\gamma e_{2s}+\bar\gamma e_{-2s})|L|^2,
                           \qquad d=|C_+|^2+|C_-|^2>0.
$$
If $\gamma\ne0$, $r$ has top and bottom heights $\pm|s|^2$ along $s$. No intermediate layer is possible: the product of the top and the second-highest layers, counted twice, would be a nonzero layer of $r^2$ strictly between heights $0$ and $2|s|^2$, with no other contribution. Thus $r=e_s R+e_{-s}R^*$ with $R$ on $T_{32}(s)$. The top and central layers give
$$
                    R^2=-\gamma |L|^2,\qquad 2|R|^2+d|L|^2=1.
$$
Taking absolute values in the first equation forces $|L|^2$ constant positive, then $R^2$ constant nonzero, impossible since $32-|s|^2>0$. Hence $\gamma=0$. At twice any occupied frequency of $r$ the square $r^2$ would contribute alone, so $r=0$. Now $L$ is a monomial of constant modulus, and $C_\pm$ are Hermitian perpendicular by constancy of $|F|^2$.

Consequently $P$ has exactly two pairs represented by $l\pm s$, $l\in T_{32}(s)$, with two perpendicular circular planes spanning $W$. This holds for **each** occupied high edge. They all have $W=V$, the span of $P$, so $Y$ also takes values in $V$, and it spans $V$ since any occupied edge and its conjugate do. In suitable orthonormal complex coordinates write $P=(a e_p,b e_{r_0})$ with $p=u+v,\ r_0=u-v$, $a,b>0$, $a^2+b^2=1$, taking $v=s,u=l$ for one such edge. For $|s|^2=16$, $l$ is a perpendicular signed coordinate vector of length four. For $s=(2,-2,0)$, $T_{32}(s)$ consists of $(\pm2,\pm2,\pm4)$ with the first two entries equal. Thus a signed permutation gives the two normalizations in (1).

## 3. The four projected lists

Let $F'$ be any shell-$m$ field perpendicular to $P$, and $(F_1,F_2)$ its projection to $V$. The equation
$$
  a e_{-p} F_1+b e_{-r_0}F_2+a e_p F_1^*+b e_{r_0}F_2^*=0
$$
has four possible lists $S_m-p,S_m-r_0,S_m+p,S_m+r_0$. For the cases below these have no triple intersections. In order $12,13,14,23,24,34$ the pair intersections are
$$
 T_m(v)-u,\quad T_m(p),\quad T_m(u)-v,\quad T_m(u)+v,\quad
                  T_m(r_0),\quad T_m(v)+u .
$$
Matching entries gives
$$
 (F_1,F_2)=(b e_v X+b e_u T+i e_p g,\
                    -a e_{-v}X-a e_u T^*+i e_{r_0}h).              \tag{3}
$$
Here $X,T$ are complex scalars on $T_m(v),T_m(u)$, and $g,h$ real scalars on $T_m(p),T_m(r_0)$ respectively. Indeed lists 1 and 2 give the ratio $b:-a$ on each pair of coefficients at $v+x,-v+x$; lists 1 and 4 give that ratio on the first at $u+t$ and the conjugate second at $u-t$. Opposite-shift comparisons make the two coefficients in a single coordinate negative conjugates about its carrier, giving the imaginary multiples of real fields. The remaining matches are conjugates and unmatched entries vanish.

The following table gives the sizes of all four scalar lists. For each row the eight signed translates $T_m(d)\pm d$ for $d=v,u,p,r_0$ are pairwise disjoint by the checker.

| Squared length of $v$ | $m$ | $X$ | $T$ | $g$ | $h$ |
|---:|---:|---:|---:|---:|---:|
| 8 | 2467 | 4 | 0 | 0 | 0 |
| 8 | 33 | 2 | 0 | 2 | 2 |
| 8 | 441 | 4 | 0 | 4 | 4 |
| 8 | 2466 | 0 | 0 | 4 | 4 |
| 16 | 2466 | 12 | 12 | 4 | 4 |
| 16 | 2467 | 0 | 0 | 0 | 0 |

For $F'=Y$ on 2466, the $g,h$ terms are absent despite the nonempty lists: they would be on the forbidden edges of half-difference $p,r_0$ of squared length 32. Thus for $Y$ only $X,T$ are possible, and on 2467 only $X$.

## 4. Eliminating the defects

First let $n=2466$. The norm identity is
$$
 1=|X|^2+|T|^2+\sum_{j\in I_n}c_j^2+
      2\Re\left(b^2 e_{u-v}X^*T+a^2 e_{u+v}X^*T^*\right).
$$
For each $(x,t)\in T_n(v)\times T_n(u)$ form
$$
            u-v-x+t,\qquad u+v-x-t.
$$
Count all such labels and their negatives with multiplicity. Call a label free if its multiplicity is one and it lies outside
$$
 (T_n(v)-T_n(v))\cup(T_n(u)-T_n(u))
       \cup(S_{2433}+S_{2433})\cup(S_{2025}+S_{2025}).
$$
The checker gives 480 signed labels of multiplicity one and 48 of multiplicity two. Of the 144 pairs, 72 have one free label and 72 have two. If both scalars were present, any two occupied frequencies $x,t$ would give a nonzero uncanceled product at a free label, impossible. Therefore precisely one scalar is nonzero. If necessary conjugate the second complex coordinate and interchange $u,v$, then permute the axes back to normal form. This changes a $T$-only formula to an $X$-only formula.

We now have $|X|^2+\sum c_j^2=1$ for either shell. The squared lengths of all **integral** half-differences of points of $T_n(v)$ are
$$
 \begin{array}{c|l}
 2466 & 0,49,245,490,882,1225,1568,1960,2205,2401,2450\\
 2467 & 0,9,2450,2459 .
 \end{array}
$$
Neither row meets $I_n$. If any scalar defect were nonzero, take an occupied point of the largest occupied defect shell. At twice that point its square has a nonzero coefficient, the other scalar terms cannot contribute and the list prevents cancellation from $|X|^2$. Thus all defects vanish. Then $X=\zeta e_w$ by the width rule, proving (1). Direct substitution proves the converse, since $u,w\perp v$.

## 5. The third field

For $n=2466,m=2467$ the last row in §3 gives $Z_V=0$. For $n=2466,m=33$ or $441$, all frequencies of $Y^\dagger Z_V$ have strictly negative height along $w$ since $|w|^2=2450>m$ and $w\perp v$. The real part vanishes, so the full Hermitian product vanishes. Hence $Z_V=(a e_v L,b e_{-v}L)$ for a Laurent scalar supported on $T_m(v)$ by the two shifts. Also $\Re(e_{-u}L)=0$ by perpendicularity to $P$. Thus $L=i e_u g$ for real $g$. If $c$ is in its support then $u\pm c$ belong to $T_m(v)$ by reality. Hence $c\perp u,v$ and $|c|^2=m-32$. For $m=441$ the required 409 is not a square, so $g=0$. For $m=33$ exactly $\pm(0,1,0)$ are permitted, giving the stated exception. Conversely every such $iP g$ is pure on 33 and perpendicular to both $P,Y$, the latter by complex orthogonality of the two factors in (1). For instance $Z=iP\cos x_2$ is a nonunit example not lying in the line. The remaining scalar $K$ is unrestricted by orthogonality. Unit norm would require $g^2+K^2=1$, impossible by the distinct-shell scalar obstruction, including when either term vanishes.

For $n=2467$, (3) gives the terms $X,T,g,h$ for $Z$ with $T=0$. Perpendicularity to $Y$ now reads
$$
           \Re\left[\bar\zeta\big(e_{-w}X+
                              i e_{u-w}(b g-a h)\big)\right]=0.
$$
For each of the four possible $w=(35i,35i,3j)$, $i,j=\pm1$, all labeled frequencies of the expression and its conjugate are distinct. There are respectively 12, 24, 16 such labels for $m=33,441,2466$. See the checker, which uses both signs of every transverse set. As $a,b$ are nonzero, $X,g,h$ all vanish and $Z_V=0$.

Conversely a scalar on the complementary line, on its prescribed shell, is always perpendicular to both fields. This proves the theorem. $\square$

## 6. Five singleton-pair exclusions

Suppose a frame as in the application has the two singleton columns indicated in a row below. By the [nine-coordinate three-singleton exclusion](https://github.com/blakestone-x/math/blob/635fea4d3441e032719acc5c7b16b649b3ee048b/stochastic-wall-transport/five-shell-three-dimensional-descent-2358/theorem.md) these are its only singletons. A unit singleton on shell $s$ is a circle $C$ at some $q\in S_s$ in a fixed real plane. A perpendicular column on a distinct shell $m$ projects to that plane as $f JC$, with $J$ a quarter turn. The Laplace equation in the two rotating coordinates gives $-\Delta f=(m-s)f$ and $q\cdot\nabla f=0$. Thus the projection is zero if $m<s$, and otherwise contributes the square of one real scalar on shell $m-s$.

The two singleton planes are consequently perpendicular. Remove both and work in their five-dimensional fixed complement. The column $P$ on shell 32 lies entirely there. Its rank is at least four: a unit field on a positive shell with rank at most three is a singleton. Indeed, order its signed support in strictly decreasing generic height, first $a$ and last $-a$. For an intermediate $b$, every other decomposition of $a+b$ uses only points earlier than $b$, or it would require a point above $a$. By induction earlier coefficients are proportional to the first, so their bilinear products vanish and the norm equation forces the coefficient at $b$ perpendicular to the first. Both are isotropic by the doubled-frequency equation. Hence they are proportional since a totally isotropic subspace has at most half the ambient complex dimension. Any intermediate point and its negative would now put a nonzero vector and its conjugate on this isotropic line, impossible.

Use $Y,Z$ for the projections of the other two columns, in the order given. They are perpendicular to $P$; they need not **yet** be perpendicular to each other. The entries denote all possible nonnegative contributions subtracted from 1 in their squared norms, one real scalar square per displayed shell.

| Singleton shells | $n$ of $Y$ | $1-\lvert Y\rvert^2$ | $m$ of $Z$ | $1-\lvert Z\rvert^2$ |
|---|---:|---|---:|---|
| 33, 441 | 2467 | $c_{2434}^2+c_{2026}^2$ | 2466 | $d_{2433}^2+d_{2025}^2$ |
| 33, 2466 | 2467 | $c_{2434}^2+c_1^2$ | 441 | $d_{408}^2$ |
| 441, 2466 | 2467 | $c_{2026}^2+c_1^2$ | 33 | $0$ |
| 33, 2467 | 2466 | $c_{2433}^2$ | 441 | $d_{408}^2$ |
| 441, 2467 | 2466 | $c_{2025}^2$ | 33 | $0$ |

Sections 2–4 force all $Y$ defects to vanish. Thus the original high column has no removed component, and **now** $Y\cdot Z=0$. In the first four rows §5 leaves only one scalar coordinate $K$ on shell $m$ for $Z$. Its square plus the listed $d$ squares would sum to one on distinct positive shells, impossible. In the fifth row $Z$ is unit and §5 gives the already excluded $g^2+K^2=1$ on shells 1 and 33. This proves the application. $\square$

## 7. Exact arithmetic

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The [checker](verify.py) enumerates each integer sphere by scanning the first two coordinates from minus to plus the integer square-root bound, then taking both signs of any exact remaining square root. For each unordered high pair it tests its signed difference against the entire low difference set, verifies the matching, integral half-difference, endpoint-sum uniqueness on the full sphere and strict separation from the defect radii. It constructs all four lists and checks all pair and triple intersections used above. For §4 it counts all signed labels before excluding the two difference sets and both full defect sums; it computes half-differences only when all coordinates divide by two. For §5 it tests all four choices of $w$ on 2467 and the exact transverse exceptions on 2466. The final test recomputes every shift in the five application rows, including absent projections. These are exact integer checks, not a formal verification of the analytic proof.
