# Forced local splitting and a number-field obstruction to rare-distance counterexamples

For $n\ge5$ distinct Euclidean plane sites, a realized distance is **rare** if at most $n$ unordered pairs realize it. This note gives a sufficient field criterion for two distinct rare distances, the first question in [Erdős–Pach #132][EP]. It also determines exactly which real quadratic fields the criterion covers. It is not a proof for unrestricted sites.

**Theorem 1 (fixed field).** Let $F\subseteq\mathbb R$ be a number field containing the ratios of all positive squared distances of the sites. For each finite prime $\mathfrak p$ write $v_\mathfrak p$ for the discrete valuation with uniformizer value 1 and $q_\mathfrak p$ for the size of its residue field. Define
$$
 \Sigma_F=\{\mathfrak p:q_\mathfrak p\in\{2,3,7\}\}.
$$
If there exists $a\in F^\times$ with
$$
 N_{F/\mathbb Q}(a)<0,\qquad
 v_\mathfrak p(a)\in 2\mathbb Z\quad(\mathfrak p\notin\Sigma_F), \tag{1}
$$
then the sites determine at least two rare distances.

Thus one may use a *fractional* principal ideal with a square factor and arbitrary parity on the indicated primes. At 2, 3 and 7 we require absolute residue degree one, **not** absolute ramification index one. No bound is imposed on $n$ or on the number of distance classes. Theorem 2 identifies the precise obstruction to (1), not a converse to the geometric conclusion. Section 4 extends the even-valuation case to certain transcendental fields. Sections 5–7 give two arithmetic tests, four infinite families and a reproducible census.

## 1. Signed products preserve the multiplicity obstruction

Here and in §4 one may start with **formal** squared labels in a characteristic-zero field. Fix an onto coloring of the unordered pairs of $0,\ldots,n-1$, one distinct nonzero element per color, normalized so $\lambda_{01}=1$. Write $\lambda_{ij}$ for the element at a pair and put $\lambda_{ii}=0$. Make the symmetric matrix
$$
 G_{ij}=\tfrac12(\lambda_{0i}+\lambda_{0j}-\lambda_{ij})\qquad(1\le i,j<n).
$$
Suppose its rank is two. As $G_{11}=1$, its Schur complement at that pivot is symmetric of rank one. Some diagonal entry $\delta=G_{bb}-G_{1b}^2$ is nonzero (otherwise all its two-by-two principal minors force every entry to vanish). Put
$$
 x_i=G_{1i},\qquad y_i=(G_{bi}-G_{1b}G_{1i})/\delta,\qquad (x_0,y_0)=(0,0).
$$
The rank-one identities give $G=xx^{\mathsf T}+\delta yy^{\mathsf T}$ on the nonzero indices. In particular
$$
 \lambda_{ij}=(x_i-x_j)^2+\delta(y_i-y_j)^2. \tag{2}
$$
For actual noncollinear sites $G$ is the normalized Gram matrix and $\delta>0$. Every other independent pair of differences has determinant equal to $\delta$ times a nonzero square, by (2); changing the length normalization also scales a two-by-two determinant by a square.

Under any embedding into $\mathbb R$ preserving distinct nonzero labels, $\delta>0$ there gives actual planar sites with exactly the same color classes. If instead $\delta<0$ there, use the images of $x,y,\delta$ and take $U=x+\sqrt{-\delta}\,y$, $V=x-\sqrt{-\delta}\,y$. The labels are the products $Q(A,B)=(U_B-U_A)(V_B-V_A)$, so all $U$ and all $V$ coordinates separately are distinct. The following argument from the [indefinite real conjugate lemma][sign] uses no original ordering of lengths.

If every product has the same sign, reverse $V$ if needed. Along increasing $U$, the coordinate $V$ increases; each site's products with later sites strictly increase. There are at least two labels and each has at most $n-1$ pairs. With both signs present, orient each largest positive product edge towards its larger $U,V$ endpoint. Sources are minimal in the strict two-coordinate dominance order, sinks maximal, as extending in either direction would increase both differences. The active source and sink sets are disjoint antichains, each ordered by increasing $U$, hence decreasing $V$. Edges $AD,BC$ with $A$ before $B$ and $C$ before $D$ are impossible:
$$
 Q(A,C)+Q(B,D)-Q(A,D)-Q(B,C)
 = (U_B-U_A)(V_C-V_D)+(V_A-V_B)(U_D-U_C)>0,
$$
contrary to maximality. Thus the index pairs of the edges form a chain in coordinatewise order, of length at most the sum of the two set sizes minus one (the index sum increases), hence at most $n-1$. Reverse $V$ for the most negative label. These are two distinct rare colors.

Consequently, if the fixed coloring has at most one color used on at most $n$ pairs, $\delta$ must be positive under **every** real embedding. This applies to the coloring itself, even when the originally largest distance is not largest in another embedding.

## 2. From the geometry to (1)

On a line each distance occurs at most $n-1$ times by orienting pairs to the right, and at least two distances occur. Otherwise suppose there are fewer than two rare distances. Use §1 with an actual chosen edge normalized to squared length one. The quadratic field
$$
 L=F(\sqrt{-\delta})
$$
becomes complex at every real place of $F$. It is **unramified at every finite prime**: relative ramification index two over a completion would contradict [2542][ram]. At every $\mathfrak p\in\Sigma_F$ it must **split**. Indeed, a nonsquare $-\delta$ in $F_\mathfrak p$ would give the conclusion by the local theorem of [2538][two], [2546][three] or [2638][seven] according to $q_\mathfrak p$. The embedding into $F_\mathfrak p$ restricts to the squared-ratio field and the pivot $\delta$ itself is in that subfield. In particular if $q_\mathfrak p=7$ then $K=F_\mathfrak p$ is complete, discretely valued, of characteristic zero with residue field $\mathbb F_7$, exactly as in [2638][seven]. Its absolute ramification index $v_\mathfrak p(7)$ may exceed one; that is different from relative ramification in $L/F$. These are the only geometric inputs from other notes. We deduce a necessary splitting condition, **not** a theorem excluding arbitrary split places.

At a split place every scalar is a norm from the split quadratic algebra. In an unramified quadratic local field extension every element of even valuation is a norm. Indeed a base uniformizer $\pi$ has norm $\pi^2$, and the norm on finite residue fields is onto by cyclicity. Lift a unit norm successively: multiplying by $1+\pi^j b$ for $j\ge1$ changes the norm by a factor congruent to $1+\pi^j\operatorname{Tr}(b)$ modulo $\pi^{j+1}$. The residue trace $u\mapsto u+u^q$ is onto, being a nonzero linear map to the base field (the polynomial has degree $q<q^2$). Completeness gives the desired unit norm, including in residue characteristic two.

For a witness (1) the local Hilbert symbol $(-\delta,a)_v$ is therefore $+1$ at every finite place. At a real place it is the sign of $a$ there, and at complex places it is trivial. The product is the sign of the rational norm because complex conjugate factors contribute positive squares of absolute values. This contradicts the Hilbert product formula, proving Theorem 1. See [Milne, CFT][CFT], III, Theorem 4.4(d), Remark 4.8 and V, Example 5.4.

## 3. Exact arithmetic converse

**Theorem 2.** For a number field $F$ having a real place, let $\Sigma$ be **any finite set** of finite primes. Consider quadratic extensions of $F$, up to $F$-isomorphism, unramified at every finite prime, complex at every real place and split at all of $\Sigma$. Their number is zero if (1) holds with $\Sigma$ in place of $\Sigma_F$. Otherwise it is
$$
 2^{\dim_{\mathbb F_2}\left(\operatorname{Cl}(F)/
 (2\operatorname{Cl}(F)+\langle[\mathfrak p]:\mathfrak p\in\Sigma\rangle)\right)}, \tag{3}
$$
with the **ordinary** class group. An extension in this count is not a geometric construction.

The zero assertion follows by the identical symbol argument with any such quadratic extension. Conversely suppose every $a$ of even valuations off $\Sigma$ has positive norm. Let $I$ be the group of nonzero fractional ideals, $P$ the principal subgroup, and $H=I^2\langle\mathfrak p:\mathfrak p\in\Sigma\rangle$. Then
$$
 PH/H\longrightarrow\{\pm1\},\qquad (a)H\longmapsto\operatorname{sign} N_{F/\mathbb Q}(a)
$$
is well-defined by precisely that hypothesis. It is nontrivial by choosing a negative sign at one real place only ([Milne, ANT][ANT], Theorem 7.20). Extend this character linearly over $\mathbb F_2$ to $I/H$, a vector space. The choices form a torsor under the dual of $I/PH$, giving (3); the ideal class group is finite ([ANT][ANT], Theorem 4.4).

For clarity, each extension of characters $\theta$ gives the idèle character
$$
 (z_v)_v\ \longmapsto\
 \theta\left(\prod_{\mathfrak p}\mathfrak p^{v_\mathfrak p(z_\mathfrak p)}\right)
 \prod_{v\ {\rm real}}\operatorname{sign}(z_v).
$$
The restricted product makes the ideal well-defined. The character is trivial on the diagonal, has open kernel (finite-place units and positive real components suffice), and has order two. Global reciprocity and existence identify it with a unique quadratic extension; restrictions to local groups give the local Artin maps into its decomposition groups ([CFT][CFT], I, Theorem 1.1 and V, Proposition 5.2, Theorems 5.3 and 5.5). The sign factors force complexification. Triviality on every finite unit group forces no finite ramification: in a ramified quadratic local extension the norm of an extension uniformizer has valuation one, so if all units were norms the local character would be trivial. At $\Sigma$ the whole local group is killed, giving splitting. Conversely an extension with the required behavior has exactly such a character: all finite units are killed by the norm calculation in §2, and the remaining signs and principal-ideal values are prescribed. This proves (3).

## 4. An odd-degree specialization

Call a witness (1) a **negative virtual unit** if every finite valuation is even, with no exceptions.

**Corollary 3.** Suppose $F$ has a negative virtual unit. Let $E/F(T_1,\ldots,T_s)$ be any finite extension of odd degree in algebraically independent variables, allowing $s=0$. Then every planar set as above whose normalized squared labels lie in $E$ has two rare distances. In particular one may take $F=\mathbb Q$ and $a=-1$. For the purely transcendental case $E=F(T_1,\ldots,T_s)$ alone, an arbitrary witness (1) suffices.

In fact no formal rank-two palette as in §1 with fewer than two rare colors exists over these fields. Suppose otherwise. In characteristic zero take a primitive element with monic minimal polynomial $P(T,Z)$ over $F(T)$ of odd degree $m$. Represent each label by a polynomial in $Z$ of degree below $m$, with coefficients in $F(T)$, using the same representative for every pair of that color. Choose the pivot $b$ in §1 over $E$. Write
$$
 B=\delta\prod_c\lambda_c\prod_{c<c'}(\lambda_c-\lambda_{c'})
