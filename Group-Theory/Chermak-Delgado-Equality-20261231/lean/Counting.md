# Counting lifts of cyclic subgroups in Lean

**January 1, 2027.** The [final proof](../unrestricted.pdf) uses this count and completes both cases in Section 8. See the [reviewer guide](Verification.md) and [direct Lean statements](Literal.lean).

**December 31, 2026 · Formal verification note for Question 1**

[The original divisor argument](../../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) · [Exact declarations and axioms](axioms.txt) · [Replay instructions](README.md)

Let $N$ be a nilpotent normal subgroup of a finite group $G$, and let $Q=G/N$. Write $c(G,N)$ for the number of cyclic subgroups of $G$ not contained in $N$. Write $\tau$ for the divisor function.

**Checked result.** If $G$ is nonnilpotent, then

$$
c(G,N)\ \ge\ \tau(|G|)-\tau(|N|)+1.
$$

The kernel can have any nilpotency class, and the kernel and quotient can share prime factors. The same inequality holds when $Q$ is noncyclic without assuming that $G$ is nonnilpotent. Dropping both extra conditions gives the weak inequality without the final unit. See **universal_crossings** in [Universal](Universal.lean), [Orbit](Orbit.lean) and [HallBound](HallBound.lean).

This verifies the strict outside count for every finite quotient in the divisor argument. It is useful to distinguish three steps. A lift is a subgroup, different lifts can have the same image, and a lift need not be omitted. Section 6 explains where omissions enter.

## 1. Coprime divisors

Let $b(n,j)$ denote the largest divisor of $n$ prime to $j$. Let $\mathcal C_j(A)$ consist of cyclic subgroups of $A$ of order prime to $j$, including the identity subgroup. The function **clean** in [Weights](Weights.lean) is $b$ and **selected** in [Lifts](Lifts.lean) is $\mathcal C_j$.

For $t,h>0$ each divisor $d$ of $th$ gives $g=\gcd(d,t)$, $k=d/g$ and $u=b(g,k)$. Then $u\mid t$, $k\mid h$, $\gcd(u,k)=1$, and

$$
d=k\frac{t}{b(t,k)}u.
$$

Indeed $t/g$ is prime to $k$, so $b(t,k)=(t/g)u$. Consequently $\tau(th)\le\sum_{u\mid t}\tau(b(h,u))$. The proof requires only this direction. It works when $t$ and $h$ share primes.

## 2. Distinct lifts, including a restriction on their orders

For $U\in\mathcal C_j(Q)$ let $R$ be the characteristic Hall subgroup of $N$ of order $b(|N|,j|U|)$. Existence, normality in $G$ and the order are proved in [HallPart](HallPart.lean). Lift a generator of $U$ to $g$, then raise $g$ to $b(|g|,|U|)$. The resulting $v$ still maps to a generator. Its order involves only primes in $|U|$. Put $D=C_R(v)$ and $i=[R:D]$.

For one representative $r$ of each left coset of $D$ in $R$ and each cyclic subgroup $Y=\langle y\rangle$ of $D$, take

$$
r\langle v y\rangle r^{-1}.
$$

These groups lie in $\mathcal C_j(G)$ and have image $U$. To see injectivity, take powers by $|R|$ to recover $r\langle v\rangle r^{-1}$. The normalizer of $\langle v\rangle$ in $R$ is $D$, since conjugation by a normalizing element introduces a commutator in $R\cap\langle v\rangle=1$. This recovers the coset. After undoing the conjugation, powers by $|v|$ recover $Y$. This is the injection **lift_injection**. No representative is counted twice.

The number of selected lifts is at least $i\,\tau(|D|)\ge\tau(|R|)$, using the nilpotent count for $D$ and the divisor inequality above. **selected_lifts** proves this with the parameter $j$. Setting $j=1$ gives **weighted_lifts** for every finite quotient, including nonsolvable ones.

## 3. Proving the cyclic count needed for solvable quotients

For finite solvable $A$, [Soluble](Soluble.lean) proves simultaneously for all $j$ that

$$
|\mathcal C_j(A)|\ge\tau(b(|A|,j)).
$$

