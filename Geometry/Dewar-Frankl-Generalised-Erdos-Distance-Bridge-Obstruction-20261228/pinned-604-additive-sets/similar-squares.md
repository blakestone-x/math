# Arbitrary similar square pieces reduce to one Gaussian rational plane

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Scale curves](scale-curves.md) · [Rotated squares](rotated-squares.md) · [Gaussian steps](gaussian-steps.md) · [Checks](check_similar_squares.py) · [Output](similar-squares-results.txt)

## 1. Claim

Write $V=\{r+is:0\le r,s<M,\ r,s\in\mathbb Z\}$ and $K=\mathbb Q(i)$. Partition the $n\ge2$ sites of $P$ among assigned pieces
$$
       P_j\subseteq a_j+b_j V,\quad 1\le j\le m,\qquad
       n\ge\delta m M^2,\qquad m\le M^{2-\epsilon}
$$
for fixed $0<\epsilon,\delta<1$. The $a_j\in\mathbb C$ and $b_j\in\mathbb C^\times$ are arbitrary. The sets of possible sites may overlap. Put $\mathcal L_j=a_j+b_j K$. Use height $h((a+ib)/d)=\max(|a|,|b|,d)$ in relatively prime integers with $d>0$, extended by infinity off $K$.

We propose an absolute $C$ such that any set of at least $\gamma n^2$ ordered arms $x\in P_h,y\in P_j$ satisfying
$$
             \mathcal L_h\ne \mathcal L_j
                \quad\text{or}\quad h(b_h/b_j)>M^C                        \tag{1}
$$
gives $\gg_{\epsilon,\delta,\gamma} n^2$ distinct pairs $(x,|x-y|)$. Here $\gamma>0$ is fixed. This removes **all conditions on relative step lengths** in [Rotated squares](rotated-squares.md) (RotS). It includes $m\le n^{1/2-\eta}$ for fixed $\eta>0$ by $n\le mM^2$ with an appropriate choice of $\epsilon$.

Thus any sequence with $S(P)=\sum_x D_x(P)=o(n^2)$, where $D_x$ counts positive distances, has all but $o(n)$ sites on pieces with Gaussian rational shifts and polynomial-height Gaussian rational steps after one common similarity. This does not bound the density loss on clearing a common denominator. The sharp $n^2/\sqrt{\log(2n)}$ target for all such commensurable pieces remains open.

The argument uses the local lemma of [Scale curves](scale-curves.md) (SC), the weighted conic argument of RotS §2 based on [Rational translates §§2–3](parabola.md) (RT), the ideal count of [Real shifts §§3–5](real-shifts.md) (RS), and the incidence bounds in [Field cosets §3](field-cosets.md) (FC), as proof candidates with their dependencies. There are two reasons arbitrary scales can be allowed. For a high offset, SC makes most scales irrelevant. For a controlled offset, a second pin in the same piece normally puts the scale itself in a small number field.

## 2. The local grouping to be proved

Use the pin and target coordinates
$$
 x=a_h+b_h s,\quad y=a_j+b_j v,\qquad
 f_j=(a_j-x)/b_j=A_j-rs,\qquad A_j=(a_j-a_h)/b_j,\quad r=b_h/b_j .
$$
Write $d_j=f_j+v$. At $x$ the squared length in units of $|b_h|^2$ is
$$
               q=L_j N(d_j),\qquad L_j=N(b_j/b_h)>0,\quad N(z)=|z|^2 .
$$
Use SC §1 to separate controlled and high offsets $f_j$, with $D,B$ sufficiently large. For any fixed $\xi>0$ we may discard at most $\xi n^2$ arms for large $M$ and split each positive pin–length group into $O_{\epsilon,\delta,\xi}(1)$ parts so that in each part every comparison of two arms has
$$
                   d_k=u d_j,\qquad u\in K^\times .                         \tag{2}
$$
Parts respect the two offset types. In the high type $h(u)\le M^{C_0}$ for an absolute $C_0$ independent of $B$. Moreover for given $x,j,k$ at most one such multiplier occurs in that type across all the parts and lengths.

### High offsets

At each pin remove the $o(M^2)$ indices per high piece given by SC. For any two high pieces with $H(L_k/L_j)>M^A$ in the notation of SC, delete first arms of all remaining comparisons. The total cost at this pin is
$$
                  o(mM^2)+O_\sigma(m^2 M^\sigma)=o(n)
$$
on taking $\sigma=\epsilon/2$. Now every surviving high comparison has a small rational ratio of weights. Apply the weighted deletion calculation of RotS §2 with weights $1,L_k/L_j$ for each such pair.

