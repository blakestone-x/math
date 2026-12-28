# Separate Gaussian steps with bounded split prime support

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Real translates](real-shifts.md) · [Rational translates](parabola.md) · [Translated squares](translated-squares.md) · [Checks](check_gaussian_steps.py) · [Output](gaussian-steps-results.txt)

## 1. Statement

Write $[M]^2=\{r+is:0\le r,s<M,\ r,s\in\mathbb Z\}$. Fix $0<\epsilon,\delta<1$, $A\ge1$ and an integer $J\ge0$. Suppose after a common similarity
$$
  P\subset\bigcup_{j=1}^m(a_j+g_j[M]^2),\qquad
  n=|P|\ge\max(2,\delta m M^2),\qquad m\le M^{2-\epsilon},
$$
where the shifts are arbitrary real plane vectors. The nonzero steps $g_j\in\mathbb Q(i)$ have Gaussian height at most $M^A$. This height is $\max(|b|,|c|,l)$ for $(b+ic)/l$ in relatively prime integral coordinates with $l>0$.

For each split prime $p\equiv1\bmod4$ fix the two orders $v_{p,1},v_{p,2}$ on $\mathbb Q(i)$ above it, normalized by $v_{p,h}(p)=1$. Suppose for each step
$$
 v_{p,h}(g_j)\ge0\quad\text{at every split prime},\qquad
 |E_j|\le J,\quad E_j=\{p:\max_h v_{p,h}(g_j)>0,\ p\ {\rm split}\} .                     \tag{1}
$$
The exponents at these primes can vary arbitrarily within the height bound. There is no condition at inert or ramified primes beyond the height bound. For $D_x(P)$ the number of positive distances from $x$ into $P$ we propose
$$
                    \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,A,J}
                              n^2/\sqrt{\log(2n)} .                         \tag{2}
$$

For Gaussian integer steps (1) bounds the number of **distinct** split prime factors of their norms, separately on each step. For example one can take different integers $b_j$ composed entirely of primes $3\bmod4$ and steps $b_j\pi_j^{r_j}$, with $\pi_j$ any Gaussian primes of split prime norms, subject to the height bound. The list of all split primes used can grow with $m$. The lcm of the steps need not have polynomial height. Section 8 gives another sufficient condition without a bound on the number of prime factors.

We use the earlier proof candidates [Real translates](real-shifts.md) (RS), [Rational translates](parabola.md) (RT), [Translated squares](translated-squares.md) (TS), [Shift heights](shift-heights.md) (SH) and the sieve of [Step heights §5](step-heights.md) (STH). The residue argument uses [All powers](../pin-couplings/all-powers.md) (AP), [Moving cosets](../pin-couplings/prime-square.md) (MC), [Three labels](../pin-couplings/three-labels.md) (TL) and [Drift](../pin-couplings/drift.md), with their dependencies. We explain the modifications. In particular (2) is conditional on those arguments.

Two different steps might both lack a free digit on the expanding side of a rotation. We separate two large families of pieces so that on any arm between them at least one step is a unit at each split prime. This requires removing a few common factors first. The exceptional-scale and reference selections must then produce arms **between** these two families. We can use the full label integral after averaging the two input lifts together. We discard large rotation denominators by varying the pin **and** the first target.

## 2. Reduction to rational shifts of controlled height

Assign each site to one piece. We first explain the height reductions, which in this section allow arbitrary Gaussian rational steps of height at most $M^A$.

### The plane calculation

At a fixed pin $x$, use the argument of RT §§2–3 with displacement pair
$$
                      (a+g_j v,\ b+g_k w),\quad
                      a=a_j-x,\quad b=a_k-x .
$$
Take affine ranks in the four integer indices. The chosen directions, minors and changes of basis in the calculation still have height $M^{O_A(1)}$. In the displacement coordinates the directions are obtained by multiplying the two blocks by $g_j,g_k$. Thus the quadratic part is still the restriction of the difference of squared norms. At rank four solve first for the two linear parts and constant, then invert the two rational similarities. At rank three the one-parameter formula for the offsets and constant is likewise obtained with small rational coefficients. For a rank-two quadratic part on a plane use two of the **original index entries** for the conic estimate. As in RT, three independent solutions determine the lower terms with rational coefficients. The line and isometry cases use the rational directions in displacement coordinates.

