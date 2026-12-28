# Small sums with a dilate control the full Mahler measure

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation spaces](rotation-spaces.md) · [Effective lines](effective-lines.md) · [Checks](check_dilate_height.py) · [Output](dilate-height-results.txt)

## 1. A uniform inverse estimate

Let $A\subset\mathbb C$ have $a$ elements, $K\ge1$, $k=\log(2K)$, and $\lambda\in\mathbb C^\times$. We propose the implication
$$
        |A+\lambda A|\le Ka,\qquad \log a\ge C k^3
           \quad\Longrightarrow\quad
        \lambda\text{ algebraic},\qquad M(\lambda)\le C' K^{C'} .          \tag{1}
$$
Here $C,C'$ are absolute. Write $f(T)=b\prod_{j=1}^d(T-\lambda_j)$ for the primitive integral minimal polynomial with positive leading coefficient. The Mahler measure and absolute logarithmic height are
$$
           M(\lambda)=b\prod_{j=1}^d\max(1,|\lambda_j|),\qquad
           h(\lambda)=d^{-1}\log M(\lambda).
$$
Set $M(\lambda)=\infty$ for transcendental $\lambda$. Thus (1) bounds the sum of positive logarithms over all conjugates together with the log of the leading coefficient, even for growing degree. In §4 we use it to recover arithmetic information from a short list of rotations at **arbitrary** planar sites. No heights or algebraicity are assumed there.

Write $S_r=rA-rA$ using iterated addition, with $r\ge1$ integral. In fact if $|A+\lambda A|\le Ka$ and $S_r$ contains a progression of length $N$ with nonzero step, then
$$
                         \min(N,M(\lambda))\le 12 K^{O(r)} .               \tag{2}
$$
The choice of $C$ in (1) ensures the progression from [Dyadic sampler](dyadic-sampler.md) is long enough.

## 2. A bound on every fiber of polynomial evaluation

Let $Y_0,\ldots,Y_{t-1}$ be independent uniform digits from $0,\ldots,N-1$. For Shannon entropy in natural units we have
$$
          H\left(\sum_{j<t}Y_j\lambda^j\right)
                    \ge t\log\left(\frac{\min(N,M(\lambda))}{12}\right). \tag{3}
$$
This is immediate by injectivity when $\lambda$ is transcendental or $t\le d$. Otherwise take one nonempty fiber of evaluation at $\lambda$. Fix a digit polynomial $P_0$ in it. Each other member $P$ has
$$
                       P-P_0=fQ,\qquad Q\in\mathbb Z[T],\quad \deg Q<t-d
$$
by Gauss's lemma. Include $Q=0$ for $P_0$.

Form a real polynomial $g$ by leaving every factor $T-\lambda_j$ with $|\lambda_j|\ge1$ unchanged and replacing each other factor by $1-\overline{\lambda_j}T$, keeping the multiplier $b$. The replacement respects conjugate pairs. On the unit circle $|g|=|f|$, while $|g(0)|=M(\lambda)$. For the vector of the first $t$ coefficients of $gQ$, padded with zeros, Parseval gives
$$
                   \|gQ\|_2=\|fQ\|_2=\|P-P_0\|_2\le N\sqrt t .             \tag{4}
$$
For two different quotients the first nonzero coefficient of their difference is an integer of modulus at least one. At that index the two vectors $gQ$ therefore differ by at least $M=M(\lambda)$.

Put a cube of side $M$ around each vector in $\mathbb R^t$. Their interiors are disjoint and all lie in the Euclidean ball of radius $(N+M/2)\sqrt t$. The volume of a ball of radius $R\sqrt t$ is at most $(\sqrt{2\pi e}\,R)^t$, by integrating $\exp(-\|x\|^2/(2R^2))$. Hence the number of members of the fiber is at most
$$
             \big(\sqrt{2\pi e}\,(N/M+1/2)\big)^t
                       \le \big(12\max(1,N/M)\big)^t .
$$
Divide by $N^t$ to bound every atom and use $H\ge-\log(\text{largest atom})$. This proves (3). Using the original polynomial in the cube separation would charge only its constant term. Reflecting the roots inside the disk gives the whole measure at exactly the same Euclidean cost.