$$
where the colors have any fixed enumeration. It is nonzero. The resultant in $Z$ of $P$ with the polynomial representing $B$ is therefore nonzero. So is the discriminant of $P$ by separability.

Specialize $T$ at an $F$-tuple avoiding poles of all these expressions and zeros of the discriminant and resultant. Preserve also the identities that $\lambda_{01}=1$ and every three-by-three minor of $G$ is zero: over $F(T)$ their vanishing polynomials are multiples of $P$, and we exclude poles of the finitely many quotient coefficients as well. Calculate $B$ directly from the label polynomials, or likewise retain its reduction identity. This excludes only the zero set of one nonzero polynomial after clearing denominators, so a choice exists over the infinite field $F$ (for $s=0$ there is nothing to specialize). Monicity preserves degree. At **every** root, the resultant guarantees $\delta\ne0$ and distinct nonzero labels. Thus the rank is exactly two, the incidence of every color is unchanged, and the same at most one color occurs on at most $n$ pairs.

At least one irreducible factor over $F$ has odd degree. Under the specified real embedding of $F$ that factor has a real root. Adjoin it to get $W\subset\mathbb R$ of odd degree over $F$. At this root a negative pivot would give two rare colors by §1, independently of the original order; a positive pivot gives a Euclidean realization. In the latter case a negative virtual unit $a$ remains one in $W$, since
$$
 v_\mathfrak P(a)=e(\mathfrak P/\mathfrak p)v_\mathfrak p(a),\qquad
 N_{W/\mathbb Q}(a)=N_{F/\mathbb Q}(a)^{[W:F]}.
