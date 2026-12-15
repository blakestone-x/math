# A sharp probability bound for large prime implicants, with equality and stability (3166)

**Abstract.** A Boolean assignment can belong to many prime implicants. For a formula of clause width at most $r$, the probability that a fair assignment belongs to at least one prime implicant of size at least $k$ is at most $(1-2^{-r})^k$. Disjoint clauses give equality. We prove a stronger moment inequality by deleting one forbidden pattern at a time. It permits different alphabet sizes, product probabilities and weights on private witnesses. We characterize equality for the exact product weights and give a sharp multiplicative penalty for disjoint defects in the bounded-width case. The same argument bounds containment in small maximal independent sets of hypergraphs.

## 1. The weighted statement

Let $\Omega=\prod_{i\in V}\mathcal A_i$ be a finite product of finite alphabets of size at least two. A **face** fixes a symbol in each coordinate of some subset $D\subseteq V$, leaving all other coordinates free. Its codimension is $|D|$. A forbidden pattern $e$ prescribes a word $a_e$ on a **nonempty** support $S_e\subseteq V$. The associated cylinder $E_e$ consists of the points agreeing there. Let $\mathcal H$ be any finite set of such patterns. Discard duplicates. A point or face is **safe** if it avoids every forbidden cylinder. A prime face is an inclusion-maximal safe face. For binary alphabets, forbidding one pattern means imposing a clause, and the prime faces are exactly the prime implicants.

For a face $Q$ with fixed set $D$, write
$$
             L_Q(e)=\{i\in D\cap S_e: Q\text{ fixes a symbol different from }a_e(i)\}.
$$
Safety means all these sets are nonempty. A safe face is prime exactly when each fixed coordinate $i$ has a **private** pattern, one with $L_Q(e)=\{i\}$. Indeed releasing $i$ then permits a violation, while without a private pattern the release is safe. Any strictly larger face would release at least one coordinate.

Give pattern $e$ a weight $w_e\ge1$. For a prime face and a point respectively put
$$
  W(Q)=\prod_{i\in D}\ \max_{e:\,L_Q(e)=\{i\}} w_e,\qquad
  F_{\mathcal H}(x)=\max_{\substack{Q\ \mathrm{prime}\\x\in Q}} W(Q).
$$
An empty product is one. An empty maximum over faces is zero; it occurs precisely at unsafe points. In particular $F_{\varnothing}\equiv1$. These are maxima, **not** sums over witnesses or prime faces.

**Theorem 1.** Let $\mu$ be a full-support product probability measure. For the exact weights
$$
                          w_e=(1-\mu(E_e))^{-1}
$$
one has
$$
                 Z(\mathcal H):=\mathbb E_\mu F_{\mathcal H}\le1 .           \tag{1}
$$
Equality holds if and only if the inclusion-maximal forbidden cylinders have pairwise disjoint supports. Here maximality of cylinders refers to ordinary set inclusion, not maximality in an equivalent or minimized formula.

More generally, (1) holds for **any** full-support probability law, not necessarily product, if
$$
  1\le w_e\le (1-b_e)^{-1},\qquad
  b_e=\min_y\Pr_\mu(X_{S_e}=a_e\mid X_{V\setminus S_e}=y).                  \tag{2}
$$
The equality characterization above is for the exact product weights. For dependent variables one cannot just replace $b_e$ by a marginal: assign $00,11$ probability $3/8$ each and $01,10$ probability $1/8$ each. Forbid each single-coordinate zero. Marginal weights two give expectation $4\Pr(11)=3/2$.

## 2. Deletion at a lightest constraint

Assume (2), choose $e$ of minimum weight in a nonempty family, and set $\mathcal H'=\mathcal H\setminus\{e\}$. The remaining weights are unchanged. Write $F,F'$ for the two envelopes, $w=w_e$, and $x^e$ for $x$ with $S_e$ overwritten by $a_e$. We claim, for $x\notin E_e$,
$$
            F(x)-F'(x)\le (w-1)\min\{F'(x),F'(x^e)\}.                      \tag{3}
$$

It suffices to consider safe $x$. Take a prime face $Q$ attaining $F(x)$. If still prime for $\mathcal H'$, its weight is unchanged: every fixed coordinate still has a private witness and $e$ was lightest. Otherwise some coordinate $i$ can now be released. Its only previous private witness was $e$. In particular $i$ was the sole blocker of $e$. Releasing it yields a safe face $Q'$ for $\mathcal H'$ containing **both** $x$ and $x^e$; every other fixed coordinate in $S_e$ agrees with the forbidden word. Every other fixed coordinate retains all its previous private witnesses, since none was $e$ or used $i$ as a blocker. Thus $Q'$ is already prime and $W(Q)\le w W(Q')$, using the respective families. Both $F'(x)$ and $F'(x^e)$ are at least $W(Q')$. This proves (3) without assuming any order between the two values of $F'$.