For the rank-one quadratic part on a plane use RT (4)–(5), where the two free coordinates in the first basis are now those of $g_j v$. For a fixed first piece the comparison of bases and their rescaling are unchanged. The polynomial in RT (6) is still a positive rational multiple of a translated squared Euclidean norm of the original integer vector $v$, since $g_j$ acts by a similarity. All its coefficients have polynomial height in $M$. The same divisor bound per slice therefore deletes $O_{\sigma,A}(M^{1+\sigma})$ first targets for this piece over all the parabolas.

Consequently RT (2) applies at any rational displacement height threshold at least $M^B$, for a sufficiently large fixed $B=B(A)$. It also applies to arms failing RS condition (A) with this enlarged threshold, by the same bounded-degree polynomial arguments as RS §2. In either use the surviving maps have rational height $M^{O_A(1)}$ independently of $B$. In particular with $\sigma=\epsilon/2$ the deletion at one pin costs
$$
         O_{\epsilon,A}(m^2 M^\sigma+m M^{1+\sigma})
                       \ll_{\epsilon,\delta,A} n M^{-\epsilon/2}.           \tag{3}
$$

### Arms outside the Gaussian field

For crossing arms $d=y-x\notin\mathbb Q(i)$ satisfying RS condition (A), fix the pin and target piece and write $d=a+g_j v$. The field $F$ generated by the real coordinates is fixed. In the length calculation RS (4), the linear coefficient difference for two embeddings is multiplied by an invertible rational matrix. The $O(M)$ exceptional count and all embedding and ideal bounds hold in $K=F(i)$, enlarging the fixed height exponents.

Here we need an adjustment to the ideal counts because a step may have many prime divisors or denominators. For each prime ideal $\mathfrak p$ of $K$ put
$$
  e_{\mathfrak p}=\min(v_{\mathfrak p}(a),v_{\mathfrak p}(g_j)),\qquad
  b_{\mathfrak p}(d)=v_{\mathfrak p}(d)-e_{\mathfrak p}\ge0.
$$
The minima are fixed at this pin and piece. If the minimum comes only from the offset, the excess is zero. Otherwise dividing by $g_j$ gives the fraction bound RS (5) for excess at least $l\ge1$. Thus RS (6) holds with excess in place of positive part after the same small-fraction deletion, with cutoff $\kappa=\epsilon/10$ and prime range through $M^{\theta_0}$ for sufficiently small fixed $\theta_0$.

Above $M^{\theta_0}$ call a rational prime bad for this pin and piece if any valuation of $a$ or $g_j$ over it is nonzero. The offset is nonzero on a crossing. There are boundedly many such primes by the height bounds. Delete any positive excess above these bad primes at cost $o(M^2)$ per piece by RS (5). Group by all excesses above $M^{\theta_0}$. A positive entry is now at a good prime, with minimum zero there and conjugate order nonnegative. It is bounded by the corresponding valuation of the squared length. Thus the bounded grouping in RS §4 still works. In a ratio the large-prime excesses cancel and **all** minima are fixed by pin and target pieces. RS §5 gives $O(M^{4\kappa}(1+\log M)^8)$ possibilities. A non-Gaussian rotation still has at most one target pair since the steps are Gaussian rational. The Gaussian line count in RS §6 applies as each piece lies in one coset of $\mathbb Q(i)$. This proves the crossing implication RS (2) with dependence also on $A$.

### Rational high displacements

Assume a sequence failing (2). By RS §6 translate to a single rational coset retaining at least half the sites, with rational shifts obtained by subtracting the step terms. Adjust $\delta$ by a fixed factor. Use (3) on the symmetric family above the threshold RT (8) and remove reversed arms as well. Group by determinant sign from a reference as in RT §4. The map ratios have height $M^{O_A(1)}$, sufficient for SH §§3–5. Its arithmetic of constant columns now uses grid offsets of height $M^{O_A(1)}$ and the step matrices and their inverses have the same bounds. Take $H=M^{O_A(1)}$ sufficiently large there. The generation starts from a piece containing $\gg n/m$ surviving sites, and the incidence argument still has $m\le\sqrt n$. Thus the proof of RT §4 gives, after another translation and retaining and trimming whole assigned pieces as there,
$$
              a_j\in\mathbb Q(i),\qquad \log(2h(a_j))\ll(\log M)^3.           \tag{4}
