# Final entries: software, computing systems and machine learning

Round two, 2026-12-17, after the search audit. This file holds only the entries the
audit changed; the other eight are unchanged in `revised.md`. In both entries the
Question, Counts as an answer and Checker paragraphs are byte-identical to
`revised.md`; only Known, Status and Sources carry the audit's findings.

## CODE-03 · Safety of Rust's atomically reference-counted pointer, with races

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool on the approved list of the
model-checking/verify-rust-std repository, that the twelve public unsafe functions of
`Arc` and `Weak` named in its Challenge 27 meet stated safety contracts, and that at
least 44 of the 58 other functions the challenge lists are free of its listed
undefined behaviours, data races included?

**Counts as an answer.** Yes: the Challenge 27 file reads Resolved, and the merged
solution verifies contracts on all twelve unsafe functions and proves at least 44 of
the 58 (the challenge's 75%), by a method that covers executions with several
threads. Proofs may be limited, as the challenge allows, to primitive element types
and the standard library's allocators. No: cannot be shown. Partial: merged proofs
that fall short, such as the twelve alone, fewer than 44, or proofs valid for one
thread only; or a complete public proof that is not merged. Tests and proofs of a
hand-written model count for nothing.

**Checker.** The repository's CI reruns the proofs with the approved tools on each
pull request and decides that they pass. Two members of the review committee must
approve before merging; they decide whether the contracts meet the challenge's
criteria, and the status line of the challenge file records it [3]. A reader checks
the two conditions added here, in hours: the count of at least 44, and that the proof
method covers executions with several threads.

**Known.** The challenge opened on 2025-06-01 with a 10,000 USD reward; on
2026-12-17 its file reads Open [1]. It lists 12 public unsafe functions and 58
others, of which at least 75% must be proved, and requires absence of data
races, a difficulty shared with Challenge 7 on atomic types, Open since
2024-10-30 [1][2]. The repository's `Arc` source carries no Kani harness [5]. A
June 2026 paper reports 29 challenges published by March 2026, from over 450
pull requests by 21 or more external contributors, and that Challenges 7 and
27, the two on concurrency, have no accepted solutions [6].

**Posed by.** The Rust standard library verification effort, Challenge 27, tracking
issue 383 [1]. Sharpened here: 75% is counted as 44 of 58; a proof that leaves out
data races, and a complete proof outside the repository, are both ruled partial.

**Why it matters.** `Arc` is how Rust programs share data between threads; an error
in its counting frees memory still in use, in any program, however carefully written.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge
BTreeMap node OR smallsort OR Arc resolved 2026"; audit, "verify-rust-std
Challenge 27 Arc Weak verification data races VeriFast solved". Read: the
challenge file at branch main, "Status: Open"; the repository's "arc.rs".
Nearest result: arXiv:2606.17374v1, read by the audit, which confirms no
accepted solution and dates that to June 2026, superseding an October 2025
survey [4][6]. The tracking issue could not be opened.

**Sources.**
1. Rust standard library verification book. Challenge 27: Verify atomically reference-counted Cell implementation. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0027-arc.md (seen: page)
2. The same book. Challenge 7: Safety of Methods for Atomic Types and Atomic Intrinsics. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0007-atomic-types.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)
5. The same repository, its copy of the `Arc` source, to which `alloc::sync` points. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/library/alloc/src/rcs/arc.rs (seen: page)
6. Cook, Delmas, Hassan, Jacobs, Jhala, Kumar, Monteiro, Nguyen, Rumbul, Tautschnig, Val, Zech. Verifying the Rust Standard Library. Version 1, 16 June 2026. arXiv:2606.17374 (seen: page)

## CODE-08 · The smallest self-extracting archive of enwik9

`kind: record` `reach: compute` `checker: P` `cost: one decompression run, days on one machine`

**Question.** What is the smallest total size, in bytes, of a compressed file plus the
program that restores from it the 1 GB Wikipedia extract enwik9 exactly, among
entries that keep within the time, memory and disk limits of the Hutter Prize rules
in force when the entry is submitted?

**Counts as an answer.** The end of this record is a proof of a lower bound equal to
the best total; none is expected. Partial: an entry that the prize committee confirms
as a new record, that is, one it has reproduced within the limits and whose total is
below every total it had confirmed before. No partial credit for totals reached
outside the resource limits, on other files, or not confirmed by the committee,
whatever their size.

**Checker.** The prize committee decides whether an entry kept the limits and is a
record: it runs the decompressor on hardware of the class the rules name [3]. Anyone
holding the published entry can repeat the check: run it, compare the output with
enwik9 byte for byte, and add the sizes of archive and decompressor. One run takes
days on one machine; the 2024 winner reports 65 hours [5].

**Known.** Reported from search summaries: three 2026 entries were awarded
together on 30 September 2026: cmix-lex, 109,671,639 bytes (26 June);
cmix-obias, 108,521,870 bytes (19 July); and fx2-cmix-transformer, 100,424,672
bytes (24 July), now the standing record [1][6]. A tracker's compression factor
of 9.96 is consistent with that total [2]. The prize's own rules page was not
retrieved, so its reported "about 110MB" is neither confirmed nor refuted [3].
The 2024 winner fx2-cmix totalled 110,793,128 bytes, awarded 8 October 2024,
under a limit of 70000/T hours at Geekbench score T [5]. The fx3-cmix README
reads "Unsubmitted" at 109,607,100 bytes [7].

**Posed by.** Marcus Hutter's prize for compressing human knowledge, with enwik9 as
the test file [3][4]. Sharpened here: a new record is defined by the committee's
confirmation against every earlier confirmed total, not by a figure fixed in this
entry.

**Why it matters.** Lossless compression of a fixed text under fixed resources is a
measure of language modelling that leaves no room for leaked test data.

**Status.** Open as of 2026-12-17. Searched: "Hutter Prize enwik9 current
record bytes 2026"; audit, "Hutter Prize enwik9 record 2026 smallest archive
plus decompressor bytes awarded committee". Read: the fx2-cmix and fx3-cmix
"README.md" files. Nearest result: 100,424,672 bytes, reported as awarded on 30
September 2026 [6]; the audit found no smaller committee-recognised total, and
did not retrieve the prize's own page.

**Sources.**
1. Wikipedia. Hutter Prize, table of winners. https://en.wikipedia.org/wiki/Hutter_Prize (seen: search)
2. Epoch AI. Hutter Prize data page, updated 6 October 2026. https://epoch.ai/data/hutter-prize (seen: search)
3. Hutter. Prize rules. https://www.hutter1.net/prize/hrules.htm (seen: search)
4. Mahoney. About the test data. https://cs.fit.edu/~mmahoney/compression/textdata.html (seen: search)
5. fx2-cmix repository (owner kaitz), README of the entry awarded in October 2024, branch main, read 2026-12-17. https://raw.githubusercontent.com/kaitz/fx2-cmix/main/README.md (seen: page)
6. Hutter Prize mailing list. Write-up of 30 September 2026 reporting the award of the three 2026 entries. https://groups.google.com/g/hutter-prize/c/9XdLqqAw2fo/m/cUThqcWNBAAJ (seen: search)
7. fx3-cmix repository (owner kaitz), README of an entry marked "Unsubmitted", branch main, read 2026-12-17. https://raw.githubusercontent.com/kaitz/fx3-cmix/main/README.md (seen: page)