## 3. Entropy along a chain of powers

Suppose $|A+\lambda A|\le Ka$. The Ruzsa triangle inequality gives $|A-A|\le K^2 a$ by inserting $-\lambda A$. Thus $|lA-l'A|\le K^{2(l+l')}a$ by [Plünnecke–Ruzsa](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec_full.pdf) with summand $-A$. Also $\lambda A$ is covered by at most $K$ translates of $A-A$, using a maximal disjoint family of translates of $A$ by elements of $\lambda A$. So every signed sum of $s$ sets chosen from $A,\lambda A$ has size at most $K^{5s}a$.

Let $U$ be uniform on a progression of length $N$ in $S_r$, and $X$ independent uniform on $A$. Take independent copies $Z_j=X_j+U_j$ of $Z=X+U$. We have
$$
 H(Z)\ge\log a,\quad H(Z)\le\log a+O(r\log K),\quad
 H(Z_0+\lambda Z_1)\le\log a+O(r\log K).
$$
In the telescoping estimate below, for independent $V,W,T$ we use
$$
                  H(V+W+T)-H(V+W)\le H(W+T)-H(W).
$$
Indeed the sides are the mutual informations of $T$ with $V+W+T$ and with $W+T$, respectively. Adding independent $V$ can only decrease this information. With $W=\lambda^{j-1}Z_{j-1}$, $T=\lambda^j Z_j$ and $V$ the earlier sum, invertible scaling gives
$$
 H\left(\sum_{j<t}\lambda^j Z_j\right)
       \le H(Z)+(t-1)\big(H(Z_0+\lambda Z_1)-H(Z)\big)
       \le \log a+O(tr\log K).
$$
Condition on all the $X_j$. The remaining sum is a translate of a nonzero scalar times the sum in (3), so (3) is a lower bound on this same entropy. Divide by $t$ and let $t$ grow to prove (2).

By [Dyadic sampler (1)](dyadic-sampler.md), using $|A+A|\le K^4 a$, we have a proper symmetric progression in $S_4$ of rank $O(k^2)$ and size at least $a\exp(-O(k^2\log(2+k)))$. Only its progression theorem is used here. For $\log a\ge Ck^3$ the size is at least $\sqrt a$, and some one-dimensional side has length at least $\exp(c\log a/k^2)$ for an absolute $c>0$. Choose $C$ so this exceeds the right side of (2) with $r=4$. This proves (1).

### Simultaneous directions

Suppose $S_4$ contains
$$
               v_0+\sum_{i=1}^b [0,N-1]_{\mathbb Z}\,v_i
$$
with $v_1,\ldots,v_b$ independent over $\mathbb Q(\lambda)$. Use independent uniform digits in all $b$ positions of $U$. In the conditional lower bound above we can add the $b$ entropies in (3), by this independence of the directions. The upper bound stays the same because the **whole box** lies in $S_4$. Consequently
$$
                     b\log(\min(N,M(\lambda))/12)\ll\log K .              \tag{5}
$$
More generally if the span of the available directions over $\mathbb Q$ has dimension $r_0\ge1$, take $\log N\ge C_0 k$ for a sufficiently large absolute constant. One direction first gives algebraicity and $M(\lambda)<N$ by (2). There are at least $r_0/d$ independent directions over $\mathbb Q(\lambda)$ since this field has degree $d$. We obtain
$$
                            h(\lambda)\le\frac{\log 12}{d}
                                          +O(k/r_0).                     \tag{6}
$$
The box can have more directions than its rational dimension. The estimate uses only a subset of its axes.

## 4. Rotations from a short list

Use the notation of [Rotation spaces §§1–5](rotation-spaces.md) (RS). Let $P$ consist of $n$ distinct sites in the complex plane, $D_x$ the number of distinct positive distances at $x$, and put
$$
          L=\log(2n),\quad \rho=n^{-2}\sum_x D_x,\quad
          B=\{x:D_x\le n/10\},\qquad J=1+\log n/\log(1/\rho).
$$
Normalize by $w_a=(a-p)/(q-p)$ with any distinct $p,q\in B$. Write
$$
         K_B=\mathbb Q(w_a,\overline{w_a}:a\in B),\qquad D=[K_B:\mathbb Q].
