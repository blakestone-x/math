# Rectangular support on shell 2467 and a four-space obstruction on shells 441 and 2467

## 1. Results

Work on $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, with $e_p(x)=\exp(i p\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta U=tU$. We allow zero fields unless excluded. A singleton has support exactly one antipodal pair. Inner products and norms of real fields are pointwise.

**Support lemma.** A real unit field $B$ on shell 2467 in $\mathbb R^4$ has one of three support types:

1. a single antipodal pair;
2. two antipodal pairs, acting in mutually orthogonal real planes;
3. the eight vertices $\pm e\pm f\pm j$ of a rectangular box with nonzero mutually perpendicular integral half-axes $e,f,j$.

Types 2 and 3 span all four dimensions. These are necessary support types; no assertion that every box admits every coefficient pattern is intended.

**Four-space theorem.** Let $B$ be as in the lemma and nonsingleton. Suppose $A$ in the same real four-space is on shell 441, $g$ is a real scalar on shell 409, and
$$
                       A\cdot B=0,\qquad |A|^2+g^2=1.          \tag{1}
$$
Then $g=0$ and $B$ has type 2. In suitable fixed orthogonal coordinates identifying the real four-space with $\mathbb C^2$ with its real inner product,
$$
  B=e_w(a e_v,b e_{-v}),\qquad A=\lambda e_k(b e_v,-a e_{-v}),\tag{2}
$$
where $a,b>0$, $a^2+b^2=1$, $|\lambda|=1$, and $v,k,w$ are integral with $v\ne0$, $k,w\perp v$, $|k|^2=441-|v|^2$ and $|w|^2=2467-|v|^2$. No transversality assumption on $g$ is needed. If $V$ in that space is on shell $0<m<2467$ and perpendicular to both $A,B$, then $V=i u A$ with $u$ a real scalar on shell $m-441$, interpreted as zero on negative shells.

**Application.** In a pointwise orthonormal real frame in $\mathbb R^8$ on shells $32,33,441,2466,2467$ the set of singleton shells cannot be exactly $\{32,33\}$.

This is not an unrestricted rank-nine lower bound or a five-column construction. We include all proof ingredients, with finite integer and combinatorial checks in [verify.py](verify.py).

## 2. Geometry of a maximal active sum

For real four-space coefficients extended to $\mathbb C^4$, use the **bilinear** dot product. Write $P_x$ for the coefficient of $B$ at $x$. Then $P_{-x}=\bar P_x$. In the identity $B\cdot B=1$, only $x+x$ contributes at $2x$ by strict convexity. Thus $P_x\cdot P_x=0$ for every coefficient. Each occupied pair spans a real plane: the real and imaginary parts of its coefficient are perpendicular of equal positive norm. If all dot products between nonopposite distinct frequencies vanish, these planes are mutually perpendicular, yielding type 1 or 2. The same two types exhaust the case of at most two pairs, since there the sums between different pairs are unique.

Otherwise choose a nonzero sum $n=a+b$ of maximal Euclidean length among those with $P_a\cdot P_b\ne0$. Its coefficient must cancel, giving a distinct unordered pair $c,d$ with $c+d=n$, $P_c\cdot P_d\ne0$. The four points are distinct, all on the plane $x\cdot n=|n|^2/2$. All other pairings among their coefficients vanish: every other pair sum in that plane of points has projection $n$ along $n$ but is not $n$, hence is strictly longer. Their Gram matrix is therefore nonsingular. By the same projection argument any further supported point in or beyond that plane would be perpendicular in coefficient space to all four, impossible. By reality the opposite plane gives the same restriction. Hence the eight signed points are mandatory, and every other possible frequency $x$ satisfies
$$
                         2|x\cdot n|<|n|^2 .                   \tag{3}
$$
Setting $e=n/2,\ f=(a-d)/2,\ j=(a-c)/2$ gives
$$
   a=e+f+j,\quad b=e-f-j,\quad c=e+f-j,\quad d=e-f+j.
$$
Equal squared lengths imply pairwise perpendicularity; the three half-axes are nonzero. They are integral since every coordinate of every shell-2467 point is odd (reduce modulo 8). We call these eight points the **core**.

## 3. Two projective labels and a cut

The linear isomorphism
$$
 z\longmapsto
 \begin{pmatrix}z_1+i z_2&z_3+i z_4\\-z_3+i z_4&z_1-i z_2\end{pmatrix}
$$
has determinant $z\cdot z$. A nonzero isotropic coefficient therefore gives a rank-one matrix $u v^{\mathsf T}$, hence two projective lines, one for each factor. Two such coefficients have zero dot product exactly when at least one of the two respective lines agrees: the determinant of their sum is the product of the two alternating two-by-two determinants. Conjugation of a coefficient induces on **each** line the involution $[u]\mapsto[J\bar u]$ for $J(z_1,z_2)=(-z_2,z_1)$, as is seen by applying $J$ and $J^{\mathsf T}$ on either side of the conjugated matrix. It has no fixed line, since its square on vectors is minus the identity and a proportionality would give a nonnegative squared modulus. Label a line by $1$ and its involute by $-1$; do this independently in the two factors, also called rulings.

The nonzero pairings at $a,b$ and $c,d$ and all four vanishing cross pairings force the following labels, up to interchanging the two rulings:
$$
     a:(1,1),\quad b:(L,R),\quad c:(1,R),\quad d:(L,1).
$$
Indeed $a,b$ disagree in both rulings, and $c,d$ must each use one line from each of $a,b$ and differ from one another in both. Each of $L,R$ is either $-1$ or a new label $2$, with involute $-2$ in the latter case. Labels of opposite frequencies are the negatives. The four possibilities are exhaustive.

Here is a geometric restriction on extra frequencies. If $L=-1$, the **first cut** requires every supported $x$ to have first label $\sigma\in\{1,-1\}$ and $x\cdot f=\sigma|f|^2$. If $R=-1$, the analogous **second cut** uses the second label and $j$. A cut is a test, not a condition automatically assumed on extra frequencies. The core itself passes each available cut.

**If the whole support passes either cut, no extra frequency is possible.** For the first cut, all coefficients with label $1$ lie in a fixed totally isotropic plane $E$ (matrices with that first factor), the others in its conjugate $\bar E$. The spaces are complementary by positivity of the Hermitian norm. The operator multiplying $E$ by $e_{-f}$ and $\bar E$ by $e_f$ is pointwise real orthogonal: it commutes with conjugation and preserves the bilinear pairing. Applying it translates the two frequency classes to one plane $f^\perp$ and one circle of squared radius $2467-|f|^2$. On that circle a nonzero sum determines its summands up to order by the midpoint and perpendicular half-chord. The transformed field is unit, so different antipodal pairs must use perpendicular real planes. At most four signed frequencies fit, and the core already supplies all four $\pm e\pm j$. Terms falling at the same frequency from opposite classes cannot cancel since $E,\bar E$ are complementary. An extra frequency would have to shift to one of the four already present, but the preimages are exactly the core. The second cut is identical with $j$ in place of $f$.

## 4. Exact exclusion of extra frequencies

We describe the entire finite reduction so that no satisfiability solver or numerical rank decision is needed.

* Enumerate all unordered distinct pairs in $S_{2467}$, sorted by their nonzero sum. For every choice of two different pairs of the same sum take them in a fixed order as $a,b$ and $c,d$. A signed coordinate permutation makes the sum nonnegative and weakly increasing, so retain just such sums. This acts on the frequency lattice, not on the projective lines. No stabilizer reduction is needed. Sorting each pair and the two pairs is harmless by the label argument of §3.
* For each of the four label patterns, initially allow the prescribed labels at the core, and all label pairs at points of (3). In one ruling, available labels are $1,-1$, also $2,-2$ if named in that ruling, and **0** for any unnamed line. Two 0s need not represent the same line. Keep opposite label sets conjugate by negating both entries ($-0=0$). An extra point with labels still allowed is not asserted to be occupied.
* A label pair at $x$ and one at $y$ **force** a nonzero dot product if their entries differ in both rulings. They **may** give a nonzero product if neither ruling has two equal nonzero labels. The distinction allows two unnamed lines either to agree or to differ.
* For each allowed choice at $x$ and each mandatory point $y\ne\pm x$ with a fixed label, if they force a nonzero pairing then $|x+y|^2\le |n|^2$ is necessary. Also there must be a distinct unordered decomposition $p+q=x+y$ with both points still available and some allowed labels there that may pair nontrivially. Otherwise delete this choice and its conjugate. A double $p=q$ cannot contribute by isotropy. An alternative sharing $x$ would be the original pair, so it suffices to skip alternatives containing $x$. Delete empty points; reject a branch if a mandatory point is lost. Repeat to a fixed point. Each deletion is necessary by the unit norm equation and maximality of $n$; the use of unnamed labels only weakens the tests. Processing just one point of each signed pair suffices since the mandatory set is also sign-symmetric.
* If no extras remain, or if all remaining choices pass an available cut, we are done. In every other surviving case both cuts are available. For extras to exist, some actual occupied label must violate each cut. Choose every possible first violation in turn as mandatory together with its opposite, and propagate again. For each surviving choice, try every still-possible second violation as mandatory too and propagate. Violations are tested on one representative of each antipodal pair, since validity is unchanged under simultaneous negation. **The same labeled frequency is allowed to witness both failures.**

The full shell has 168 points. The 2,358 unordered rectangles before symmetry give 172 tests after normalizing the sum, hence 688 label patterns. Propagation rejects 322; 228 have only the core; 122 have a cut covering all remaining choices. The other **16** rows have 120 first and 162 second choices in aggregate before branching. Of the 120 first branches, 102 survive the next propagation, leaving a total of just 18 possible second branches, all rejected. A first branch with no remaining second violation already has a valid cut. The [replay](replay.txt) lists every one of the 16 rows with corners and branch counts. Thus no extra frequency can occur, completing the support lemma. $\square$

## 5. The box cannot support (1)

We first record the exact integer tests used in this section. For any core box choose a half-axis $d$ with $|d|^2>441$; one exists since the three squared lengths sum to 2467. Write $X$ for the four signed sums of the other two half-axes, a centered rectangle. Then:

1. No integral translate of $X$ lies in $S_{441}$.
2. For every $q\in S_{409}$, some $z\in X$ has $|q+z|^2>441$.
3. For $r,s$ chosen one from each antipodal pair in $X$, no $q\in S_{409}$ satisfies both
$$
 \{r+q,s+q\}\cap S_{441}\ne\varnothing,\qquad
 \{r-q,s-q\}\cap S_{441}\ne\varnothing .                     \tag{4}
$$

These tests are made without symmetry reduction in §8. We continue to write a complex scalar star for conjugation of values, which negates frequencies.

### 5.1. If the long face spans a totally isotropic plane

Consider the four coefficients on $d+X$. If their span is totally isotropic, it has dimension two since these coefficients and their conjugates span four. As in §3 this split identifies real four-space isometrically with $\mathbb C^2$ so that
$$
                 B=e_d F,\qquad \operatorname{supp}F=X,\qquad |F|=1.
$$
Specifically choose a Hermitian orthonormal basis of the isotropic plane and represent complex coordinates $z$ by $(Z+\bar Z)/\sqrt2$, where $Z$ is their lift in that basis. All frequencies of $e_{-d} F^\dagger A$ have strictly negative dot product with $d$, because $X\subset d^\perp$ and $|d|>21$. Its real part is zero by (1), so the polynomial itself is zero by separation from its conjugate. Thus $A=Z J\bar F$ with a scalar Laurent polynomial $Z$, taking the Hermitian product with the unit field $J\bar F$. In particular $|Z|^2=1-g^2$. This scalar is not identically zero: a real scalar on a positive shell cannot have constant square one.

If $g=0$ then $Z$ is a monomial times a phase. Indeed the support width of $ZZ^*$ in any direction is twice that of $Z$, since the two extreme faces multiply without cancellation in the Laurent domain. Now $A$ has support an integral translate of $X$, violating test 1.

If $g\ne0$, choose a frequency $q$ of $g$. At $2q$ the coefficient of $g^2$ is the nonzero square of that coefficient. Thus two frequencies $l,l'$ of $Z$ have $l-l'=2q$. For any $z\in X$, both $l+z$ and $l'-z$ lie in the closed ball of radius 21. To justify this despite possible cancellation of interior terms, the convex hull of the support of a nonzero scalar times a nonzero vector polynomial is the Minkowski sum of the two support hulls: in each direction the product of the extreme parts is nonzero in at least one component. Here $J\bar F$ has support $-X=X$ and $A$ has radius 21. Subtracting and halving gives $|q+z|\le21$ for every $z$, violating test 2.

### 5.2. If the long face is not totally isotropic

Within any face, only its own sums occur at the extreme projection on its normal. Adjacent corners therefore have perpendicular coefficients, and the two diagonal dot products sum to zero. Hence a face that is not totally isotropic has both diagonal products nonzero and spans four dimensions. Relabel the long half-axis as $e$ in the core notation of §2. The two diagonal pairs in its positive face again have the labels of §3.

At least one of the two other directions gives an isotropic cut. Indeed the coefficients at $a,-b$ are perpendicular: their sum frequency $2(f+j)$ is unique within the box. Their labels are $(1,1),(-L,-R)$, so $L=-1$ or $R=-1$. Interchange $f,j$ and the ruling names if needed so the cut is normal to $f$. Since the support is exactly the core, this is an actual cut. In the associated complex coordinates,
$$
 B=e_f\left(U e_{e+j}+V e_{e-j}+W e_{-e+j}+Y e_{-e-j}\right),
$$
with nonzero complex two-vectors $U,V,W,Y$. Full rank on the positive $e$-face implies $U,V$ are independent. From $|B|=1$,
$$
 U^\dagger Y=V^\dagger W=0,\qquad
 U^\dagger V+W^\dagger Y=U^\dagger W+V^\dagger Y=0.
$$
In a unitary basis write $U=(\alpha,0)$, $Y=(0,\delta)$, $V=\beta(u,z)$, $W=\gamma(-\bar z,\bar u)$ for nonzero scalars and $|u|^2+|z|^2=1$. Here $z\ne0$ by independence. The last two equations become
$$
 u(\bar\alpha\beta+\bar\gamma\delta)=0,\qquad
 \bar z(-\bar\alpha\gamma+\bar\beta\delta)=0 .
$$
If $u\ne0$, multiplying the parenthetical equations by $\bar\beta,\bar\gamma$ respectively and subtracting gives $\bar\alpha(|\beta|^2+|\gamma|^2)=0$, impossible. Thus $u=0$.

Set $r=f+j,\ s=f-j$. Removing the diagonal phases $e_r,e_s$ leaves $B$ of the form $M(e_e,e_{-e})^{\mathsf T}$, where all four entries of the constant two-by-two matrix $M$ are nonzero. Its columns are orthogonal by the norm identity at $2e$. Hence $M=M_0\operatorname{diag}(a_0,b_0)$ with $M_0$ unitary, $a_0,b_0>0$ and $a_0^2+b_0^2=1$. Write
$$
 (T_1,T_2)^{\mathsf T}
          =M_0^\dagger\operatorname{diag}(e_{-r},e_{-s})A .
$$
The frequencies of $T_i$ have absolute dot product with $e$ at most $21|e|$, since $r,s\perp e$. Orthogonality in (1) gives
$$
              \operatorname{Re}(a_0 e_{-e}T_1+b_0 e_e T_2)=0.
$$
Separating negative and positive projections along $e$ yields $a_0T_1+b_0 T_2^*=0$. Thus
$$
 A=\operatorname{diag}(e_r,e_s) M_0 (b_0 Z,-a_0 Z^*)^{\mathsf T},
                  \qquad |Z|^2=1-g^2 .                       \tag{5}
$$

If a frequency $l$ of $Z$ lacked its negative, both rows before the diagonal shifts would contain both signs of $l$ since all entries are nonzero. We would have $r\pm l,s\pm l\in S_{441}$. By symmetry of the sphere this puts $l+X$ on it, violating test 1. Thus $\operatorname{supp}Z$ is symmetric. If $g=0$, the monomial argument forces $Z$ constant. Then $|r|^2=|s|^2=441$ because at least one row of (5) is nonzero, again violating test 1 with translation zero.

Otherwise let $q$ be a frequency of $Z$ of maximal length. The radius of $ZZ^*$ is exactly $2|q|$: the coefficient at $2q$ is $Z_q\overline{Z_{-q}}\ne0$ by symmetry and extremality. The radius of $1-g^2$ is exactly $2\sqrt{409}$ by the same extremal calculation on $g$. Hence $q\in S_{409}$. Since $M_0$ is invertible, at least one row before the shifts in (5) is nonzero at $q$, and at least one at $-q$, not necessarily the same row. This gives precisely the forbidden condition (4). Both long-face cases are excluded.

## 6. Two pairs and a common phase direction

We are left with type 2. Choose signs of the representatives $p,p'$ so $p\cdot p'\ge0$. Their circular motions in orthogonal planes allow
$$
             B=e_w(a e_v,b e_{-v}),\qquad
              w=(p+p')/2,\quad v=(p-p')/2,
$$
with $a,b>0$ and $a^2+b^2=1$. Both $w,v$ are integral, $w\perp v$ and $|w|^2\ge2467/2>441$. As in §5, the frequencies of the complex product $B^\dagger A$ have strictly negative projection along $w$, so real orthogonality gives complex orthogonality. Thus
$$
            A=Z(b e_v,-a e_{-v}),\qquad |Z|^2=1-g^2
$$
for a nonzero Laurent scalar $Z$. Both coordinates are required, so its frequencies $l$ satisfy $l\perp v$ and $|l|^2=441-|v|^2$.

If $g\ne0$, twice any of its frequencies $q$ forces two frequencies of $Z$ of the form $c\pm q$, with integral $c$, $c,q\perp v$, $c\perp q$ and $|c|^2=32-|v|^2$. Write $V_0=|v|^2$. Equality $V_0=32$ would require $w\in S_{2435}$ perpendicular to a vector on shell 32, excluded in §8. For $1\le V_0<32$, the squared length $409(32-V_0)$ of the integral vector $c\times q$ would be the squared length of a primitive normal parallel to $v$ times a square. The normal's squared length is at most $V_0$, impossible because the prime 409 occurs to exponent one. These small tests are also checked directly. Hence $g=0$ and $Z=\lambda e_k$ by constant modulus, giving (2).

### Lower-field assertion

In (2) the two vectors are a pointwise complex orthonormal basis. Write $V=i u A+i y B$ using real Laurent scalars obtained by real dot products with $iA,iB$. For an index $\alpha$ put $X_\alpha=\lambda\widehat u(\alpha-k)$ and $Y_\alpha=\widehat y(\alpha-w)$. The coefficients of the two coordinates of $V/i$ at $\alpha+v$ and $\alpha-v$, respectively, are
$$
                       b X_\alpha+a Y_\alpha,\qquad
                      -a X_\alpha+b Y_\alpha .
$$
Off $v^\perp$ at least one expression must vanish since the squared lengths differ. Since $a,b\ne0$, the off-plane supports of $X,Y$ coincide. By reality their common support is invariant under both reflections $\alpha\mapsto2k-\alpha$ and $\alpha\mapsto2w-\alpha$, both reversing the sign of $\alpha\cdot v$. Their composition is a nonzero translation, impossible on a nonempty finite set. On $v^\perp$ any nonzero coefficient pair requires $|\alpha|^2=m-|v|^2$ by invertibility. If $Y_\alpha\ne0$ then its reflected index $2w-\alpha$ is present as well, placing the midpoint $w$ in that closed ball, impossible since $|w|^2=2467-|v|^2$. Thus $y=0$. For each frequency $q$ of $u$, the reflected centers $k\pm q$ both have squared length $m-|v|^2$, so $|q|^2=m-441$. This completes the four-space theorem. $\square$

## 7. The frame application

Suppose the shell-32 and shell-33 columns are exactly the singletons. Their planes are constant orthogonal real two-planes: each motion is circular by its unit norm, and the four signed cross sums between their frequencies are distinct. A column on shell $t$ perpendicular to such a singleton $S_p$ projects onto its plane as $h J_0 S_p$ with $J_0$ a quarter-turn. Comparing the two plane components of its Laplace equation gives
$$
                   -\Delta h=(t-|p|^2)h,\qquad p\cdot\nabla h=0 .
$$
Thus the 2467 column cannot project to either plane, and the 441 column cannot project to the 33 plane, by the exact transverse-shell exclusions in §8. In the fixed residual four-space, the 2467 column is therefore a **unit nonsingleton** $B$. The residual $A$ of the 441 column satisfies $A\perp B$ and $|A|^2=1-g^2$, with $g$ its real scalar projection onto the shell-32 plane on shell $441-32=409$. We have not assumed that $A$ is a unit field.

The theorem now gives $g=0$ and (2). Consequently the residual $V$ of the 2466 column is perpendicular to both $A,B$ within the four-space. By §6 its squared norm is $u^2$ on scalar shell $2466-441=2025$. The remaining components come from scalar projections on $2466-32=2434$ and $2466-33=2433$. These three real scalar squares cannot sum to one. Indeed the doubled frequency of any nonzero coefficient on the largest occupied shell would contribute an uncancelled nonzero square, and if none is occupied the norm is zero. This proves the stated exclusion. $\square$

## 8. Reproduction and limits

The [checker](verify.py) uses only Python 3.9+ with assertions enabled. For example in Bash:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The integer shell routine scans the first coordinate from minus to plus the integer square root of the squared radius, then similarly for the second using the remainder. Both signs of the final integer square root are included exactly for a square remainder; sets eliminate duplicates. The support census in §§2–4 uses the entire signed shell and exact dot, sum and label tests. The code's axis in a cut is twice the corresponding half-axis. The only pruning constraint against a mandatory point is the necessary cancellation test in §4.

For §5 the program uses the complete unordered-pair lists again, **without** restricting signs or order of the normal coordinates. Every signed box face of squared normal length greater than 441 has a center $d$ with $2d$ the common sum of two unordered pairs, so this covers every possible long face, independently of which sum was maximal in §2. The 1,428 signed long faces yield 714 distinct centered rectangles. Test 1 fixes one corner and translates it to every one of the 270 shell-441 points, testing the remaining corners. Test 2 tries all 192 vectors of shell 409. Test 3 uses those same vectors and all 2,856 choices of one corner from each of the two antipodal pairs. The final checks include the small primitive-normal products and the transverse exclusions
$$
      S_s\ni p,\quad q\in S_{t-s},\quad p\cdot q=0
       \qquad\text{impossible for }(s,t)=(32,2467),(33,2467),(33,441).
$$

The finite check is an exhaustive arithmetic and combinatorial supplement, not a formal verification of the analytic argument. No novelty or external peer-review claim is made.
