# Exact singleton visibility in two alternating positive skinny rows

This is a new unmarked case beyond pin-internal forbidden witnesses: a singleton itself lies in every nonempty active grid class. Its position can nevertheless preserve either the full marked constant, or the same order with a different effective constant, or lose a whole power of n. The theorem identifies every placement for the template below.

Fix k≥2. Take active rows A below B and the columns A_1,B_1,...,A_k,B_k (each column has exactly one occupied positive cell in its named row). Add one tight singleton in any one of the 2k+1 positional gaps, and in any value gap below A, between A and B, or above B. Restrict the tight size to one (allowing zero as well does not affect an order, but may change a low-order leading constant). Call stage i the pair A_i,B_i. The distinct count at length n satisfies:

| Position of pin | Value rank relative to A,B | Distinct count |
|---|---|---|
| Before all columns or after all columns | Between the rows | ∼ n k^(n−1) |
| Between consecutive stages B_i,A_(i+1) | Between the rows | ∼ n k^(n−1) |
| Inside a stage A_i,B_i | Below both or above both | ∼ n k^(n−2) |
| Inside a stage A_i,B_i | Between the rows | ∼ k^n |
| Between consecutive stages B_i,A_(i+1) | Below both or above both | ∼ k^(n−1) |
| Before all columns or after all columns | Below both or above both | ∼ k^(n−1) |

For every fixed internal seam between stages with the pin row between A and B, the stronger result allows any length and either fixed monotone sign of the pin. The unmarked distinct count is then ∼ [n/(k−1)]k^n. If restricted to any fixed length ℓ≥1 the equivalent is n k^(n−ℓ). This includes the all-positive pin example (the pin-only pattern is always in the unbarriered active class).

## 1. Counting good marks

For total length n and pin length ℓ let m=n−ℓ. Choose A's size a between 0 and m, and allocate each of the a lowest active values independently to one of A's k cells and each of the other m−a to a B cell. Their ordering in each cell is forced. Thus the marked count is exactly (m+1)k^m. Call a mark good if all 2k active cells are nonempty. If a specific A cell is empty, number of marks is at most ∑_(a=0)^m (k−1)^a k^(m−a) ≤ k^(m+1), and likewise for a B cell. With k fixed, nongood marks have total count O(k^m) uniformly in ℓ. In particular the union over pin lengths of images lacking a good mark costs O(k^n).

## 2. Middle-row pins at exterior and seam gaps

The pin value, or the minimum pin value for a nonempty interval, is a+1 in one-based values. At an exterior x gap with singleton, x rank alone locates the pin. After deletion the positive active stages are increasing, with one descent between each neighboring pair on every good mark, because B_i values are above all A_(i+1) values. Thus the stages are intrinsically determined by their descents. The threshold a identifies the A and B portions of every stage. Consequently all good marks are injective on distinct permutations, proving the first row of the table.

If instead the middle-row pin lies at the jth internal seam, between stages j and j+1, then B_j exceeds every pin value and every pin value exceeds A_(j+1). A positive pin block creates two descents delimiting its interval, replacing the jth original single descent. These are the jth and (j+1)st descents of the resulting permutation when all stages have both portions nonempty. A negative pin block creates a chain of ℓ+1 consecutive descents, including the two boundary descents; every other descent is isolated since each stage contains at least two points and is increasing. The unique chain of consecutive descents of length at least two locates its interior ℓ pin points. These arguments identify the pin and its length without any supplied mark. The recovered a and active stage descent locations identify the entire mark. Hence good marks are injective across lengths ℓ≥1 for a fixed sign. Summing (n−ℓ+1)k^(n−ℓ)−O(k^(n−ℓ)) gives the stated equivalent, since ∑_(ℓ≥1)k^(−ℓ)=1/(k−1). Length zero contributes O(k^n). The same bound gives the fixed-length equivalent.

## 3. Extreme-value singleton inside a stage: the exact reciprocal factor

The singleton is the global minimum or maximum and is thus intrinsically located by value, independently of all decoding. Delete it and standardize the remaining permutation. On any good mark, each stage is one of exactly k maximal increasing runs since there are k−1 interstage descents. The known pin position in the original fixes the split inside stage j into its A_j part followed by B_j. Write u=max A_j and v=min B_j in standardized active values. Every candidate size a' that gives the same marked plot must satisfy u≤a'<v; for other stages one may split deterministically at threshold a'. In fact the set of **good** interpretations is exactly the integer thresholds in
\[
 [u,v-1]\ \cap\  \bigcap_{i=1}^k [\min(\text{stage }i),\,\max(\text{stage }i)-1].
\]
Stage and gap location do not change in any good interpretation. This formula handles all edge cases, including multiple threshold interpretations of one plot.