$$
The implied constants may now depend on the fixed parameters. Each retained piece carries a fixed positive fraction of its $M^2$ indices. We again use $m,n$ for the retained counts, with density constants adjusted.

## 3. Two colors of pieces

We will keep positive fractions of pieces of two colors, red and blue, and use only arms between colors. The colors are attached to pieces, even when two pieces have identical residue labels. Our goal is
$$
               E_i\cap E_j=\varnothing\quad
                        \text{for red }i\text{ and blue }j.                \tag{5}
$$
We allow a further common similarity and a reduction of $M$ by a small power. We may take $m$ tending to infinity along a failing sequence. For bounded $m$, a largest piece suffices by the dense square result in TS.

Begin with all pieces of (4) and an empty list of common split primes. Fix $\tau=\epsilon/4$. Take two independent uniform pieces among those left. If with probability at least $1/2$ their sets $E_i$ meet off the common list, some prime off the list belongs to a fraction at least $1/(2J)$ of the pieces. Indeed for the frequencies $f_p$ there, $\sum f_p\le J$ and $\sum f_p^2\ge1/2$. This step can occur only for $J>0$.

Keep the pieces containing such a prime $p$ and put it on the common list. Further select one pair of bins for the two numbers $v_{p,h}(g_j)\log p$, of bin width $\tau\log M/(2J)$. Each number is $O_A(\log M)$ by the individual height bound. Thus some choice retains a fixed positive fraction. Repeat. There are at most $J$ such selections because every retained piece contains the common list.

At termination more than half the ordered pairs have disjoint sets outside the common list. Give each remaining prime an independent fair red or blue color. Keep a piece if all its primes off the list have the same color, which it receives. Give a piece with empty residual set its own independent fair color. Each distinct disjoint pair has probability at least $2^{-2\max(1,J)}$ of being kept with the first red and second blue. Thus some choice keeps a fixed positive fraction of pieces in each color.

### Removing the common list

For each Gaussian prime above a listed $p$ divide all steps and shifts by that Gaussian prime to the minimum step order among retained pieces. The divisor has polynomial height. The remaining listed factors $d_j$ of the steps divide one Gaussian integer $D_0$ with $\mathrm N D_0\le M^\tau$, by taking the maximum remaining order at each prime and summing the bin widths. Write the steps at this stage as $d_j h_j$.

For each piece split the integer indices into classes modulo $b_j=D_0/d_j$. In each class write the index as a representative plus $b_j t$. The possible $t$ lie in a translated rotated square of side $M/|b_j|$. Cover by axis-parallel integer squares of common side $M'=\lfloor M/|D_0|\rfloor$, using $O(M^2/(\mathrm N b_j\,(M')^2))$ per class. Divide the configuration by $D_0$. The resulting steps are $h_j$ and the shifts are unrestricted. The new piece count is
$$
           m'\ll m M^2/(M')^2 \ll m M^\tau,
             \qquad m'\le (M')^{2-\epsilon/3}
$$
for large $M$, since $M'\gg M^{1-\tau/2}$. All subpieces inherit the color of their original piece, so (5) holds for the new steps. These steps have polynomial height in $M'$. The shifts still satisfy (4) in terms of $M'$ since representatives of size $O(|b_j|)$ and covering origins of size $O(M)$ suffice. Each color carries a fixed fraction of the original site count by density on the old pieces. Assign these sites to their covering subpieces within their original piece, then trim subpieces with fewer than $c(M')^2$ assigned sites for a sufficiently small fixed $c>0$. The count bound shows this preserves a fixed fraction in each color. Rename the size and density parameters, including the reduced $\epsilon$. We now have dense pieces, a positive fraction in each color, (4) and (5).

## 4. Labels, tests and the reserve

