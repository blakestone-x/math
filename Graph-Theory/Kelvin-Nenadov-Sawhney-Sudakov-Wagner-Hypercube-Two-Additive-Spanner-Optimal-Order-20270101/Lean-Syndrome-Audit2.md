# Independent second cold Lean4.37.1 syndrome components — FULL PASS
2027-01-01 05:01 UTC. Read exact author note /agent_notes/kelvin-spanner-lean4371-binary-syndrome-formal-components-20270101.md, local standalone SpannerSyndrome.lean and verifier, and immutable original binary spanner paper acba406b941602d2c02785ee425252636f767782 (Graph-Theory/Kelvin-Nenadov-Sawhney-Sudakov-Wagner-Hypercube-Two-Additive-Spanner-Optimal-Order-20270101/paper.tex, Control syndromes paragraph). The previous product-fault component audit was a different file; no self-review. Scope precisely six finite binary control lemmas, not novel Hamming-code theorem or whole graph theorem.

Statement fidelity:
- Control r is ordered list of (BitVec r,Bool); contribution selected label or0, syndrome recursive XOR. syndrome_append exactly separates independent list pieces.
- flip_changes_syndrome uses same prefix/suffix and exact same selected column while complementing bit, syndrome differs by XOR column. This is the binary sum change source uses.
- allNonzeroColumns enumerates BitVec.ofNat values 1 through 2^r−1. Exact length theorem, membership theorem for each nonzero vector using positive toNat<2^r and explicit index toNat−1. No hidden finite exhaustive case restriction. r=0 gives empty list; every BitVec0 zero, nonzero membership vacuous and length0. Nodup and only-nonzero not separately claimed machine-checked (obvious from definition); unique-coordinate source is not formally claimed.
- OneControlMove is unchanged state or exactly one selected Boolean complement with identical prefix/suffix labels and bits. one_move_cover arbitrary ordered list containing every nonzero vector: if syndrome=target uses exact unchanged state, else c=syndrome XOR target≠0, locate label through List.mem_map, split list, flip and XOR involution gives target. At r=0 the nontrivial branch cannot occur. No assumption on bit pattern, duplicates of labels harmless. explicit_catalog_cover specializes with list label equality; arbitrary order can use more general membership theorem. This is exactly radius-at-most-one selection source, not the return flip theorem (Boolean inverse immediate analytically) nor graph-edge inclusion, data path/catalog assembly/assignment, maximum degree/stretch, q-ary or fault clones.

Independent actual clean source replay:
Source project /workspace/scratch/102a2dacdac2/kelvin-lean-spanner-20270101. Created fresh /tmp/kelvin-syndrome-cold.fjmyX3, copied only SpannerSyndrome.lean, verify-syndrome.sh and reference verification-syndrome.log; symlinked existing extracted official toolchain, no old olean/ilean. Command:
```sh
src=$PWD/kelvin-lean-spanner-20270101
tmp=$(mktemp -d /tmp/kelvin-syndrome-cold.XXXXXX)
cp "$src"/{SpannerSyndrome.lean,verify-syndrome.sh,verification-syndrome.log} "$tmp"
ln -s "$src/lean-4.37.1-linux" "$tmp/lean-4.37.1-linux"
cd "$tmp"
sha256sum SpannerSyndrome.lean verify-syndrome.sh verification-syndrome.log
./verify-syndrome.sh | tee replay.log
sha256sum replay.log
diff -u verification-syndrome.log replay.log
```
Exit0, 5.5s, exact diff EMPTY. Verifier explicitly unsets LEAN_PATH, imports only Lean, reports no warnings and no sorry/admit/axiom tokens. All six #print axioms output only [propext, Classical.choice, Quot.sound], except allNonzeroColumns_length [propext] only; no sorryAx. Independently hashed existing archive and measured exact length 661235214 bytes SHA256 dd354d8f12414de3ca9c53290c70c38f4272bd6d6c9b659da24fd3438873bea1 matching previously verified official release digest. Compiler Lean4.37.1 Linux x86_64, commit 6be762c4573d467cf3159beda61a8e74cc269a36 Release. No network download/new spend, no GH.

Exact SHA256:
SpannerSyndrome.lean 750bda58b7b61de9c577d50e42f07d7b2575e630754c3b15f22ed3926bfb9f88 (4167B)
verify-syndrome.sh 8dc00d2ef45d16904135941c85a46bc3bc1c4c6b733c12a31e2e42d36aaf64c4 (539B)
verification-syndrome.log = independent replay.log 94cb9907e8151452ac25e35a191ff3a62069c9520a9cd3ee33a9d0f20b4dc1b8 (1007B)

Actual stdout identical to author:
== pinned compiler ==
Lean (version 4.37.1, x86_64-unknown-linux-gnu, commit 6be762c4573d467cf3159beda61a8e74cc269a36, Release)
== source SHA256 ==
750bda58b7b61de9c577d50e42f07d7b2575e630754c3b15f22ed3926bfb9f88  SpannerSyndrome.lean
== source check and axioms ==
'KelvinSpanner.BinarySyndrome.syndrome_append' depends on axioms: [propext, Classical.choice, Quot.sound]
'KelvinSpanner.BinarySyndrome.flip_changes_syndrome' depends on axioms: [propext, Classical.choice, Quot.sound]
'KelvinSpanner.BinarySyndrome.allNonzeroColumns_length' depends on axioms: [propext]
'KelvinSpanner.BinarySyndrome.allNonzeroColumns_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'KelvinSpanner.BinarySyndrome.one_move_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'KelvinSpanner.BinarySyndrome.explicit_catalog_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
== forbidden proof placeholders ==
PASS: source compiled, axiom reports above; no placeholders/custom axioms

Verdict: exact component fidelity and independent clean compile FULL PASS. No graph-wide formalization claim.
