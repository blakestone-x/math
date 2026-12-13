# Three singleton planes cannot occur in a nine-coordinate five-shell frame

## Statement

Write $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, $e_q(x)=\exp(iq\cdot x)$, $S_t=\{q\in\mathbb Z^3:|q|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta F=tF$ componentwise. Such fields are finite Fourier sums. A **singleton** is a field supported on exactly one antipodal pair.

**Theorem.** Suppose that five real fields $F_t$ on the respective shells
$$
                     \mathcal T=\{32,33,441,2466,2467\}
$$
are pointwise orthonormal in $\mathbb R^9$. At most **two** are singletons. Thus at least three columns are nonsingletons, and at least eight antipodal frequency pairs occur in total.

The result also holds in a smaller ambient dimension by adding zero coordinates. This is a support restriction, not an unrestricted dimension lower bound or an existence result. It extends the [eight-coordinate two-singleton bound](https://github.com/blakestone-x/math/blob/58ad14304f9716c169d412134e6a117be560f26e/stochastic-wall-transport/five-shell-two-singletons-eight-2335/theorem.md). We give a self-contained proof: an invariant squared norm forces a three-coordinate residual into a plane, and a second projection onto a rotating plane handles all frequency collisions without requiring a separation test.

## 1. Singleton planes and scalar squares

A real unit singleton at frequency $p$ has the form
$$
            P=a\cos(p\cdot x)+b\sin(p\cdot x)
$$
for constant orthonormal real vectors $a,b$, by comparing its squared norm to one. Call their span its plane. Two perpendicular singletons from distinct positive shells have orthogonal planes, by comparing the four distinct sums $\pm p\pm p'$ in the product. All complex pairings here are bilinear extensions of the real dot product unless specified otherwise.

A real field on a distinct shell $t$ perpendicular pointwise to $P$ projects onto its plane as $gJP$, where $J$ turns $a$ to $b$ by a quarter turn and $g$ is a real scalar Fourier polynomial. Separating the $P,JP$ coordinates in the Laplace equation for the projection gives
$$
      -\Delta g=(t-|p|^2)g,\qquad p\cdot\nabla g=0.              \tag{1}
$$
In particular the multiplier is zero for a negative shifted shell. We will apply (1) even to fields of nonconstant length.

**Scalar obstruction.** A sum of squares of real scalar fields on pairwise distinct positive shells cannot equal one. If any field is nonzero, choose an occupied frequency $q$ on the largest occupied shell. The coefficient at $2q$ comes only from $q+q$ on that shell by strict convexity of the ball. It is the nonzero square of the scalar coefficient. If every field vanishes the claim is immediate.

Four singleton planes leave a single fixed coordinate. The fifth column, on shell $m$, would have squared length the sum of the squares of the four real multipliers on the distinct shifts $m-s$ and of one real scalar on $m$, with negative shells absent. This is impossible. We assume henceforth that exactly three columns are singletons. The orthogonal complement of their planes is a fixed real three-space $E$.

## 2. A three-coordinate descent

**Lemma.** Let $Y$ be a nonzero real three-vector Fourier polynomial on a torus, with coefficients $Y_q$ satisfying $Y_q\cdot Y_q=0$. Suppose the support of $|Y|^2$ is perpendicular to a direction $u$, while some occupied frequency of $Y$ is not perpendicular to $u$. Set $h=\max_{q\in\operatorname{supp}Y}u\cdot q>0$. Then the only occupied heights are $\pm h$. All top coefficients are proportional to one complex vector, and all bottom coefficients to its conjugate. In particular $Y$ takes values in a fixed real plane, identifiable isometrically with $\mathbb C$ so that its complex coordinate $y$ has just the top layer as support.

*Proof.* Reality gives $Y_{-q}=\overline{Y_q}$ and minimum height $-h$. Order the occupied frequencies by decreasing $u$-height, breaking ties by a second generic linear functional that distinguishes tied points. The resulting lexicographic comparison is translation invariant. Let $a$ be the first frequency and write $c=Y_a$.

Descend through the points $q\ne a$ of **primary height strictly above $-h$**. The coefficient of $|Y|^2$ at $a+q$ vanishes since $u\cdot(a+q)>0$. In any other representation $r+r'=a+q$ except the two orders of $(a,q)$, both $r,r'$ come earlier than $q$: equality with $q$ would give the original pair, and a point later than $q$ would require the other point earlier than $a$. By induction both earlier coefficients are proportional to $c$, so their dot product vanishes. Hence $2c\cdot Y_q=0$. The two isotropic vectors $c,Y_q$ span a totally isotropic subspace in $\mathbb C^3$ and must be proportional: a subspace contained in its bilinear perpendicular has dimension at most one here.

Any interior frequency, including one of height zero, would now put both $Y_q$ and $\overline{Y_q}$ on this same isotropic line, contradicting $Y_q\cdot\overline{Y_q}>0$. This leaves just the two extremal layers. The real and imaginary parts of $c$ are perpendicular with equal positive length; normalize them and choose the sign of the second basis vector so the complex coordinate keeps the top coefficients and annihilates the bottom ones. This proves the lemma. $\square$

For a field $Y$ on a positive shell $t$ with
$$
                     |Y|^2=1-g^2
$$
where $g$ is zero or a real scalar on a strictly smaller positive shell, every $Y_q$ is isotropic. Indeed $q+q$ is the unique representation of $2q$ on the sphere and the right side has support of radius strictly less than $2\sqrt t$. This includes coefficients at height zero.

**Corollary.** A real unit field on one positive shell in dimension at most three is a singleton. Pad with zeros if needed and use the lemma with a generic $u$ having no tied occupied heights; the squared norm is constant.

In our frame, shell 32 must therefore be a singleton: if not, all three singleton planes are on higher shells, so (1) puts $F_{32}$ entirely in $E$, a contradiction.

## 3. One active singleton plane and a forced axis

Order the two nonsingletons as $F_t,F_m$ according to the table. Exactly one singleton shell $s$ in the triple can have a nonzero projection of $F_t$ onto its plane. This means the lattice permits the projection, not that the field has to use every permitted mode.

| Singleton shells | $s$ | $t$ | $m$ |
|---|---:|---:|---:|
| 32, 33, 441 | 441 | 2467 | 2466 |
| 32, 33, 2466 | 2466 | 2467 | 441 |
| 32, 33, 2467 | 32 | 441 | 2466 |
| 32, 441, 2466 | 32 | 33 | 2467 |
| 32, 441, 2467 | 32 | 33 | 2466 |
| 32, 2466, 2467 | 32 | 33 | 441 |

For a positive shift $t-s'$ the forbidden pairs $(s',t)$ in this table are $(32,2467),(33,441),(33,2467)$: no $p'\in S_{s'}$ is perpendicular to any $v\in S_{t-s'}$. See §6 for an exhaustive check.

Fix the singleton $P$ of frequency $p\in S_s$. Write
$$
                  F_t=gJP+Y,\qquad Y\in E,\qquad |Y|^2=1-g^2.
$$
If $g=0$ then the corollary makes $F_t$ a singleton; if $Y=0$ the scalar obstruction applies. Thus both are nonzero. Choose $v$ in the support of $g$, so $v\perp p$ and $|v|^2=t-s$ by (1). The $2v$ coefficient of $g^2$ is $g_v^2\ne0$, hence $|Y|^2$ has some contributing pair of frequencies
$$
              v+b,\quad v-b,\qquad b\in\mathbb Z^3.
$$
Indeed, if the first frequency is $q$ take $b=q-v$, integral because $v$ is. Both frequencies have squared length $t$, so $b\cdot v=0$ and $|b|^2=s$.

In every row **all** frequencies of $g$ are perpendicular to this $b$:

* For $(s,t)=(32,33)$ or $(2466,2467)$ the only possible integral units perpendicular to the given $p$ are $v$ and $-v$.
* For $(s,t)=(32,441)$ or $(441,2467)$ the only points of $S_s$ perpendicular to $v$ are $p$ and $-p$. Thus $b=\pm p$.

These assertions, checked in §6, do not require $b$ to equal $\pm p$ in the first case. The two occupied frequencies $v\pm b$ give heights $\pm s$ along $u=b$, and $|Y|^2$ is invariant in that direction. The lemma now applies with $h=s$: $Y$ lies in a fixed plane $L\subset E$ with complex coordinate $y$ supported on the height-$s$ layer. In particular $b+v$ and, by reality, $b-v$ both occur there.

Put $\gamma=e_{-b}y$. Every frequency $q$ of $\gamma$ has $q\cdot b=0$ and $|q|^2=t-s$, by subtracting $b$ from a height-$s$ mode on shell $t$. The three-vector
$$
                      V=(\Re\gamma,\Im\gamma,g)
$$
is a real **unit** field on shell $t-s$ and hence a singleton by §2. Because $g_v\ne0$ and both $b\pm v$ occur in $y$, each of $\gamma$ and $g$ has exactly the two frequencies $\pm v$ with both coefficients nonzero.

## 4. A signed-frequency transfer without separation assumptions

Write $z$ for the complex coordinate of the projection of $F_m$ onto $L$, $K$ for its real scalar on the **fixed axis** $E\ominus L$, and $H$ for its multiplier on the plane of $P$. Let $Z=e_{-b}z$. A star means complex conjugation of values, which reverses frequencies and conjugates coefficients. Orthogonality to $F_t$ says
$$
                \gamma^* Z+\gamma Z^*+2gH=0.                  \tag{2}
$$
The other singleton planes and $K$ do not enter this equation. By (1) and the support of $z$, frequencies $q$ of $Z,Z^*,H$ satisfy respectively
$$
              |q+b|^2=m,\qquad |q-b|^2=m,\qquad |q|^2=m-s.
$$

**Transfer lemma.** All three supports are contained in
$$
                 \{q:q\cdot b=0,\quad |q|^2=m-s\}.
$$

*Proof.* Fix the orthogonal projection $l$ of a frequency onto $v^\perp$. Group terms with this projection, writing their frequencies as $l+\alpha v$. We use the same signed projection $l$ for all three summands: in $Z^*$ it corresponds to conjugating the $-l$ group of $Z$. Since $b\cdot v=0$, every term of a given nonempty group of $Z,Z^*,H$ has the same absolute longitudinal degree $|\alpha|$ within that factor. Its square times $|v|^2$ is respectively
$$
             m-s-|l|^2-2b\cdot l,\quad
             m-s-|l|^2+2b\cdot l,\quad
             m-s-|l|^2.
$$
The multipliers $\gamma^*,\gamma,2g$ preserve $l$ and increase the maximum absolute longitudinal degree of each nonempty group by exactly one. Both multiplier coefficients at $\pm v$ are nonzero. An occupied endpoint of maximum absolute degree contributes a unique term one step farther outward, including when the starting degree is zero. This reasoning does not require integral $\alpha$.

If $b\cdot l\ne0$, the displayed three values are pairwise distinct. Among any nonempty groups a unique largest degree after multiplication would remain uncanceled in (2). Hence all such groups vanish. When $b\cdot l=0$ we make no separation claim: the sphere equations alone give the stated support, with every collision allowed. $\square$

## 5. The second plane projection

The vector $W=(\Re Z,\Im Z,H)$ lies on shell $m-s$ by the transfer lemma and is perpendicular to $V$ by (2). If $m<s$ it vanishes. Otherwise $m-s>0$ is different from $t-s$. Apply (1) in this new three-space to the singleton $V$ of frequency $v$. The projection of $W$ onto the plane of $V$ has real multiplier $f$ on shell
$$
                         (m-s)-(t-s)=m-t.
$$
The remaining fixed coordinate $R$, perpendicular to the plane of $V$ in this three-space, lies on shell $m-s$. These are not the earlier coordinate $K$ on shell $m$. Use $f=R=0$ if $W=0$. Thus
$$
             |z|^2+H^2=|Z|^2+H^2=|W|^2=f^2+R^2.
$$

For the other two singleton shells $s',s''$, let $H',H''$ be the multipliers of $F_m$. We obtain
$$
                  1=|F_m|^2=K^2+R^2+f^2+(H')^2+(H'')^2.
$$
The respective shells $m,m-s,m-t,m-s',m-s''$ are pairwise distinct and nonzero because $s,t,s',s''$ are four different positive shells other than $m$. Negative-shell terms vanish. This contradicts the scalar obstruction and finishes the theorem. $\square$

## 6. Integer checks

The only lattice checks needed are (1) which singleton shifts are possible, and (2) which forced axes work in §3. The [checker](verify.py) lists $S_n$ by enumerating $0\le i\le j\le k$ with $3i^2\le n$, $2j^2\le n-i^2$ and $k^2=n-i^2-j^2$ tested by integer square root. It restores every permutation and sign, deduplicating repeated coordinates and zeros. Negative shells are empty. For each permitted $(p,v)$ it lists **every** $b\in S_s$ perpendicular to $v$, and tests that every permitted frequency of the multiplier is perpendicular to $b$.

| $(s,t)$ | Signed $(p,v)$ | Signed $(p,v,b)$ |
|---|---:|---:|
| (32,33) | 24 | 96 |
| (32,441) | 48 | 96 |
| (441,2467) | 144 | 288 |
| (2466,2467) | 48 | 384 |

Run from this directory with Python 3.9+ using the standard library, assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The [expected output](replay.txt) includes the signed shift counts and the five scalar shells in each row (listed there as $m$, then $m-a$ for singleton shells $a$ in increasing order, then $m-t$). This is an exact lattice calculation, not a formal verification of the analytic proof. No external review or priority claim is made.
