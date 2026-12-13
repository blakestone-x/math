# Four torus shells requiring at least seven real coordinates

## 1. Results and scope

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, put $e_q(x)=\exp(iq\cdot x)$ and $S_t=\{q\in\mathbb Z^3:|q|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta F=tF$ componentwise. Rank is the real dimension of the span of the values, equivalently of the real and imaginary parts of the Fourier coefficients. A singleton has exactly one antipodal pair of frequencies.

**Theorem.** Four real pointwise orthonormal fields $P,D,A,Q$ on the respective shells
$$
                       32,\ 33,\ 441,\ 2466
$$
require at least seven real coordinates. There is no rank or Fourier support hypothesis.

**Five-shell consequence.** In eight coordinates a pointwise orthonormal frame on these four shells and 2467 cannot have a singleton on 2467. Otherwise the four lower fields lie in the fixed six-space perpendicular to its plane by the projection rule below. This does not exclude every five-shell frame in dimension eight or prove sharpness at seven for the four-shell question.

To prove the theorem, suppose a frame exists in dimension at most six and pad with zero coordinates to reach six. In an additional perpendicular real plane append the unit cosine–sine pair of frequency $(1,21,45)$, whose squared length is 2467. This is an eight-coordinate five-shell frame with a singleton. By the [complete list of support exclusions and its at-most-one conclusion](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md), including the [last two-singleton row](https://github.com/blakestone-x/math/blob/d82f4ff4ebe9ed86672ad9ed96e176e2512a1327/stochastic-wall-transport/five-shell-two-singletons-last-row-2353/theorem.md), this appended singleton is the only one. The rank corollary at the first link now gives
$$
                 \operatorname{rank}P,D,A,Q\ \ge 4            \tag{1}
$$
individually: the fixed six-space projections are these very fields. The rest of the proof takes place entirely in that six-space.

Here is the case division.

* [High rank](high-rank.md): if $P$ has rank five or six, a common isolated edge for $P,D$ in the high shell is forced. Section 3 below excludes it.
* For rank four use the [shell-32 support lemma, §3](https://github.com/blakestone-x/math/blob/7d4a22c00bd0fcf4616f6e57e5b4e91c5f3e8ed1/stochastic-wall-transport/five-shell-rank-four-rigidity-2340/theorem.md) in the fixed span of $P$. It gives two pairs or a rectangular box. The [box case](box.md) reduces to a common isolated edge for all three lower fields, also excluded below.
* With two pairs the [projection lists](diameter.md) give a possible diameter term and, only for orthogonal frequency representatives, axial terms. The [diameter argument](diameter.md) excludes any nonzero diameter term. The [axial argument](axial.md) excludes the rest.

Only the indicated public support and rank results are invoked. All other analytic and finite arguments are given here.

## 2. Conventions and elementary facts

We complexify real coefficient spaces with the **bilinear** dot product. Real fields have conjugate coefficients at opposite frequencies. We also use fixed complex coordinates on even-dimensional real spaces, with real inner product $\Re(X^\dagger Y)$, dagger meaning Hermitian transpose. The individual coordinate functions are complex scalars and need not have conjugate coefficients at opposite frequencies. A star denotes conjugation of scalar values and thus reverses the frequencies.

* At twice an occupied frequency of a unit positive-shell field the complexified coefficient is isotropic, since its own doubled term is unique by strict convexity. A nonzero isotropic coefficient and its conjugate span a real plane after complexification. On a circle in a plane, every nonzero sum determines its two summands up to order by its midpoint and the perpendicular half-chord. Thus a unit field supported on that circle uses mutually perpendicular real coefficient planes for distinct antipodal pairs.
* A real scalar on a positive shell cannot have constant nonzero square, by doubling. Likewise the sum of two real scalar squares on disjoint subsets of one positive shell cannot be one.
* If $R$ is on $m$ and is perpendicular to a singleton $S$ on $\pm q$, its projection to the fixed plane of $S$ equals $f JS$, where $J$ is a quarter turn. Separating the two coordinates of the Laplace equation gives $-\Delta f=(m-|q|^2)f$ and $q\cdot\nabla f=0$. The projection vanishes for $m<|q|^2$.
* In the Laurent domain the extreme face terms of a product in a given direction multiply without vanishing. Hence the height width of $ZZ^*$ is twice the height width of a nonzero scalar $Z$. A scalar of constant nonzero modulus is a single monomial times a constant, by using a generic height. A product of scalar Laurent polynomials equal to a nonzero constant has only monomial factors; a real-valued monomial on the torus is constant.

## 3. An isolated axial edge

Put $v=(0,4,0)$ up to signed coordinate permutations. Consider an edge of $Q$ at $w\pm v$ with $w\perp v$, $|w|^2=2450$, whose two complexified real coefficients are independent and span a totally isotropic complex plane. Say the edge is **isolated for a lower field** if its two-term restriction is separately perpendicular to that field. A sufficient condition is that no mixed sum using an edge endpoint can also use any other high frequency outside the edge with a frequency of this lower field.

**Edge lemma.** Under (1), an edge isolated for $P,D$ is impossible if $\operatorname{rank}P\ge5$. An edge isolated for $P,D,A$ is impossible regardless of whether $\operatorname{rank}P=4,5,6$.

*Proof.* The edge coefficient plane and its conjugate are disjoint by positivity of the Hermitian norm and form the complexification of a real four-space. Choose a Hermitian orthonormal basis of the plane and denote the high coefficient vectors in this basis by $H_\pm$. Use the associated complex coordinates on the four-space: $X\in\mathbb C^2$ represents $(\widehat X+\overline{\widehat X})/\sqrt2$ with $\widehat X$ its lift in the plane. For a lower field on $m$ with this projection $X$, isolation gives
$$
        \sum_{q\in S_m,\,\sigma=\pm} X_q^\dagger H_\sigma
                                  e_{w+\sigma v-q}=0 .
$$
A collision requires $q=l+v,q'=l-v$ against the two high endpoints with $l\in S_{m-16}\cap v^\perp$. No point can play both roles. All coefficients outside these pairs vanish by independence. On each pair
$$
 X_{l+v}^\dagger H_-=X_{l-v}^\dagger H_+=0,\qquad
 X_{l+v}^\dagger H_+ + X_{l-v}^\dagger H_-=0 .
$$
The two coefficients are the same scalar times fixed independent vectors $C_+,C_-$, the columns of the inverse Hermitian transpose of $(H_+,H_-)$ with the second negated. Including the complementary real two-space as one complex coordinate yields
$$
 P=(L F,z),\quad D=(M F,y),\qquad F=C_+ e_v+C_- e_{-v}.
$$
When $A$ is also isolated it is $(N F,t)$. Here $L,M,N$ are nonzero by (1) and are transverse to $v$ on shells $16,17,425$ respectively. The last coordinates are on the respective original shells.

**The common factor has constant norm.** Put $f=|F|^2$, $U=|L|^2+|M|^2$, $V=\Im(L^*M)$, $J=\Im(z^* y)$. From $|z|^2=1-f|L|^2$, $|y|^2=1-f|M|^2$ and $\Re(z^*y)=-f\Re(L^*M)$,
$$
                       J^2=1-U f+V^2 f^2 .                    \tag{2}
$$
Suppose $f$ is nonconstant. Along each line $x=x_0+\theta v/16$ it equals $f_0+\beta e^{2i\theta}+\bar\beta e^{-2i\theta}$ with $|\beta|>0$ and $f_0,|\beta|$ independent of the line. Here $L,M,U,V$ are constant on the line.

If $V\ne0$ on the line, the two real Laurent polynomials $Vf-U/(2V)\pm J$ have product $U^2/(4V^2)-1$. The line frequencies are multiples of $1/16$, so a nonzero constant product would force both factors constant, impossible. Thus $U^2=4V^2$, forcing $|L|=|M|$, $\Re(L^*M)=0$ by the identity
$$
          U^2-4V^2=(|L|^2-|M|^2)^2+4\Re(L^*M)^2.
$$
If $V$ is not identically zero this holds on an open set, so $(M-iL)(M+iL)=0$ identically by analyticity, impossible for nonzero $L,M$ on distinct shells.

Thus $V=0$. On any line with $U>0$, the top frequency of $J^2$ is two. Since $J^2$ is $\pi$-periodic, $J(\theta+\pi)=\pm J(\theta)$ with a fixed sign on this line by factoring the difference of squares in the Laurent domain. Its exponents therefore have a single integer parity, and its top exponent is one by doubling. Writing $J=j e^{i\theta}+\bar j e^{-i\theta}$, (2) gives $j^2=-U\beta$, $2|j|^2=1-Uf_0$. Consequently $U(f_0+2|\beta|)=1$ on a nonempty open set and hence globally. Now $|L+iM|^2=U$ since $V=0$. Constant modulus is impossible because $L,M$ are both nonzero on disjoint shells. This proves constancy of $f$.

Rescale and make a fixed unitary change so $F=(a e_v,b e_{-v})$, $a,b>0$, $a^2+b^2=1$. This uses $C_+^\dagger C_-=0$.

**The complementary coordinates.** If $z=0$, $P$ has rank at most four. In the three-lower-field assertion $L$ is then a unit monomial at $l\in S_{16}\cap v^\perp$, and $\Re(L^*N)=0$. Thus $N=i L n$ with $n$ real, on shell $425-16=409$ perpendicular to $l,v$ by the two signs of its frequencies. The direction perpendicular to these two coordinate axes is another coordinate axis and 409 is not a square. This would give $N=0$, a contradiction. So $z\ne0$ in either assertion. Also $y\ne0$: otherwise $M$ is a unit monomial at $k$ and $L^*M$ would be purely imaginary despite all its frequencies having strictly positive $k$-height since $|k|>\sqrt{16}$. Likewise $t\ne0$ when used.

The scalar width rule gives one $v$-height for each of $z,y$ and, when used, $t$, since their squared moduli are invariant along $v$. These heights coincide by $\Re(z^*y)=-\Re(L^*M)$ and its counterpart with $t$: distinct heights would give two opposite nonzero layers from a nonzero product, impossible. Shell 32 has coordinate values only $0,\pm4$ and 33 has no zero coordinate. Conjugate the last complex coordinate for all fields if needed to make the common second coordinate $+4$. Also conjugate the second complex coordinate for all fields. On removing $e_v$, the low fields become unit orthogonal fields $P_0,D_0$ and when used $A_0$ in the real four-space
$$
               \{(a\xi,b\bar\xi,\eta):\xi,\eta\in\mathbb C\},
$$
on $16,17,425$ respectively, all perpendicular in frequency to $v$. Indeed subtracting $v$ from the last-coordinate modes lowers each squared length by 16.

**The transverse circles.** If $P_0$ uses both pairs in $S_{16}\cap v^\perp$, its two perpendicular circle planes span this four-space. For $D_0$, the differences in common between $S_{16}\cap v^\perp$ and $S_{17}\cap v^\perp$ are only zero and the two signed diameters of the first circle. Thus in $P_0\cdot D_0=0$ the products with the two circle planes vanish separately: sums using different pairs cannot coincide. The singleton projection rule on each plane gives real scalar multipliers on shell one perpendicular to $v$ and to the corresponding axis. These two supports are disjoint, contradicting the unit norm of $D_0$.

Hence $P_0$ is a singleton. Before removing $e_v$ there were at most two frequency pairs, impossible for rank at least five. If $A_0$ is present, its projection onto the plane of $P_0$ vanishes by the same 409 argument used above. It is therefore unit in the complementary plane, hence a singleton. Now $D_0$ lies in the plane of $P_0$ since it is below the shell of $A_0$. There its norm would be the square of a real scalar on shell one, impossible. This proves both assertions. $\square$

## 4. A scalar support test and exact replay

The remaining proofs use the following finite deletion rule. Suppose $Z$ is a complex scalar on $S_{2466}$, and $\operatorname{supp}|Z|^2$ is contained in a prescribed difference set $\mathcal D$ including zero, of radius strictly smaller than $2\sqrt{2466}$ or otherwise known to omit every $2q$ with $q\in S_{2466}$. Then the support contains no opposite pair by uniqueness at $2q$. Given mandatory endpoints $E_0$ in its support:

1. Start with $S_{2466}$ and retain $z$ only if for every $a\in E_0$, $z\ne-a$ and either $z-a\in\mathcal D$ or more than two ordered pairs in $S_{2466}$ have difference $z-a$. Indeed for a forbidden difference, $(z,a),(-a,-z)$ are distinct and the latter unavailable, so a third pair would be necessary.
2. In the current set retain $z$ only if for every $a\in E_0$ with $z-a\notin\mathcal D$ some pair other than $(z,a)$ in this set has difference $z-a$. Repeat until a mandatory point disappears or no deletion occurs.

Each pass preserves any actual support containing the mandatory points: every forbidden nonzero coefficient product must have another product to cancel it. Loss of a mandatory point is a contradiction. With no further deletion we use only the resulting support upper bound. The checker confirms that each allowed difference set used in this test omits every such double.

The [checker](verify.py) and [replay](replay.txt) use only integer arithmetic. It lists all first coordinates bounded by the integer square root of the squared radius, all second coordinates by the analogous remaining bound and both possible signs of the last coordinate by exact square testing. Graphs and ordered differences use the full signed sets. Standard Python 3.9+ with assertions enabled suffices:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

This is a reproducible arithmetic supplement to the proofs, not formal verification or external peer review. No claim of priority is made.