Use induction on $|A|$ with the last nontrivial derived subgroup as kernel $N$. Put $Q=A/N$ and $t=b(|N|,j)$. Expand the weights of Section 2 by recording a divisor $u$ of $t$ prime to $|U|$. Summing in the other order gives

$$
\begin{aligned}
|\mathcal C_j(A)|
&\ge \sum_{U\in\mathcal C_j(Q)}\tau(b(t,|U|))\\
&=\sum_{u\mid t}|\mathcal C_{ju}(Q)|\\
&\ge\sum_{u\mid t}\tau(b(b(|Q|,j),u))\\
&\ge \tau(b(|A|,j)).
\end{aligned}
$$

Taking $j=1$ proves the ordinary count. Jafari and Madadi, *Bulletin of the Korean Mathematical Society* 54 (2017), 2141–2147, prove a stronger result for all finite groups and every divisor. The proof in this section works directly by induction. Section 4 gives a separate Lean proof for every finite group.

**Strictness.** For a noncyclic solvable $A$, [StrictCount](StrictCount.lean) proves that the full cyclic count exceeds $\tau(|A|)$. This is the solvable case of the theorem of Richards, *American Mathematical Monthly* 91 (1984), 571–572. If the center is nontrivial, quotient by the center. A cyclic quotient forces commutativity and the nilpotent count applies. For a noncyclic quotient use induction, preserving strictness in the term $u=1$.

When the center is trivial, use a nontrivial abelian normal subgroup $N$. Again a noncyclic quotient suffices by induction. Otherwise choose $v$ lifting a generator of the cyclic quotient. The $|N|$ subgroups $\langle xv\rangle$ for $x\in N$ are distinct. If two coincide then $xy^{-1}$ commutes with $yv$ and with $N$, so is central and trivial. Also $|N|\ge3$ since a normal subgroup of order two would be central. Thus this single fiber contributes at least $|N|>\tau(|N|)$, strictly more than its weight. This argument applies to the full count, where a nontrivial kernel may itself contribute surplus groups.

## 4. All finite quotients