Under a uniform marked permutation, a is uniform on 0,...,m, so a and m−a diverge in probability. Conditional on these sizes, the counts from a backwards to u and from a+1 forwards to v are independent geometric-on-nonnegative tails with parameter 1−1/k until the finite row is exhausted; specifically U=a−u and V=v−(a+1) converge jointly to independent variables with P(U≥s)=P(V≥s)=(1−1/k)^s. Therefore v−u=1+U+V is tight. In contrast, the minima and maxima of each stage are well separated from a: the minimum A_i value is tight near 1 and maximum B_i value tight near m, by exactly the same independent-letter tail. A finite union proves that restricting the above intersection by the good conditions costs o(1) probability; goodness itself has probability 1-o(1) by section 1. Thus the good multiplicity converges in law to 1+U+V, and its reciprocal mean converges to
\[
 \int_0^1 \left(\frac{1/k}{1-(1-1/k)t}\right)^2 dt=\frac1k.
\]
The exact reciprocal weighting gives the distinct good count, and missing bad-only outputs are O(k^n), negligible compared to n k^(n−1). This proves the factor 1/k. Although the pin is perfectly recognized, the active-gridding inverse multiplicity is not one.

## 4. Every remaining placement loses the polynomial factor

A middle-row pin inside stage j concatenates increasingly with the rest of that stage, so all outputs lie in the positive k-column class. Conversely, any π in that class admits k ordered increasing blocks (possibly empty) with block j nonempty: align its r≤k nonempty maximal increasing runs in r consecutive positions containing j. Choose any point of block j as pin; all smaller values form row A, larger values row B, and each increasing block splits as prescribed. Thus the class is exactly the positive k-column class. Its distinct count is asymptotic to k^n: every word of length n in k labels specifies a marked gridding, and cuts are uniquely forced if there are k−1 descents. Outputs with fewer descents number at most (k−1)^n, and each has at most polynomial-in-n many marks, so the leading count is unaffected.

At an interstage seam, a below-both singleton can always be prepended to the next stage and an above-both singleton appended to the previous one. For outputs with k−1 descents the stage division is unique, so such an output is legal exactly when the global minimum belongs to the next stage (or maximum to the previous stage). To see sufficiency, delete that extreme point and put all remaining points in row A, with the inherited stage division; the singleton has the prescribed extreme rank. Among all k^n active marks the extremal value's prescribed stage fixes exactly one of the k choices, giving k^(n−1) marks, and the outputs or marks with fewer descents have exponentially smaller growth by the same polynomial bound. This proves the exact leading equivalent.

At an exterior gap an extreme-value pin deletes bijectively to the positive k-column class of length n−1: the insertion rank and end are fixed and any legal stage division of the remaining plot can be represented in row A alone. Thus its equivalent is again k^(n−1). Allowing the pin to be omitted as well does affect some constants in this low-order group (its outputs have order k^n); the displayed equivalents are for the prescribed singleton model. The leading equivalents in the other groups, of order n k^n up to fixed k-dependent constants, are unaffected by allowing the pin to be omitted.

## Significance and verification

The pin-alone forbidden-witness test from 3714 can never detect a singleton. This family nevertheless gives a sharp, complete position criterion, two different explicit asymptotic constants, and a class with a *positive* pin of arbitrary length whose internally increasing pattern never furnishes the witness. Recognition arises from interactions at the seam, not a forbidden pattern among the decorated points alone. This does not classify signed arbitrary templates or markers with multiple simultaneously unknown positions.

This extends the invisible inside-stage middle singleton example of 3713 in all k and contrasts the different visible placements. Background on monotone grid enumeration: [Alshammari–Bevan](https://arxiv.org/abs/2408.00607), not an external review or priority claim. The proof above is self-contained and does not require the large critical localization theorem. Dependency-free exact checker at `check.js` tests k=2,3, all singleton positions through n=7, both seam signs through n=8, and the exact good-threshold multiplicity formula. The proof and checker were reviewed independently within the project.
