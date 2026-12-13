# Excluding the box on shell 2467

Continue with the [main proof](theorem.md). Suppose $B$ has support $\{\pm e\pm f\pm g\}$, with $e$ any longest half-axis. In particular $|e|^2\ge2467/3>441$. Put $X=\{\pm f\pm g\}$. We study **arbitrary** projections $Y_W$ of the three low fields on $m=32,33,441$. They need not have constant norm.

We first recall the two projection forms from [the rectangular support argument, §5](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md), giving the necessary derivation without any extra norm condition. In each face the four coefficients have vanishing pairings except possibly the two opposite pairings, which sum to zero: the face is extreme in its normal direction and each adjacent sum on it is unique. Thus a face either spans a totally isotropic plane or spans four dimensions, the latter by its nonsingular four-vector Gram matrix when the diagonals pair nontrivially. In the isotropic case the dimension is exactly two since the face and its conjugate together span the complexification of $W$.

## 1. Isotropic long face

If the positive $e$-face is isotropic, choose its associated complex coordinates. Then
$$
                   B=e_e F,\qquad |F|=1,\qquad
                     \operatorname{supp}F=X .
$$
All frequencies of $B^\dagger Y_W$ have strictly negative height along $e$ by $|e|>\sqrt m$, so vanishing of its real part gives $F^\dagger Y_W=0$. It follows that
$$
          Y_W=Z(-F_2^*,F_1^*),\qquad
                       Z=(-F_2^*,F_1^*)^\dagger Y_W.
$$
In particular $Z$ is Laurent with support in $S_m-X$ since $X=-X$.

For any $z$ in its support and any $x\in X$ one has $|z+x|^2\le m$. Indeed, in any direction the top faces of a nonzero scalar and a nonzero vector polynomial multiply to a nonzero vector polynomial: use a component attaining the vector's maximal height and the Laurent domain property. Thus maximal heights add. Apply this in the direction $z+x$ to the product representing $Y_W$ (the zero sum needs no argument).

Start with all $z\in S_m-X$ meeting these ball inequalities. Delete $z$ if for some $x\in X$ the point $z+x$ is off shell $m$ and there is no other surviving candidate $z'$ and $x'\ne x$ in $X$ with $z'+x'=z+x$. This is necessary: the nonzero scalar times nonzero vector coefficient would have no possible cancellation. Repeat to stability. For every box and each $m$ the final list is empty by §4 below. Thus $Y_W=0$ for all three low fields, impossible by the parity obstruction in the main proof.

## 2. Nonisotropic long face

At least one transverse axis, say $f$, has an isotropic face. Here is a direct rank argument. Label vertices by $\epsilon\in\{\pm1\}^3$ and coefficients by $B_\epsilon$. For the Hermitian Gram matrix $G_{\epsilon\delta}=B_\epsilon\cdot\overline{B_\delta}$, off-diagonal entries are zero unless the two signs differ in a single position: two differences give a unique adjacent sum and three give a doubled term. For $\epsilon_i=1$, with $\epsilon^i$ its $i$-flip, the entries are
$$
                 G_{\epsilon,\epsilon^i}=a_i\epsilon_j\epsilon_k
                  \qquad (\{i,j,k\}=\{1,2,3\}).
$$
Indeed they are the diagonal pairings of the positive $i$-face, equal upon flipping both other signs and opposite upon flipping just one. If every $a_i\ne0$, conjugate $G$ by the diagonal unitary with entries
$$
    (-1)^{b_1b_2+b_1b_3+b_2b_3}\prod_i(-\bar a_i/|a_i|)^{b_i},
                           \qquad b_i=(1-\epsilon_i)/2 .
$$
In $U^\dagger G U$ the edge entries become $-|a_i|$. This real positive semidefinite matrix on a connected cube has nullity at most one: otherwise take a nonzero real kernel vector vanishing at one vertex. Its entrywise absolute value has no larger quadratic form, hence is also in the kernel. At a zero vertex the strictly negative edge entries force all neighbors zero, a contradiction. Rank at least seven is impossible. Since the long face is nonisotropic, the required transverse isotropic face exists.

In complex coordinates of the positive $f$-face write
$$
       B=e_f(U e_{e+g}+V_1 e_{e-g}+W_1 e_{-e+g}+Y_1 e_{-e-g}).
$$
These are four nonzero two-vectors. The first two are independent since the positive $e$-face spans four dimensions (its other two vectors come from the conjugate plane). The unit norm implies
$$
 U^\dagger Y_1=V_1^\dagger W_1=0,\qquad
 U^\dagger V_1+W_1^\dagger Y_1=U^\dagger W_1+V_1^\dagger Y_1=0.
$$
In a unitary basis take $U=(\alpha,0)$, $Y_1=(0,\delta)$, $V_1=\beta(u,z)$ and $W_1=\gamma(-\bar z,\bar u)$ with nonzero scalar multipliers, $|u|^2+|z|^2=1$ and $z\ne0$. Then
$$
       u(\bar\alpha\beta+\bar\gamma\delta)=0,\qquad
          \bar z(-\bar\alpha\gamma+\bar\beta\delta)=0.
$$
If $u\ne0$, multiply the parenthetical equations by $\bar\beta,\bar\gamma$ respectively and subtract, obtaining $\bar\alpha(|\beta|^2+|\gamma|^2)=0$, impossible. Hence $u=0$.

Put $r=f+g,s=f-g$. The two rows now have diagonal phases $e_r,e_s$. After removing these the columns at $e,-e$ are Hermitian perpendicular by unit norm at $2e$. Therefore
$$
          B=\operatorname{diag}(e_r,e_s) M (a e_e,b e_{-e})^{\mathsf T},
