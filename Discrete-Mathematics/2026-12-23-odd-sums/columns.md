# Why a proposed 4/9 family fails

**LEAN-VERIFIED** · [Statement](lean/NoColumn.lean) · [Counting lemma](lean/Saturation.lean) · [Ordinary problem](README.md)

## Candidate and scope

The ordinary source is [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2). The following candidate arose in our [uneven-class tests](notes.md). Its restricted-sum condition is a design choice for a lift. A general circulant can use the same jump twice.

Let $p\ge8$, $n=2p-1$. Use the cyclic group $\mathbb Z_n\times\mathbb Z_{2p}$, and allow all $p$ odd points $(0,2i+1)$ over column zero. For the even points, use one point $(x,2f(x))$ per nonzero column $x$ and two opposite points $(0,\pm2a)$ at zero. Here $f:\mathbb Z_n\to\mathbb Z_p$ is odd with $f(0)=0$. The nominal order per squared label budget is

$$\frac{2p(2p-1)}{(3p)^2}=\frac49-\frac{2}{9p}.$$

This exceeds $\sqrt2-1$ for $p\ge8$. To reach an even target in a nonzero column, two odd points cannot help. We ask whether even points in **different** columns can cover all such targets.

| Restricted candidate question | Exact Lean statement |
| --- | --- |
| Is every $z$ above $s\ne0$ either $f(s)\pm a$ or $f(i)+f(j)$ for distinct nonzero $i,j$ summing to $s$? | [`no_column`](lean/NoColumn.lean) proves `theorem no_column [NeZero n] [NeZero p] (size : n+1=2*p) (hp : 8 ≤ p) (f : ZMod n → ZMod p) (a : ZMod p) (h0 : f 0=0) (sym : ∀ i, f (-i)= -f i) : ¬ Covers f a`. |

```lean
def Covers (f : ZMod n → ZMod p) (a : ZMod p) : Prop :=
  ∀ s : ZMod n, s ≠ 0 → ∀ z : ZMod p, z=f s+a ∨ z=f s-a ∨
    ∃ i j, i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j ∧ i+j=s ∧ z=f i+f j
```

## Collision proof

For a fixed nonzero $s$, exactly $(n-3)/2$ unordered pairs have distinct nonzero indices adding to $s$. Including the two points over zero gives exactly $p$ possibilities. Coverage forces all outputs to be distinct. Write $s=2t$. In the sum of all outputs, each column contributes once except that $t$ is absent, and $s$ contributes twice. Consequently

$$ f(2t)-f(t)=\sum_{z\in\mathbb Z_p}z-\sum_{i\in\mathbb Z_n} f(i).$$

For all nonzero $t$ this is the same constant. Applying the identity at $t$ and $-t$ shows that twice this constant is zero. In particular $f(4t)=f(t)$.

* If $n\ge17$ and $n\ne21$, the pairs $(8,-1)$ and $(14,-7)$ in column 7 have equal values. Indeed $f(8)-f(1)=f(2)-f(1)=f(14)-f(7)$. The entries of each pair are nonzero and distinct, and the two unordered pairs differ.
* At $n=15$, compare $(2,3)$ with $(8,12)$ in column 5. At $n=21$, compare $(1,6)$ with $(4,3)$ in column 7. In each case quadrupling both indices preserves the output.

**Expert check first.** In [`saturated`](lean/Saturation.lean), check the special slots for zero and $s$ and the excluded midpoint. The proof never divides by two modulo $p$. There is no primality assumption on $p$.

**FAILED** This family cannot work with the stated restriction. A lift using a repeated column, extra labels, or more than one column of odd points lies outside the obstruction. The unrestricted upper bound remains unchanged.