Use $Z=M^{2-\epsilon/2}$ and $X=M^\theta$ with $\theta$ sufficiently small and fixed. At split $p\le Z$ let
$$
                  k_p=\max(0,\max_{j,h}(-v_{p,h}(a_j))),\qquad
                  Q=\prod_{p\le Z,\ p\ {\rm split}}p^{k_p}.
$$
Use $v(0)=+\infty$. The label of piece $j$ is $Qa_j\bmod Q$ at these primes. This notation means local reduction, which is defined even when $Qa_j$ has denominators elsewhere. By (1) every site of a piece has its label. Take the law $\mu$ of the label of a uniform piece, allowing repetitions exactly as in TS §2. Keep only these split factors in the label space. The sum of $\log p$ over nonzero label coordinates is $O((\log M)^3)$ per piece by (4). At split $p\le Z$ the scaled orders of an arm $d$ are the orders of $Qd$, obtained by adding $k_p$ to the unscaled orders. Write a Gaussian rational rotation as $u=\alpha/\beta$ in reduced Gaussian terms, with denominator norm $q=\mathrm N\beta$. Its denominator primes are split and a factor $p^r\Vert q$ changes the two displacement orders by $r$ in opposite directions, as in TS §3. In an upper comparison integral one can drop all requirements on the output away from these primes and the label primes.

Use TS §4 with the AP scores at all split divisors of $Q$ and decreasing prime order. The nonsplit selector is empty. Take $\lambda$ small in AP, and then the lower dyadic threshold $H$ sufficiently large. In the fixed case put $Y=H$. In the interval case use $Y=\exp(R^{0.19})$ for the witnessing dyadic $R$, with $\eta=R^{-0.04}$. The same bound $R^{0.66}\log R\ll(\log M)^3$ gives $Y=M^{o(1)}$. Use $\eta=1$ in the fixed case.

Call $p$ a step prime of $j$ if it is split with positive order of $g_j$ on at least one side. Test as in TS §4 throughout $Y<p\le X$ at split primes and $X<p\le Z$ at split divisors of $Q$. Always keep test 1 when applicable, with its original clipping. In place of test 2 at a step prime of **either input piece** use constant weight $1-1/p$. Above $X$ test 2 is already constant. This leaves the exact same normalized label kernel $\mathcal K$ as TS. In this note $W$ denotes the physical product weight before further exclusions, and $\Omega$ the product of the local means $1-1/p$ over the test primes.

Indeed, each nonconstant free test at $p$ excludes one affine congruence on the pair of index vectors. Both blocks have a unit coefficient since $g_i,g_j$ are units on the tested side. Thus STH (15) and its upper polynomial give, for each pair of pieces,
$$
       \sum_{\rm assigned} W\gg \Omega M^4\mathcal K,\qquad
       \sum_{\rm full} W\ll \Omega M^4\mathcal K .
$$
Here the clipped label tests and constants are taken out as in TS. The projected Fourier supports on the two input boxes are injective as in STH §5. This avoids requiring equal linear parts in the tests. We will also use its full-box auxiliary upper bound at a prime with no free exclusion, including any affine condition of density $p^{-l}$ with $p^l\le M^\xi$ for sufficiently small fixed $\xi>0$.

At step primes of either input in $Y<p\le X$ impose on **both** sides the additional restriction
$$
             v_{p,h}(y-x)\le 0.                                              \tag{6}
$$
Here $x$ is in piece $i$, $y$ in $j$ of the opposite color. By (5) at least one step is a unit. A failure, if possible, is a single affine congruence of density $1/p$. The auxiliary estimate therefore charges $O(J/H)$ of the full-box bound above per pair of pieces. Take $H$ sufficiently large, with $\theta$ small as in the sieve. In particular the lower bound survives. This exclusion is symmetric and does not require the distribution of a digit on a dense subset to be uniform.

### Selecting arms of opposite colors

Work with uniform probability on pieces. Every score, conditional law and kernel is still computed on the labels with law $\mu$, ignoring colors. The bounds MC (6) apply to the lifted kernels on pieces as well. Indeed average functions within each label fiber for the operator bound. Composition and row moments lift directly. This works also for initial kernel products. Write $R_*$ for the variation of AP §2 and take $T_0$ to be all labels.

