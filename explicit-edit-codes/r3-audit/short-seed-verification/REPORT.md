# Short reversible seeds · independent verification

**Result.** All 18 symbolic obligations passed. Both exhaustive finite protocols matched their complete forward images, including every rejection. An integrated check recovered all 144 selected packets from the actual closure fixtures. No Lean proof is claimed. The symbolic result is a conditional left inverse for the short-seed packet and associated arithmetic. The algebraic interfaces and unverified steps are listed in [ASSUMPTIONS.md](ASSUMPTIONS.md).

## Statement and reconstruction

The larger proposed application concerns deterministic length-n codes over an ordered alphabet of q symbols, correcting t replacements of substrings of lengths at most b on either side, including empty words. For fixed t at least two and C positive, with q^b at most n^C, the target redundancy in symbols is
\[
(2t-1)\log_q n+O_t\big(b+\log_q(1+\log_q n)\big).
\]
The threshold may depend on t and C. The short-seed manuscript states the application for fixed q, t and b. Its seed improvement concerns auxiliary storage. The checks below do not establish the simultaneous alphabet-independent theorem.

For a fixed conditioning payload, let the failed seed determine a prefix-readable description of length D−c−1 bits. It recovers D independent affine binary coefficient rows and their right-hand sides, with c+1 ≤ D ≤ B. The original homogeneous case has D=rR and c=1. Set ℓ=⌈log₂B⌉, d=⌈log₂p⌉ and choose a≥B+ℓ+d. The ordered seed is (α,β) over the binary field of dimension a.

For the homogeneous application the formal rows are the polynomials u_j P_i. A putative nonempty binary relation uses a nonempty coefficient column j. The basis coefficient of u_j in its polynomial sum is a nonempty sum of the independent P_i, so the formal relation cannot vanish. The analogous assertion in the one-row affine case is direct. At α, the first dependent equation after s independent rows supplies a nonzero relation polynomial Q. Its evaluation must vanish because the resulting linear functional on β is zero. If Q(α) were nonzero, its inverse times an element of functional value one would contradict that identity. Thus α is among at most p−1 ordered roots.

| Case | Fields after header and one branch bit | Padding |
|---|---|---|
| Full rank | a bits for α, a−D free coordinates for β | 0 |
| First dependence at s | ℓ bits for s, s combination bits, d root-index bits, a−s free coordinates for β | a−D−ℓ−d |

Both lengths are 2a−c. The decoder uses the supplied system before it knows α, then recovers α before solving for β. At a pivot equation z+v·y=f, substitute z=f+v·y into every remaining equation. A dependence among the shorter rows would lift to a nonempty dependence among the originals by adding the pivot row with coefficient equal to the aggregate discarded column. This proves the smaller system independent. Induction gives exactly a−s free coordinates and unique reconstruction for a realized affine system. The proof applies even if the test chooses the description adaptively. For c=1 the inverse cuts the current buffer after 2a−1 bits, exposing the precise suffix used for conditioning at the preceding step.

## Machine checks

| Files | Content and result |
|---|---|
| verify.py, obligations/01–07, formal.log | Unbounded sequence slice identity, local binary elimination, pairing implication, root-index inequalities and both bit budgets. Each input has satisfiable premises and an unsatisfiable counterexample query. |
| obligations/08–12 | Same decoder in both branch proofs, injectivity via its left inverse, image membership via recompression and the one-bit retry inverse. |
| obligations/13–18 | History invariant base and step, reduced K, description slack and two witness-size inequalities. |
| exhaustive.py, exhaustive.log | Independent GF(256) arithmetic modulo 0x11d. A full multiplicative cycle verifies the field. Both modes check every 16-bit seed and every 15-bit packet, measuring the forward image separately from the decoder. |
| intersection_check.py, intersection.log | Uses the R2 fixture factory, closure routine and serialized bubble codec. Recomputes saturation, row supports, connected components, fixture projection, scalar equations, first relation and inverse separately from the supplied intersection and seed implementations. |

| Finite mode | Qualifying witness–seed triples | Adaptive failures | Off-image packets rejected | Collisions, false accepts, false rejects |
|---|---:|---:|---:|---:|
| Two-row homogeneous | 17,712 | 14,354 | 18,414 | 0, 0, 0 |
| Variable-length affine | 16,512 | 8,192 | 24,576 | 0, 0, 0 |

The affine mode exercises D=3 and D=4 in both branches, including nonzero right-hand sides, invalid ranks and nonzero padding. The adaptive test uses independent deterministic tie breaking. A raw triple can be valid but noncanonical for that seed. Recompression rejected 3,358 and 8,320 such packets respectively. Both modes also rejected four malformed length or alphabet examples apiece. Root selection here enumerates the 256 points, so this finite experiment does not verify the efficient trace splitter.

The closure tests use the nine supplied finite catalogues at both K=h and K=⌈h/⌈log₂h⌉⌉. The 18 runs each check eight points, namely 0, 1, z, z+1, z²+1, z³+1, z³+z²+z+1 and z¹⁰²⁴. Of 144 failed seeds, 18 gave full rank, 90 had first dependence inside a 1,024-equation block and 108 had a nonzero root index. Those categories overlap. There were 18 additional ordinary acceptances. The point order is binary integer order. For the small points, checking the first 16 field elements covers every possible preceding root. At the large point the rows have full rank. Products are unreduced since their degrees are below a, and β is represented by dual coordinates. This uses a fixture-specific injective projection, deliberately chosen vanishing seeds, and restricted alphabets and catalogues. It does not implement all irregular tests or a full protected tag.

## Reproduce

From this directory run Python 3.10 or newer with assertions enabled. The symbolic driver requires native libz3. Tested with Python 3.12.16 and Z3 4.13.3. The 18 generated SMT-LIB inputs may also be checked individually with a compatible Z3 command-line executable. Expect sat then unsat in each file.

```sh
python3 -B verify.py
python3 -B exhaustive.py
python3 -B intersection_check.py ../r2/Moonshot-Research/edits/closure
```

The first two commands are self-contained apart from their runtimes. The last accepts a path to the R2 closure source directory containing test_closure.py, extract.py and witness_codec.py. It imports those files only for fixtures, analysis and bubble serialization. If the directory was relocated, supply that path. The outputs are recorded in formal.log, exhaustive.log and intersection.log. The source and transcript checksums are in SHA256SUMS.txt.
