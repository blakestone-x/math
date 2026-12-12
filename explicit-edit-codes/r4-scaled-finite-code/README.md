# A 2,945-bit finite code for two binary edits

The encoder takes a 2,945-bit message and emits 10,180 bits. The decoder corrects any two insertions, deletions or substitutions in total. The rate is 2,945/10,180, or about **28.93%**. The earlier six-payload check carried 18 bits at the same length.

The additional information comes primarily from using a distance-five Reed–Solomon code in the formerly fixed gaps. The local closure problem still has six classes. The experiment provides a larger finite code and an exact verification method. It makes no claim of a new asymptotic rate, optimality or a faster general catalogue algorithm.

## Reproduce

Use Python 3.10 or later from this directory. No external packages, downloads or compilers are needed to encode, decode or verify the supplied template.

```sh
python3 -B verify.py
```

The expected output is in `results.txt`. To regenerate the design search, run `python3 -B sweep.py` with g++ supporting C++17. The output in `sweep.txt` lists all 51 trials. The script compiles `construct.cpp` in a temporary directory and compares the winning layout with `pattern.txt`.

```python
from scaled import MSG, encode, decode

message = (1 << (MSG-1)) + 7
word = encode(message)
received = "1" + word[:300] + word[301:]
assert decode(received) == message
```

Messages are nonnegative integers below 2^2945. Leading zeros are implicit. The default decoder verifies radius and frame membership after reversing the seed transformations.

## Design search and limits

The 10,080-bit payload has 11 distinguished binary centers at multiples of 840. Each uses an unchanged context extending 98 letters in either direction. The 100-bit suffix repeats each of the 20 raw tag bits five times. The manuscript's geometry gives h = 14, k = 31, L = 99, D = 808 and reduced closure threshold K = 4. These parameters and the short 16-bit field seed carry over from the small experiment.

The search fills the remaining gaps with blocks of a fixed width. Each block has some variable positions. For each shift of one to four places its fixed letters must conflict with a shifted copy. At every step the search checks that every two 31-letter windows disagree at a position fixed in both. If no usable block fits, the search can fill that slot with constants or backtrack. This finite search uses a deterministic xorshift sequence. The verifier independently checks the supplied template by packed sets of previous starts.

The first trial, width seven with one variable bit, has room for 1,105 message bits under the stated grouping rule. The best tested layout uses width ten with four variable bits at the end and generator seed 11. It has 746 usable slots. The 744 used slots form 248 symbols, with four parity symbols. The search only screens the alternative layouts for capacity. The full encoder, decoder and proof below apply to the winning layout.

The fixed 197-letter intervals consume 2,167 payload positions. In this particular layout the intervening gaps fit at most 788 complete ten-letter blocks. Grouping three blocks per symbol and reserving four parity symbols gives an upper bound of 12(floor(788/3) − 4) + 17 = 3,113 message bits under these choices. The winning code is 168 bits below this layout bound. Reducing the six fixed marker bits or allowing data in the protected local contexts would change the bound. Neither change is justified by the present proof.

## Why the local closure remains valid

The pattern uses 0 and 1 for fixed bits, an asterisk for each core center and a question mark for each potential data bit. Unused variable positions are set to zero. The 10,050 starts of 31-letter windows give 50,496,225 pairs. The verifier checks a disagreement in fixed letters for every pair, even if two distinct completions of the template are used. Every completion is therefore k-unique.

Each core center has local word length 197. Every gram of a local rule lies wholly inside such a word. If any gram of a completed payload matches such a gram, its first 31 letters force the same start by the fixed disagreements. These intervals have no variable data bits. Membership in every rule support, every nonzero projection column and every color coordinate used by elimination is thus independent of the additional data. The same argument fixes each root position and each source lookup used by the witness codec. Ordinary payload labels and all failure decisions factor through the six core classes. The verifier also reruns the full gram engine on 18 nonzero-data cases.

The binary center masks in public index order are 0, 960, 341, 1365, 51 and 15, with low bit first. The catalogue includes every directed distance-four pair in this six-class domain for fixed data. The difference between 341 and 1365 is the only irregular pair. The marker words 0100110 and 0101110 cannot overlap at displacements up to four. Every different center therefore forces a separate edit in any record of at most four edits. The 840-letter spacing and endpoint margins make records changing four centers regular. The catalogue has eight orientations, including a triangle and a disjoint edge. Classes 0 and 960 are reserved for one-bit tails. The long-message retry graph ends before those tails can occur. The catalogue is a conservative superset of the transitions used by the long code.

The engine in `core.py` uses the three local helpers in `r2/`. They are unchanged copies of the project's finite closure engine, witness codec and field arithmetic. It computes the least support closure and includes non-enlarging equations. It recovers the lexicographically first color solution or extracts a pair of killed independent rules. Their long three-window descriptions are indexed in a dictionary built from the payload class. The irregular mode has a unique candidate and needs no header bits. The regular header takes two bits. This finite indexing and the four-coordinate projection are valid only on the checked domain. The verified joint span of differences has 16 elements. The large-block branch is outside this example.