For clarity, that calculation needs only **pairwise** weight bounds. The rank, linear system, conic and isometry steps are per pair and use rational coefficients of height $M^{O_A(1)}$. A polynomial of degree at most four with such coefficients determining the offset via small rational formulas is impossible here by the choice of $D,B$ (enlarge for adding and subtracting indices). This covers high rational offsets too. The sole step comparing several pairs is RT (4)–(6) for parabolas. In bases $d,id$ and $d',id'$ for the two displacements with $N(d)=(L_k/L_j)N(d')$, the equation is an equality of ordinary sums of two squares. The common direction and translated square test on the first side compare expressions for the very same $f_j$ in different small rational bases. They require no common choice of the second weight. Thus the further loss is $O_\sigma(m^2M^\sigma+mM^{1+\sigma})=o(n)$ per pin as in RotS (5).

Split each group by determinant sign of the map from one reference arm. Within each part the composed maps are direct rational similarities with small height, proving (2). Two different such $u,u'$ for a fixed pair at this pin would give
$$
                    (u-u')f_j=w-w'-uv+u'v',
$$
making $f_j$ controlled. Here $w,w'$ are the second indices and $v,v'$ the first. This proves uniqueness, increasing $B$ once for these absolute exponents.

## 3. Controlled offsets and variable scales

For each ordered pair $h,j$, if at most one pin in $P_h$ has controlled $f_j$, discard these controlled arms. This costs $O(m^2 M^2)=o(n^2)$ in total. Otherwise at **each** controlled occurrence, use one other such pin $s'$ to write
$$
       r=\frac{f_j(s')-f_j(s)}{s-s'},\qquad L_j=1/N(r).
$$
Consequently
$$
       F_j=\mathbb Q(\Re f_j,\Im f_j,L_j)\subset\mathbb R
$$
has degree at most $D^2$, and its indicated generators have polynomial denominator and embedding bounds. Indeed take the compositum of the two controlling fields. Boundedly many arithmetic operations preserve these bounds, using the nonzero integral norm after clearing denominators for inversions. This also gives bounds above and below by powers of $M$ for all conjugate absolute values of nonzero $d_j,L_j,q$ and polynomial norms for their numerator and denominator ideals in $F_j(i)$.

Except for $O_D(M)$ indices per piece at the pin we have $F_j=\mathbb Q(q)$. Two distinct embeddings agreeing on $q$ would yield a nonzero difference polynomial of degree at most two in the index coordinates. The leading terms detect $L_j$ and the linear terms then detect both offset coordinates. Each such zero set has $O(M)$ grid points by slicing, and there are boundedly many pairs of embeddings. Remove these exceptions. Now in each length group all comparisons are inside
$$
                  E=\mathbb Q(q)(i)=F_j(i),\qquad [E:\mathbb Q]\le R=2D^2 ,
$$
fixed across **all** remaining lengths of a given piece at the pin.

### Counting possible ratios

We detail the large prime step for algebraic $L_j$. For a prime ideal $\mathfrak p$ in $E$ let $\nu_{\mathfrak p}$ denote integral additive valuation, and use conjugation over $F_j$. Write $X=M^\theta$ with $\theta>0$ sufficiently small. At the pin and piece mark rational primes $p>X$ where $L_j$ has any nonzero valuation or $f_j$ has any negative valuation above $p$ (zero has no negative valuation). Their count is $O_{D,B,\theta}(1)$ by the ideal bounds. At marked primes discard indices with **any** positive order of $d_j$ above $p$. The fraction lost in the full box is $o(1)$ by RS (5), since a positive order at one ideal fixes the real index coordinate modulo $p$ given the imaginary coordinate.

Group at each length by the entire list of **positive** valuations of $d_j$ at ideals over $p>X$, including their locations. A positive order can now occur only at an unmarked prime with
$$
                  \nu_{\mathfrak p}(q)=
                  \nu_{\mathfrak p}(d_j)+\nu_{\bar{\mathfrak p}}(d_j)
                  \ \ge\ \nu_{\mathfrak p}(d_j).
$$
Hence only boundedly many lists are possible by the numerator norm bound on $q$. Negative parts are fixed by the piece because $v$ is integral. The positive orders cancel within each part. Thus the large prime part of the fractional ideal of $u=d_k/d_j$ is just the difference of the fixed negative parts in additive notation. This works across all lengths and parts for a given ordered pair of pieces.

For $p\le X$ apply RS (6) with $\kappa=\epsilon/10$, bounding the norm of the positive part by $M^\kappa$. By the same one-coordinate average the mean of the positive log norm over the box (zero for omitted indices) is $O_R(\theta\log M)+o(1)$, as all ramification and residue degrees are at most $R$. Choose $\theta$ to make the loss less than $\xi n/2$ per pin by Markov. Again the negative parts are fixed. By RS §5 the number of possible $u$ for this ordered pair is
$$
                         O_{D,B}(M^{4\kappa}(1+\log M)^R).
$$
Indeed each positive ideal has at most $M^{2\kappa}\zeta(2)^R$ choices, and the embedding bounds allow $O_{D,B}((1+\log M)^R)$ generators per resulting ideal by the unit argument there. Each $u\notin K$ permits at most one pair of indices by subtraction. Delete first arms of these comparisons at cost $o(n)$ per pin since $4\kappa<\epsilon$. This finishes (2). In particular the algebraic scale used here was supplied by a second pin.

## 4. Varying the pin and summing

Split the selected arms of (1) into three disjoint families.

1. $r\notin K$.
2. $r\in K$, $A_j\in K$, $h(r)>M^C$.
3. $r\in K$, $A_j\notin K$.

Choose a family with at least $\gamma n^2/3$ arms. In family 1 remove pins for a given $h,j$ with $f_j\in K$, at most one by subtraction. In family 2 discard controlled occurrences. Again there is at most one such pin per $h,j$, since two would make $r$ a Gaussian rational of height $M^{O_{D,B}(1)}$ by §3. Here $C$ is taken sufficiently large. These losses cost $O(m^2 M^2)=o(n^2)$. Use §2 with $\xi=\gamma/12$ on the chosen family.

### Families 1 and 2

For fixed pin and ordered target pieces $j,k$, at most one $u$ occurs across the surviving comparisons. This follows by subtraction from (2) in family 1 and the high case of §2 in family 2. Exclude coincident targets for now. For the second arm $z=a_k+b_k w$ put $t=b_h/b_k$. Equation (2) implies
$$
              (t-ur)s=A_k-u A_j+w-uv,\qquad
              z-x=U(y-x),\qquad U=ur/t,\quad |U|=1,\ U\ne1.               \tag{3}
$$
For each fixed triple $h,j,k$ count first the multipliers $u$ occurring at only one pin. By RotS (7) this costs $O(M^2\log(2M))$ comparisons. Indeed order the targets so $|u|\le1$, replacing $u$ by $1/u$ if necessary. For reduced Gaussian denominator of squared modulus $q_0$ there are $O(1+M^2/q_0)$ inputs by spacing at that pin. There are $O(T)$ multipliers for $T\le q_0<2T$ on their fixed circle by separation $1/(2T)$. Sum dyadically through $M^2$ and use the at most $M^2$ pins for all larger denominators.

If the same multiplier occurs at two different pins of that triple, subtraction in (3) gives $t-ur\in K^\times$, of polynomial height in family 2 by the bound on $u$. Hence
$$
            c=-u/(t-ur)=-U/(r(1-U))\in K,\qquad \Re(cr)=1/2 .              \tag{4}
$$
For given $h,j$ there is at most **one** such $c$ across all $k$ and pins. Indeed two different solutions cannot be real multiples by the nonzero right hand side. They would give two independent rational equations determining $r$ in $K$, impossible in family 1. In family 2 the two $c$ have polynomial height with absolute exponent, hence so would $r$ by minors. Choose $C$ larger than that exponent as well. This argument avoids a bound on $N(r)$.

Thus (4) determines at most one $U$ and hence at most one second target per arm in this case. The total including coincident targets is
$$
                   O(n^2+m^3M^2\log(2M))=O(n^2).
$$

### Family 3

Here $U\in K$. Group sites by the rational step span $b_h K$ of their assigned piece. As in RotS §5 the affine $K$-line of a selected arm contains at most one site from each assigned piece in this class, since the arm has direction outside $b_h K$. Comparisons via $U$ lie on this line. In a class of size $n'$ the count is $O((n')^2+n'm^{4/3})$ by FC §3, using complex point-line incidences and the planar bisector estimate on each rich line. This sums to $O(n^2)$ because $m\le\sqrt n$ for large $M$.

All families thus give a sum of squares of the part sizes of order at most $n^2$. Cauchy–Schwarz, the retained $\gg_\gamma n^2$ arms and the bounded number of parts per pin and length prove the claim. Bounded $M$ is absorbed by the constant.

## 5. What remains for the sharp bound

If $S(P)=o(n^2)$, only $o(n^2)$ arms satisfy (1). Average in the pin and keep all pieces good relative to one reference $h$. In units of $b_h$ and with origin $a_h$ their shifts are in $K$ and their steps have height $M^{O(1)}$ by taking reciprocals. The discarded pieces carry $o(n)$ sites. The hypotheses of RotS (1) now hold with an absolute exponent. Therefore the further shift bounds in RotS §6 apply on this retained family, including $\log(2h(a_j))\ll_{\epsilon,\delta}\log^3(2M)$ after translation and removal of pieces carrying another $o(n)$ sites. That step uses the additional generation and incidence arguments of [Shift heights](shift-heights.md). If the largest affine span carries only $o(n)$ sites, (1) already gives the linear-distance and fixed tree consequences of RotS §6.

In particular it would suffice for the sharp sum estimate on arbitrary similar pieces to treat Gaussian rational steps of polynomial height and rational shifts as just described. [Gaussian steps](gaussian-steps.md) imposes additional split prime restrictions in its sharp estimate. Neither those restrictions nor the existence of a suitable cover for an arbitrary planar set follows from this argument. Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open.

Run the [finite checks](check_similar_squares.py) against the [recorded output](similar-squares-results.txt) together with the SC and RotS checks. These illustrate the field, grouping and pin calculations, without certifying the uniform estimates or the cited proof candidates.