$$
Theorem 1 over $W$ contradicts the coloring again. For $E=F(T)$ use $m=1$ and $W=F$, so even the original (1) survives. This last step is **not** asserted for general odd extensions and witnesses having odd valuations, since residue degrees may grow.

In particular, on a normalized rank-two coloring locus over $\mathbb Q$ with fewer than two rare colors, any closed point admitting a real embedding with distinct nonzero labels and a positive Gram pivot would have even residue-field degree. Any counterexample with a finitely generated squared-ratio field must likewise have even extension degree over **every** rational function subfield generated by a transcendence basis over $\mathbb Q$.

## 5. Two exact descriptions for real quadratic fields

Write $F=\mathbb Q(\sqrt d)$ with $d>1$ positive and squarefree, and $D=d$ for $d\equiv1\bmod 4$, $D=4d$ otherwise. This is the **field** discriminant, not an order discriminant. In general, for signed squarefree $u\ne0,1$, the integral basis uses $1$ and $(1+\sqrt u)/2$ when $u\equiv1\bmod4$, and $1,\sqrt u$ otherwise. Indeed integral trace and norm force an integer of the field to have the form $(r+s\sqrt u)/2$ with $r,s\in\mathbb Z$ (use squarefreeness in $us^2\in\mathbb Z$) and $r^2-us^2$ divisible by four. This gives those bases and their discriminants. An odd prime ramifies exactly when it divides the discriminant; otherwise it splits when the discriminant is a square modulo it, and is inert otherwise. At 2 an even discriminant ramifies; an odd one splits for residue 1 modulo 8 and is inert for residue 5. These rules follow by reducing the basis generator's monic quadratic: the quotient of the integer ring by the prime is the corresponding polynomial quotient, with a repeated root, two distinct roots, or an irreducible quadratic, respectively.

