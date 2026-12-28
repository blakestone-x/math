# A quadratic Mahler threshold from characters of the digit groups

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Adaptive digits](adaptive-digits.md) · [Rotation spaces](rotation-spaces.md) · [Dilate height](dilate-height.md) · [Checks](check_digit_characters.py) · [Output](digit-characters-results.txt)

## 1. Claim

Let $A\subset\mathbb C$ have $a$ elements, $\lambda\in\mathbb C^\times$, $K\ge1$, and $k=\log(2K)$. We propose that for a sufficiently large absolute $C$,
$$
       |A+\lambda A|\le K a,\qquad \log a\ge C k^2
        \quad\Longrightarrow\quad
       \lambda\text{ algebraic},\qquad
       [\mathbb Q(\lambda):\mathbb Q]+\log M(\lambda)\ll k .               \tag{1}
$$
Here $M$ is Mahler measure, with the convention of [Adaptive digits](adaptive-digits.md) (AD), and $h$ denotes absolute logarithmic height. More precisely, for uniform $X$ on $A$ there is a rational subspace $W\subset\mathbb C$ with
$$
            H(X\bmod W)\ll k^2,\qquad
            (\dim_{\mathbb Q} W)(1+h(\lambda))\ll k.                       \tag{2}
$$
Consequently one may take **$L\ge C_\delta k^2$** in both height applications of AD §§1,6 to the pinned-distance list experiments. Here in the applications $k=\log(2m)$ for list length $m$, $L=\log(2n)$ for $n$ sites, and the same smallness requirement on the normalized sum of pinned distances remains in force.

The power two in (1) cannot be replaced by a smaller fixed power. For positive transcendental $\lambda$ take
$$
                  A=\left\{\sum_{i=0}^{r-1} a_i\lambda^i:
                                         a_i\in[0,2^r)_{\mathbb Z}\right\}.
$$
Then $a=2^{r^2}$ and $|A+\lambda A|=2^{2r}(2^{r+1}-1)^{r-1}\le 2^{2r}a$. This demonstrates the scale obstruction without optimizing constants. One may also take a positive integer $\lambda>2^{r+1}$ as large as desired for each $r$. The same counts hold by unique digit expansion, this time with a scalar of arbitrarily large Mahler measure.

### Where the logarithm went

Use the short monic polynomial $P$ of AD §4, of degree $t$ comparable to $\log(2+k)$, with a slight change of choices specified in §5. At the finite places where $T=P(\lambda)$ contracts, $\lambda$ acts as a **unit**. At one step of AD §3 the new digits lie in a finite group $G=H/TH$. Multiplication by $\lambda$ induces an automorphism $L$ of $G$ satisfying $P(L)=0$. The full next block has entropy $O(tk)$. We want to charge it against the increase of the doubling and dilate entropies, with factor only $O(k)$.

At cost at least a small constant times $t$ this is immediate. For smaller cost, we find a proper $L$-invariant subgroup modulo which the entropy is only $O(t^2)$. We do this by lifting a set of almost constant characters to real coordinates. A rational $L$-invariant space there would need at least $t$ dimensions by irreducibility, while the small entropy cost would give fewer than $t$ dimensions. The character lift therefore carries little entropy. Sections 2–4 prove this local statement. Section 5 uses it at each refinement, retaining the rank information in (2).

## 2. Preparations on entropic distance

