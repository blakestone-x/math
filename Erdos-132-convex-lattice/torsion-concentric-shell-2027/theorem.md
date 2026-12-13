# Two rare lengths from a torsion shell of arbitrary sparsity

**Theorem.** Let $A,B$ be nonempty finite subsets of concentric circles of distinct positive radii, with $a=|A|\ge b=|B|$. The common center may also be present; put $n=a+b+\epsilon$ with $\epsilon\in\{0,1\}$. Suppose every angle difference on $A$ is a rational multiple of a full turn. Then for $n\ge5$ there are two different positive distances, each realized by at most $n$ unordered pairs.

Equivalently, $A$ lies on a rotated regular grid of some finite order. There is **no density requirement**, no assumption that the differences fill a subgroup, and no angular restriction on $B$. The population ordering is not a radius ordering. This is a structural case of [Erdős–Pach #132](https://www.erdosproblems.com/132), not the unrestricted two-circle or planar problem.

The argument for $n\ge19$ uses the [dense-grid theorem, 2019](../dense-concentric-grid-2019/theorem.md), including its regular-shell input. Its two-coset count is adapted below to the whole torsion subgroup. The remaining case uses all conjugates of a cyclotomic unit, not an enumeration up to any preassigned grid size. The much broader low-order inputs are isolated in §6.

## 1. Pair counts and the sparse regime

Assume $n\ge19$. Normalize the radii of $A,B$ to $1,t$ respectively. Write $U,V$ for their angles in $\mathbb T=\mathbb R/(2\pi\mathbb Z)$, and call a realized distance *rare* if it has at most $n$ unordered pairs.

The diameter is rare. Indeed, in the direction of an ordered diameter pair, both extreme projections are unique: equality at either end with a second site would give a larger distance to the opposite end. Thus the pair occurs on an open interval of directions. For a polygonal hull with at most $n$ sides, the directed maximum and minimum can together change at most $2n$ times around the circle, giving at most $2n$ ordered diameter pairs. The collinear case is immediate.

Suppose only the diameter is rare. For the number $L$ of distinct positive lengths,
$$
 (L-1)(n+1)+1\le {n\choose2},\qquad L\le\lfloor n/2\rfloor\le a.
$$
If $L=n/2$, there is just one diametral pair. At any length the pairs internal to the two shells number at most $a+b$, by degree at most two on each circle. Thus **every nondiameter length other than a center value must be mixed**, meaning realized between $A$ and $B$. A center value is $1$ or $t$ when the center is included; otherwise there are none.

By 2019, $U-U$ is not a subgroup, $a\le2b+4$, and $|U-U|\ge 3a/2$. For the last fact, if $|U-U|<3a/2$ then any two translates $U-u,U-u'$ with $u,u'\in U$ overlap in more than $a/2$ places. Every difference therefore has more than $a/2$ starting sites in $U$. Any two differences have a common starting site, proving closure under subtraction. In particular
$$
 a\ge 9,\qquad b\ge5,\qquad
 \#\{\text{positive chord lengths on }A\}
 \ \ge (|U-U|-1)/2\ \ge 25/4 .
$$
There are at least seven such lengths.

## 2. The second shell is forced into the same torsion grid, up to refinement

After rotation take $U\subset H$, where $H=2\pi\mathbb Q/(2\pi\mathbb Z)$. Consider
$$
 \Omega=(U-V)\cup(V-U).
$$
Its size is at most $2L\le2a$, since a mixed length determines its angle up to sign. Every occupied $H$-coset contains at least $a$ elements of $\Omega$ from a single translate. Only $H$ itself is fixed by negation in the quotient, since $2w\in H$ implies $w\in H$. Thus either $V\subset H$ or two occupied cosets are exchanged by negation.

In the second case $|\Omega|=2a$. Neither $0$ nor $\pi$ occurs, and the mixed lengths exhaust all $L=a$ lengths. For any $v\in V$, the set $U-v$ fills the entire $a$-element portion of its coset in $\Omega$; no two of these residues are negatives. Hence each mixed length has exactly $b$ mixed pairs. As $n$ is $2a$ or $2a+1$, uniqueness of the diameter pair rules out $2a$. Thus $b=a$, with the center included.

Put $G=\{w:U+w=U\}$. It is finite of order $g$ dividing $a$, and contained in $H$. Two sites of $V$ in a common $H$-coset give identical translates $U-v$, so differ by an element of $G$. Thus $a=b\le2g$. Equality $a=g$ would make $A$ regular. Otherwise $a=2g$ and both angle sets are unions of two full $G$-cosets. Neither shell can be regular by 2019, interchanging the equal populations if needed. On either shell a shift outside $G$ can match at most one coset: matching both would interchange them and make the shell a coset of the subgroup of order $2g$. Thus at most $\lfloor g/2\rfloor$ lengths per shell have within-shell multiplicity greater than $g$, by counting nonzero shifts of $G$ up to sign. Here a shift at angle strictly between $0$ and $\pi$ counts each corresponding chord once, and the antipodal shift counts it twice.

Outside the two center values a nonrare length must have more than $g$ pairs on at least one shell, since $2g+g+g<n$. This gives at most $g+2<2g-1=L-1$ nonrare lengths since $g\ge5$, a contradiction. So $U,V\subset H$, and by finiteness we can choose a common **even** grid order $M$.

## 3. A totally real unit and the conjugate geometries

Write $C_\alpha=2\cos\alpha$, an algebraic integer for angles on this grid. All these numbers lie in the real cyclotomic field $K=\mathbb Q(\zeta_M+\zeta_M^{-1})$, where $\zeta_M=\exp(2\pi i/M)$. At least two distinct $A$-chord lengths are neither the diameter nor center values. They give
$$
 2-C_{\alpha_i}=1+t^2-tC_{\beta_i}\quad(i=1,2)
$$
with distinct $C_{\beta_i}$. Subtraction puts $t$ in $K$, and either monic equation makes it integral.

There is also a $B$-chord length other than the diameter and $t$. For $b\ge6$ a single pin sees at least three lengths. For $b=5$ either there are at least three or $|V-V|\le5$; in the latter case $V-v$ fills $V-V$ for every $v\in V$, so $V$ is a regular pentagon. Its two lengths are both different from its radius. The chosen length is mixed or equals the other center length $1$. In the mixed case divide its squared equation by $t^2$ to get a monic equation for $1/t$; in the other case $(1/t)^2=2-C_\gamma$ for its chord angle $\gamma$. Thus $1/t$ too is integral.

For every automorphism $\sigma:\zeta_M\mapsto\zeta_M^k$, with $\gcd(k,M)=1$, multiply all angles by $k$, take the second radius to be $s=|\sigma t|$, and add $\pi$ to all second-shell angles if $\sigma t<0$. We have $s>0$, $s\ne1$ since $t$ is nonzero and different from $\pm1$. The transformed squared labels are exactly the images under $\sigma$ of the original ones:
$$
 2-C_\alpha,\quad t^2(2-C_\gamma),\quad
 1+t^2-tC_\beta,\quad 1,\quad t^2 .
$$
The sign correction matters in the third label. The sites remain distinct. Both equality and inequality in the sense of *unequal labels* are preserved, hence the entire partition of unordered pairs and all multiplicities. The numerical order need not be preserved, but every realization has rare diameter, so the unique rare class must again be the diameter.

We use two elementary field facts. All embeddings of any subfield here extend to automorphisms of $\mathbb Q(\zeta_M)$: extend an embedding to the splitting field of $X^M-1$, which is normal over $\mathbb Q$. Also, for any angular order $h\mid M$ we can realize every primitive numerator modulo $h$ by such a multiplier. The required unit modulo $h$ lifts to one modulo $M$ by prescribing residue $1$ at every prime dividing $M$ but not $h$, by the Chinese remainder theorem.

## 4. Uniform conjugate bounds and a norm obstruction

We prove for every such $s$ that
$$
                   1/2.18 < s < 1.70. \tag{1}
$$
When $s>1$, the shortest chord on $A$ is at most $2\sin(\pi/a)\le2\sin(\pi/9)<0.70$ by consecutive gaps. It is not the diameter and is below both radii, hence is mixed. The radial gap $s-1$ cannot exceed it.

When $s<1$ and the center is absent, apply the same argument to the shortest $B$ chord (not its diameter since $b\ge5$). We get $1/s\le1+2\sin(\pi/5)<2.18$. If the center is present, suppose instead $s<1/2$. The center length $s$ is nonrare since $1>s$, but not mixed since $1-s>s$. The $b$ center pairs and at most $b$ pairs within $B$ cannot suffice. Thus an $A$ chord equals $s$. Its angular order $h$ is at least $13$ since $2\sin(\pi/12)>1/2$. Apply another conjugation sending this relative angle to a primitive numerator near $h/2$: use $(h-1)/2$ for odd $h$, $h/2-1$ for $4\mid h$, and $h/2-2$ for $h\equiv2\bmod4$. All are coprime to $h$. The new chord is at least $2\cos(2\pi/h)>1.70$, yet still equals the new second radius, contradicting the upper bound already proved. Here the estimates follow from $\pi<22/7$, $2\sin(\pi/5)=\sqrt{(5-\sqrt5)/2}$, $2\sin(\pi/12)=\sqrt{2-\sqrt3}$ and $2\cos x\ge2-x^2$.

Set
$$
               z=(t-t^{-1})^2,\qquad v=z(3-z).
$$
These are algebraic integers. For every embedding, (1) gives $0<z<3$ in that embedding ($z=0$ would mean $t=\pm1$). Hence $0<v\le9/4$. On this interval $|v(v-1)(v-2)|<1$: for $v\le2$ this is $u(1-u^2)$ with $u=|v-1|\le1$, and otherwise it is at most $45/64$. Its norm to $\mathbb Q$ is an integer of absolute value less than one. Thus $v=1$ or $2$, and
$$
                z=1,\quad z=2,\quad\text{or}\quad z^2-3z+1=0 .
$$

Put $w=t^2$, so $w^2-(z+2)w+1=0$. If $z=2$, the conjugate $w=2+\sqrt3$ would give $s=\sqrt{2+\sqrt3}>1.70$. If $z^2-3z+1=0$, the discriminant $z(z+4)$ has norm $29$ in $\mathbb Q(z)$ and is therefore not a square. The embedding with $z=(3+\sqrt5)/2>2$ extends with the larger root $w>2+\sqrt3$, again impossible. Thus $z=1$, and $w$ has both conjugates $(3\pm\sqrt5)/2$. Writing $\phi=(1+\sqrt5)/2$, every conjugate radius is $\phi$ or $\phi^{-1}$, and both occur.

## 5. The golden-ratio case

Every $A$ chord in **every** conjugate has length at least $1-\phi^{-1}=\phi^{-2}$. This holds for mixed values by the radial gap, for center values directly and for the diameter because mixed pairs exist; there are no other possibilities. For each relative $A$ angle of order $h$, choose a conjugation taking it to $2\pi/h$. Thus
$$
            2\sin(\pi/h)\ge\phi^{-2},\qquad h\le16 ,
$$
since $2\pi/17<0.38<\phi^{-2}$. This choice makes **no** demand about which shell is inner.

Now independently choose a conjugate with $s=\phi$. The same argument bounds every $A$ chord below by $\phi-1=2\sin(\pi/10)$. Thus consecutive gaps on $A$ are at least a tenth of a turn. There are at most ten sites, and equality would force a regular decagon. We must have $a=9$.

If any relative $A$ angle has order $9$, rotate one endpoint to zero. Any other site has order $r\le16$ relative to zero. If $9\mid r$, then $r=9$. Otherwise the denominator of its difference from the order-nine endpoint retains the full factor $9$ (the powers of three in the two denominators differ), and also every prime-power factor of $r$ coprime to three. As the difference has order at most $16$, $r$ divides $9$. So the nine sites fill the regular nine-grid, impossible.

Without order nine, any consecutive gap larger than $1/10$ of a turn is at least $1/8$: a reduced fraction with numerator at least two has this property by the denominator bound, and the only intervening unit fraction is $1/9$. Since the nine gaps sum to one, at most four exceed $1/10$. Two consecutive gaps must therefore both equal $1/10$, giving a fifth-turn chord. It is nondiametral: three consecutive gaps have sum between $3/10$ and $4/10$, using the remaining six gaps for the upper bound. Its squared length $3-\phi$ is strictly between $1$ and $\phi^2$, so it must be mixed. This would give
$$
         2\cos\beta=\frac{1+\phi^2-(3-\phi)}{\phi}=3-\phi .
$$
But an embedding sending $\phi$ to $-1/\phi$ sends the right side to $3+1/\phi>2$, while every conjugate of a doubled root-of-unity cosine lies in $[-2,2]$. This contradiction proves the theorem for $n\ge19$.

## 6. Low-order inputs and reproduction

For $5\le n\le18$ the hypothesis on shells is unnecessary. Here are the exact imports at the [pinned repository revision](https://github.com/blakestone-x/math/tree/0e2c84c957048a2ad0d3a991cae98ace2656c3d9):

* [1930](../unique-diameter-two-rare-distances-1930/theorem.md) handles a unique diametral pair. With at least **two** diametral pairs, a sole rare diameter leaves at most $\lfloor(n-3)/2\rfloor$ other lengths. For $5\le n\le13$, use only the classification and counts in [1937, “Orders through 13”](../no-unit-cut-third-rank-1937/finite.md#orders-through-13). That section needs this pair budget, not the four-endpoint hypothesis used later in that note. Its inputs include Erdős–Fishburn, Theorem 1, and Amit–Claude v3, Theorem 28.
* The general [14–16 proof](../finite-n14-16/README.md) uses the computer-assisted classification of [Amit–Claude, v3](https://hexagonmath.org/pdf/2610.00534v3) and treats the even-order saturation case separately. Use the separate [17-point proof](../../notes/Fathom-proof-batch-2026-12-11-992utc.md) and [18-point proof](../n18-complete-1013/theorem.md) with their stated classification inputs and finite certificates.

The classifications and earlier repository proofs are inputs, not reverified here. For the present proof, run `python3 -IB verify.py` and compare stdout with `replay.txt`. The exact arithmetic diagnostics test the order and norm bounds and conjugation of actual squared-distance labels, including the sign correction. No experimental sample is used as a proof of the general theorem.
