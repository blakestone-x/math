# Graph-indexed bag deletion transfer: author Lean source and fresh pinned wrapper PASS

Recovery4, author of reviewed Blanco paper and formal proof. Exact source manuscript original f2c7829349eca46cfc2fe8ef6c8f090f0c745a89eacec708b5f3a9f7cd4ae955, reviewed v2 f3a3d434780b1cac470cf8c91b37cc719982d1c378d1754de94b839c4bdd5558. This is author-local formal proof plus fresh object rebuild and standalone importer, not independent public build. **Full deletion-transfer lemma, actual graph and decomposition construction, is machine checked**, as is its lower-obstruction transfer. Original high-connectivity/connected-treewidth corollary via published prior theorem and apex join, and prior minor-index to spanning-tree equivalence, are not themselves formalized here. No external mathematical acceptance.

## Exact imported proposition
```
BlancoDeletion.graph_indexed_decomposition_deletion_transfer.{u_1} {V : Type u_1} [DecidableEq V] (H T : SimpleGraph V)
  (B : V → Finset V) (hTH : T ≤ H) (hT : T.IsTree) (hB : BlancoDeletion.BagDecomposition H T B) (k : ℕ)
  (hsize : ∀ (t : V), (B t).card ≤ k) (S : Finset V) (hG : (SimpleGraph.induce (BlancoDeletion.keep S) H).Connected) :
  ∃ U,
    SimpleGraph.induce (BlancoDeletion.keep S) T ≤ U ∧
      U ≤ SimpleGraph.induce (BlancoDeletion.keep S) H ∧
        U.IsTree ∧
          BlancoDeletion.BagDecomposition (SimpleGraph.induce (BlancoDeletion.keep S) H) U (BlancoDeletion.repair S B) ∧
            (∀ (t : ↑(BlancoDeletion.keep S)),
                (BlancoDeletion.repair S B t).card ≤ k + (BlancoDeletion.core S B).card) ∧
              ∀ (t : ↑(BlancoDeletion.keep S)), (BlancoDeletion.repair S B t).card ≤ (S.card + 1) * k
```
Here k is maximum bag cardinality (conventional width+1), actual T and U are Mathlib SimpleGraph trees on full original and retained types, induced graph is actual SimpleGraph.induce. Finset S deletes finite indices/vertices; no finite graph hypothesis required in formal theorem beyond finite bags and deletion, so finite source graphs special case. The replacement bag `repair S B t` is exactly retained old bag union the retained vertex union of all deleted bags, with all bag elements restricted to actual retained subtype. The existence conclusion includes U extends forest T-S and U spanning subgraph of H-S. All vertex/edge coverage and actual occurrence connectivity verified.

Actual imported equivalence:
```
BlancoDeletion.bagDecomposition_iff_connected_occurrences (H T : SimpleGraph V) (B : V → Finset V) :
    BlancoDeletion.BagDecomposition H T B ↔
    (∀ (v w : V), H.Adj v w → ∃ t, v ∈ B t ∧ w ∈ B t) ∧ ∀ (v : V), (SimpleGraph.induce {t | v ∈ B t} T).Connected
```
Thus the occurrence-walk encoding precisely matches standard connected occurrence sets, including nonempty coverage. It is not an assumed surrogate. The graph forest extension uses Mathlib's actual acyclic subgraph extension theorem. If a vertex occurs in deleted bags it is globally added; otherwise actual T walk avoids deleted vertices, is induced onto retained forest, then mapped into U preserving support, proving occurrence connectivity. Finset union-card and bUnion-card estimate exact sharpened and simplified cardinalities. The result `bounded_index_decomposition_delete` gives direct existence inequality and `obstruction_transfer` its exact contrapositive for lower bounds, without minimization machinery. The fully formalized construction is the main new theorem (1); the paper's apex application Theorem2 rests on this and published source Theorem2 plus elementary graph facts still prose-audited.

## Immutable files
Durable notes all read back and verified exact original source bytes/hash. Prefix `the corresponding research note` plus filename + `-20261225`:
| Filename | Bytes | SHA256 |
|---|---:|---|
| BlancoDeletion.lean |9719|60a51208d718dd701804305ee27204484aeb7411732ca6a557824d4de4a5160f|
| Check.lean |531|4d72bfd0a38ab458d449af790ba91314ac04d262bea0aa88bda52a4e27ce4769|
| build.sh |1645|baefbdeb21ff497ea9b606af5eda1542b8304595847b424c4844511c7db08b96|
| lean-toolchain |29|1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76|
| lakefile.lean |244|f4dc7532dd41e3ba7165b681559359feedf00e94766fe98c87a50240361f9e58|
| lake-manifest.json |3186|81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0|

## Actual verification
Local workspace `the local working directory`. Official Lean 4.30.0-rc1 release commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Nine pinned dependency revisions checked by wrapper. Actual fresh wrapper command:
```bash
ROOT=$(dirname "$PWD")
BLANCO_DELETION_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" \
 LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" bash build.sh
```
Fresh proof object directory the fresh proof directory source module EXIT0, modern public standalone importer Check.lean EXIT0, overall wrapper EXIT0. Source 8 axioms reports, importer 4, total 12 standard reports; each [propext, Classical.choice, Quot.sound] or [propext, Quot.sound]. No sorry/admit/axiom keyword declaration, no sorryAx. Only two benign unused-section-variable linter warnings.
Fresh object SHA:
- BlancoDeletion.olean b71010cfa30ff236cc15e0eb3107a2ae97a49c94f21d3034a332c1c9823fc2fa
- BlancoDeletion.olean.private 2321c174d97dc0862d5411e9d4abb1ead678cd235bcaea5417dad33c9470dff1
- BlancoDeletion.olean.server 8a7bb7f45f2afa746c9c6db8d54b2906f8e18ab083b3eba7c745295d7a838831

Separate independent public replay after publication should rebuild all exact sources, using fresh proof objects; wrapper checks dependency HEAD pins and modern standalone imported propositions. No independent public build claim yet. No separate solve count.
