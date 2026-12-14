# Purifying popular-sum fibers: a prime-index Kneser–Pollard theorem

**2848.** Suppose the stabilizer of a popular sumset has prime index. No periodicity of either input is required. We prove the numerical bounds (2.42) and (2.43) proposed by [Grynkiewicz and Wang][GW], give canonical deletions and determine exactly when the additional stabilizer assertion in Conjecture 2.2 holds. A second criterion treats certain composite and infinite quotients. This does **not** prove either numerical bound without a quotient hypothesis. The unmodified structural assertion already has counterexamples, even at prime index; see [2828][earlier].

## 1. Statement

Let $A,B$ be finite nonempty subsets of an abelian group $G$, and let $1\le t\le\min(|A|,|B|)$ be an integer. Put
$$
 r(z)=|\{(a,b)\in A\times B:a+b=z\}|,\quad S_j=A+_j B=\{z:r(z)\ge j\}\quad(j\ge1),
$$
$$
 D_t=t(|A|+|B|-t)-\sum_z\min(t,r(z)).
$$
The last sum equals $\sum_{j=1}^t|S_j|$. Assume $S_t$ nonempty; otherwise $D_t=-(|A|-t)(|B|-t)\le0$. Use the **actual** stabilizer
$$
 H=\operatorname{Stab}(S_t)=\{g:g+S_t=S_t\},\quad h=|H|,
 \quad t=sh+u,\quad s\ge0,\quad 1\le u\le h .
$$
It is finite since a translate lies in $S_t$. Write $\pi:G\to Q=G/H$, $P=\pi A,\ R=\pi B,\ \Gamma=\pi S_t$.

**Theorem.** Suppose either

* $|Q|=p$ is prime, or
* at least one of $P+R,\ P-\Gamma,\ R-\Gamma$ contains no coset of a nontrivial subgroup of $Q$.

