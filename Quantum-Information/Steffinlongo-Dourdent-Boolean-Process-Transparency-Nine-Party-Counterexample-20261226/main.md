# Robust counterexamples to transparent-control-channel conjecture for every number of parties ≥5

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `ad33f9990c58f224c3dee353b2acdc62175180bb20402a4390641d2426650bff`. Prior nine-party grouped Lugano result in same parent, so not a second named resolve. No alternate LOSupCC/physical claim.


Independently internally mathematically audited, 26 December 2026. Exact finite certificate, no external priority or physical implementation claim.

Primary source: Anna Steffinlongo and Hippolyte Dourdent, “Simulating noncausality with quantum control of causal orders,” Phys. Rev. Research 8, 013127 (2026), DOI https://doi.org/10.1103/9jss-yf1c, arXiv:2502.15579v3 https://arxiv.org/pdf/2502.15579, §III Eq(12), Appendix C Eq(C2), Definition (C1) and Appendix D. The main text immediately after Eq(12) conjectures that every Boolean process function without global past satisfies the transparent control channel condition. Appendix D reports several affirmative four-party examples. The condition is sufficient for the authors' particular LOSupCC implementation; failure does not exclude other LOSupCC implementations or physical realization. We disprove the proposed universal condition, even modulo arbitrary independent binary local alphabet relabelings and permutations of parties. Conventional direct exact-title, source-ID, author names, Eq12 terminology and transparent-control counterexample queries returned source paper, published and preprint versions, same-author conference presentations, but no exact matching counterexample located. Priority provisional; general process-function consistency and source sufficient construction are prior.

