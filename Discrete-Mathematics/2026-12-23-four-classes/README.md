# When one parity class lives in a proper coset

23 December 2026 · [Proof](proof.md) · [The four-class construction](four.md) · [Prior work and tests](notes.md) · [Build](verification.txt) · [Kernel](kernel.txt)

**FAILED** The ordinary diameter-two search produced no improvement on the [verified lower coefficient $\sqrt2-1$](../2026-12-23-parity/README.md).

**LEAN-VERIFIED** Let $M=2n$ and let $T$ be the $D$ jumps of an undirected circulant of diameter at most two. Adjoin zero, then write the even and odd parts as $2A$ and $2B+1$ with $A,B\subseteq\mathbb Z_n$. Under either condition below,

$$9M\le (2D+3)^2.$$

* One of $A,B$ is contained in a single residue class modulo a divisor $r\ge2$ of $n$.
* The half-order $n>1$ has at most two distinct prime factors and **each odd target has exactly one representation** by one even and one odd term, in that order, with zero available.

The leading upper coefficient is $4/9$. The first condition allows any number of mixed representations, and the second does not require a prescribed placement of the jumps. The result still leaves room between $\sqrt2-1$ and $4/9$. It gives no general $4/9$ ceiling for ordinary circulants.

## Why the restriction matters

**LEAN-VERIFIED** There is a quantitative form for every $n$ and $r\mid n$, $r\ge2$. Let $a=|A|$, $b=|B|$ and let $e$ count **distinct** elements of $B-B$ that are nonzero modulo $r$. Then

$$9M+12(ab-n)+(a-2b-1)^2\le(2D+3)^2+12e.$$

The same inequality holds on exchanging the roles of $A,B$ and counting the corresponding differences of $A$. Here $a+b=D+1$ and $ab-n$ is the excess number of mixed pairs. Thus a construction near $4/9$ with few differences outside one subgroup has little room for mixed collisions or a departure from a two-to-one size ratio. See [`stability`](lean/Stability.lean) and [`layers`](lean/Walk.lean).

## Source and formal comparison

| Source | Lean 4 with Mathlib |
| --- | --- |
| [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” We specialize to $k=2$. | [`Walk.lean`](lean/Walk.lean) uses `0 ∉ T`, `∀ i ∈ T, -i ∈ T` and `∀ z, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=z`. These express a symmetric connection set with coverage in at most two jumps. Including diameter one strengthens the upper bound. |
| The parity hypotheses are restrictions introduced here. | In the source code the variable `m` is **half the order**, denoted $n$ above. The required multiplicity is one throughout. The size equality below is equivalent to uniqueness because every odd target is covered. |

```lean
theorem circulant (T : Finset (ZMod (2*m))) (no : 0 ∉ T) (sym : ∀ i ∈ T, -i ∈ T)
    (cover : ∀ z, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=z)
    (cond : let S := insert 0 T
            Confined (evenPart S) ∨ Confined (oddPart S) ∨
              (TwoPrimes m ∧ (evenPart S).card*(oddPart S).card=m)) :
    9*(2*m) ≤ (2*T.card+3)^2
```

**Expert check first.** In [Walk.lean](lean/Walk.lean) the odd reflection is $j\mapsto-1-j$, and adding zero changes the degree count by one. In [Outside.lean](lean/Outside.lean) inspect the diagonal correction for unordered pairs. The two-prime decomposition is due to [Sands](https://doi.org/10.1017/S0013091500027747). Priority for the combined bound is unconfirmed.

Run `./verify.sh` followed by `./kernel.sh` in this directory. The build accepts an optional absolute path to a clean checkout at the pinned Mathlib commit.
