# Reconstruction of supplied bubble witnesses

Run `python3 witness_test.py` using Python 3.10 or newer. The companion module `witness_codec.py` uses only the standard library. Expected output is in `witness_results.txt`. The encoder receives the source word and a supplied ordered list of actual bubbles. The decoder receives the public parameters, the source word and a bit string. It has no access to the supplied bubbles.

## What is tested

Each local pair is \(AUB,AVB\), where the old and new edit strings have length at most \(b\). The code checks the flank ranges and checks both paths in the order-\(L-1\) de Bruijn graph for simple vertices and exactly two shared endpoints. Within one rule all \(2t\) bubbles must have disjoint vertex sets. Every designated length-\(L\) window of the negative path must occur in the source or a strictly earlier rule. The three starts are zero, the floor of half the last start, and the last start. For the fixtures the test additionally verifies rank over the binary field on the actual rule differences.

The encoder forms components by shared vertices and takes the earliest bubble in each as a root. It records one source position per root. It then chooses a newest unrecovered bubble adjacent to a recovered one. This order deliberately exercises the dependency recursion. A transfer copies a known length-\(k\) segment. On a positive target, remove any letters belonging to \(V\), record the extra letters needed to recover a length-\(k\) segment of \(AB\), and reinsert \(U\) at the join if the segment straddles it. A fill either looks up an already known length-\(k\) segment in the unique source or copies a window from an earlier rule. An unknown supplier is itself recovered first, using the known segment in the partially recovered negative path. The decoder executes the resulting flat sequence of instructions and checks that overlapping writes agree.

## Bit accounting

Let \(h=K=\lceil\log_2 n\rceil\), \(R_*=1+6tK\), \(\nu=2tR\), and
\[
 w=\lceil\log_2(16(q+b+L+2tR_*+t+2))\rceil.
\]
Integer fields have width \(w\) except for root positions of width \(h\). Symbols are stored individually in short fields. The bit string contains three counts for rules, roots and operations. Each header takes at most \(4+2b\) fields for two flank lengths, two edit lengths and the edits themselves. Each root needs an index and a position. Each nonroot needs one transfer of at most \(9+b\) fields and three fills of at most six fields each. The codec checks the conservative bound
\[
 c h+\nu(100+8b)w.
\]
The bit string describes only the ordered bubble witness. Additional flags, padding and seed data would be the responsibility of the outer construction.

## Cases and results

The first 50 cases have \(n=2048\), a source of length 1,984, \(k=26\), \(t=2\), \(w=14\), four independent rules, 16 bubbles and four connected components. Source letters are deterministic SHAKE-256 test data. The first two sets use \(q=8,b=2,L=87\). The last uses \(q=2,b=1,L=84\).

| Fixture | Cases | Maximum recursion depth | Maximum bits | Budget per case |
| --- | ---: | ---: | ---: | ---: |
| Successive edits in four neighbourhoods | 20 | 3 | 6,148 | 26,028 |
| Sliding overlaps with shortened flanks | 20 | 1 | 5,350 | 26,028 |
| Binary sliding overlaps | 10 | 1 | 5,014 | 24,236 |

The successive-edit fixtures include insertion, deletion, a two-letter replacement, and a return to an earlier path. They exercised 160 nested supplier calls. The sliding fixtures deliberately reuse designated windows across different bubbles. Across all cases 280 transfers required actual positive-path repairs, with 300 added letters in total. Every recovered list matched its ordered input exactly. The tests rejected truncation, extra trailing bits, repeated source substrings, a repeated vertex on an individual path, intersecting bubbles in a single rule, and a supplier presented too late.

## A subsystem with an odd dependency

One additional binary test takes six substitution bubbles with disjoint source neighbourhoods. Its three rules use bubble indices \(\{0,1,2,3\},\{0,1,4,5\},\{2,3,4,5\}\), respectively. Each negative path is in the original source. The all-ones hash row annihilates every difference since each has even weight. Each bubble appears twice, so the three reductions XOR to zero, while the three right-hand sides XOR to one. Hence the supplied subsystem is inconsistent. The first two rules are independent and have exactly six support components, meeting \(c=(2t-1)R\) for \(t=R=2\). Their 1,480-bit witness decodes exactly. This test concerns the three local rules only. It does not run an earlier irregular-record rejection stage.

## Scope

Each fixture is a supplied weakly generated list. It need not arise from an inconsistent hash test. This module does not enumerate the entire catalogue, find a rejected seed, or build a deletion code. The test implementation uses digit alphabets up to size ten and assumes \(k>b\). Recursion uses the Python call stack for these short instances. These finite tests exercise the witness description and its inverse independently of asymptotic claims.
