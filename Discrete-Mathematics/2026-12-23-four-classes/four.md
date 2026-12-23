# Can opposite odd classes reach 4/9?

**LEAN-VERIFIED** · [Cyclic statement](lean/FourLabels.lean) · [Search log](notes.md) · [General bound](README.md)

## The candidate

The source question is the growth of $CC(D,2)$ as defined by [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2). The [previous attempt](../2026-12-23-repeated-columns/README.md) concentrated the odd labels at zero in an auxiliary coordinate. Here we place them throughout two opposite classes.

Take $\mathbb Z_{4tw}$, put all $w$ multiples of $4t$ in the even set, and use the $2t$ odd labels $\pm(1+4A_i)$ with $A_i\in\mathbb Z_{tw}$ and $A_i\equiv i\bmod t$ for $i\in\mathbb Z_t$. The label budget suggests $4tw/(2t+w)^2$, near $4/9$ if $w/t$ is near one. The odd targets are covered by the mixed pairs. The even set lies in a proper subgroup after dividing by two, so [the general upper bound](README.md) applies to the resulting diameter-two graph if there is one.

We ask for a seed for a lift using **different indices** in the same-sign sums. Two conditions are necessary for that design. Write $z$ for an element of $\mathbb Z_{tw}$.

| Projected target requirement | Lean comparison |
| --- | --- |
| For $4z$ with $z\not\equiv0\bmod t$, one needs $z=A_i-A_j$. | `Differences t w A` is `∀ z, col t w z≠0 → ∃ i j, A i-A j=z`. |
| For $2+4z$, require $z=A_i+A_j$ or $z=-1-(A_i+A_j)$ with $i\ne j$. | `Reflected t w A` is `∀ z, ∃ i j, i≠j ∧ (A i+A j=z ∨ -1-(A i+A j)=z)`. |

[FourLabels.lean](lean/FourLabels.lean) proves the following necessary condition.

```lean
theorem slack (large : 4≤t) (A : ZMod t → ZMod (t*w))
    (tr : Transversal t w A) (d : Differences t w A) (c : Reflected t w A) :
    w+2 ≤ t
```

Counting signed unordered pairs only gives $w\le t-1$. Thus a perfect use of the slots is impossible for every $t\ge4$. The improvement of one unit leaves the possible limiting coefficient unchanged. The result does not exclude repeated indices in this second pattern. The [other theorem on repeated columns](../2026-12-23-repeated-columns/README.md) concerns a different placement.

## The obstruction at equality

Suppose $w=t-1$. Then $t,w$ are coprime, so write $A_i=(i,f(i))$ by the Chinese remainder theorem. The differences of $f$ at each nonzero displacement must cover $\mathbb Z_w$. For a target row $s$, sum the unordered outputs from pairs with column sum $s$ and the reflected outputs from pairs with column sum $c-s$, where $c=-1$. Each value is used exactly once. Let $F_s=\sum_{2i=s}f(i)$ and let $l_s$ count unordered pairs of distinct indices summing to $s$. [SplitRows.lean](lean/SplitRows.lean) gives

$$\sum_{z\in\mathbb Z_w}z=F_{c-s}-F_s-l_{c-s}.$$

* **Odd $t$.** [OddRows.lean](lean/OddRows.lean) translates the indices to set $c=0$. The pair counts are constant. Comparing the sum identity with row zero forces $f(-i)=f(i)$. In row zero, the values $2f(i)$ for nonzero $i$ must therefore be distinct up to sign of the index. At every nonzero displacement $s$ the differences must hit the nonzero element of order two in $\mathbb Z_w$. Such a pair has equal doubled values. Row-zero uniqueness forces one endpoint to be zero. Hence $2f(s)=2f(0)$ for all nonzero $s$, contradicting uniqueness at indices 1 and 2.
* **Even $t$.** Let $h=t/2$. For $s=2i$, the reflected row $-1-s$ has no midpoint. The sum identity forces $f(i)+f(i+h)$ to be constant. Consequently the difference map $g(i)=f(i+h)-f(i)$ takes equal values at any two indices with equal $f$ values. The zero difference at displacement one supplies such a pair, and translating it by $h$ supplies a second pair. They are disjoint for $t\ge4$. But $g$ must map $t$ indices onto $t-1$ values and can afford only one collision. See [EvenRows.lean](lean/EvenRows.lean).

**Expert check first.** The two negative labels sum to $-2-4(A_i+A_j)$, explaining the shift by $-1$ when representing $2+4z$. Dropping that shift changes the even-$t$ proof. At $t=3,w=2$, the [search](search/tight.txt) finds a working projection $A=(0,4,5)$.

**FAILED** The first case with one spare output per row and nominal ratio above $\sqrt2-1$ is $t=12,w=10$, with $480/34^2\simeq0.415225$. Its [finite search](search/slack.txt) found no solution. This last experimental exclusion has no Lean certificate.
