# A variational formula for every fixed graph at a prescribed root

**28 December 2026 · Proposed proof for independent review**

[Longer paths](longer-paths.md) (LP) · [Radius quantiles](radial-quantiles.md) (RQ) · [Project](README.md) · [Checks](check_mixed_branches.py) · [Output](mixed-branches-results.txt)

## 1. Statement

In the integer square of side $m$ choose $n$ sites $P$ and a prescribed pin $a\in P$. Let $G$ be any fixed connected simple graph on $v$ labeled vertices with a specified root. Minimize over $P,a$ the number of labeled edge-length vectors of injective drawings at this root, obtaining $R_G$. As in LP use
$$
 \begin{gathered}
   N=m^2,\quad W=\log\log N,\quad T=\log(N/n),\qquad
   1\le T=o(W\log W),\qquad E=(W+T)/\log W,\\
   h=\log 2,\quad J(x)=1-x+x\log x\quad (x>0),\quad J(0)=1,\qquad
                   J(\lambda_c)=c=T/W,\quad\lambda_c>1 .
 \end{gathered}
$$

Let $B_0$ be the bridges incident to the root, $B$ all other bridges, and $Y$ the set of the other endpoints of $B_0$. For a bridge $e$, let $V_e$ be the vertices on the far side from the root after deleting $e$. For any subset $F\subseteq B_0\cup B$ put
$$
      S(F)=\left(\bigcup_{e\in F}V_e\right)\setminus Y,\qquad
      s_F=|S(F)|.
$$
For $\theta=(\theta_e)_{e\in B}\in[0,1]^B$ set
$$
 \begin{aligned}
  \Phi_G(\lambda,\theta)
     &=\sum_{e\in B} J(\theta_e)
         +\max_{F\subseteq B_0\cup B}\left(
              h\lambda |F\cap B_0|+
              h\sum_{e\in F\cap B}\theta_e-s_F J(\lambda)\right),\\
  C_G(c)&=\max_{1\le\lambda\le\lambda_c}\;
                       \min_{\theta\in[0,1]^B}\Phi_G(\lambda,\theta).
 \end{aligned}                                                            \tag{1}
$$
The empty $F$ is included. The maximum over $F$ can be restricted to sets containing every bridge below any of their members. Adding those bridges does not enlarge $S(F)$ and never decreases a positive term. All optimizations are on compact sets, and at fixed $\lambda$ the minimization is convex.

**Proposed theorem.**
$$
    \boxed{\displaystyle \log\left(n^{v-1}/R_G\right)
                                     =W C_G(c)+O_G(E).}                   \tag{2}
$$
The lower bound for the number of records holds uniformly at every pin. For the other direction we use the construction of LP §2 with the root near the center of a possibly smaller square. For example in the mixed case of LP §6 with one leaf and an eleven-edge path at $c=1$, the coefficient is
$$
                           5+10(2^{1/5}-1)=6.48698\ldots .