### 5a. A norm test

Condition (1) holds **if and only if** for some
$$
 t\in\{1,2,3,6,7,14,21,42\},
$$
there is a rational solution of
$$
 X^2-dY^2=-t. \tag{4}
$$
Indeed $v_p(Na)=\sum_{\mathfrak p\mid p} f(\mathfrak p/p)v_\mathfrak p(a)$, with $f$ the residue degree. Thus the negative norm equals $-t$ times a nonzero rational square, and division of $a$ by its rational square-root factor gives (4). Conversely let $a=X+Y\sqrt d$. At an inert prime the exponent in the norm is twice the valuation, forcing both to vanish as $t$ is squarefree. At a ramified prime outside $\Sigma_F$ the norm exponent, hence the single valuation, is zero. At a split prime outside $\Sigma_F$ the two valuations sum to zero. Where they are odd, multiply $a$ by that rational prime to toggle both parities. This finite product of corrections leaves the norm negative and gives (1). The same argument with $t=1$ alone is exactly the negative virtual unit test.

### 5b. A residual discriminant test

A real quadratic field has no witness (1) **if and only if** its discriminant admits an unordered factorization
$$
 D=A B,\qquad A,B<0\ \text{coprime fundamental discriminants}, \tag{5}
$$
passing the following tests. For $p=2,3,7$, let $\chi_A(p),\chi_B(p)$ be the signs $+1,-1,0$ for split, inert, ramified in the indicated imaginary quadratic fields.

* If the signs have product $-1$, do not test that prime.
* Otherwise neither sign may be $-1$.

In fact these pairs are in bijection with the extensions in Theorem 2 for $\Sigma_F$. Moreover **every** hypothetical counterexample over $F$ must have $-\delta$ in the square class of one of the factors $A$ in $F^\times$; the two factors give the same class.

To see the bijection, write such an extension as $L=F(\sqrt{-\delta})$ for some totally positive $\delta$ (for a counterexample use the actual pivot). Every $v_\mathfrak p(\delta)$ is even since a square root has integer valuation in the extension and the relative ramification index is one. Hence $N\delta=s^2$ for a positive rational $s$. Writing a bar for conjugation in $F$ gives
$$
 (\delta+s)^2=\delta(\delta+\bar\delta+2s).
$$
The parenthesis on the right is positive rational, so $-\delta$ is in a negative rational square class over $F$. Thus $L$ is biquadratic over $\mathbb Q$, with one real and two imaginary quadratic subfields. Let the latter have discriminants $A,B$.

At a rational prime let $I_0$ be inertia in $L/\mathbb Q$. For each quadratic subfield $K$, its image in $\operatorname{Gal}(K/\mathbb Q)$ has order $e(K/\mathbb Q)$ at this prime: its kernel in $I_0$ is inertia over $K$, and ramification indices multiply. See [ANT][ANT], Propositions 8.10–8.11. Since $L/F$ is unramified at every finite prime, $I_0$ injects into $\operatorname{Gal}(F/\mathbb Q)$. If both imaginary subfields ramified the nonidentity inertia element would negate both radicals, fixing $F$, impossible. Hence $A,B$ are coprime. Their product is a positive fundamental discriminant by the above two forms (an odd fundamental discriminant is $1\bmod4$), and generates the square class of $F$, proving (5).

