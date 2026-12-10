# A327892: the least-prime obstruction misses its first zero at index 112447

For a positive integer `n` put `m = 2n+1` and let `P` be the set of distinct
prime factors of `m`. [A327892](https://oeis.org/A327892) asks for the first
positive shift making every entry of `P+k` prime, or 0 if there is none.

**Result.** The smallest `n` with `a(n)=0` for which `P` does not cover the
residue classes of its least prime is **112447**. The example and infinitely
many similar examples have hand proofs below. Minimality for the complete
sequence uses a finite exact witness check; minimality among whole-residue
prime-modulus certificates has a separate hand proof.

## The counterexample

Take `m=224895=3·5·11·29·47`, hence `n=112447`. The residues modulo the least
prime 3 are just 0 and 2. Modulo 5, however, the factors 5, 11, 47, 3, 29
represent 0, 1, 2, 3, 4 respectively. For every positive `k` a translated
factor is divisible by 5. If all translated factors are prime, that factor
must be exactly 5; since 3 is the only factor below 5, this forces `k=2`.
But then `47+2=49`. Thus `a(112447)=0` and the least-prime obstruction fails.

The same example works for `m=224895·3^t` for all integers `t≥0`, since the
factor set is unchanged. More generally it works for every odd multiple
of 224895 with no prime factor congruent to 1 modulo 3.

## What the congruence argument actually proves

Let `C(P)` consist of the primes `q` for which `P` covers every residue
modulo `q`. This set can be found by checking only primes in `P` at most
`|P|`: covering requires a representative of 0, and that representative
must equal `q`. For any `q` in `C(P)`, every successful shift belongs to
`{q-p : p ∈ P, p<q}`. Consequently, if `C(P)` is nonempty, the sequence
is computed exactly by checking the finite intersection of these sets
(or just the set for the smallest covering prime, which suffices with
a subsequent exact primality test). Odd shifts never work: all elements
of `P+k` would be even and greater than 2.

Covering modulo the least factor is therefore sufficient for a zero, as
the existing entry explains, but is not necessary. The finite algorithm
allowing *any* covering prime is already implicit in Robert Israel's
2019 Maple code on A327892, which bounds `k` by `q-min(P)` before testing.
The explicit counterexample and minimality proof do not settle the
more general reading of the conjecture that every zero has a covering
prime. When `C(P)` is empty, the Chinese remainder theorem excludes any
obstruction built just by avoiding divisibility by a finite list of primes.
In that admissible case Dickson's conjecture predicts infinitely many
prime shifts, as Israel's 2019 comment already notes.

## Hand proof of minimality within the covering-prime class

Suppose `m≤224895`, the least prime does not cover, and some other prime
does. There are at most five distinct factors because the product of the
six smallest odd primes is 255255. A covering prime `q` must be in `P`
and at most five, so it must be 5, and 3 must be the least factor.
Modulo 3, every factor other than 3 is then 2: factor 5 already supplies
2, and 1 must be absent. The five factors have the form
`3,5,r1,r2,r4`, where `ri≡i (mod 5)` and `ri≡2 (mod 3)`.

The least possible values for these three primes are 11, 17, 29
respectively. Bounding the product by 224895 with the other two
primes at their respective minima gives `r1≤30, r2≤47, r4≤80`.
The resulting options by residues modulo 15 and primality are
`r1=11, r2∈{17,47}, r4∈{29,59}`. The pair (47,59) exceeds the bound.
The other factor sets have products 81345, 165495 and 224895.
The first two admit the shift 2 by direct primality checks. Any proper
odd multiple of either of their products is at least three times that
product, already above 224895. Thus no smaller zero with a covering
prime escapes the least-prime test.

## Exact minimality over all earlier indices

The checker reconstructs every distinct prime-factor set for odd
`3≤m<224895`. Precisely 14783 inputs meet the least-prime-cover
criterion. For each of the other 97663 it explicitly exhibits an even
positive shift with all translated factors prime, requiring shifts no
larger than 720. There is no assumption about what an unsuccessful
bounded search would imply: the checker would fail on the first such
input. All 112446 smaller positive indices are covered, including every
admissible input. The example itself is certified separately by the
unbounded hand argument, not by bounded search.

```sh
python3 check.py | diff -u replay.txt -
python3 check.py --trial | diff -u replay.txt -
```

The default replay uses smallest-prime-factor sieving for both exact
factorizations and exact prime tests. The second independently uses
trial division; only counting/coverage logic is shared. Both use only the
Python standard library and no network access. The last checksum in the
output fixes the entire ordered shift-witness ledger; its record format
is documented in the checker. The checker also replays the exact 100
published prefix terms, two known unique-shift examples, and the three
covered cases in the hand minimality proof.

## Source and scope

David James Sycamore's 2019 A327892 entry supplies the original question
and its least-prime congruence discussion; the proof refers specifically
to that test when calling the example a counterexample. Robert Israel's
comment and Maple implementation already address the generalized
finite test. The verified OEIS source is revision 25, oeisdata Git blob
`ee131fb47e16bc91770ccc91286aac4638991b31` at
[`seq/A327/A327892.seq`](https://github.com/oeis/oeisdata/blob/main/seq/A327/A327892.seq).
The primary entry includes two larger-prime covering examples with a
successful shift; neither is a zero of the sequence. We did not find
the new example or its minimality in the entry or in targeted searches;
no claim of exhaustive literature priority is made.