$$
Draw $x,y$ uniformly distinct in $P$, then $z$ uniformly from the sites on the circle about $x$ through $y$. With a single list of $m\ge1$ rotations, let a hit mean that $u=(z-x)/(y-x)$ belongs to the list. In the rest of the note put $k=\log(2m)$.

**Claim.** For fixed $0<\delta<1$, suppose $\rho\le c_\delta$ and $L\ge C_\delta k^3$ for suitably chosen constants. If the hit probability is at least $\delta$, then
$$
                D\ll_\delta k,\qquad
                \max_{a\in B} D h(w_a)\ll_\delta k J^2 .                  \tag{7}
$$
In fact except for a set of draws of probability below $\delta/2$, every hit has
$$
                               D h(u)\ll_\delta k .                       \tag{8}
$$
Thus for most hits inside $B$ we bound the log Mahler measure even when the rotation generates the entire field. The possible saving of a factor $D$ over an individual height bound comes from (5). See [Consecutive heights](consecutive-heights.md) for a rule where there need be only one successful partner per arm.

The degree bound in (7) follows from RS (1), since $k\le c'_\delta\sqrt L$ here. Take $K=C_1(\delta)m$ with a sufficiently large constant and apply RS §3 through (9), before choosing the subspaces. We may discard a set of hits of probability at most $\delta/10$, counting $z=y$ and the discarded combinations. Denote the piece containing $a$ by $A_a$ whenever it exists. We will use the following two properties of the remaining hits.

* Each piece $A$ has size at least $n/(4K)$ and $|A-A|\le n\exp(O_\delta(k))$.
* Writing $r(u)=u/(1-u)$, we have $|A_x+r(u)A_y|\le n\exp(O_\delta(k))$.

In particular if $u,u'$ represent two remaining hits at the **same ordered arm** $x,y$, then with $\lambda=r(u)/r(u')$ we have
$$
                    |A_y+\lambda A_y|\le |A_y|\exp(O_\delta(k)).          \tag{9}
