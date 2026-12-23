# What repeated columns cost at diameter two

23 December 2026 · [Proof](proof.md) · [Tests and prior work](notes.md) · [Lean build](verification.txt) · [Kernel replay](kernel.txt)

**FAILED** The search for a larger ordinary $m=1$ lower coefficient did not beat the [verified $\sqrt2-1$ bound](../2026-12-23-parity/README.md).

**LEAN-VERIFIED** The [proposed $4/9$ construction](../2026-12-23-odd-sums/columns.md) has a stronger obstruction than the previous distinct-column collision. At large parameters its lifts have

$$\frac{M}{D^2}<\frac{1000000}{2502724}<0.399565,$$

where $M$ is the order and $D$ the number of jumps. This allows jumps from the same column, the very same jump twice, and unequal numbers and arbitrary placements of jumps in the permitted fibers. It is an upper bound for **one pattern of labels**. Other patterns and bounded parameters remain open.

## The exact pattern

Take integers $p\ge100000$, $n=2p-1$, $L\ge10^{14}$ and $M=2npL$. Project $\mathbb Z_M$ onto $\mathbb Z_n\times\mathbb Z_{2p}$ using reduction of both coordinates. Each projected label has $L$ preimages. Let $f:\mathbb Z_n\to\mathbb Z_p$ satisfy $f(0)=0$ and $f(-i)=-f(i)$. Fix $a\in\mathbb Z_p$. Allow only these labels for jumps.

* Every nonzero column $i$ allows $(i,2f(i))$.
* Column zero allows $(0,2a)$, $(0,-2a)$ and every $(0,2j+1)$.

To count walks of length at most two, include the identity separately, at no cost to the degree. If all targets can be reached, the inequality follows. It even holds without requiring the jump set itself to be symmetric. The oddness of $f$ is essential in the proof. Neither $p$ nor $L$ needs to be prime.

## Source and Lean statement

| Published definition and specialization | Lean 4 with Mathlib |
| --- | --- |
| [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” We consider $k=2$. | The two-step condition in [`Ceiling.lean`](lean/Ceiling.lean) is `∀ t, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=t`. It includes diameter one. For a symmetric zero-free set on a cyclic group this is exactly coverage in at most two jumps. |
| The restriction comes from the [earlier design question](../2026-12-23-odd-sums/notes.md). Can the diagonal supply the missing values cheaply enough to pass $\sqrt2-1$? | [`Shape`](lean/Model.lean) encodes the labels above. [`canonical`](lean/Ceiling.lean) proves the displayed upper bound for this projection. [`ceiling`](lean/Ceiling.lean) allows any surjective additive projection of the given type. |

```lean
theorem canonical (hp : 100000 ≤ p) (large : 100000000000000 ≤ L)
    (size : n+1=2*p) (ord : M=n*(2*p)*L)
    (f : ZMod n → ZMod p) (a : ZMod p) (base : f 0=0) (sym : ∀ i, f (-i)= -f i)
    (T : Finset (ZMod M)) (no : 0 ∉ T)
    (support : Shape (project size ord) (insert 0 T) f a)
    (cover : ∀ t, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=t) :
    2502724*M < 1000000*T.card^2
```

**LEAN-VERIFIED** For every $p$ with $n=2p-1$, the total number $E$ of missing even labels in nonzero rows using distinct columns satisfies $5E+155\ge n$. [`deficit`](lean/Chains.lean) holds even without a cover. The bound can be weak for small $n$.

**Expert check first.** In [`Chains.lean`](lean/Chains.lean), follow the four ordered pairs made by multiplying by 2 and by 8 and swapping. In [`Diagonal.lean`](lean/Diagonal.lean), check that a free single jump can contribute to a missing label. In [`Reserve.lean`](lean/Reserve.lean), check the cost of the remaining columns after the expensive ones have been set aside.

Run `./verify.sh` then `./kernel.sh` in this directory. The first command also accepts the absolute path of an existing Mathlib checkout at the pinned commit. Priority is unconfirmed.