The two-bit hash uses a seed of two GF(256) elements. The failed-seed record sends the full-rank or deficient-constraint branch. The latter carries the first dependence, the earlier coefficients and a root index. Both send the free coordinates of the second field element. Inversion verifies recompression. The checks cover all 65,536 seeds on all six classes, every possible 15-bit compressed record and both failure modes. The count of 4,480 supplied-window cases in the output refers to these tests, without weighting by the number of full messages.

## Indexing and exact retry coverage

The leading 16 bits form the current seed. For a tail of length at least two, use its first two bits to select one of the last four core classes. Prepend a one to the remaining bits and pad on the left with zeros to obtain 2,928 data bits. The delimiter makes the tail invertible. The finite indexing domain for all possible lengths one through 2,929 contains 2^2930 − 2 payloads. A one-bit tail uses a reserved class and all-zero data.

On failure replace the 16-bit seed by its 15-bit record, then re-index the shorter tail. Inversion cuts at 15, reads the previous tail and recovers the omitted bit through the inverse for that class. A terminal frame remains defined at length 16. The finite verification proves it is unreachable for the chosen message length.

The exact control state is a seed s and a two-bit prefix ab. At a failure the next seed is the compressed record followed by a. Its class prefix is bc, where c can be either value. This transition is reversible at fixed depth. The last bit of the new seed gives a and the class prefix gives b, so the correct dictionary is known. Every path fixes 18 plus its depth in initial bits. The remaining suffix is arbitrary.

The verifier visits 393,296 states, checks each accepted prefix on a full representative, and verifies that 327,720 disjoint accepted prefixes exhaust all 2^34 control prefixes by integer weights. The maximum number of failures is 16. At depth j the 2,928 data bits are j zeros, one delimiter and 2,927 − j unchanged suffix bits. These arbitrary bits are recovered by the carrier proof below. Together these arguments cover all 2^2945 messages. The check does not enumerate that many individual words.

## Why all two-edit outcomes decode

**Core and tag.** An intact seven-letter core marker remains within two places of its original start. The eleven-letter read interval cannot contain both opposing markers. At most two markers can be damaged. The verifier checks all 2,048 local windows and every combination of two or fewer flips or erasures for each candidate configuration, using 243 cases per ordinary configuration. Distinct equal-tag candidates are separated by at least five center changes. The color and seed are both used. Removing the color leaves a pair differing at four centers with identical remaining tag fields.

Each five-bit tag block is read at its original position with zero padding on the right. A single insertion, deletion or substitution reduces the copies of its original bit in that interval by at most one. Two edits leave at least three. The verifier tests every one-edit transition on the five-letter interval and its two neighboring bits. This proof covers shifts at the payload boundary.

**Data.** Each ten-bit block starts with a fixed six-bit prefix having no period from one through four. The shifted read window has at most one matching prefix at starts within two of the prescribed start. An untouched block is therefore read exactly. The verifier checks all 16,384 neighborhoods for each of the 42 prefixes. Missing prefixes give an arbitrary zero symbol. Each edit can damage at most one data block, since original blocks are disjoint and an insertion between blocks does not damage either. Three consecutive block values form one 12-bit symbol. At most two symbols can be wrong, even if both edits are in one group.

**Carrier.** The field GF(4096) uses modulus 0x1053. The four parity checks sum symbol values against 1, a, a² and a³ at distinct locators a = 1 through 248. Any four columns form a nonsingular Vandermonde matrix. The encoder solves the last four positions systematically. Linearity reduces encoding verification to all 244 unit columns.

For errors X,Y at distinct locators a,b let Sᵢ = aⁱX + bⁱY. Write Δ = S₁² + S₀S₂. The verifier evaluates the actual locator formulas on symbolic linear forms in X,Y, using triples of quadratic coefficients for each of the 30,628 location pairs. It checks

- Δ = (a+b)²XY
- S₁S₂ + S₀S₃ = (a+b)Δ
- S₂² + S₁S₃ = abΔ
- S₁ + bS₀ = (a+b)X

Two nonzero errors give Δ nonzero, so the decoder recovers a+b and ab, finds the two roots and solves for X and Y. With a single error the locator is S₁/S₀ and the magnitude is S₀. The zero syndrome needs no correction. This includes equal nonzero magnitudes and does not assume that S₀ is nonzero for two errors.

The core and carrier arguments each allow two damaged observations independently, which covers a superset of physical outcomes. The verifier additionally checks 1,088 explicit two-edit transmissions and 21 words with the full radius test. A distance check protects the default interface against off-channel inputs.