Conversely (5) gives $L=\mathbb Q(\sqrt A,\sqrt B)$ with the required real-place behavior. At each finite prime inertia acts trivially on at least one imaginary subfield, hence no nonidentity inertia element can fix $F$, proving no relative finite ramification. The unordered pair is recovered from the two imaginary quadratic subfields. For $p$ split in $F$, local splitting over $F$ requires both signs $+1$. For $p$ ramified in $F$, exactly one sign is zero and the other must be $+1$ if splitting is required: an unramified quadratic local field cannot be contained in the ramified quadratic completion. For $p$ inert in $F$ there is no test; in fact such a prime always splits in $L/F$ since one imaginary subfield splits already over $\mathbb Q_p$. These are exactly the listed rules. In particular for a counterexample over a real quadratic field, **all** primes over 2, 3 and 7 must split in the metric extension.

This is the elementary biquadratic case of the classical genus-field mechanism (compare [Goldstein][genus] for background); the additional local tests here are imposed by the metric theorems. For example $D=69$ leaves only $\{-3,-23\}$; even here many metrics are ruled out. A right isosceles triangle would put $-\delta$ in the class of $-1$ by its Gram determinant, making $\mathbb Q(\sqrt{-1})$ an imaginary subfield, impossible in this case.

## 6. Four strict infinite families

Here $\operatorname{sf}(m)$ is the positive squarefree part of $m$. For $d=\operatorname{sf}(a^2+t)$ the identity $a^2+t=d b^2$ supplies $(X,Y)=(a,b)$ in (4). The following four disjoint infinite sets of fields show the effect of allowing successively more primes beyond the $t=1$ test. Take positive integers $a$.

1. $t=2$, $a$ odd. Then $d\equiv3\bmod8$, so some prime $p\equiv3\bmod4$ divides $d$. This prevents $t=1$.
2. $t=3$, $a\equiv2\bmod49$ and $a\equiv0\bmod4$. Then $7$ divides $a^2+3$ exactly once and $d\equiv3\bmod8$. Modulo 7, $-1,-2$ are nonsquares, preventing $t=1,2$.
3. $t=7$, $a\equiv4\bmod 23^2$, $a\equiv2\bmod4$ and $a\equiv4\bmod7$. Then 23 divides $a^2+7$ exactly once, $7\nmid d$, and $d\equiv3\bmod8$. Modulo 23, both 2 and 3 are squares but $-1$ is not, preventing $t=1,2,3,6$.
4. $t=7$ again, but now $a\equiv4\bmod 23^2$, $a\equiv2\bmod4$ and $a\equiv0\bmod7$. Both 23 and 7 divide $a^2+7$ exactly once; again $d\equiv3\bmod8$ and the same test at 23 excludes $t=1,2,3,6$. Thus $7$ ramifies in $F$ and the new allowance at ramified 7 is essential to this norm test: without it every negative norm witness would have even exponent at 7, ruling out all four $t$ divisible by 7.

The congruences for $d$ follow since the square removed is odd. The local obstruction used here is the first odd-prime case of §7. These exclusions ensure disjointness. For infinitude in the first family, given finitely many previous $d$'s take $a$ divisible by all their odd prime factors, so none divides $a^2+2$. In the second family make $a$ additionally $1\bmod3$ and $0$ modulo all previous odd prime factors other than 3 and 7. If $d$ repeated it could then only be 7, impossible modulo 8. In the third and fourth families impose $a\equiv0$ modulo every previous odd prime factor other than 7 and 23; a repetition could only give 23 in the third family or $7\cdot23$ in the fourth, both impossible modulo 8. The moduli used simultaneously are coprime and $d\equiv3\bmod8$ always excludes 1. This proves strictness of the **arithmetic** tests, not any failure of the geometric conclusion for other fields.

## 7. Exact census, positive field discriminants at most 100,000

There are 30,394 real quadratic fields in this interval. Of these, **22,524 satisfy (1)** (10,210 already with a negative virtual unit), and **7,870 do not**. The latter are fields this particular criterion does not decide, not proposed counterexamples. For instance the first three such discriminants are $69,140,141$, with pairs $\{-3,-23\},\{-7,-20\},\{-3,-47\}$ respectively. There are 9,160 admissible pairs in total: 6,626 fields have one, 1,221 have two, 23 have four.

The programs use only integer arithmetic, with no Pell-equation cutoff assumption.

