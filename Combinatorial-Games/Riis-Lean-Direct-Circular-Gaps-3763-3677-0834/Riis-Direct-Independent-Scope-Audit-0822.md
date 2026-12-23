# Independent source, scope and exact arithmetic audit

A separate internal referee reviewed the exact Lean source and compiler receipts on December 23, 2026, without recompiling Lean. The generic CF filter, inverse candidate selection, full successor sweep, block coverage and compact periodic-copy guards passed the mathematical and source-scope review. This is internal independent verification, not external peer review or independent kernel replay.

The referee independently parsed all 12 × 14 block declarations and every one of the 168 exact checks in the B3763 two-coefficient source, checking their matching A/B block indices and complete final references. The original literal catalogs contain 706 and 1,285 representatives, respectively. Their block flattening identities were independently confirmed; the author kernel also proves these identities without axioms.

The independent Python replay screened **every** representative pair using exact integers, not the Lean sweep ordering. It computed the transformed quotient/remainder, selected both possible integer multiples and both signed modular-inverse candidates, enforced the original coefficient cap and excluded only the permitted exact zero shift at identical representative.

- One coefficient: 45 near pairs, 37 permitted signed candidates; minimum over screened candidates 551,312,633,075 exceeds certified gap 549,755,814,832 by 1,556,818,243.
- Two coefficients: 1,586 near pairs, 234 permitted signed candidates; minimum over screened candidates 310,526,376 exceeds certified gap 268,436,400 by 42,089,976. A minimizing screened triple is (2967392888437, 2144523897860763, 754).

These minima refer to screened candidates, not an asserted exact global minimum. The proved filter excludes all unscreened forbidden gaps. The audit confirms exact integer threshold arithmetic, not the real-log transfer or full Riis Question 2 formalization. At the time of this audit only the ONE theorem and seven TWO block groups had completed the actual author kernel; later compiler receipts must be checked separately.

Reviewed source SHA-256 (selected core):

- `RiisDirectCFFilterFormal.lean` a03b2e49840a29a659a41eda5c5ba684fc11529b9b768e0a360b61285f70ec47
- `RiisDirectCFSweepFormal.lean` 331a5f890fb4fbe3cc4c8d33d6c0a50cab9cf4162fc152f02c8949f63cd8ce7e
- `RiisDirectCFBlocksFormal.lean` 4083531103c7de31f3ae53b6dbd969dedab1d8f0d3e833d58063ffd453daac51
- `RiisDirectCFCompactFormal.lean` 696c83b806f19d5810d7b860540a0151f4ab88f3c9efe86f278f4a8cb4038429
- `RiisDirectCircleWitnessFormal.lean` 879204a9711e0571c749e0b1cc40518d301a2ad726eefb07d8f5479166f8f532
- `RiisDirectStage3763FullData.lean` 2c4ca8fa7b557ef216bb10e9a6b075fe7717a7a49830cbc68802878a40d9859c
- `RiisDirectStage3763CFOne.lean` c2d22d29231cb82502853b40222ef9fd74e95424694c7818166d0bd31eb1847b
- `RiisDirectStage3763CFTwoData.lean` 17debef443c4db32fb88beb46ae05d131612231f565c294f67f08272b5940a2f
- `RiisDirectStage3763CFTwo.lean` a938f4e64b8dad4e53d617bdca03c5f2579499c3129078e8c15d6a0dee080589