$$
[Section 7](#7-trees-and-the-mixed-example) gives a one-variable formula for all rooted trees. These are prescribed-pin estimates in lattice squares. They do not settle unrestricted Erdős #604.

The issue in LP was that counting displacements with very few possible orientations loses too many assignments if a long branch already has few collisions. Here the parameter $\theta_e W$ specifies how many medium split primes divide the squared length on a bridge. An edge with that many primes costs about $\exp(-WJ(\theta_e))$ of all assignments. In compensation, if we change its orientation in a repeated record, **every downstream vertex** in $S(F)$ must still land in a set with an unusual radial prime count. We control this condition even after fixing the rotation on every edge. In particular, intermediate values $1/2<\theta_e<1$ have a role.

## 2. Prime counts and a conditional estimate

Identify the lattice with $\mathbb Z[i]$ and put $Q(z)=|z|^2$. Use throughout the list
$$
                \mathcal P=\{p\equiv1\bmod4:\ X<p\le Z\},\qquad
                  X=\exp(W^6),\quad Z=N^{1/W^3},
$$
where $p$ denotes a prime. Write $s(z)$ for the number of these primes dividing $Q(z)$, so $s(0)=|\mathcal P|$. Each prime has two sides, the two Gaussian prime ideals over it. In the independent residue model the hit probabilities are $a_p=2/p-1/p^2$. The reciprocal prime estimate gives
$$
             \mu=\sum_{p\in\mathcal P} a_p=W+O(\log W).
$$
We may delete $O_G(\log N)$ primes to form a good list $\mathcal P'$. This changes the sum by $O_G((\log N)/X)$ at most. Use $s'$ for the good count.

We require a mixing estimate on linear forms in independent integer variables. Write $\mathfrak e(t)=\exp(2\pi i t)$. Here is the precise version. Throughout the proof fix $A_0=1000(v+1)^3$ and put $\epsilon_0=\exp(-A_0(W+T))$.

Take $f\le v$ Gaussian variables $x_1,\ldots,x_f$, each in its own box of side $O_G(H)$, $H\ge N^{1/3}$. Each variable may be restricted to an arbitrary subset $A_j$ of its box. At step $j$ allow at most two events on linear forms in $x_1,\ldots,x_j$ with fixed translations. A form is evaluated modulo each good prime on both split sides. Its coefficients may be Gaussian rationals integral on both sides there. Each event has one of the following forms.

* An exact count $s'(L)=r$ with $0\le r\le W$ an integer.
* A lower bound $s'(L)\ge s$ for an integer $0\le s\le 10(W+T)$.

For each form require the coefficient of $x_j$ to be a unit at both sides at every good prime. Require also a coefficient on **at least one previous variable** to be a unit on both sides there. If two forms occur at step $j$, require a two-column minor using $x_j$ and one earlier variable to be a unit on both sides. The earlier indices witnessing these conditions may differ. There are no events at step one.

For exact counts let $b_r$ be the probability of $r$ hits in the independent model on $\mathcal P'$. For a lower bound use the factor
$$
              b_{\ge s}=\min\left(1,\frac{e_q(a)}{\binom sq}\right),
                   \qquad q=\max(0,s-\lfloor W\rfloor),                    \tag{3}
$$
where $e_q$ is the elementary symmetric sum on the good list. The number of assignments satisfying all events is at most
$$
           \left(\prod_j |A_j|\right)
                 \prod_{\rm events} b_{\rm event}
                         + O_G(\epsilon_0 H^{2f}).                         \tag{4}
$$
If only exact counts are used this is an equality with that error. The estimates we use are
$$
 \begin{aligned}
       b_r &=\exp(-WJ(r/W)+O(\log W)),\\
       b_{\ge s} &\le\exp(-WJ(\max(1,s/W))+O((\log W)^2)).
 \end{aligned}                                                            \tag{5}
$$
Indeed $b_r=\prod(1-a_p)\,e_r(a_p/(1-a_p))$. Successive sampling gives the symmetric sum $(1+o(1))\mu^r/r!$ since each weight is $O(1/X)$ and $\sum a_p^2=O(1/X)$. Use Stirling, including $r=0$ directly. The second line follows from $e_q(a)\le\mu^q/q!$ and the calculation of LP (6).

### Polynomial tests

For an exact count use the polynomial
$$
        U_r(L)=\sum_{\ell=r}^R(-1)^{\ell-r}
                              \binom{\ell}{r}\binom{s'(L)}{\ell},
$$
where $R$ is one of the first two integers at least $C(W+T)$, with $R-r$ even. By Bonferroni, $U_r$ is a nonnegative upper bound for the indicator and the excess is at most
$$
                  \binom{R+1}{r}\binom{s'(L)}{R+1}.                        \tag{6}
$$
This follows by choosing $r$ hits and applying ordinary inclusion-exclusion to all remaining hits. The independent mean of (6) is at most $(2e\mu/(R+1))^{R+1}\le\epsilon_0^2$ for large fixed $C=C(G)$. Thus $U_r$ has mean $b_r+O(\epsilon_0^2)$. On any list of exact events we can also bound the difference of the product of the upper polynomials from the true product by the sum of products with one factor replaced by (6), using telescoping. For a tail event use either the constant one or $\binom{s'(L)}q/\binom sq$, whichever gives (3). This is a nonnegative majorant.

Each polynomial in one form has a character expansion in frequencies $\xi$ of its argument. A frequency is a two-dimensional rational point modulo one, the sum of characters at distinct primes with squarefree denominator. At a prime $p$ its two components refer to the duals of the split coordinates. Give it local weight $1,p^{-1},p^{-2}$ if zero, one or two components are nonzero, respectively. Write $\beta(\xi)$ for the product of these weights. Every coefficient is at most
$$
                           \exp(O_G(W+T))\beta(\xi)                         \tag{7}
$$
in absolute value. In fact the hit indicator on one prime is the sum of the two side indicators minus their product. It has Fourier coefficients of modulus at most $1/p$ on a single nonzero side and $1/p^2$ on two nonzero sides. For a given frequency sum over supersets of its active primes at cost at most $\prod(1+a_p)\le e^\mu$, allowing another factor $2^{R+1}$ for binomial coefficients. The product of denominators of any two individual frequencies in these expansions is at most $Z^{2(R+2)}=N^{o(1)}$.

### Removing the last step

We show that replacing the events at a step $j$ by their independent factors is valid for an upper bound even with **any** additional weight in $[0,1]$ on the earlier variables. For exact events alone the replacement works in both directions. It then suffices to remove steps from the last to the first, leaving the earlier indicators intact.

Expand the one or two polynomials at this step. For the input frequencies denote the resulting output frequency on $x_j$ by $\nu$ and that on the earlier variables jointly by $\omega$. Translations contribute only a phase. On a fixed prime each single-side character variable enters both outputs nontrivially by the unit hypotheses. For either output alone the product weight summed over inputs on a given fiber is therefore at most $\exp(O_G(W))$, improving by $1/X$ up to a constant for nonzero output. To verify this, at one prime fix a nonempty active subset of the at most four side variables. For $l$ such variables there are at most $p^{l-1}$ solutions at a specified output by solving for any one of them, and each has weight $p^{-l}$. Hence the local bound is $1+O(1/p)$, or $O(1/p)$ at a nonzero local output. Multiply these bounds by Mertens. Moreover the joint map to $(\nu,\omega)$ is injective prime by prime by the unit minor, or by a single unit coefficient when there is only one form.

We use the box estimate of LP §4 in any fixed dimension $d$. For coefficients bounded by one on a box of side $O_G(H)$, the $\ell^2$ norm of their Fourier sums over distinct frequencies of denominator $\le D=N^{o(1)}$ is $O_G(H^d)$. Indeed the character Gram matrix has diagonal $O_G(H^d)$ and off-diagonal $O_G(H^{d-1}D^2)$ by geometric summation in a nontrivial coordinate, with at most $O_d(D^{d+1})$ entries per row. The row bound proves the estimate.

Apply Cauchy–Schwarz with product frequency weight $\prod\beta$ to the absolute contribution of all nonzero inputs. The sum over $x_j$ and the sum over earlier variables, with their additional weight, are separate Fourier sums at $\nu$ and $\omega$. At least one output is nonzero. Restrict first to $\nu\ne0$, then to $\omega\ne0$, and on each part use the two fiber bounds with the box estimate in dimensions $2$ and $2(j-1)$. Including (7) gives at most
$$
                     H^{2j}\exp(O_G(W+T))/\sqrt X
                               =o(\epsilon_0 H^{2j}).
$$
The all-zero input gives the product of independent means times the weighted count without the step. Here the independent mean of a polynomial concerns one argument at a time. The two arguments may use identical prime lists, and the unit minor excludes joint nonzero inputs mapping to zero. For the reverse estimate on exact events apply the same argument to the products containing (6). Their main terms are $O_G(\epsilon_0^2 H^{2j})$. This proves the replacement and (4). The reasoning also works if the fixed coefficient reductions and translations are specified separately at each good prime.

## 3. An upper construction for the number of records

Fix $1\le\lambda\le\lambda_c$. Use LP (7), with this same prime range, to choose $P,a$ inside a square of side $m'\le m$, writing $N'=(m')^2$. It gives
$$
             \log(N'/n)=WJ(\lambda)+O(E),\qquad
                    D_a(P)\le n\exp(-h\lambda W+O(E)).                    \tag{8}
$$
For each edge $e\in B$ partition the drawings by $r_e=\min(s(d_e),\lfloor W\rfloor)$ where $d_e$ is the edge displacement. This depends only on the length. Use $\theta_e=r_e/W$ for $r_e<\lfloor W\rfloor$ and $\theta_e=1$ for the last class. At this edge the number of length labels is at most
$$
             N'\exp\big(-W[J(\theta_e)+h\theta_e]+O(\log W)\big).          \tag{9}
$$
Indeed the number of possible displacements in the class is at most $O(N')\exp(-WJ(\theta_e)+O(\log W))$ by LP (4) and the Bonferroni estimate of §2 applied on a full disk of squared radius $2N'$. In the last class use the full disk bound. Every squared norm in the class has at least $2^{r_e}$ representations, all in that disk and the same class, by Gaussian factorization.

Fix a class vector and a maximizing $F$ in (1) closed under descendants. Call the vertices in $\bigcup_{e\in F}V_e$ downstream. Their number is $s_F+|F\cap B_0|$. First assign the remaining vertices with the root fixed. If $g$ nonroot vertices remain, their assignment count is at most
$$
            n^g\exp\left(-W\sum_{e\in B\setminus F}J(\theta_e)+O_G(E)\right).
$$
For this use (4) with no primes deleted, on the $g$ free vertices in $P$. Each edge in $B\setminus F$ has both endpoints among them. Use its exact count event on the displacement except in the last class, where no restriction is needed. The edges form a forest, so ordering the vertices from forest roots to children places at most one such event at each step, with coefficients $1,-1$. The error in (4) is negligible since $N'/n\le e^T$ and $0\le J(\theta_e)\le1$.

For the downstream vertices, each edge in $F\cap B_0$ has at most $D_a(P)$ labels. Use (9) for $F\cap B$. Each downstream bridgeless component of size $w$ has $O_G((N')^{w-1})$ internal records by using relative displacements, since every such component receives one incoming bridge. These counts spend a total of $s_F$ powers of $N'$ besides the first-edge bounds. Multiplying gives at most
$$
                         n^{v-1}\exp(-W\Phi_G(\lambda,\theta)+O_G(E))
$$
records in the class. There are only $(1+\lfloor W\rfloor)^{|B|}$ classes. Taking the continuous minimum to bound their sum and then choosing the best $\lambda$ proves the lower bound on the loss in (2).

## 4. Selecting drawings at an arbitrary root

Translate $a$ to zero. Fix a spanning tree of $G$ and orient it away from the root. It includes every bridge. For each nonroot vertex $j$ write $x_j$ for its site, $p(j)$ for its parent and $d_j=x_j-x_{p(j)}$, using $x_{\rm root}=0$. Use the edge or its child interchangeably as an index. Put $f=v-1$. A singleton graph is immediate, so suppose $f\ge1$.

We use the following consequences of LP §§2–3. The constants in its exceptional-set bounds can be increased for the fixed $A_0$ above.

1. There is a subset $A\subset P\setminus\{0\}$ of size $M\gg_G n/(W+T)$ with constant radial count $s(x)=s$ for $x\in A$, where
$$
                   \lambda=\max(1,s/W)\le\lambda_c+1/(\log W)^2,
                      \qquad s\le 10(W+T).                                \tag{10}
$$
This is LP (5) and pigeonholing.
2. Except on $O_G(N\epsilon_0)$ nonzero displacements in the enlarged difference square, the number of allocations of the split orders **outside** $\mathcal P$ at the prescribed norm is at most $\exp(O_G(E))$. This is the first bound of LP (9) after dividing out the factors of at least two at the $s(x)$ medium primes. Each allocation specifies the two valuations above every such outside prime. Inert and ramified valuations are fixed by the norm.
3. For a bridgeless component on $w$ vertices with its attachment fixed, all but $O_G(N^{w-1}\epsilon_0)$ relative placements in a fixed enlarged square have at most $\exp(O_G(E))$ competitors with the same internal lengths in that square. This is LP (8) using the Gaussian gcd and the unequal-endpoint estimate there. The preselected attachment can be the root. The statement bounds all competitors of a good placement.

Now choose arbitrary $\theta\in[0,1]^B$ and prescribe
$$
                   s(d_e)=r_e=\lfloor W\theta_e\rfloor\qquad(e\in B).
$$
By (4) on $A^f$ with the forest ordering as in §3 and (5), the number of assignments before requiring injectivity is
$$
                 M^f\exp\left(-W\sum_{e\in B}J(\theta_e)+O_G(\log W)\right).
                                                                         \tag{11}
$$
Here $J$ changes by at most $O((\log W)/W)$ on shifting its argument by $1/W$ within $[0,1]$. The error in (4) is negligible even for $M\gg_G n/(W+T)$ because $\log(N/M)\le T+O_G(\log W)$.

Discard repeated vertices, exceptional placements of the bridgeless components from item 3, and exceptional displacements from item 2 at any bridge. Also discard any assignment where $p^2\mid Q(d_e)$ for a medium prime on a bridge or where one such prime divides two bridge norms. The first three losses are $O_G(N^{f-1}+N^f\epsilon_0)$ by fixing the other vertices or the attachment as in LP §3. For the last two use the tree increments as independent variables in full enlarged boxes. For one prime and one bridge the three ideals of norm $p^2$ give cost $O(N/p^2)$ for that increment. For two bridges the product cost is $O(N^2/p^2)$ by choosing a side at each. Thus the last losses total $O_G(N^f/X)$. All losses are negligible in (11). Let $\mathcal A$ be the retained drawings.

### Extra labels for a bounded loss

At each bridge supplement its length by its outside allocation and its Gaussian unit in the factorization, using a fixed generator for every prime ideal once and for all. At each bridgeless component supplement its internal lengths by all relative positions from its attachment, taken at the incoming bridge endpoint or the root. By items 2–3 the multiplicity of the supplementary labels per ordinary record is at most $\exp(O_G(E))$. In particular any comparison with equal supplemented records has identical increments on the nonbridge edges of our spanning tree.

At a bridge the only possible difference is to exchange the two sides of some subset of its medium primes, each occurring just once. Thus comparing to another drawing with the same supplemented record gives
$$
               d'_j=u_j d_j,\qquad u_j=\alpha_j/\beta_j,\qquad
                 Q(\alpha_j)=Q(\beta_j)=q_j,
$$
where $q_j$ is the squarefree product of the exchanged primes. The signed choice of a side at each determines the fraction exactly, by the fixed generators and equal units. In particular $q_j=1$ means $u_j=1$. On nonbridges set $\alpha_j=\beta_j=1$. In every comparison the $q_j$ are pairwise coprime, $\beta_j\mid d_j$, and $F=\{j:q_j>1\}$ is a subset of the bridges. The rotations determine the whole competitor since its root is fixed.

## 5. A fixed pattern of rotations

Fix such a pattern of signed exchanges, writing $D=\prod_j q_j$. Consider the count $L_{\mathbf u}$ of original assignments with
$$
      x_j\in A,\qquad \beta_j\mid d_j,\qquad s(d_e)=r_e\ (e\in B),
      \qquad p^2\nmid Q(d_e)\quad(e\text{ any bridge},\ p\in\mathcal P).
                                                                         \tag{12}
$$
In this count we may drop injectivity and all restrictions from §4 apart from those in (12). Take only patterns with $\omega(q_e)\le r_e$ on $B$ and $\omega(q_e)\le s$ on $B_0$, where $\omega$ counts prime factors. In particular
$$
                   D\le Z^{O_G(W+T)}=N^{o(1)},\qquad
                  \sum_{\mathbf u}D^{-1}\le
                                 \prod_{p\in\mathcal P}(1+2v/p)=e^{O_G(W)}.
                                                                         \tag{13}
$$
For the actual comparisons the competitor must satisfy $s(x'_j)=s$ for every $j$. We need only the consequences at the vertices of $S(F)$. We claim the number of comparisons with this pattern is at most
$$
      \exp(-s_F WJ(\lambda)+O_G((\log W)^2))\,L_{\mathbf u}
                                  +O_G(\epsilon_0 N^f/D).                 \tag{14}
$$
This comparison with the *actual* input count will let us sum over the patterns without assuming that $A$ is uniform on the denominator classes.

### The required forms

With the vertices ordered from the root outward, use
$$
        x'_j=\sum_{i\text{ on path to }j}u_i d_i
           =u_j x_j+
              \sum_{\substack{i\ne j\text{ on path}\\ i\ne{\rm root}}}
                             (u_i-u_{i^+})x_i ,
                                                                         \tag{15}
$$
where paths in the first sum index the child of each edge and $i^+$ is the next vertex on the path. For every $j\in S(F)$ the path has at least two edges. Some coefficient of an earlier free vertex in (15) is nonzero. In fact the path contains a changed edge and two consecutive multipliers cannot agree unless both are one, since their reduced denominator norms are coprime. If (15) and the exact count on $d_j$ occur together, the two columns at $j,p(j)$ have determinant up to sign $u_{p(j)}\ne0$, even if the coefficient at $p(j)$ vanishes in (15). Here $p(j)$ is free since $j\in B$ for an exact edge test.

Remove from $\mathcal P$ the primes dividing $D$ and all primes needed to make the nonzero coefficients just used and those minors units on both sides. This removes $O_G(\log N)$ primes. Indeed the numerators and denominators have norms $N^{O_G(1)}$ by (13) and fixed-size arithmetic. Denote the remaining list by $\mathcal P'$, with count $s'$.

### Removing unintended hits at omitted primes

Count temporarily on the full enlarged box with only the congruences $\beta_j\mid d_j$. In the independent increment coordinates write $d_i=\beta_i v_i$, with $|v_i|=O(m/\sqrt{q_i})$. Thus the volume bound is $O_G(N^f/D)$. For an omitted prime dividing $Q(d_e)$ at a bridge $e$ with $p\nmid q_e$, a side condition on $v_e$ costs an extra $O(1/p)$ by spacing. If $p\mid q_e$, one hit is forced. A second hit costs $O(1/p)$ by the same argument. Summing over omitted primes costs only $O_G((N^f/D)(\log N)/X)$.

At a vertex $j\in S(F)$, an omitted prime dividing $Q(x'_j)$ also costs a factor $O(1/p)$. Indeed $x'_j$ is the sum of $\alpha_i v_i$ along the path. There are at least two increments and at most one $q_i$ divisible by $p$. Fix all but an increment with unit coefficient at $p$. Membership in either side gives a translated ideal condition of norm $p$ on this variable. All these spacing bounds hold since $p,q_i=N^{o(1)}$.

For comparison to (12) we may also discard repeated hits $p^2\mid Q(d_e)$ at good primes at cost $O_G(N^f/(DX))$, by the three ideals of norm $p^2$ as before. All these errors are $o(\epsilon_0 N^f/D)$.

### Applying the conditional estimate

Off the removed events, the original exact edge counts in (12) are equivalent to
$$
                     s'(d_e)=r_e-\omega(q_e)\quad(e\in B).                 \tag{16}
$$
The competitor also has $s'(x'_j)\ge s$ for each $j\in S(F)$. Split all free vertices into residue classes modulo the rational integer $D$, keeping the classes where $\beta_i\mid d_i$ throughout. There are exactly $D^{2f}/D$ such class tuples. The change to tree increments is invertible modulo $D$, and each required ideal has index $q_i$ and contains $(D)$. Write each vertex as a fixed representative plus $D$ times a free Gaussian integer. The restrictions to $A$ on these free variables are still separate, the box scale is $H=m/D\ge N^{1/3}$ eventually, and the relevant unit conditions are unchanged on the good list.

Apply (4) first with (16) and the radial lower bounds, then with (16) alone. The former has an upper estimate and the latter a two-sided one. Their main terms differ by the factor $b_{\ge s}^{s_F}$. Summing the errors over the class tuples costs at most $O_G(\epsilon_0 N^f/D)$. Reinstating the omitted exceptions when comparing the second count with (12) is valid by the enlarged-box bounds. This proves (14) by (5).

## 6. Summation and the formula

For each fixed $F$ sum $L_{\mathbf u}$ over patterns with precisely that changed set. Count first by the original assignments. A given displacement with no repeated medium prime has at most $2^{s(d_e)}$ choices of signed exchanges, since the choice of a subset determines the signs by $\beta_e\mid d_e$. The root-incident bridges have count $s$ and the others count $r_e$. Using (11) as an upper bound, including for noninjective assignments in (12), gives
$$
   \sum_{\mathbf u:\ {\rm changed}=F}L_{\mathbf u}
      \le M^f \exp\left(-W\sum_{e\in B}J(\theta_e)
           +hW\left(\lambda |F\cap B_0|+\sum_{e\in F\cap B}\theta_e\right)
                                             +O_G(\log W)\right).
$$
Thus (13)–(14) bound the number of ordered comparisons of equal supplemented records, including the diagonal, by
$$
   M^f\exp\left(-W\sum_{e\in B}J(\theta_e)
        + W\max_F\left(h\lambda |F\cap B_0|+
                     h\sum_{e\in F\cap B}\theta_e-s_F J(\lambda)\right)
                                        +O_G((\log W)^2)\right).
$$
The accumulated error $O_G(N^f\epsilon_0 e^{O_G(W)})$ is negligible. More explicitly the product in (13) is at most $\exp(2v(W+O(\log W)))$, $\log(N/M)\le T+O_G(\log W)$, and the maximum includes zero.

Cauchy–Schwarz using (11), then forgetting the supplementary labels at cost $\exp(O_G(E))$, gives at least
$$
                         n^f \exp(-W\Phi_G(\lambda,\theta)-O_G(E))
$$
ordinary records. The parameter $\lambda$ is fixed by $A$ independently of $\theta$. We may minimize in $\theta$. By (10) we can replace $\lambda$ by $\min(\lambda,\lambda_c)$ at cost $O_G(E)$ in this logarithmic estimate, since $J'$ is $O(1+\log\log W)$ on the intervening interval. This proves the upper bound on the loss in (2), completing the argument.

## 7. Trees and the mixed example

Write $[x]_+=\max(x,0)$. For a rooted tree remove its root to get branches of sizes $t_1+1,\ldots,t_b+1$, with the $t_i$ counting internal edges on each branch. All variables and maximizing sets in (1) separate across the branches once $\lambda$ is fixed. Consequently
$$
  C_G(c)=\max_{1\le\lambda\le\lambda_c}\sum_{i=1}^b \phi_{t_i}(\lambda),
       \qquad \phi_0(\lambda)=h\lambda ,
$$
where for $t\ge1$,
$$
 \begin{aligned}
  \phi_t(\lambda)&=\min_{0\le z\le1}\{tJ(z)+[h\lambda+t(hz-J(\lambda))]_+\},\\
  z_{\rm opt}&=\min(1,\max(1/2,J(\lambda)/h-\lambda/t)).
 \end{aligned}                                                            \tag{17}
$$
Indeed the empty and full changed sets give the first line as a lower bound by Jensen on the $t$ variables with mean $z$. Take all variables equal to $z$. A changed set containing the first edge can be filled out to the full set. Otherwise each changed edge contributes at most $hz-J(\lambda)$ since its child is in $S(F)$, so its value cannot exceed the larger of zero and the full-set value. This proves equality. Differentiating on either side of the positive-part threshold gives the optimizer. In particular the formula for trees depends only on the sizes of the branches at the root.

For the example in LP §6, $c=1$ gives $\lambda_c=e$, and the objective is $h\lambda+\phi_{10}(\lambda)$. Set $x=J(\lambda)/h-\lambda/10$.

* For $x\le1/2$ this is $5+2h\lambda-10J(\lambda)$, maximized at $\lambda=2^{1/5}$ in this region, with value $5+10(2^{1/5}-1)$.
* For $x\ge1$ it is $h\lambda\le he$.
* The region $1/2<x<1$ lies above $\lambda=2$ by convexity of $x$ and its values at $1,2$. Here $x$ is increasing. The objective $h\lambda+10J(x)$ has positive second derivative since
$$
         (x')^2/x+\log(x)/(h\lambda)\ge 0.9^2-1/2>0.
$$
The endpoints are already covered since $x(e)>1$.

This proves the stated value and closes the gap in LP §6. In this example the optimizing construction uses a square with logarithmic budget $WJ(2^{1/5})+O(E)$ inside the available square of budget $W$.

### An equivalent maximization for graphs

For a bridge $e$ let $w_e$ be the size of the bridgeless component at its child after deleting all bridges, less one when $e\in B_0$. For descendant-closed $F$ we have $s_F=\sum_{e\in F} w_e$. At fixed $\lambda$ the inner minimum in (1) also equals the maximum of
$$
      \sum_{e\in B}(1-2^{-p_e})
         +h\lambda\sum_{e\in B_0}p_e-J(\lambda)\sum_{e\in B_0\cup B}w_e p_e  \tag{18}
$$
over probabilities $0\le p_e\le1$ nondecreasing from parent bridge to child bridge. This replaces the discrete maximum by a concave maximization at each $\lambda$.

Indeed these vectors are precisely the convex hull of the descendant-closed indicators, by thresholding at one uniform number. Average the expression in (1) over any such convex combination before minimizing. Each $J(\theta_e)+hp_e\theta_e$ has minimum $1-2^{-p_e}$ at $\theta_e=2^{-p_e}$. This gives a lower bound by (18). Conversely the minimum of (1) is unchanged if we allow all $\theta_e>0$, since each term for a fixed $F$ decreases below $1/2$ and increases above one in that coordinate. At a minimizing vector, zero is in the convex hull of the gradients of the active terms, using only descendant-closed $F$. Otherwise strict separation gives a simultaneous descent direction, contradicting minimality because there are finitely many terms. For the corresponding mixture of active terms the average has zero gradient and is convex, giving equality with (18).

## 8. Scope and verification

The argument requires the Gaussian lattice and a prescribed root. The leading loss is determined up to $O_G((W+T)/\log W)$, which can be larger than the finer fixed-density corrections in RQ. At $T$ comparable to $W\log W$ the cost of the supplementary labels can be of the same order as the sought main term. For a tree rooted at a leaf the behavior at that scale remains a natural next test.

[Standard-library diagnostic](check_mixed_branches.py) · [Saved output](mixed-branches-results.txt). The checks concern finite assignments and rotations, the local frequency maps, the independent-count expansion, and the optimization. They do not prove the uniform error estimates. The proposed proof uses LP §2 for the circle construction, LP §3 for exceptional counts including its unequal-endpoint input, and elementary Mertens and lattice estimates.