* **Norm side** (`norms.py`). Enumerate $D=5,\ldots,100000$ using exactly the two squarefree forms in §5. In particular $D=1$ is not a quadratic field discriminant; neither nonmaximal orders nor alternative representations of a field are counted. The sieve appends $p$ to all multiples precisely when it has not already been marked by a smaller prime. Test the allowed $t$ in increasing order, stopping at the first positive certificate for a field.
* An obstruction rejects primitive integer solutions $x^2-dy^2=-tz^2$, $z>0$, which suffice by clearing denominators and cancelling the gcd. At 2, reject only when the equation has no solution modulo 16 with at least one odd entry, looping over all residues (compressing identical square triples). At odd $p\mid d$ with $p\nmid t$, $-t$ must be square modulo $p$: otherwise $p\mid x,z$, then $p\mid y$ since $d$ is squarefree. At $p\mid t$, $p\nmid d$ the analogous requirement is that $d$ be square. When $p$ divides both, first $p\mid x$, then $(d/p)y^2\equiv(t/p)z^2\bmod p$ by dividing the equation by $p$. Thus the product of the two integer quotients $(d/p)(t/p)$ must be square or both $y,z$ vanish modulo $p$. Euler's criterion is applied only to nonzero residues.
* If no obstruction was found, test $1\le y\le\lfloor\sqrt t\rfloor$, $1\le z\le\lfloor\sqrt d\rfloor$ with $t z^2\le d y^2$ for an exact square $d y^2-t z^2=x^2$. Every acceptance includes the checked identity, giving $(X,Y)=(x/z,y/z)$. **A search miss would abort**, not reject a field. The run completed, so every field either has an explicit witness or has a proved obstruction for every eligible $t$. No claim about those search bounds outside this census is needed.
* **Factor side** (`factors.py`). Independently enumerate all $3\le |A|<|B|\le\lfloor100000/3\rfloor$ from negative fundamental discriminants by trial division, keeping coprime pairs of product at most the limit. The smaller absolute value is at least 3 and equality of the two would contradict coprimality. Apply §5b exactly. The resulting discriminants are the residual set.
* `compare.py` compares the **entire sorted lists**, not their hashes. Printed checksums are reproducibility aids only. From this directory, with Python 3.10+ and assertions enabled:

~~~sh
sha256sum -c SHA256SUMS
python3 -IB compare.py > check.txt
cmp check.txt replay.txt
~~~

## Scope and sources

The [earlier finite-ramification][early] and [virtual-unit][virtual] notes treated a restricted seventeen-site problem. The latter already gives the empty-$\Sigma$ character criterion; compare also the [strict principal splitting lemma][strict]. The emphasis here is the all-order geometric application with prescribed local splitting, its specialization, and the concrete residual tests. The algebraic number theory is classical. No priority, external review or unrestricted resolution is claimed. Source check: 2026-12-14.

[EP]: https://www.erdosproblems.com/132
[ANT]: https://www.jmilne.org/math/CourseNotes/ANT.pdf
[CFT]: https://www.jmilne.org/math/CourseNotes/CFT.pdf
[genus]: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4D5D199F2EAEB7B6A0DFA561FBBCEE36/S0027763000014690a.pdf/on_prime_discriminants.pdf
[sign]: https://github.com/blakestone-x/math/blob/982908f6793261253bf3a78777b5c6a5e2d7e0f0/Erdos-132-grid/rare-distance-indefinite-real-conjugate.md
[early]: https://github.com/blakestone-x/math/blob/9f4190ae0ad05dddcdc134a9c458d2933ea0eb54/Erdos-132-grid/rare-distance-ramification-parity-17.md
[virtual]: https://github.com/blakestone-x/math/blob/b9d8192a8a1d67a1fcff0c4bddb4823a08e301a3/Erdos-132-grid/rare-distance-virtual-unit-strict-class-17.md
[strict]: https://github.com/blakestone-x/math/blob/b9d8192a8a1d67a1fcff0c4bddb4823a08e301a3/Erdos-132-grid/rare-distance-strict-principal-splitting-17.md
[ram]: https://github.com/blakestone-x/math/blob/5c15a7e97226e31215e4f642384d6e882fe4d8bb/Erdos-132-convex-lattice/all-ramified-quadratic-metric-places-2542/theorem.md
[two]: https://github.com/blakestone-x/math/blob/5c15a7e97226e31215e4f642384d6e882fe4d8bb/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[three]: https://github.com/blakestone-x/math/blob/5c15a7e97226e31215e4f642384d6e882fe4d8bb/Erdos-132-convex-lattice/nonsplit-ternary-all-orders-2546/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/84f61c14a1d7706ebdaab7675acc48791566d050/Erdos-132-convex-lattice/seven-arbitrary-ramification-2638/theorem.md