Change the exceptional-scale rule as follows. At dyadic $U\ge H$ set $\eta_U=U^{-0.04}$. Use a ball of $R_*$ radius $U^{0.04}$ only if both colors in it have mass at least $2\eta_U$ each. All masses are unnormalized. For this ball call a split divisor of $Q$ in $[U,2U)$ exceptional if either

* its far histories in the ball have mass at least $2\eta_U$, or
* a residue of either side at some depth and its complement in the ball each have mass at least $2\eta_U$.

Take the largest dyadic $R$ with at least $R^{0.8}$ such primes for one eligible ball if it exists. The estimate for $R$ given above still follows since the mass thresholds only increased. Select one kind of exception on at least half the witnessing primes as in TS.

In the interval case restrict both endpoints to the witnessing ball and opposite colors. At a cut take the usual success, with the pin missing and the target hitting the chosen residue. There is an allowed success rectangle with each side of mass at least $\eta$. Indeed in the two-by-two table of color against membership in the residue every row and column has sum at least $2\eta$. The cells of mass at least $\eta$ meet every row and column, so contain two opposite cells. For a far success require **at least one** of the two histories far. One color has far mass at least $\eta$ and the other has mass at least $2\eta$ in the ball. Again there is a rectangle. By MC (6) each rectangle has $\mathcal K$-mass at least $\eta^2/2$ for large $H$. In the far case use both orders and then require the pin's label multiplicity to be at most the endpoint's. This loses at most a factor two by symmetry of weights and successes. The averaging of MC §4 now gives total weight $\gg\eta^2\Omega n^2$ including the success fraction, on arms with success fraction at least $c_0\eta^2$.

In the fixed case the kernel $\mathcal K$ restricted to pairs of opposite colors has positive mass bounded below by MC (6). Use it in the six-cycle argument of MC §4. It is symmetric, its sixth trace power is at least the sixth power of its mass, and its composed kernels are pointwise dominated by the corresponding compositions without the color restriction. Thus the same argument gives one reference label $w$ on a fixed positive mass of opposite-color pairs with
$$
                R_*(x,w),R_*(y,w)\le9 R_*(x,y).
$$
Orient by the AP rule. For each $U\ge H$ where the specified ball about $w$ is ineligible, remove arms having both labels in that ball. They cost at most $4\eta_U$ of normalized kernel mass by the row bounds and opposite colors. The dyadic sum is arbitrarily small at large $H$. Use the second lists and the rare-agreement pruning of TL §2 and AP §2 on eligible scales only, with the doubled thresholds. Constant factors in their estimates are harmless. On ineligible scales enter nothing on second lists. Every use of nonexceptionality or of those lists in MC §5 and AP §5 takes place with both labels of a retained arm in the specified ball. Consequently such a scale is eligible. In the interval case the larger balls used in MC §5 are eligible as they contain the original witnessing ball and the thresholds decrease.