$$
Indeed insert $-A_x$ by the Ruzsa triangle inequality to bound $|r(u)A_y-r(u')A_y|$, then insert a copy of $A_y$ after scaling and use its small sumset. The estimate includes either ordering of the two partners.

### Many long axes in the relevant pieces

For each piece $A$ take the progression $P_A\subset 4A-4A$ of §3, with rank $O_\delta(k^2)$ and log size at least $\log n-O_\delta(k^2\log(2+k))$. This uses small doubling of each piece. Keep the axes of length at least $N=\lceil\exp(C_2(\delta)k)\rceil$, for a constant large enough to use (6) with (9), fixing all other digits at zero. Call the resulting box $P'_A$ and the rational span of its directions $W_A$. Properness gives
$$
                       \log |P'_A|\ge\log n-O_\delta(k^3).
$$
Choosing one representative of each coset of $W_A$ occupied by $A$ gives disjoint translates of $P'_A$ in $5A-4A$. By Plünnecke–Ruzsa,
$$
                           \log|A\bmod W_A|\ll_\delta k^3 .                \tag{10}
$$

The remaining hits with $\dim_{\mathbb Q} W_{A_y}<D/16$ have total probability at most $\delta/10$. To see this take the parameter $s$ in RS (3) uniformly in
$$
                              [2L/D,4L/D].
$$
For such a piece $A_y$, (10) gives conditional entropy $f_{A_y}(W_{A_y})\ge L/2$ on increasing $C_\delta$ in the hypothesis. Thus the objective at $W_{A_y}$ is positive throughout the interval. Its maximizing space $V_y$ has positive dimension at most $L/s\le D/2$. This argument requires no lower bound on the ranks of the other pieces.

By the transport argument using equations (5), (9) and (10) of RS, the probability in $s$ that the spaces of any given remaining hit fail to satisfy
$$
                              (1-u)V_x=uV_y=V_z
$$
is $O_\delta(kD/L)<1/2$. Thus a single $s$ keeps at least half the probability mass in question, with all three spaces of each retained hit nonzero and of dimension below $D$. Now apply RS §§4–5 just to these hits. For clarity, the stabilizer field of each space has degree at most its dimension, so no affine line over its conjugation-stable subfield can have more than $8\rho n+2$ sites. Otherwise circumcenters recover $B$ over a field of degree less than $D$. The other projective lines have at most $4K$ sites by the piece count. The uniform-circle incidence estimate there gives probability $O(\sqrt\rho)$ for the retained hits, hence the asserted discard bound for $c_\delta$ sufficiently small.

### Two partners suffice

For each arm with just one surviving hit, discard it. The total probability lost is at most $\sum_x D_x/(n(n-1))\le 2\rho$, since a circle with $g$ sites supplies at most $g$ such hits, each of weight $1/(gn(n-1))$. For every surviving hit choose a distinct surviving partner at the same arm. Equations (6) and (9), with $r_0\ge D/16$ and $D\ll_\delta k$, give $h(\lambda)\ll_\delta k/D$.

For a nonidentity rotation $u$ we have $r(u)+\overline{r(u)}=-1$. The quotient of two distinct such values cannot be real, since both have real part $-1/2$. Solving the two real-part identities gives
$$
            r(u')=\frac{\bar\lambda-1}{\lambda-\bar\lambda},
            \qquad r(u)=\lambda r(u'),\qquad u=\frac{r(u)}{1+r(u)}.
$$
The usual height inequalities and $h(\bar\lambda)=h(\lambda)$ give (8), with total discard probability below $\delta/2$.

Finally use [Effective lines §§1,5](effective-lines.md) for the sublist satisfying (8), with success at least $\delta/2$ and parameter $\lfloor\rho^{-1/2}\rfloor$. Its alternative lower bound on $\rho$ is impossible for $c_\delta$ sufficiently small. We obtain individual heights $O_\delta((1+k/D)J^2)$ in one normalization on all sites with $D_x\le c'_\delta n$. At least $3n/4$ sites meet this threshold. Each pin of $B$ sees three of those sites on a single positive circle, since $2D_x\le n/5$. Their circumcenter gives the pin by a bounded number of arithmetic operations and conjugations, preserving the height estimate up to an absolute factor and additive constant. Changing normalization to $p,q\in B$ does the same. This proves (7).

### Alternatives with other progression bounds

The box in [Sampling walk (1)](sampling-walk.md) already lies in $2A-2A\subseteq S_4$. Its rank is $O(k^3)$, so the costs for the long-axis extraction and (10) are $O_\delta(k^4)$. This gives the same conclusions with fourth powers in place of the cubic thresholds, independently of the cancellation across scales in the dyadic sampler.

Using [Sanders, *On the Bogolyubov–Ruzsa lemma*, Theorem 11.3](https://arxiv.org/pdf/1011.0107#page=23) throughout gives (1) and (7)–(8) with the stronger hypotheses $\log a\ge Ck^5$ and $L\ge C_\delta k^5$, respectively. Indeed this theorem gives a proper symmetric coset progression of rank $O(k^4)$ with log size loss $O(k^4\log(2+k))$ in torsion-free groups, applying it with both inputs equal. The finite subgroup is trivial, and discarding the short axes costs $O_\delta(k^5)$ in log size. This version is independent of the proposed sampling argument.

## 5. What this leaves open

The [finite check](check_dilate_height.py) and [output](dilate-height-results.txt) exercise polynomial fibers, the root reflection, entropy increments and the two-partner identities. They do not verify the general inequalities. The only progression needed for (2) may occupy a negligible fraction of $S_r$. Replacing $A$ by that progression in the upper estimate would lose this advantage.

For a failure of the sharp maximum bound in [Erdős 604](https://www.erdosproblems.com/604) we would eventually have $B=P$. With $m$ polynomial in $\log n$, positive hit probability would then give $D=O(\log\log n)$ and $\max D h(w_a)\ll(\log n)^2/\log\log n$. This leaves two issues. We have no reason to expect a short global list for every such configuration. Even in the short-list case an individual height bound gives no positive density inside a common lattice box. A next question is whether one can control the joint cost of the poles of the rotations by using all the maps with small expansion on the same piece.