Then $D_t\le u(h-u)$. If $D_t>0$, necessarily $u<h$. Discard the points of $A$ in $H$-cosets containing at most $u$ points of $A$, and do the same separately for $B$, obtaining $A',B'$. No input coset contains exactly $u$ points of its respective input. Write
$$
 X=\pi A',\qquad Y=\pi B',\qquad
 \ell=|A\setminus A'|+|B\setminus B'|,\qquad
 \rho=|(A'+H)\setminus A'|+|(B'+H)\setminus B'|.
$$
Then
$$
 \ell<u,\qquad \rho<h-u,\qquad D_t\le (u-\ell)(h-u-\rho),           \tag{1}
$$
$$
 A'+B'=A'+_u B'=S_u=\pi^{-1}(X+Y),\qquad
 S_t=\pi^{-1}(X+_{s+1}Y).                                        \tag{2}
$$
In fact $r(z)$ is never exactly $t$ in the positive-deficit case. Equality $D_t=u(h-u)>0$ is possible only when both original sets are unions of full $H$-cosets. The exact test for the full-coset case is given below.

For these positive deficits the additional stabilizer requirement of Conjecture 2.2 holds **if and only if** $\operatorname{Stab}_Q(X+Y)$ is trivial, or equivalently $\operatorname{Stab}_G(S_u)=H$. At prime index this says precisely $X+Y\ne Q$. When the coset exclusion holds for $P+R$, the requirement holds automatically. Indeed a nonempty periodic subset of $P+R$ with a nonzero period would contain a prohibited coset. If the requirement fails, no choice of deletions can repair it, since equality to the original $S_u$ is prescribed.

## 2. A fixed cut and its integer tests

Put $\theta=t/h=s+v$, so $v=u/h\in(0,1]$. Normalize the input sizes in each coset to numbers in $[0,1]$:
$$
 f_i=|A\cap\pi^{-1}(i)|/h,\quad
 g_j=|B\cap\pi^{-1}(j)|/h.
$$
For arbitrary such real vectors supported in $P,R$ respectively (zeros allowed), put $a=\sum_i f_i,\ b=\sum_j g_j$ and
$$
 J_\theta(f,g)=\sum_{i+j\in\Gamma} f_i g_j
                      -(a-\theta)(b-\theta)-\theta|\Gamma|.        \tag{3}
$$
**Keep $\Gamma$ fixed** even when changing the vectors. For the original vectors,
$$
 J_\theta(f,g)=D_t/h^2,
$$
because the excess over truncation is $\sum_{z\in S_t}(r(z)-t)$ and $S_t=\pi^{-1}(\Gamma)$.

Use the closed domain $a,b\ge\theta$, imposing also $a+b\le p+\theta$ when using the prime criterion. This extra constraint is valid initially: $\Gamma\ne Q$ since the actual stabilizer has index $p>1$, and each target has at least $|A|+|B|-ph$ representations. On the boundary $a=\theta$ or $b=\theta$, (3) is nonpositive because every convolution entry is at most $\min(a,b)$. On $a+b=p+\theta$, the convolution $f*g$ has every entry at least $\theta$ by nonnegativity of $(1-f)*(1-g)$ on the finite group. So here too (3) is nonpositive, using
$$
 J_\theta=\theta(a+b-\theta-|\Gamma|)-\sum_{z\notin\Gamma}(f*g)(z).
$$

First consider binary vectors $1_U,1_V$ in the domain with $J_\theta>0$. Write $a=|U|,\ b=|V|$ and suppress the vectors in $J_j$. Then $s+1\le\min(a,b)$. At both integer levels $j=s,s+1$ we claim
$$
                              J_j\le0.                              \tag{4}
$$
For $j=0$ this follows from (3). At a positive level, for any fixed cut,
$$
 J_j\le j(a+b-j)-F_j,\qquad F_j=\sum_z\min(j,r_{U,V}(z)),
$$
since the sum of $r_{U,V}(z)-j$ over $\Gamma$ is at most the sum of its positive parts.

At prime index, $a+b<p+\theta$ by strict positivity, hence $a+b\le p+s$. Thus [Pollard's theorem][Pollard] gives $F_j\ge j(a+b-j)$ at both positive levels. If $P+R$ contains no nontrivial coset, neither does $U+V$ and the same inequality follows from [Hamidoune–Serra, Theorem 1][HS] with largest coset size one. Translate each input to contain zero and swap if needed to match their hypotheses; these operations preserve the count and largest coset size.

For the $P-\Gamma$ alternative, let $N$ denote the count of pairs in $U\times V$ summing into $\Gamma$. The same count arises for $U,-\Gamma$ with cut $-V$, since $x+y=z$ is equivalent to $x-z=-y$. Direct substitution gives
$$
 N-(a-j)(b-j)-j|\Gamma|
       =N-j(|\Gamma|-(a-j))-(a-j)b .
$$
The right side is the fixed-cut test for $U,-\Gamma$ at $a-j$. If this level is between $1$ and $\min(a,|\Gamma|)$, apply the same coset-free bound to $U-\Gamma$. Level zero is immediate. If $a-j>|\Gamma|$, then $N\le b|\Gamma|$ gives the upper bound $(b-j)(|\Gamma|-(a-j))\le0$. The $R-\Gamma$ alternative is symmetric. This proves (4).

Since (3) is a quadratic of leading coefficient $-1$ in the level,
$$
 J_\theta=v(1-v)+(1-v)J_s+vJ_{s+1}.                              \tag{5}
$$
Positive $J_\theta$ at a binary input forces $v<1$ and $J_s=J_{s+1}=0$: either negative integer would cost more than $v(1-v)$. In particular **every positive binary value equals $v(1-v)$**.

For clarity, if the original $A,B$ are unions of full $H$-cosets then $U=P,V=R$ and the fixed cut is precisely $U+_{s+1}V$. Indeed each element above $z$ has $h\,r_{U,V}(z)$ representations. Thus $J_j=j(a+b-j)-F_j$ for $j=s,s+1$, including ties, with $F_0=0$. Writing $E_j=F_j-j(a+b-j)$ gives the identity
$$
 D_t=u(h-u)-h(h-u)E_s-huE_{s+1}.                                 \tag{6}
$$
The identity needs no quotient hypothesis. Under either criterion of the theorem, $D_t>0$ for full cosets exactly when $u<h$ and $E_s=E_{s+1}=0$; then $D_t=u(h-u)$.

## 3. Purification and the threshold gap

Now start at **any** real input in the domain with $J_\theta>0$. Holding the other vector fixed, move a fractional coordinate toward zero or one in a direction where its affine contribution does not decrease. Continue to that endpoint: no size constraint can stop the move, because on every such boundary $J_\theta\le0$. Repeat until both vectors are binary. This gives a continuous piecewise linear path of positive values, so §2 shows $v<1$ and $J_\theta\le v(1-v)$ everywhere on the positive region.

First purify all of $g$ to $1_Y$ and then $f$ to $1_X$. At this final binary pair the coefficient of $f_i$ in (3) is
$$
                    \theta-|\{j\in Y:i+j\notin\Gamma\}|.
$$
It is at least $v$ for $i\in X$ and at most $-(1-v)$ for $i\in P\setminus X$. Indeed its fractional part is $v$, and the wrong sign would permit a small feasible improving move above the upper bound; all size constraints are strict. The same holds for the other vector. As $J_\theta(f,1_Y)>0$, comparison with the binary maximum yields
$$
      vR_A+(1-v)Q_A<v(1-v),\qquad
      R_A=\sum_{i\in X}(1-f_i),\qquad Q_A=\sum_{i\notin X} f_i .   \tag{7}
$$
In particular $R_A<1-v,\ Q_A<v$. Hence every $f_i$ in $X$ exceeds $v$ and every other $f_i$ is less than $v$. Purifying in the other order shows no $g_j$ can equal $v$ either.

This reasoning applied to every positive real input, not just the original one. Consequently no coordinate can cross $v$ anywhere on either continuous path. Both orders therefore end at exactly the same pair,
$$
                X=\{i:f_i>v\},\qquad Y=\{j:g_j>v\},
$$
and (7) and its counterpart for $R_B,Q_B$ hold simultaneously for these sets.

## 4. Summing the errors

Write $R_*=R_A+R_B,\ Q_*=Q_A+Q_B$. Expand (3) from $(1_X,1_Y)$. Its mixed term is
$$
          -\sum_{i+j\notin\Gamma}(f_i-1_X(i))(g_j-1_Y(j)),
$$
bounded above by $R_AQ_B+Q_AR_B$ by retaining only opposite signs. The two linear losses are bounded below by the coefficient estimates of §3, so
$$
 0<J_\theta\le v(1-v)-vR_*-(1-v)Q_*+R_AQ_B+Q_AR_B.              \tag{8}
$$
The last two terms are together at most $(1-v)Q_*$ and also at most $vR_*$ by the individual bounds. Using these in turn gives $R_*<1-v$ and $Q_*<v$. Bounding instead by $R_*Q_*$ gives
$$
                         J_\theta\le(v-Q_*)(1-v-R_*).
$$
For the original vectors $hR_*=\rho,\ hQ_*=\ell$, proving (1) and the necessary full-coset condition for equality in the plain bound.

Finally a target above $z\in Q$ has at least $h\,r_{X,Y}(z)-\rho$ representations from $A',B'$: filling the holes would give precisely $h\,r_{X,Y}(z)$ and each hole destroys at most one pair for this fixed target. There are at most $\ell$ additional representations involving a discarded point. Thus where $r_{X,Y}(z)\ge s+1$ the original count exceeds $t$, and elsewhere it is strictly below $t$. Where $r_{X,Y}(z)\ge1$ the retained count exceeds $u$, and elsewhere the original count is below $u$. This proves (2), including the strict gap at $t$.

## 5. Sharpness with both holes and discarded points

In $G=\mathbb Z/30\mathbb Z$ let $\pi$ reduce modulo five and put
$
 C=\pi^{-1}(\{0,1\}),\quad A=C\setminus\{0\},\quad
 B=C\cup\{2\},\qquad t=9 .
$
The full inputs $C,C$ have multiplicities $6,12,6,0,0$ above the five respective residues. In $A,B$ each target above residue one loses exactly one representation and gains none; all other counts are at most seven. Thus $S_9$ is the single coset above one, $H=\ker\pi$, $h=6,\ u=3$. The input sizes are eleven and thirteen. We have
$
 D_9=6(11-9)-(11-9)(13-9)=4=(3-1)(6-3-1),
$
attaining (1) with $\rho=\ell=1$.

**Context.** The [preprint][GW] was checked as [v1][abs] on 2026-12-14; the proposed strengthening (2.43) is on p. 23. The argument uses classical Pollard bounds for binary inputs and an affine rounding argument for the actual input densities. The coset tests are sufficient conditions, not asserted necessary, and no priority is claimed.

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The finite checks are diagnostics; the proof uses no enumeration.

[GW]: https://arxiv.org/pdf/2601.17922v1#page=22
[abs]: https://arxiv.org/abs/2601.17922
[Pollard]: https://arxiv.org/pdf/2601.17922v1#page=2
[HS]: https://arxiv.org/pdf/0804.2593#page=3
[earlier]: https://github.com/blakestone-x/math/blob/3856b08d2c32d80afc6410f1dc3a5649f9f39d1c/Kneser-Pollard/stabilizer-counterexample-2828/theorem.md