$$
where $M$ is constant unitary with all entries nonzero, $a,b>0$, $a^2+b^2=1$. In $T=M^\dagger\operatorname{diag}(e_{-r},e_{-s})Y_W$ all frequencies have absolute projection on the unit $e$ direction at most $\sqrt m$. Thus in $\Re(ae_{-e}T_1+b e_e T_2)=0$ the negative and positive $e$-heights separate, giving $aT_1+bT_2^*=0$. Write
$$
 Y_W=\operatorname{diag}(e_r,e_s)\,(\chi_r,\chi_s)^{\mathsf T},\qquad
             (\chi_r,\chi_s)^{\mathsf T}=M(b Z,-a Z^*)^{\mathsf T}.       \tag{3}
$$

### Which rows can be used?

For an occupied $z$ of $Z$, the coefficient vector
$$
                    C_z=M(b Z_z,-a\overline{Z_{-z}})^{\mathsf T}
$$
and also $C_{-z}$ are nonzero. Hence $z$ and $-z$ each belong to $(S_m-r)\cup(S_m-s)$. The checker verifies that in all such cases each sign has **exactly one** available row, and $z\ne0$. Thus $Z_{-z}\ne0$ since otherwise both entries of $C_z$ would be nonzero. Unitarity gives
$$
                  C_z^\dagger C_{-z}=\overline{Z_z}Z_{-z}\ne0 .
$$
The two signs must use the **same** row, say $h\in\{r,s\}$. Consequently $z\in M_m(h)$.

The counts in §4 show this is possible only for $m=441$, with $e$ of absolute type $(0,35,35)$ and $r,s$ both of type $(2,2,3)$, up to coordinate order. The two transverse lists $M_{441}(r),M_{441}(s)$ are disjoint subsets of $S_{424}$. On either row every occupied $z$ occurs with its negative. In particular $P,D$ lie in $V$, so $P$ spans $V$ and $A_W\ne0$ by the parity obstruction.

## 3. The two incompatible doubled modes

Take any occupied $z$ of $\chi_h$ in $A_W$. At $2z$ the squared norm
$$
                 |A_W|^2=|\chi_r|^2+|\chi_s|^2
$$
has a nonzero coefficient: strict convexity gives only the product at $z,-z$ in that row and the other row misses these points. Thus $|A_V|^2$ must cancel it. We use these facts checked in every surviving row:

* The only unordered pair in shell 441 with sum $2z$ is $z\pm h$, since its integral half-difference is perpendicular to $z$ and has squared length 17, giving just $\pm h$.
* Exactly one endpoint $q$ has absolute type $(8,11,16)$. Its only neighbor $q'$ in $S_{441}$ with nonzero difference in $S_{32}-S_{32}$ has $q-q'=2p$ for $p\in S_{32}$. Conversely $q$ is the only such neighbor of $q'$.
* The midpoint $t=(q+q')/2$ is integral of squared length 409. The only unordered pair on shell 441 with sum $2t$ is $q,q'$.

Write $U_q$ for the complexified real coefficient of $A_V$ at $q$. It is nonzero by the required cancellation at $2z$. In $P\cdot A_V=0$, every product involving $U_q$ is isolated except possibly the pairing with $P_{-p}$: only a diameter of $S_{32}$ can realize $2p$. Since $P$ spans $V$, this exceptional pairing is nonzero and must cancel against $U_{q'}\cdot P_p$. Likewise $U_{q'}$ annihilates all low coefficients except $P_p$. Removing one vector from a spanning set leaves codimension at most one. The two nonzero annihilator lines are conjugate by reality of $P$, so $U_q\cdot U_{q'}\ne0$.

Thus $|A_V|^2$ has a nonzero coefficient at $2t$. But neither $|\chi_r|^2$ nor $|\chi_s|^2$ can have this mode: two frequencies in $S_{424}$ with difference $2t$ would have integral midpoint of squared length $424-409=15$, not a sum of three squares modulo eight (square residues $0,1,4$). This contradicts unit norm and completes the proof. $\square$

## 4. Arithmetic and reproduction

Enumerate every signed pair of shell-2467 vertices with sum $2e$, and every two different unordered pairs with that sum. Writing the pairs as $e\pm i,e\pm j$, the half-axes $f=(i+j)/2,g=(i-j)/2$ are integral since all high coordinates are odd. This enumerates all possible longest faces. Normalize $e$ by signed coordinate permutations to sorted nonnegative coordinates and retain $|e|^2\ge\max(|f|^2,|g|^2)$, including ties. There are 73 rows. In §2 the checker tries all eight ordered choices of $r,s$ from $X$ with $s\ne\pm r$, so the arbitrary signs and order of the short axes cause no restriction.

| Shell $m$ | Initial scalar candidates in §1 | Remaining | Signed $z$ rows in §2 | Same-row cases |
|---|---:|---:|---:|---:|
| 32 | 4 | 0 | 32 | 0 |
| 33 | 10 | 0 | 208 | 0 |
| 441 | 308 | 0 | 1664 | 64 |

Counts are totals over the indicated enumerations, not claims about inequivalent realizations. Run the [checker](verify.py) in Python 3.9+ with assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The checker enumerates integral spheres by bounded loops over sorted absolute coordinates, integer square root and all signed permutations. All support, incidence and uniqueness tests are exact; the script supplements the analytic proof and is not a formal verification. See the [expected output](replay.txt). No external review or priority claim is made.
