# A binary affine seven-space has no thirteen-point Sidon set

**Lemma.** A set with all unordered pair sums distinct in an affine binary space of dimension at most seven has at most twelve points, and twelve is attained. In the [eight-hue intercept-one pair mask setting](erdos132-f64-eight-hue-intercept-one-pair-isolates.md), if the number of isolates is \(I=2,3,\) or \(4\), the digit direction dimension is therefore at least \(I+7\), namely \(9,10,\) or \(11\).

Assume thirteen Sidon points and translate one to zero. The remaining twelve column vectors have a binary kernel code of dimension at least five and minimum nonzero weight at least five. Weights one and two contradict distinctness; weights three and four would be a four-site zero-sum relation, using the origin in the weight-three case. Choose a five-dimensional subcode \(L\). Its minimum weight is exactly five by the elementary residual-length bound: for a minimum word of weight \(d\), puncture its support. The kernel of puncturing is exactly its span (any nonzero word supported on those \(d\) coordinates must equal it by minimum weight), and the residual has dimension one less and minimum weight at least \(\lceil d/2\rceil\). This is because among the two lifts of any nonzero residual word, a lift uses at most \(\lfloor d/2\rfloor\) coordinates of the removed support. Iterating, minimum weight at least six in dimension five would require length at least \(6+3+2+1+1=13>12\).

Puncture \(L\) on a fixed weight-five word \(c\); the residual is a binary \([7,4,\ge3]\) code. Any parity-check matrix for it has three rows and seven distinct nonzero columns, as dictated by minimum weight, so its columns are precisely all nonzero triples. Hence the all-ones word belongs to this code. Its nonzero even words all have weight four: weight two is forbidden, and weight six has a weight-one complement. The even subcode has dimension three because the weight-seven all-ones word is odd. The other seven odd words all have weight three, since weight one is forbidden and weight five has forbidden weight-two complement.

The coordinates on the five punctured positions define a linear map from the residual code into \(V=\mathbb F_2^5/\langle\mathbf1\rangle\): the two lifts of any residual word differ on those positions by the all-ones five-vector. The seven nonzero even residual words of weight four must have nonzero image, or one lift would have weight four. Their even subspace therefore maps injectively to a 3-dimensional subspace of \(V\). The seven odd residual words of weight three are in its other coset and have distinct images. Each image must be the class of a weight-two five-vector: both possible lift weights on the punctured positions must be at least two, so they are 2 and 3.

But no affine 3-space in \(V\) contains seven such weight-two classes. A nonzero functional on \(V\) is represented by a nonzero even word of length five, of weight two or four. Among the ten weight-two classes, a weight-two functional takes its two values on \(4,6\) classes (zero parity comes from choosing both positions in its support or both in its three-position complement), and a weight-four functional splits \(6,4\). Every affine 3-space in the 4-dimensional \(V\) is one of these functional level sets, with at most six weight-two classes. Contradiction.

For the stated application, in an intercept-one pair graph with \(I\) isolates the \(17-I\) nonisolates lie in an affine space of dimension at most \(\dim W-I+1\), by the independent isolate pairing equations from the pinned intercept-one argument. If \(I=2,3,4\) this is a Sidon set of at least thirteen; it cannot lie in dimension seven. Therefore \(\dim W-I+1\ge8\), as claimed. This is only a direction-dimension bound, not an exclusion of the remaining pair graphs.


## Sharpness

Identify binary vectors with their seven-bit integers. The twelve points

```text
0 1 2 4 8 16 32 64 85 91 102 105
```

give 66 distinct nonzero XORs of unordered pairs, as certified by this exact short replay:

```python
S = [0, 1, 2, 4, 8, 16, 32, 64, 85, 91, 102, 105]
P = {x ^ y for i, x in enumerate(S) for y in S[:i]}
assert len(P) == 66 and 0 not in P
```

The numerical maximum is also consistent with the complete classification in [Nagy, Table 2](https://publicatio.bibl.u-szeged.hu/37459/1/NagyOntheminimumHammingdistancebetweenvectorialBooleanandaffinefunctions2025.pdf#page=12). The argument above is an elementary proof of the upper bound and does not depend on the classification.
