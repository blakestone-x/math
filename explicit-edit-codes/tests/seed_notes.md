# Exact tests of sparse projection and seed compression

Run `python3 seed_test.py` with Python 3.10 or newer. The standard library suffices. Expected output appears in `seed_results.txt`. These tests use a fixed toy witness catalogue. They do not find witnesses for deletion codes, construct tags resistant to edits, or establish asymptotic bounds.

## Projection

For \(d\) coordinates and a budget \(W\), choose distinct elements \(x_i\) of \(\mathbb F_{2^a}\). The binary column at coordinate \(i\) is the expansion in a polynomial basis of
\[
 (1,x_i,\ldots,x_i^{W-1}).
\]
It has \(p=aW\) bits. On any fixed subset of at most \(W\) coordinates the field columns are independent by the Vandermonde determinant. Binary expansion therefore preserves all binary linear combinations on this subset. In particular it preserves the rank of any collection of binary vectors whose **union of supports** has size at most \(W\).

The program tries every subset up to the budget and checks that a subset of size \(h\) produces exactly \(2^h\) distinct images. It uses polynomial moduli \(X^2+X+1\), \(X^3+X+1\) and \(X^4+X+1\). For \((d,W,a)=(4,3,2),(8,4,3),(16,5,4)\) this covers 7,060 nonempty coordinate subsets. A negative control verifies that the sum of all four columns in the first test vanishes, outside the support budget. A second control rejects a dependent triple of constraints.

## Short witness labels

The first projection gives six bits per column. A seed encodes a binary matrix with two rows of six bits each. The least significant six bits are the first row. The following fixed, prefix-free catalogue specifies vectors before projection, written as four-bit masks.

| Label | Vectors |
| --- | --- |
| 0 | 0001 |
| 100 | 0010, 0100 |
| 101 | 0100, 1000 |
| 110 | 0010, 1000 |
| 111 | 0011, 0110 |

A witness applies when every seed row is orthogonal over the binary field to each projected vector in its entry. A rank-\(R\) entry leaves \(6-R\) free bits per row. Its label occupies \(2R-1\) bits, so each code occupies exactly 11 bits. The program puts the label first, followed by the free bits in increasing row order and then increasing column order within each row. The decoder reconstructs pivot bits from the reduced equations. A matrix with multiple witnesses uses the first applicable entry.

Among 4,096 matrices, 1,792 have witnesses and 64 have multiple witnesses. All 2,048 applicable witness and matrix pairs give distinct 11-bit strings and recover their original matrix. The harness exhaustively tabulates the resulting map for reuse in the buffer tests.

## Bit buffer

The initial bit length is known. The state contains a 12-bit seed followed by a raw tail. Stop if the tail is empty, even when the seed has a witness. Otherwise stop when the seed has no witness. In all other cases replace the 12-bit prefix by its 11-bit coding and copy the whole tail unchanged. At the next step, the first old tail bit becomes the last bit of the new seed.

The output records the final seed in the tag, the remaining tail and its length. Reassemble the buffer, then reverse the replacement on the first 11 bits until reaching the known initial length. The implementation checks for noncanonical witness choices during decoding. The recorded tail length is a test assumption, with no cost analysis in this unit test.

Every input of length 12 through 17 round-tripped, a total of 258,048 buffers. The following trace shows four successive failures followed by a seed without a witness.

| Replacements | Seed | Tail |
| --- | --- | --- |
| 0 | 100000000000 | 00011 |
| 1 | 000000000010 | 0011 |
| 2 | 010000000000 | 011 |
| 3 | 000000000100 | 11 |
| 4 | 001000000001 | 1 |

The all-zero input of length 17 reaches the 12-bit terminal case after five replacements. Its final seed still has a witness. This demonstrates why a terminal tag must be allowed to hold the remaining seed without requiring another successful trial.
