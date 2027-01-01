# Counting lifts of cyclic subgroups in Lean

**December 31, 2026 · Formal verification note for Question 1**

[The original divisor argument](../../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) · [Exact declarations and axioms](axioms.txt) · [Replay instructions](README.md)

Let $N$ be a nilpotent normal subgroup of a finite group $G$, and let $Q=G/N$. Write $c(G,N)$ for the number of cyclic subgroups of $G$ not contained in $N$. Write $\tau$ for the divisor function.

**Checked result.** If $Q$ is solvable and $G$ is nonnilpotent, then

$$
c(G,N)\ \ge\ \tau(|G|)-\tau(|N|)+1.
$$

The kernel can have any nilpotency class, and the kernel and quotient can share prime factors. The same inequality holds when $Q$ is solvable and noncyclic without assuming that $G$ is nonnilpotent. Dropping both extra conditions gives the weak inequality without the final unit. See [Orbit](Orbit.lean), [StrictCount](StrictCount.lean) and [HallBound](HallBound.lean).

This verifies the strict outside count in the solvable case of the divisor argument. It is useful to distinguish three steps. A lift is a subgroup, different lifts can have the same image, and a lift need not be omitted. The last section states exactly where omissions enter.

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

Taking $j=1$ proves the ordinary count. Jafari and Madadi, *Bulletin of the Korean Mathematical Society* 54 (2017), 2141–2147, prove a stronger result for all finite groups and every divisor. The argument here proves the solvable case needed for these weights directly in Lean. The stronger general result is not an added axiom.

**Strictness.** For a noncyclic solvable $A$, [StrictCount](StrictCount.lean) proves that the full cyclic count exceeds $\tau(|A|)$. This is the solvable case of the theorem of Richards, *American Mathematical Monthly* 91 (1984), 571–572. If the center is nontrivial, quotient by the center. A cyclic quotient forces commutativity and the nilpotent count applies. For a noncyclic quotient use induction, preserving strictness in the term $u=1$.

When the center is trivial, use a nontrivial abelian normal subgroup $N$. Again a noncyclic quotient suffices by induction. Otherwise choose $v$ lifting a generator of the cyclic quotient. The $|N|$ subgroups $\langle xv\rangle$ for $x\in N$ are distinct. If two coincide then $xy^{-1}$ commutes with $yv$ and with $N$, so is central and trivial. Also $|N|\ge3$ since a normal subgroup of order two would be central. Thus this single fiber contributes at least $|N|>\tau(|N|)$, strictly more than its weight. This argument applies to the full count, where a nontrivial kernel may itself contribute surplus groups.

## 4. Strictness after removing the kernel

In the outside count, remove the trivial image and its weight $\tau(|N|)$. A noncyclic solvable quotient already gives strictness by Section 3. The remaining case requires an actual surplus over a **nontrivial** image. A surplus entirely in $N$ would be lost here.

Suppose $G/N$ is cyclic and $G$ is nonnilpotent. [Orbit](Orbit.lean) proves that some $p$-element $v$ outside $N$ acts nontrivially on the normal Hall $p'$-subgroup $R$ of $N$. Indeed, if every such action were trivial, consider a Sylow $p$-subgroup $P$. If $P\le N$, nilpotence gives $N\le N_G(P)$. Otherwise $P\setminus N$ generates $P$ and centralizes $R$. Put $A=N_G(P)$. The index $[AN:A]=[N:A\cap N]$ divides $[G:P]$ and also $[N:R]$, hence is one. Thus in both cases $A$ contains $N$, so is normal by cyclicity of $G/N$. A Sylow subgroup with normal normalizer is normal, a contradiction for at least one prime.

The action of $\langle v\rangle$ on $R$ gives $|R|\equiv |C_R(v)|\pmod p$. The two orders are prime to $p$, so the index $i=[R:C_R(v)]$ cannot be two. It is at least three. Now $\tau(i)<i$ and the lifts from Section 2 give a strict surplus above the nontrivial image of $\langle v\rangle$. The formal proof uses **index_at_least_three**, **moving_element**, **strict_fiber** and **strict_cyclic_crossings**. This avoids a separate analysis of involutions.

## 5. What this proves about Question 1

Write $\delta_G(N)$ for the number of subgroups of $N$ omitted by the ambient measure of $G$. If $N$ contains every cyclic maximizer, every crossing counted here is omitted. For a nonnilpotent group in the checked range, **nonnilpotent_step** now needs only $\delta_G(N)\ge\tau(|N|)-2$. This hypothesis still requires proof in general.

Two unconditional families follow.

- **scarce_soluble** proves Question 1 for solvable groups with at most one cyclic maximizer.
- Suppose $N$ as above is a Hall subgroup, maximizes in $G$ and satisfies $C_G(N)\le N$. Every maximizer $H$ lies in $N$, since $[NH:N]=[C_G(N):C_G(NH)]$ divides both $[G:N]$ and $|N|$. Apply this also to $C_G(H)$. Double centralization gives $Z(N)\le H$, so restriction yields $\delta_G(N)\ge\delta(N)$. Thus **hall_transfer** transfers Question 1 from $N$ to $G$. For nonnilpotent $G$, **hall_strict** gives $\delta(G)\ge\tau(|G|)$ if $N$ satisfies the divisor bound. In particular this works when $N$ has class at most two and is not $Q_8$.

The proof of the general divisor theorem in Lean still needs the higher-order noncentral commutator case, the cyclic-count estimates for arbitrary nonsolvable quotients, and the general comparison of internal omissions with the additional outside terms. **orbit_residual_question_one** is an equivalence with a restricted problem. Its right-hand side is not discharged by the equivalence. See the [printed hypotheses](axioms.txt).