This gives the fixed reserve $\gg\Omega n^2$ as well. As in TS, exclusions with sufficiently small cost per pair of pieces relative to $\Omega M^4\mathcal K$ preserve the required reserve, since the selection conditions and success fractions are constant on each pair. Global losses of $n^2 M^{-c'}$ for any fixed $c'>0$ are negligible.

## 5. Grouping orders and deleting large denominators

Discard zero arms. As in TS separate high and low arms at Gaussian height $M^B$, with $B$ large in terms of $A$. On the high arms apply (3) and group at each pin and length by determinant sign from one reference, keeping at most two groups. A direct rotation between two arms of one part now has height $M^{O_A(1)}$. Low comparisons have rotation height $M^{O_B(1)}$ by the two displacements. Use a common bound $M^{C_*}$ on the denominator norm $q$ of all such rotations. The constants in this note can be chosen after $A,B$ are fixed.

### Small unscaled orders

Keep the cutoff TS (5) on low arms, bounding the sum of $v_p(d\bar d)\log p$ for $p\le Y$ split where $d=y-x$ is integral on both sides, by $C_0\log(2Y)$. Integrality there depends only on the two pieces. Order at least $l$ on one side costs $O(p^{-l})$ relatively if $p^l\le M^\xi$, since (5) gives a unit input coefficient and the auxiliary sieve applies. For higher powers use the last such bound $O(M^{-\xi/2})$ as $Y=M^{o(1)}$. Each low arm has only $O_B(\log M)$ relevant powers per prime. The same first moment as in TS §5 now suffices on choosing $C_0$ large.

### Primes above $X$

Delete opposite strictly nonzero signs on the two unscaled orders of an arm at the same split $p>X$. Such a prime must divide a shift denominator, giving $O((\log M)^3)$ candidates per piece pair by (4). A positive order in the presence of a negative order on the other side costs a fraction $O(1/p+1/M)$ of the full box by varying an index in the piece with unit step. Dropping the free tests still gives negligible relative loss after division by $\Omega$.

For low arms record both orders at the remaining split primes above $X$. Their sum is known from the squared length, of polynomial height. There are boundedly many allocations since both orders have the same weak sign. For high arms only record the allocations with positive sum through $Z$, requiring the total of all positive orders there to be bounded. To see this is affordable apply RT §5.

* Order at least one on an integral side costs $O(1/p)$ relatively. Split both index vectors into classes modulo the Gaussian prime of that side. By (5) a fraction $1/p$ of class pairs meet the condition. At each lift use enclosing boxes of side comparable to $M/\sqrt p\ge M^{\epsilon/4}$. Free tests still have both blocks nonzero at their primes. Apply the STH upper sieve there, with $\theta$ sufficiently small for these sides. Sum over the two sides and use $\sum_{X<p\le Z}1/p=O_\theta(1)$ and Markov.
* Order at least two costs a fraction $O(1/p^2+1/M^2)$ of the full box by the spacing $p$ in the indices of a piece with unit step, fixing the other input. Dropping the free tests and summing costs $O((1/X+Z/M^2)/\Omega)=o(1)$ relatively.

This gives boundedly many groups per pin and length. In particular a change at $X<p\le Z$ requires both arms to have both unscaled orders nonpositive, so $p\mid Q$.

### Deleting large rotation denominators

We now count candidates for a fixed ordered triple of **pieces** $i,j,k$, with $i$ supplying the pin. Write $x=a_i+g_i s$, $y=a_j+g_j t$, $z=a_k+g_k w$. The pin varies throughout the count.

On the high arms there is at most one direct rotation across all comparisons within these groups for this triple. Indeed its height is $M^{O_A(1)}$ independently of $B$. The relation $z-x=u(y-x)$ gives
$$
        (a_k-a_i)-u(a_j-a_i)
                     =(1-u)g_i s+u g_j t-g_k w .
$$
Subtract two such equations with different $u$, allowing all indices to change. This bounds the height of $a_j-a_i$ and then $y-x$ by a fixed power of $M$ independent of $B$, impossible for our choice of $B$.

On low arms we have $M^{o(1)}$ candidate rotations per triple by the argument of TS §5, with the following details. At split primes the negative parts of the orders of either displacement are fixed by the two corresponding shifts, by (1). If there is a low comparison the union of their negative supports has prime product at most $M^{2B}$. As in TS, signed powers on this support with product through $M^{C_*}$ have $M^{o(1)}$ choices by Rankin's bound. There are no changes above $X$ on the low arms. At $Y<p\le X$ off this negative support both arms have integral orders. Both first orders are then zero by (6) on a step pair or the ordinary tests on the other pairs. Thus the remaining part of $q$ is at primes through $Y$ and is bounded by $(2Y)^{C_0}=M^{o(1)}$ by the small-order cutoff. This proves the assertion including the signs and units. Only split negative supports were needed, even when $g_i,g_j,g_k$ have unrelated inert denominators.

For a candidate with $q>Z$ use both free inputs. At the primes of $(\beta)$ the relation
$$
          \beta a_k-(\beta-\alpha)a_i-\alpha a_j
            =(\beta-\alpha)g_i s+\alpha g_j t-\beta g_k w
$$
requires the fixed left side to be integral locally and gives an affine congruence on $s,t$ modulo $(\beta)$. Both $\alpha$ and $\beta-\alpha$ are units there. The step entries are integral there, so these congruences use ordinary Gaussian residue classes. By (5) the congruence is primitive even when one of its coefficients is divisible by the entire modulus.

A primitive affine congruence $a s+b t=c\bmod (\beta)$ costs
$$
                  O(M^2+M^4/q)
$$
input pairs. For the ideal gcd $\mathfrak h$ of $a$ and $(\beta)$ of norm $h$, $t$ is in one class modulo $\mathfrak h$, and then $s$ in one class modulo $(\beta)/\mathfrak h$. Multiply the Gaussian spacing bounds $O(1+M^2/h)$ and $O(1+M^2 h/q)$. Each input pair determines the output site. Hence over all pieces and candidates the first arms of these comparisons can be deleted at cost
$$
          m^3 M^{o(1)}(M^2+M^4/Z)
                      \ll_{\delta} n^2 M^{-\epsilon/2+o(1)} .
$$
This leaves $q\le Z$ in every group. A count at fixed pin alone could lose an entire prime factor from the first target step.

## 6. The lifts in the comparison integral

We justify the upper comparison bound of TS §§6–7 for restrictions on the labels of all three sites. For fixed $u=\alpha/\beta$, split both input index vectors into classes modulo $(\beta)$ of norm $q$. This determines the local integrality and labels of the scaled output $Qz$ at all label and changed primes. For example changing an input index by $\beta$ times a Gaussian integer changes $z$ by a Gaussian integer times a step, integral at the split primes. On each lift use enclosing translated boxes of side comparable to $M/\sqrt q\ge M^{\epsilon/4}$. The upper sieve applied to the free tests of the first arm at unchanged primes is valid as in §5. Its box factor is $O(M^4/q^2)$ for each of the $q^2$ lift pairs. Label tests can be kept. Dropping a test at a changed prime costs at most the usual $(1-1/p)^{-1}$ in normalization. The second arm weight may be dropped.

Here is the local comparison with the independent Haar lifts of AP. At $p^r\Vert q$ put $k=k_p$. On the expanding side view $p^r u$ and $p^r(1-u)$ as units. Given both input pieces, $p^r Qz$ on that side has the form
$$
        c+p^k (u_1 g_i s+u_2 g_j t)\pmod {p^{k+r}}
$$
with fixed $c$ and local units $u_1,u_2$, using the projections on that side. The two index residues modulo $p^r$ are independent uniform residues in the lift average. By (5) at least one coefficient of the linear combination is a unit. Hence the linear combination is uniform modulo $p^r$. This gives exactly the same distribution of output integrality and output symbol as two ordinary Haar lifts of the input labels. The contracting side is already determined by the two labels. These facts also cover $k=0$, when only integrality is tested. The local lift laws multiply by the Chinese remainder theorem.

Thus summing over the pieces in units of $\Omega n^2$ gives at most a fixed constant times the TS label integral, with independent input labels of law $\mu$. Here we drop the opposite-color restriction after using (5). The actual output is unique, so there is no output multiplicity. The comparison of lift laws is made **before** fixing a lift in a one-label estimate. All subsequent estimates use the artificial independent Haar lifts. We retain only conditions on labels and rotations at that stage. Reversing the comparison uses the same argument on the other input pieces since the pin and either endpoint have opposite colors.

## 7. Returning to the residue estimates

At a change $p>Y$ both scaled first orders are at most $k_p$, by (6) on a step pair, the ordinary tests on other pairs, and the allocation rule of §5 above $X$. Hence the smaller first order is strictly below $k_p$, so $p\mid Q$. The following details check the other order inputs to the AP argument.

* In MC §5 for three near core labels of common first-side depth $j<k_p$, if both orders are at least $j$ then the three cells are identical. Test 1 was used on both arms and forced both orders exactly $j$, impossible. At $j=k_p$ use the preceding order bound. Thus the smaller order lies below $j$ as required for the predictable residue.
* In AP §5 the additional saving for a first power requires the smaller order on the expanding side to be below $k_p$ in the relevant profile. If the second side expands, the first order of the input arm is the smaller first order, hence below $k_p$. Test 1 on that arm is precluded by the first-score gap there. Its second order is therefore at most $k_p$ by the ordinary test 2, by (6) on a step pair, or by the allocation rule above $X$. This gives the required assertion.

In both applications the agreement is consequently visible through the smaller order plus one on the labels. The other uses of order gaps, including at small primes, need only the rotation's signed orders. Variations, singular weights, lists and scalar bins are determined by the labels and rotation. Thus the restrictions needed after §6 do not require the actual input lifts, even when individual orders are unknown on the labels.

For small variation use MC §5 and AP §2 as in TS §7 with the eligible scales of §4 here. The doubled thresholds in the prefix argument cost only fixed factors. The interval case with all changes through $Y$ uses the same Rankin estimate as TS and then the same shared cuts. At the far successes one change needs explanation. Write $w_c$ for the multiplicity of a label. For an ordered comparison use the endpoint order $w_y\le w_z$ at cost at most a factor two. We already have $w_x\le w_y$ from §4. Hence
$$
                    \mu(x)\mu(y)\le(\mu(x)\mu(y)\mu(z))^{2/3}
$$
with the arguments denoting labels. Use this majorization on the complete paths as in TS §6. The input arm $x,y$ has $\gg R^{0.72}$ successes where **either** $x$ or $y$ has a far history. At all but $O(1+\log q)$ of these, both $u$ and $1-u$ are units on both sides. The conditional deficit $\gg p^{-1/5}$ in MC §5 holds if either input law is far, since the stability conclusion applies to both input laws. The union of the two far-history events is known before the current symbols. Thus for $\log q\le R^{0.36}$ the symmetric estimate is still $O(q^{O(1)})\exp(-c R^{0.52})$ per rotation. All other conditional estimates and their summation are exactly those of TS. This completes the interval argument, using $\eta^2\sqrt{\log Y}=R^{0.015}$.

For larger variation in the fixed case use AP §§3–7 with the same bounds on the three labels, singular primes and angular spacing. The first lists are unchanged. On scales omitted from second lists the additional saving of AP §5 is never required by the ball exclusion in §4. The family argument is on actual comparisons of a single group, where both input orientations were bounded in §6. It gives $O(\Omega n^2)$ for the sum of squared group weights in the fixed case including the small-variation contribution. Cauchy–Schwarz and the reserve $\gg\Omega n^2$ give (2). Both cases contradict a failing sequence.

## 8. A sufficient condition with larger prime supports

Instead of a bound on $|E_j|$, suppose the split valuations are nonnegative, the polynomial height condition holds, and for fixed $\rho>0$ one can assign the sites to pieces so that two disjoint subfamilies each carry at least $\rho n$ sites and satisfy (5) across the two families. Assume
$$
              \lim_{T\to\infty}\ \sup_{M,j}
                    \sum_{\substack{p\in E_j\\p>T}}\frac1p=0              \tag{7}
$$
on these subfamilies. For example their supports may come from two disjoint fixed sets of split primes with convergent reciprocal sums. Then (2) holds, allowing dependence on $\rho$ and the rate in (7).

Indeed in §2 we may retain all but any prescribed small fraction of sites before trimming. Use the crossing implication with a sufficiently small fixed threshold to keep all but a prescribed small fraction in a single rational coset, then the rational height reduction RT (8) with another sufficiently small fixed fraction. Trim pieces below a small fixed density, preserving positive fractions in both colors. Keep only the two given subfamilies and skip §3. In §4 the cost of the extra exclusions (6) is bounded by a fixed multiple of the two reciprocal tails above $H$, so can again be made sufficiently small. There is no further use of the bound on $|E_j|$.

The argument needs a unit step on at least one input at each split prime. If both steps have positive order on the expanding side at a change $p^r\Vert q$, the linear combination in §6 can have index $p^{\min(r,v_{p,h}(g_i),v_{p,h}(g_j))}$ in the lift space. Independent Haar lifts would then underestimate the cost of some output conditions. Can one handle growing overlapping prime supports without extracting the two families? General affine grids and unrestricted [Erdős 604](https://www.erdosproblems.com/604) remain open here.

Run [the standard-library diagnostic](check_gaussian_steps.py) and compare with [the saved output](gaussian-steps-results.txt). It checks finite selections, Gaussian congruences, lift distributions, order cases and the role of a varying pin. The finite checks do not establish the asymptotic estimates or the cited proof candidates.