Condition on $X_{V\setminus S_e}=y$. Then $X^e$ is fixed, and the conditional probability $b(y)$ of $E_e$ is at least $b_e$. On $E_e$ the difference is $-F'(X^e)$. By (3),
$$
 \mathbb E[F(X)-F'(X)\mid y]\le
       ((1-b(y))(w-1)-b(y))F'(X^e)\le0.                                     \tag{4}
$$
Iterating proves (1). In particular if **all** weights are the same admissible constant, deletion of **any** pattern can only increase or preserve $Z$. We do not assert this arbitrary deletion property for varying private weights.

## 3. Dominated constraints and equality

For the rest of this section use the exact product weights. If $E_e\subsetneq E_f$, the pattern of $e$ extends that of $f$. Dropping $e$ does not change the safe set, prime faces or weights: on a safe face where $e$ is private, the nonempty set $L_Q(f)$ is contained in the singleton $L_Q(e)$ and $w_f>w_e$. Thus it suffices to treat an antichain of forbidden cylinders. This reduction does not discard a constraint merely on the basis of containment in a **union**.

For disjoint supports every safe point lies in a prime face choosing one mismatching fixed coordinate per forbidden word. These are exactly the prime faces, all of weight $\prod_e w_e$. Independence gives $Z=1$, including the empty family.

Conversely induct on the size of the antichain, deleting a lightest $e$ as in §2. Unless the other supports are pairwise disjoint, induction and (4) give strict inequality. Suppose they are disjoint but $S_e$ meets at least one of them. We show strictness in a positive-probability outside fiber. In each case below the point $x^e$ is safe for $\mathcal H'$, hence $F'(x^e)>0$, and $w>1$. To obtain strictness in (4) it is enough to exhibit one $x$ in this fiber off $E_e$ where the gain is strictly below $(w-1)F'(x^e)$.

* If some old pattern $f$ disagrees with $e$ at a shared coordinate, make the outside coordinates of $f$ agree with $f$. The word of $e$ already avoids $f$ by the disagreement. For every other old pattern, either it too disagrees with $e$ or there is a coordinate outside $S_e$ where we can choose a mismatch. Indeed an agreeing old pattern supported entirely on $S_e$ would contain $E_e$ as a cylinder. These choices are simultaneous because the old supports are disjoint. Now on $S_e$ choose $x$ to complete the pattern of $f$. Then $x\notin E_e$ and $F(x)=F'(x)=0$.
* Otherwise all shared prescriptions agree. Give each old pattern an outside mismatch as above. Flip just one shared coordinate $i$ of $S_e$ and some old $S_f$ away from the prescribed symbol, starting from $x^e$. Any prime face containing this $x$ must fix $i$ to block $e$, and it thereby blocks $f$ as well. No other fixed coordinate of $S_f$ can be needed: $f$ is already blocked and $e$ has only the one mismatch. Each other old pattern requires exactly one blocker on its disjoint support. Thus the weight is the previous product of old weights, since $\max(w_e,w_f)=w_f$. Again $F(x)-F'(x)=0$.

Full support makes these strict losses effective. This proves the equality characterization.

## 4. Uniform tails and hypergraphs

Put the same admissible weight $\lambda>1$ on every pattern. At a safe point $x$, let $K(x)$ be the **largest codimension** of a prime face containing it. Then $F(x)=\lambda^{K(x)}$ there and zero elsewhere. For every integer $k\ge0$,
$$
      \Pr\{X\text{ safe},\ K(X)\ge k\}\le \lambda^{-k} Z(\mathcal H)
                                                   \le\lambda^{-k}.        \tag{5}
$$
This is an unconditional probability, not a probability conditional on safety.

* **Boolean formulas.** For a fair assignment and clauses of widths from one to $r$, use $\lambda=(1-2^{-r})^{-1}$. Delete tautologies and repetitions within a clause first. An empty clause, if allowed, leaves no satisfying points, making the probability bound trivial. Thus the probability of belonging to at least one prime implicant fixing at least $k$ variables is at most $(1-2^{-r})^k$. Both literal signs are allowed.
* **Hypergraphs.** On a finite hypergraph with nonempty edges of sizes at most $r$, include each vertex independently with probability $p\in(0,1)$ and forbid selecting entire edges. Prime faces impose only zero bits: a fixed one cannot block a violation and could always be released. The free sets of prime faces are exactly the maximal independent sets. Thus
$$
 \Pr\{M\subseteq J\text{ for some maximal independent }J,\ |V\setminus J|\ge k\}
                                      \le(1-p^r)^k
$$
with $\lambda=(1-p^r)^{-1}$. The complement formulation tests whether the omitted vertices contain some inclusion-minimal vertex cover of size at least $k$. Nonuniform independent probabilities $p_i$ instead allow the weight $(1-\prod_{i\in e}p_i)^{-1}$ on each private edge in (1).

In each constant-weight setting the moment is one exactly for disjoint full-width supports, after duplicates are removed. In fact, any shorter pattern alone gives a strict loss by (4) or direct evaluation, and arbitrary further additions cannot increase the moment. With only full-width patterns there is no strict individual containment and the exact-weight criterion applies. Consequently (5) attains its outer bound exactly with $k$ disjoint full-width patterns, allowing unused coordinates: in the equality case of the moment all safe points have the same codimension, which must equal $k$ for equality throughout (5). This also covers $k=0$.

## 5. A sharp defect factor

**Theorem 2.** Use either constant-weight setting in §4 with $r\ge2$. In the Boolean case put $p=1/2$ even for mixed signs. Write
$$
     a=p^r,\qquad \lambda=(1-a)^{-1},\qquad
     \delta=\frac{p^{2r-1}(1-p)(1-p^{r-1})}{(1-p^r)^2}.
$$
A defect is a single pattern of width less than $r$, or a pair of **distinct** width-$r$ patterns with intersecting supports. Its support is the union of the supports used. If $\nu$ is the maximum number of defects with pairwise disjoint supports, then
$$
                    Z(\mathcal H)\le(1-\delta)^\nu.                         \tag{6}
$$
This constant is best possible. In particular for fair bits $\delta=2^{-2r}(1-2^{1-r})/(1-2^{-r})^2$. Equation (5) gains the factor in (6) as an upper bound; sharpness here concerns the **moment**, not a simultaneous claim of sharp tails at every positive defect count.

**Proof.** The envelope factors for disjoint coordinate systems: a prime face is a product of prime faces on the separate blocks, free on any unused coordinates. This follows either by releasing one coordinate or by the private-witness test. Thus the moment factors by independence. Keep just the constraints of a maximum packing. By constant-weight monotonicity it suffices to bound the moment for one defect.

A short pattern alone has loss $1-Z$ at least $(p^{r-1}-p^r)/(1-p^r)$, larger than $\delta$ since the ratio of $\delta$ to this loss bound is $p^r(1-p^{r-1})/(1-p^r)<1$. A pair with incompatible prescriptions on the overlap can occur only in the signed Boolean setting. Its forbidden events are disjoint and every safe prime face fixes at most two coordinates, each needing a different private witness. Thus $Z\le(1-2a)\lambda^2$, giving loss at least $a^2/(1-a)^2>\delta$ for $p=1/2$.

For a compatible pair the shared support has size $t$ with $1\le t\le r-1$. Put $v=p^t$ and $u=p^{r-t}$. The shared part is fully matched with probability $v$, and the two exclusive parts with probabilities $u$ each, independently. A codimension-two prime face is available precisely when both exclusive parts have a mismatch: choose one mismatch from each, whereas a shared blocker alone would already block both. Otherwise a safe point needs a shared mismatch and has maximum codimension one. Therefore
$$
  Z=\lambda^2(1-u)^2+\lambda(1-v)(2u-u^2),\qquad
  1-Z=\frac{p^{2r-t}(1-p^t)(1-p^{r-t})}{(1-p^r)^2}.                         \tag{7}
$$
Apart from the constant $p^{2r}/(1-p^r)^2$, the last expression is $(x-1)(1-p^r x)$ at $x=p^{-t}$, a concave quadratic. Its minimum on the indicated range is at an endpoint. The value at $t=r-1$ is $p^{-(r-2)}$ times the one at $t=1$, so the minimum is $\delta$. Multiplying proves (6).

Disjoint blocks each consisting of two compatible full-width patterns meeting in one coordinate attain (6) for every prescribed number of blocks, including the empty product. One can add disjoint full-width single patterns on unused coordinates without changing the moment or the defect count. $\square$

## 6. Stability, interpretation and limits

If $Z(\mathcal H)>0$, some set of at most
$$
                  (2r-1)\frac{\ln(1/Z(\mathcal H))}{-\ln(1-\delta)}
$$
coordinates meets every defect. Indeed the union of supports of a maximum packing meets every defect, and (6) bounds the packing size. **Removing the constraints that touch these coordinates** leaves pairwise disjoint full-width constraints. This is not a bound on the number of constraints removed or a claim about substituting values for those coordinates.

For instance, in the fair graph case $r=2$ the loss per packed incident-edge pair is $1/18$. The graph bound or its hypergraph extension concerns the probability mass covered by a union of maximal independent sets' downsets. Counting the sets themselves or summing the sizes of all those downsets would be different. Likewise the Boolean tail concerns the **largest** size among prime implicants true at a point, not the size of a minimum certificate. It does not assert a new upper bound on the number of prime implicants.

All arguments here are finite. They require no permutation-trajectory assumptions. See [sources.md](sources.md) for literature context, checks and scope. No priority or external peer review is claimed.