Use $d(U,V)$ for the entropic Ruzsa distance of AD §2. We use its triangle inequality, [Green–Manners–Tao, *Sumsets and entropy revisited*, Proposition 1.2](https://arxiv.org/abs/2306.13403) (GMT), and the near-subgroup argument of AD §2 based on GMT Proposition 1.3. The variables below have finite support. We will use that $d$ decreases under a homomorphism: given the two individual images, the difference of independent variables has conditional entropy at least that of either variable given its own image. Condition on those two images instead of just their difference, then apply the entropy chain rule.

Suppose an automorphism $L$ acts on an abelian group and $U$ is a law with
$$
                              d(U,LU)\le e .
$$
There is a nonempty finite set $C$ with uniform law $U_C$ satisfying
$$
 \begin{aligned}
         d(U,U_C)&\ll 1+e,\\
         |C-C|,\quad |C-LC|,\quad |C+LC|&\le\exp(O(1+e))|C| .             \tag{3}
 \end{aligned}
$$
Indeed $d(U,U)\le2e$ by the triangle inequality, so apply GMT Proposition 1.2 with its parameter four to two copies of the law of $U$. This gives the proximity and difference bound. By the triangle inequality $d(U_C,L U_C)\ll1+e$. The difference law of independent uniform inputs from $C,LC$ therefore has entropy at most $\log|C|+O(1+e)$. Its largest atom is at least the exponential of minus this bound, giving a translate of $LC$ meeting $C$ in at least $|C|\exp(-O(1+e))$ elements. Ruzsa's triangle inequality through the intersection gives the bound on $|C-LC|$. Use the triangle inequality once more and the small sumset of $C$ by Plünnecke–Ruzsa to obtain the plus sign.

### A dimension obstruction

Suppose $L$ is an invertible real linear map on $\mathbb R^u$ annihilated by a polynomial irreducible over $\mathbb Q$ of degree $t$. For a finite law $U$ there,
$$
      d(U,LU)\le e,\qquad C_2(1+e)<t
               \quad\Longrightarrow\quad H(U)\le C_2(1+e)^2                \tag{4}
$$
for a sufficiently large absolute constant $C_2$. Indeed use (3), so $|H(U)-\log|C||\ll1+e$. If $\log|C|$ is larger than a sufficiently large multiple of $(1+e)^2$, the proof of [Rotation spaces §2](rotation-spaces.md) (RS) gives a nonzero rational subspace $V$ of dimension $O(1+e)$ with $LV=V$. To recall the argument, maximize
$$
                      H(U_C\mid U_C\bmod V)-s\dim_{\mathbb Q} V
$$
taking the largest maximizing subspace. By the Manners theorem as used in RS (7) the dimension is positive and $O(1+e)$ on an interval of length $\gg\log|C|/(1+e)$. By RS (5) applied to $C,LC$ and (3) the two maximizing spaces agree there except on a set of length $O(1+e)$. The second space is $L$ times the first. All these steps use only rational vector spaces, an invertible rational-linear transformation and a finite support. The same lattice embedding as in RS works in $\mathbb R^u$ by taking a rational basis of the span of that support. But any nonzero vector in $V$ has its first $t$ iterates rationally independent by the irreducible annihilating polynomial, a contradiction for the stated choice of constants.

## 3. An invariant quotient of low entropy

In §§3–4 take $k$ sufficiently large and
$$
               t\to\infty,\qquad t\le C_3\log(2+k)
$$
with $C_3$ a fixed absolute constant. More precisely all assertions hold once $t$ and $k$ exceed suitable fixed thresholds. Let $G$ be a finite abelian group of size at least $\exp(2tk)$ and $L$ an automorphism annihilated by a monic integral polynomial
$$
                    P(Z)=Z^t+\sum_{j<t} c_j Z^j
$$
irreducible over $\mathbb Q$, with $|c_j|\le3$. Suppose $U$ is a law on $G$ with
$$
                        H(U)\le tk,\qquad e=d(U,LU)\le c_4 t
$$
for sufficiently small absolute $c_4>0$ depending only on $C_3$. We claim there is an $L$-invariant subgroup $D\le G$ with
$$
                     \log[G:D]\ge t^3,\qquad H(U\bmod D)\ll t^2.          \tag{5}
$$
The gap between the two entropies lets us make one further refinement in §4.

### Many characters that are almost constant

Take $C$ from (3) and translate it to contain zero. This changes neither the entropic distances nor the cardinality bounds. Put $S=C-C$. We have
$$
                     2S\subseteq S+E,\qquad LS\subseteq S+E
$$
for some set $E$ containing zero, with $|E|\le\exp(O(1+e))$. Indeed $2S$ is covered by translates of $S$ by taking a maximal disjoint family of translates of $C$ and using the bound on $|2S+C|$ from Plünnecke–Ruzsa. Similarly $LC$ is covered by that many translates of $S$ by (3), so $LS$ is covered by translates of $2S$.

For any integer $n\ge1$ it follows that
$$
 \log\left| n\left(C+LC+\cdots+L^{t-1}C\right)\right|
        \le\log |C|+C_5 \exp(C_5(1+e))t\log(2nt).                        \tag{6}
$$
Here $nD$ denotes the Minkowski sum of $n$ copies. Iterate the two coverings to get $lS\subseteq S+(l-1)E$ and $L^iS\subseteq S+\sum_{j<i}L^j E$. Thus the set in (6) lies in $S+nt E+\sum_{j<t}nt L^j E$. Use $|l E|\le(l+1)^{|E|}$ and $|S|\le\exp(O(1+e))|C|$. In particular the cost grows only linearly in the number of different iterates apart from the logarithm.

Let $\phi(\chi)=\mathbb E_{x\in C}\chi(x)$ for characters $\chi$ of $G$ and put $\eta=t^{-20}$. Call $\chi$ good if
$$
                   |\phi(\chi\circ L^j)|\ge1-\eta
                               \qquad(0\le j<t).
$$
Choose $n=\lceil t^{30}\exp(2C_5(1+e))\rceil$, enlarging $C_5$ if needed, and call the second term on the right of (6) $B_0$. For sufficiently large $t,k$,
$$
                   2\eta(n-1)\ge B_0+\log2,\qquad B_0\le k^{1/2}.
$$
Indeed $\log(2nt)=O_{C_5}(t)$, and we choose $c_4$ small enough that $C_5 c_4 C_3<1/4$.

Take a sum of independent uniform variables, $n$ from each of $C,LC,\ldots,L^{t-1}C$. Its collision probability is at least the reciprocal support size. By Parseval,
$$
           \sum_\chi\prod_{j<t}|\phi(\chi\circ L^j)|^{2n}
                           \ge (|G|/|C|)\exp(-B_0).
$$
The contribution of characters that are not good is at most $e^{-2\eta(n-1)}\sum_\chi|\phi(\chi)|^2=e^{-2\eta(n-1)}|G|/|C|$, reserving two copies at $j=0$. Hence at least $|G|\exp(-B_0)/(2|C|)$ characters are good. As $\log |C|\le tk+O(1+e)$, this exceeds $\exp(t^3)$.

Select at most $\lceil t^3/\log 2\rceil+1$ good characters generating a subgroup of the dual of order at least $\exp(t^3)$. Indeed adjoin one outside the subgroup so far while its order is smaller, at least doubling its order. Use **all** the selected characters and their first $t$ iterates, counting $0\le j<t$, as coordinates of a homomorphism
$$
                \Phi:G\longrightarrow(\mathbb R/\mathbb Z)^u,\qquad
                          u=O(t^4).
$$
Here each complex character is written as the exponential of $2\pi i$ times its coordinate. By character orthogonality $D=\ker\Phi$ has index at least $\exp(t^3)$. Moreover
$$
                             \Phi L=M\Phi,
$$
where $M$ acts in each block by $(x_0,\ldots,x_{t-1})\mapsto(x_1,\ldots,x_{t-1},-\sum c_j x_j)$. Thus $LD=D$ by finiteness. The same integral matrix acts invertibly on $\mathbb R^u$ and satisfies $P(M)=0$.

### Lifting to real coordinates

For independent uniform $x,x'$ on $C$, every coordinate character $\psi$ gives
$\mathbb E|\psi(x-x')-1|^2\le4\eta$. The phase distance to zero is at most $|\psi-1|/4$. By a union bound we can fix $x'$ so that the lift $Y$ of $\Phi(x-x')$ to $[-1/2,1/2)^u$ satisfies
$$
                    \Pr(\|Y\|_\infty> t^{-3})\ll t^4 t^6\eta=t^{-10}.
$$
For two independent copies $Y_1,Y_2$, reduction of $Y_1-MY_2$ modulo one is the image of the corresponding difference $x_1-Lx_2$ up to a fixed translate. Its integer parts relative to the same centered cube are all zero when both inputs meet the preceding bound, since $1+3t$ bounds the row sums of the two-block map. Always there are at most $(O(t))^u$ possible integer vectors. Their entropy is at most $\log 2+O(t^{-10}u\log(2t))=O(1)$ by first revealing the exceptional event. Hence by the entropy chain rule and projection,
$$
                d(Y,MY)\le d(U_C,L U_C)+O(1)\ll 1+e .
$$
Taking $c_4$ smaller if necessary, (4) implies $H(U_C\bmod D)=H(Y)\ll(1+e)^2$. By (3) and contraction of entropic distance under projection, $H(U\bmod D)\le H(U_C\bmod D)+O(1+e)$. This proves (5).

## 4. The conditional digit lemma

Keep $G,L,P,t,k$ as in §3. As in AD §2 take a family of laws $U_i$ on $G$ with weights $p_i$ summing to one. For an $L$-invariant subgroup $D$ let $V_i=U_i\bmod D$, with the same letter $L$ for the induced automorphism. Put
$$
 \begin{aligned}
 h_D&=\sum_i p_i H(V_i),\qquad \delta_D=\sum_{i,j}p_i p_j d(V_i,V_j),\\
 \gamma_D&=\delta_D+\sum_{i,j}p_i p_j d(V_i,LV_j).
 \end{aligned}
$$
Subscript zero refers to the trivial subgroup. We claim
$$
  h_0\le tk/2\quad\Longrightarrow\quad
  \text{some proper } L\text{-invariant subgroup }D'<G
           \text{ has }\quad h_{D'}\ll k\gamma_{D'}.                      \tag{7}
$$

If $\gamma_0\ge c_4t/3$, take $D'=0$. Otherwise choose a row $i_*$ with $\sum_i p_i d(U_{i_*},U_i)\le\delta_0$. The triangle inequality through $U_i,LU_j$, averaged over $i,j$, gives $d(U_{i_*},LU_{i_*})\le3\gamma_0$. Also $H(U_{i_*})\le h_0+2\delta_0\le tk$. Apply (5) to $U_{i_*}$ and use contraction under projection to see that the resulting $D$ satisfies
$$
        h_D\le H(U_{i_*}\bmod D)+2\delta_0\ll t^2,\qquad
        \log[G:D]\ge t^3.
$$
If $\gamma_D$ exceeds a sufficiently small fixed positive constant, take $D'=D$, using $t^2\ll k$.

Otherwise apply AD (4) to the family on $G/D$. It gives a subgroup $J$ with uniform law $U_J$ at mean distance at most $25\delta_D$ from $V_i$. This is a proper subgroup since $\log|J|\le h_D+50\delta_D<t^3$ for large $t$. It is also $L$-invariant. Indeed
$$
           \log[J:J\cap LJ]=d(U_J,LU_J)\le 50\delta_D+\gamma_D<\log2
$$
by the triangle inequality through $V_i,LV_j$. Take $D'$ the preimage of $J$. Then $h_{D'}\le50\delta_D\le(\log2)/4$ for our choice of small constant. The final small-entropy observation of AD §2 gives $h_{D'}\ll\delta_{D'}$, proving (7) in terms of the **actual** quotient used.

## 5. A filtration stable under the original scalar

Return to §1. We may take $k$ sufficiently large, since bounded $k$ is covered by AD (1) and (1a) with a larger constant. As in AD §5, RS gives algebraicity and $d=[F:\mathbb Q]\ll k$ for $F=\mathbb Q(\lambda)$ using only $\log a\ge Ck^2$. Also $|A-A|,|A-\lambda A|\le a\exp(O(k))$ by Ruzsa's triangle inequality and the small doubling bound there.

Take a prime $t$ between $8\log_2(2+k)$ and $16\log_2(2+k)$. We require a monic integral polynomial $P$ irreducible over $\mathbb Q$ of degree $t$ with constant term one and coefficients of absolute value at most three, satisfying
$$
         T=P(\lambda)\ne0,\qquad
         \sum_{j=1}^d\log|P(\lambda_j)|\ge
                 t\sum_{j=1}^d\log^+|\lambda_j|-O(td).                     \tag{8}
$$
Follow AD §4, omitting the requirement that $T$ generate $F$. There are more than $d$ monic irreducible reductions of degree $t$ modulo two. Each has constant term one, and we keep this term exactly one in the lifts, allowing increments of two only in degrees $1,\dots,t-1$. The resultant exclusion AD (8) removes at most $d$ reductions. The antichain estimate AD (9) on the remaining $t-1$ independent steps still holds, since at least $(t-1)/2$ steps can be taken in one projection. The estimates for small and large arguments still hold as well. Averaging gives (8), with irreducibility by reduction.

At every finite place $\mathfrak p$ of $F$ with $v_{\mathfrak p}(T)>0$, $\lambda$ is a unit. Indeed if its order were positive the constant term of $P$ would dominate, and if negative the leading term would dominate. Write
$$
                 b_F(T)=\sum_{v_{\mathfrak p}(T)>0}
                                      v_{\mathfrak p}(T)\log N\mathfrak p.
$$
We claim that an $F$-linear subspace $V$ of the $F$-span of $A$ satisfies
$$
                    H(X\bmod V)\ll k^2,\qquad
                    (\dim_F V)b_F(T)\ll tk .                              \tag{9}
$$
For $b_F(T)=0$ take the full space. Otherwise identify the span with $F^r$ and embed it diagonally in $\mathcal R=\prod_{v_{\mathfrak p}(T)>0}F_{\mathfrak p}^r$ as in AD §3.

### Refinement and change of dimension

Start with one class on $A$ induced by a product of large balls containing $A$, stable under $\lambda$ and its inverse. At each stage reset the current subgroup to
$$
            H=\overline{\mathbb Z[\lambda]\langle x-y:
                    x,y\in A\text{ in a common class}\rangle},
$$
the closure of the module generated by the indicated differences. This is contained in the previous subgroup by its stability and closedness. It gives the same partition of $A$ since all differences within classes remain.

Let $V$ be the $F$-span of those differences and put $s=\dim_F V$. Write $V_{\rm loc}$ for the product of the corresponding local spans. Then $H$ is compact, being closed in the starting balls, and open in $V_{\rm loc}$. Indeed take $s$ of the indicated differences forming a basis and use the power-basis and Chinese remainder argument of AD §3 with $\lambda$ in place of its generator $T$. The use of the original generator $\lambda$ here allows us to work over all of $F$ in (9). Since $\lambda H\subseteq H$ and multiplication by $\lambda$ preserves Haar measure in $V_{\rm loc}$, we have $\lambda H=H$. Also $TH\subseteq H$ and
$$
                    G=H/TH,\qquad \log |G|=s b_F(T).
$$
The automorphism $L$ given by $\lambda$ on $G$ satisfies $P(L)=0$.

By AD (11) we have $|A+TA|\le a\exp(t k'/2)$ with $k'=C_7 k$ for an absolute constant $C_7$ large enough. Stop if $s b_F(T)<2tk'$. Otherwise take $U_i$ to be the conditional digit laws in $G$ given the cosets of $H$, exactly as in AD §3. By AD (6),
$$
               h_0=H(X\bmod TH)-H(X\bmod H)\le t k'/2 .
$$
Let $Y$ be an independent copy of $X$. This entropy argument still applies when $H$ is open only in a subspace. Indeed the sum of independent copies $X+TY$ modulo $TH$ has entropy at least $H(X\bmod TH)$ by conditioning on $Y$. The remaining entropy is at least $H(Y\mid Y\bmod H)$ by conditioning additionally on $X$, since multiplication by $T$ on $\mathcal R$ is invertible.

Apply (7) with $k'$ replacing $k$. For $H'$ the preimage of $D'$ in $H$, we have $\lambda H'=H'$ and $H'$ is closed. Replacing $H$ by $H'$ strictly refines the partition of $A$. Indeed if no class split then $H'$ would contain all differences generating $H$, hence their closed $\mathbb Z[\lambda]$-span, contradicting properness. Thus we can repeat the reset and refinement only finitely often.

### Total cost

For an additive subgroup $J$ considered above use the notation $Z_J=Z\bmod J$ and put
$$
           E(J)=H((X-Y)_J)+H((X-\lambda Y)_J)-2H(X_J).
$$
We have $0\le E(J)\ll k$. For the lower bound condition on $Y$. For the upper bound, as in AD §3, the remaining entropy of each difference given its image is at least $H(X\mid X_J)$ by conditioning also on $Y$. Now use the two difference set bounds at the start of §5.

Each refinement has
$$
            H(X_{H'})-H(X_H)=h_{D'},\qquad E(H')-E(H)\ge\gamma_{D'}.
$$
Indeed condition the additional digits of each difference on the two input cosets modulo $H$. Their laws become differences of independent $V_i,V_j$ or $V_i,LV_j$ up to fixed translates, now with the quotient $D'$ in the notation of §4. The reset preserves the entropy of the partition on $A$ and cannot decrease either projected difference entropy. Summing gives $\sum\gamma_{D'}\ll k$, hence total partition entropy $O(k^2)$ by (7). At stopping, $V$ contains every difference within each class, proving (9).

## 6. Conclusion

Write $b$ for the positive leading coefficient of the primitive minimal polynomial of $\lambda$. Intersect the space from (9) with the one given by AD (5a) for $\lambda^{-1}$ with $B,J=O(k)$. As in AD §5 the resulting $F$-space $V_0$, with $s_0=\dim_F V_0$, satisfies
$$
        H(X\bmod V_0)\ll k^2,\qquad s_0\log b\ll k,\qquad
                                          s_0 b_F(T)\ll tk.
$$
For $C$ sufficiently large, $s_0\ge1$. Use (8) and $\log|N_{F/\mathbb Q}(T)|\le b_F(T)$ to obtain
$$
                   s_0\log M(\lambda)\ll k+s_0 d.
$$
This proves (1). The left side equals $(\dim_{\mathbb Q}V_0)h(\lambda)$. Intersect once more with the rational subspace from the end of AD §5, of dimension $O(k)$ and quotient entropy $O(k^2)$, to get (2) by scaling the inequality by the ratio of rational dimensions.

For the two list applications repeat AD §6 with (2) in place of AD (1a). This is why we retained the dimension factor in the height bound throughout. The argument requires the same fixed positive hit threshold as there.

The [finite checks](check_digit_characters.py) and [saved output](digit-characters-results.txt) illustrate the character lift and the entropy accounting including a change of dimension. They do not certify the asymptotic proof. A remaining question is whether the common height bound for the sites can be propagated to a larger set without accumulating individual denominators. Neither height argument gives the required list hits in general, and [Erdős 604](https://www.erdosproblems.com/604) remains open.