[Roots](Roots.lean), [Average](Average.lean) and [Universal](Universal.lean) remove the solvability assumption. These modules give Lean proofs of classical results, with no priority claim for the results themselves. In particular **all_enough** proves the [Jafari–Madadi theorem](https://www.kci.go.kr/kciportal/landing/article.kci?arti_id=ART002285003) for every divisor. **universal_strict** proves the strict result of Richards.

### The root count

Write $r_A(m)$ for the number of solutions to $x^m=1$ in a finite group $A$. For every positive $m$, **frobenius_roots** gives Frobenius's divisibility theorem

$$
\gcd(m,|A|)\mid r_A(m).
$$

Here is the proof checked in the module. For coprime positive integers $a,b$ count solutions to $x^{ab}=1$ by $y=x^a$. Then $y^b=1$. A power $v$ of $y$ satisfies $v^a=y$. Every solution of $x^a=y$ centralizes $y$, and multiplication by $v^{-1}$ identifies this fiber with the $a$th roots of unity in $C_A(y)$. Hence

$$
r_A(ab)=\sum_{y^b=1}r_{C_A(y)}(a).
$$

Suppose every proper centralizer satisfies the divisibility assertion at $a$. The terms of a noncentral conjugacy class contribute a multiple of $\gcd(a,|A|)$ since the class has size $[A:C_A(y)]$. This leaves the congruence

$$
r_A(ab)\equiv r_{Z(A)}(b)\,r_A(a)\pmod{\gcd(a,|A|)}.
$$

For a fixed prime $p$, proceed by induction on $|A|$ for all powers of $p$ at once. First take $a=p^s$ the full $p$-part of $|A|$ and $b=|A|/a$. The left side is $|A|$. The central roots form a subgroup of order prime to $p$ by Cauchy's theorem. Thus $p^s\mid r_A(p^s)$. For $k<s$ the difference $r_A(p^s)-r_A(p^k)$ counts generators in cyclic groups of order $p^i$ with $i>k$, each contributing $\varphi(p^i)$ divisible by $p^k$. For $k>s$ no new elements occur. This proves the prime-power assertion. For general $m$ take $a$ to be each full prime-power factor of $m$ and apply the congruence with $b=m/a$. In particular $r_A(d)\ge d$ whenever $d\mid |A|$, since the identity is a root.

### Averaging over units

For $u\in(\mathbb Z/m\mathbb Z)^\times$ set $d_u=\gcd(m,u-1)$. If $d\mid m$, reduction on units modulo $d$ is surjective. Its kernel has size $\varphi(m)/\varphi(d)$ and consists of those $u$ with $d\mid d_u$. Summing the identity $\sum_{d\mid e}\varphi(d)=e$ over $e=d_u$ therefore gives Menon's identity. Counting generators in the same way gives the second identity below, where $c_m(A)$ counts cyclic subgroups of order dividing $m$.

$$
\sum_u d_u=\varphi(m)\tau(m),\qquad
\sum_u r_A(d_u)=\varphi(m)c_m(A).
$$

For $m\mid |A|$, termwise comparison proves $c_m(A)\ge\tau(m)$. The argument includes $m=1$.

### Strictness at the full order

Suppose $m=|A|$ and equality holds. Then $r_A(d_u)=d_u$ for every unit. Write $m=tb$ with $t$ a full prime-power factor and $\gcd(t,b)=1$. Choose $u$ equal to $1$ modulo $t$ and $-1$ modulo $b$. Thus $t\mid d_u\mid 2t$. If $d_u=2t$, then $b$ is even and $t$ odd. An involution belongs to the $2t$th roots but not the $t$th roots. Thus $r_A(t)<2t$, so Frobenius divisibility forces $r_A(t)=t$. This is immediate as well if $d_u=t$.

Every Sylow subgroup of order $t$ now equals the set of $t$th roots. All Sylow subgroups are normal, so $A$ is nilpotent. The strict nilpotent count of [NilWeights](NilWeights.lean) forces $A$ cyclic. This handles the factor two without assuming every divisor of $m$ occurs as $d_u$.

Applying these results to $Q$ gives **universal_weights**. Its kernel need only be normal. For the actual cyclic lifts we also require nilpotence of $N$, as in Section 2.

## 5. Strictness after removing the kernel

In the outside count, remove the trivial image and its weight $\tau(|N|)$. A noncyclic quotient already gives strictness by Section 4. The remaining case requires an actual surplus over a **nontrivial** image. A surplus entirely in $N$ would be lost here.

Suppose $G/N$ is cyclic and $G$ is nonnilpotent. [Orbit](Orbit.lean) proves that some $p$-element $v$ outside $N$ acts nontrivially on the normal Hall $p'$-subgroup $R$ of $N$. Indeed, if every such action were trivial, consider a Sylow $p$-subgroup $P$. If $P\le N$, nilpotence gives $N\le N_G(P)$. Otherwise $P\setminus N$ generates $P$ and centralizes $R$. Put $A=N_G(P)$. The index $[AN:A]=[N:A\cap N]$ divides $[G:P]$ and also $[N:R]$, hence is one. Thus in both cases $A$ contains $N$, so is normal by cyclicity of $G/N$. A Sylow subgroup with normal normalizer is normal, a contradiction for at least one prime.

The action of $\langle v\rangle$ on $R$ gives $|R|\equiv |C_R(v)|\pmod p$. The two orders are prime to $p$, so the index $i=[R:C_R(v)]$ cannot be two. It is at least three. Now $\tau(i)<i$ and the lifts from Section 2 give a strict surplus above the nontrivial image of $\langle v\rangle$. The formal proof uses **index_at_least_three**, **moving_element**, **strict_fiber** and **strict_cyclic_crossings**. This avoids a separate analysis of involutions.

## 6. Consequences for Question 1

Write $\delta_G(N)$ for the number of subgroups of $N$ omitted by the ambient measure of $G$. If $N$ contains every cyclic maximizer, every crossing counted here is omitted. For any nonnilpotent $G$, **general_step** now needs only $\delta_G(N)\ge\tau(|N|)-2$ to give the divisor bound. This sufficient condition need not be available for every kernel. The paper also uses extra subgroups outside the kernel.

**At most two cyclic maximizers.** For noncyclic $G$, the strict full cyclic count gives at least $\tau(|G|)+1$ cyclic subgroups. If at most two maximize, Question 1 follows. With at most one, the bound is strict. These statements are **two_cyclic_max** and **scarce_strict** in [Universal](Universal.lean).

**Transfer from a nilpotent kernel.** Suppose $N$ is a nilpotent normal maximizer containing every cyclic maximizer. Put $Z=Z(N)$ as a subgroup of $G$. It maximizes as the intersection of $N$ with its centralizer. For every maximizer $U$, duality gives

$$
[Z:U\cap Z]=[C_G(U\cap Z):C_G(Z)]\mid [G:N],
$$

since $N\le C_G(Z)$. Thus if $|Z|$ is coprime to $[G:N]$, every maximizer contains $Z$. The restriction theorem implies $\delta_G(N)\ge\delta(N)$. Consequently the divisor bound transfers from $N$ to $G$, strictly if $G$ is nonnilpotent. This is **center_transfer** in [CenterTransfer](CenterTransfer.lean). In the self-centralizing Hall case, containment of every maximizer follows already from $[NU:N]=[C_G(N):C_G(NU)]$, which divides both $[G:N]$ and $|N|$. Thus **hall_unrestricted** requires no separate containment hypothesis.

## 7. The largest nilpotent maximizer

[Envelope](Envelope.lean) constructs $N$ whenever at least one nilpotent maximizer exists. In particular it applies whenever a cyclic subgroup maximizes. All maximality statements below refer to the measure in $G$.

**A normal step.** Given a maximizer $U<K$, choose $B$ maximal by inclusion among maximizers with $U\le B<K$. For $g\in K$, put $D=gBg^{-1}$. If $DB=K$, write $g=(gyg^{-1})b$ with $y,b\in B$. This gives $g=by\in B$, contradicting $DB=K$. But $DB$ is a maximizing subgroup containing $B$, so $DB=B$. Thus $B$ is normal in $K$. Iteration gives a subnormal chain from $U$ to $G$.

For every subgroup $R$ the relative index $[U:U\cap R]$ divides $[G:R]$. Indeed for $B$ normal in $K$ one has

$$
[B:B\cap R]=[B(K\cap R):K\cap R]\mid [K:K\cap R].
$$

The formal proof **maximizer_relindex** gives the same divisibility with any $K$ containing $U$ in place of $G$.

**Closure under joins.** Fix a Sylow $p$-subgroup $P$ of $G$ and put $R=\operatorname{core}_G(P)$. If $U$ is a nilpotent maximizer, its intersection with each conjugate of $P$ has index prime to $p$ in $U$ by the preceding divisibility. All these intersections are the unique Sylow $p$-subgroup of $U$. Thus the image of $U$ in $G/R$ has order prime to $p$.

If $V$ is another nilpotent maximizer, the image of $UV$ is a set product of these images. Its order divides the product of their orders, so is also prime to $p$. Hence $UV\cap R$ is a normal Sylow $p$-subgroup of $UV$. Doing this at every prime proves **join_nilpotent**. This argument uses the set product property of maximizers. A join of arbitrary nilpotent subgroups need not be nilpotent.

Choose a nilpotent maximizer $N$ of largest order. Closure under joins shows that it contains every nilpotent maximizer. Uniqueness gives characteristicity. The construction and its containment property are **largest_nilpotent** and **Envelope.capture**. If $G$ is nonnilpotent, $N$ is proper and **Envelope.estimate** gives

$$
\tau(|G|)+\delta_G(N)<\tau(|N|)+\delta(G).
$$

## 8. The quaternion exception and the earlier reduction

[SmallCenter](SmallCenter.lean) treats the situation $N\cong Q_8$ for nonnilpotent $G$. The normal subgroup $Z(N)$ has order two, hence lies in $Z(G)$. Restriction recovers at least one internal omission. There is also a noncyclic omission outside $N$.

- If $C_G(N)\le N$, then $C_G(N)=Z(N)=Z(G)$. The whole group cannot maximize, since double centralization would give $N=G$.
- Otherwise choose $x\in C_G(N)\setminus N$. The subgroup $N\langle x\rangle$ is nilpotent as a homomorphic image of $N\times\langle x\rangle$. It properly contains $N$, so it cannot maximize.

These two omissions are disjoint from all the cyclic crossings. Since $\tau(8)=4$, they give $\delta(G)\ge\tau(|G|)-1$. This proves **Envelope.quaternion**. The same argument supplying the noncyclic omission works for every noncyclic $N$ with center of order two.

**December 31 reduction.** The equivalence **two_cases_question_one** reduces Question 1 to **TwoCases**. Its proof takes a hypothetical counterexample of smallest order. In both branches at least three cyclic subgroups maximize. The following are necessary conditions, with the full definitions printed in [axioms.txt](axioms.txt).

1. **LongPrime.** The order is $p^a$ with $a\ge5$. The center is cyclic, some commutator is noncentral, no cyclic subgroup has index $p$, and some cyclic maximizer has order greater than $p^2$. The chain must exhibit **Obstruction** from [Refined](Refined.lean), including an index-$p$ step with at most one omission.
2. **SharedCenter.** The group is nonnilpotent. Its largest nilpotent maximizer $N$ is proper and is not $Q_8$. The divisor bound for $N$ follows by minimality. Yet $\delta_G(N)+2<\tau(|N|)$, and some ambient maximizer $V\le N$ misses part of $Z(N)$. The center index formula of Section 6 implies $\gcd(|Z(N)|,[G:N])>1$.

**January 1 resolution.** [PrimeComplete](PrimeComplete.lean) handles the first case by comparing transfer maps and descending to a subgroup of order eight. For the second, [Unrestricted](Unrestricted.lean) reserves the trivial image and a single image of prime order before counting. The extra nilpotent subgroups and the internal omissions together cover both weights. The [proof companion](../unrestricted.pdf) gives the argument in Sections 2 and 4.

### Finite checks of the hypotheses

From the parent directory with GAP 4.14.0, SmallGrp and transgrp, run

~~~sh
gap -q -A -b -r -T --quitonbreak kernel-examples.g </dev/null > actual-kernel.txt
diff -u kernel-examples.txt actual-kernel.txt
~~~

The [script](../kernel-examples.g) computes subgroup measures and weights conjugacy classes by size. The [columns](../kernel-examples.txt) are SmallGroups ID, $|N|$, $[G:N]$, $|Z(N)|$, order of the intersection of all maximizers, number of cyclic maximizers, ambient omissions in $N$, cyclic crossings, other omissions outside $N$, the surplus $c(G,N)+\tau(|N|)-\tau(|G|)$, and finally $\delta(N)$ computed inside $N$.

At SmallGroup(216,39) the kernel is $C_9\times Q_8$ with center of order 18. Its index is three, and the intersection of all maximizers has order six. There are five cyclic maximizers. The computation finds 13 omissions in $N$ considered on its own, 12 ambient omissions inside $N$, 40 cyclic crossings and another 22 omissions outside $N$. Here the center loss is real, but the internal count alone already meets the sufficient threshold of Section 6. At SmallGroup(480,958), the group $Q_8\times A_5$ has a quaternion kernel and a nonsolvable quotient. These examples test the distinction between the hypotheses. They are not inputs to Lean.

### Why an outside correction is necessary

The [companion note](../center-loss.pdf) constructs a solvable group with $N=C_{p^{r+s}}$ for every prime $p$ and $r\ge1$, where $s=1$ at odd primes and $s=2$ at two. In the ambient group only $s$ subgroups of $N$ are omitted. For $r\ge2$ this fails the sufficient inequality in **general_step** by $r-1$. The group meets the conditions of **SharedCenter**, yet its many omitted involution subgroups already imply the desired bound. The note does not claim that it satisfies **TwoCases**, which imposes further conditions on a minimal counterexample. This family shows why proving the sufficient internal count in isolation cannot finish the formal proof. The note is a mathematical example outside the Lean verification.