**Earlier repository result:** The same source already has an audited literal three-party relabeling and robust nine-party grouped Lugano counterexample, preserved in the parent packet ([immutable prior](https://github.com/blakestone-x/math/tree/c7bba41f731a4bbd6f5b5d273894903138ee589d/Quantum-Information/Steffinlongo-Dourdent-Boolean-Process-Transparency-Nine-Party-Counterexample-20261226)). The distinct result here is the smaller explicit robust five-party example and XOR extension to every n≥5, not the first refutation of the source conjecture.

## 1. Definitions and theorem

Let a=(a_0,...,a_{n−1})∈{0,1}^n denote local output bits and w(a)=(w_0(a),...,w_{n−1}(a)) local input bits. A process function is logically consistent under arbitrary deterministic local operations F_i:{0,1}→{0,1}: every system a_i=F_i(w_i(a)), i=0,...,n−1, has exactly one solution a. This is the source unique fixed point convention. Such functions cannot depend on their own output: w_i(a) independent of a_i. A process has no global past in the source's Eq(C1) iff every w_i is nonconstant (each party receives some signal). Source Eq12 / C2 transparency of party i asks that for every a_-i with w_i(a_-i)=1, the entire output vector w be the same whether a_i=0 or a_i=1.

Theorem: for every n≥5, there exists a Boolean process function without global past for which **for every i, for each v∈{0,1}, there exist a,b differing only in coordinate i with w_i(a)=w_i(b)=v and w(a)≠w(b)**. Thus no party is transparent after any local relabeling. The signal-dependency directed graph can even be strongly connected. The five-party base is explicit; higher dimensions by an exact party-splitting construction. No assertion that five is minimal under relabeling.

## 2. Exact characterization of Boolean process consistency

For any mapping w, the fixed-point property above is equivalent to:
   for every distinct a,b there exists i with a_i≠b_i and w_i(a)=w_i(b).        (P)
Indeed if no such i exists, for each i with unequal outputs the input values also differ, so choose a local deterministic F_i taking the specified respective inputs to those two outputs. At indices where outputs equal use the constant map. Then both a,b are fixed points. Conversely if (P) holds, no fixed deterministic operation tuple can have two solutions because at the witness i equal inputs would have distinct outputs. Existence follows by finite counting: across the 4^n local deterministic operation tuples, a specified a is a fixed point for 2^n tuples (one bit of each truth table prescribed, one free). Hence the total number of fixed points over all tuples is 2^n*2^n=4^n. Since each tuple has at most one and the count equals the number of tuples, each has exactly one. This argument also shows non-self-signaling by choosing a,b differing only in i.

In integer encoding with bit i at weight 2^i, (P) is equivalent to the integer bitmask
   ((a xor b) & NOT(w(a) xor w(b))) ≠ 0.                  (1)
Only bits 0..n−1 contribute. This gives a small exact exhaustive certificate over pairs, independent of testing F_i tuples.

## 3. Explicit five-party witness

Encode the index of the four bits a_-i obtained by deleting bit i by
   d_i(a)=(a & (2^i−1)) OR ((a>>(i+1))<<i).
Then w_i(a) is bit d_i(a) of the following five 16-bit masks, in order i=0,...,4:
   (0x1615, 0x7f4f, 0x4c0d, 0xfcff, 0x000c).
Each mask nonconstant, since neither 0 nor 0xffff. Thus source no-global-past condition exact. The full 32 outputs w(a), in order a=0,...,31 and encoded integer, are:
   15,11,30,30,15,11,14,14,9,9,8,8,10,8,10,8,
   2,2,31,31,11,11,14,14,3,3,14,10,10,8,14,8.
Here output in vector means local inputs, not party outputs. The five masks each omit their own index. The explicit certification below checks all 496 unordered distinct pairs for (1), and as independent redundancy all 1024 local operation tuples and their 32 potential fixed points. Both PASS.

For robustness, the following table lists witnesses (party i, own local input v, integer a,b, integer w(a),w(b)):
   (0,0,12,13,10,8)
   (0,1,0,1,15,11)
   (1,0,8,10,9,8)
   (1,1,0,2,15,30)
   (2,0,8,12,9,10)
   (2,1,2,6,30,14)
   (3,0,16,24,2,3)
   (3,1,0,8,15,9)
   (4,0,0,16,15,2)
   (4,1,2,18,30,31).
In each row b=a xor 2^i, bit i of both w values is v, and w values differ. Thus Eq12 fails at every i, choosing v=1. More strongly it fails even if the privileged transparent own input value 1 can be chosen independently anew at each party (local complement of w_i); output alphabet complements and other coordinate input complements preserve or permute the witness pairs and their inequality. Permutations of parties likewise. This robust statement avoids interpreting a three-party relabeling loophole as a substantive obstruction.

The outgoing signal-dependence masks, bit j present iff varying a_i alone can change w_j somewhere, are respectively (6,29,27,23,15). Thus party0 signals to1 and2, each remaining has edges including party0 or a route to it; the listed masks give directed paths between all pairs, so dependency graph strongly connected. In particular this is not a mixture of independent causal components.

## 4. Standalone exact certificate

The following standard Python 3 code uses integer operations only, no external library. It is a complete finite certification of the claimed base, not a probabilistic experiment or search claim. Generation used local constraint search, but not part of valid certificate.

```python
M = (0x1615, 0x7f4f, 0x4c0d, 0xfcff, 0x000c)
n = len(M)
N = 1 << n
def w(a):
    z = 0
    for i, m in enumerate(M):
        k = (a & ((1 << i)-1)) | ((a >> (i+1)) << i)
        z |= ((m >> k) & 1) << i
    return z
W = [w(a) for a in range(N)]
assert W == [15,11,30,30,15,11,14,14,9,9,8,8,10,8,10,8,
             2,2,31,31,11,11,14,14,3,3,14,10,10,8,14,8]
assert all(m not in (0,0xffff) for m in M)
for a in range(N):
    for b in range(a+1,N):
        assert ((a^b) & ~(W[a]^W[b])) != 0
# Independently check actual local deterministic operations.
for f in range(1 << (2*n)):
    count = 0
    for a in range(N):
        rhs = sum(((f >> (2*i+((W[a] >> i)&1)))&1) << i
                  for i in range(n))
        count += int(rhs == a)
    assert count == 1
# Check both possible transparent input values at every party.
for i in range(n):
    for v in range(2):
        assert any(((W[a]>>i)&1)==v and W[a]!=W[a^(1<<i)]
                   for a in range(N) if not ((a>>i)&1))
D = []
for i in range(n):
    d=0
    for a in range(N):
        d |= W[a]^W[a^(1<<i)]
    D.append(d)
assert D == [6,29,27,23,15]
print("PASS: 496 pair constraints, 1024 local maps, 10 robust witnesses")
```

The fixed-point and witness tests were actually independently replayed in JavaScript with masks exactly as displayed, all local maps count one, all witnesses verified. The above Python equivalent allows straightforward independent replay.

## 5. Extension to every n≥5

Suppose w is such a robust n-party process. Split one party i into two distinct parties i',i''. Write a' and a'' for their emitted bits. Substitute a_i=a' xor a'' into the old w, with other party outputs unchanged, and give both cloned parties the same input w_i(a). Formally define new process W_j=w_j(a_0,...,a' xor a'',...,a_{n−1}) for j≠i, and W_i'=W_i''=w_i(a_-i).

For arbitrary local deterministic functions F_j, F',F'', define old merged local operation F_i(v)=F'(v) xor F''(v), an arbitrary valid Boolean deterministic function. The old fixed-point system has unique solution a. A corresponding new solution has a'=F'(w_i(a)), a''=F''(w_i(a)); their xor exactly a_i by old fixed-point identity. Conversely any new solution merges to a solution of the old system, necessarily unique, and its clone outputs are then uniquely forced by F',F''. Thus new process valid.

Each old nonsplit party remains robust: lift its old witness a,b using identical clone outputs on both sides, e.g. a'=a_i, a''=0; if original differing component is w_i, both new clone inputs differ, otherwise same differing component carried over. At the split parties, every old witness for i with own input v lifts to a witness varying only i' (or i'') by choosing other clone output0 and flipping chosen clone. The two cloned inputs unchanged at v, and old non-i differing component still differs. Thus each new party fails transparency at each possible own input value. Each old nonsplit component nonconstant still, while both clone components equal old nonconstant w_i; no global past. Dependency graph obtained by replacing old i with two clones each inheriting all incoming/outgoing links to remaining original parties. Any directed path through i may be lifted through either clone. From one clone to the other use a directed cycle through i in old strongly connected graph, lifting its start and end to different clones. Hence strong connectivity persists. Iterate from n=5.

## 6. Scope

The source's sufficient transparent-channel theorem remains intact. A failure of its hypothesis is not a proof that corresponding NLWE bases cannot be measured with different LOSupCC architectures. This exact finite combinatorial obstruction rules out the conjectured universality even up to natural local alphabet choices. Neither physical noncausal realization nor causal inequalities' experimental violation nor other quantum implementation is asserted. No claim on robust n=4 or minimality. Priority provisional; independent internal proof/replay and direct source audits passed.
