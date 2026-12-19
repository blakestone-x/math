# Five-mark one-command offline replay

Use a complete repository checkout and keep the driver and its three local checkers in the packet directory under `Additive-Sumsets/`. The even-parameter checker in this packet is 3,241 bytes (Git blob 459ea6b47ad34e22ce1c0d6da5f362bd5e989a7d). The shape proofs use their original pinned Git blob IDs; the later endpoint-orbit census and the coefficient checkers are pinned below. Do not normalize line endings. Node reads direct filesystem files, and no package installation, Git command, or network is used during replay.

- Full replay: `node path/to/replay.cjs` (28 invocations).
- Quick nine diagnostics: `node path/to/replay.cjs --quick`. Does not certify all shape cases.
- File/command list: `node path/to/replay.cjs --list`.

The driver verifies the exact source bytes of every selected file before running any, then executes the published assertions without alteration, stops at first failure, and prints per-check status. Older shape/construction diagnostics are included for convenient review; full coverage uses all the exact anchor, strict endpoint, and interval checks.

| Job | Source relative to the packet | Git blob | Mode |
|:--|:--|:--|:--|
| endpoint certificate | `../five-mark-endpoint-critical-determinant-3936/check.cjs` | `74917edf10806016be2b0a92b13003e1c9456e60` | full |
| center anchor (s=1/2) | `../five-mark-global-upper-sector-and-elimination-3949/check-center.cjs` | `fb96ec77ea33cc36b36f61124d9a4f14d8eff179` | full |
| shape-test regression | `../five-mark-global-upper-sector-and-elimination-3949/check-shape.cjs` | `6d2d89e1d87e73e51b5237a1caa0c02d608f8577` | quick and full |
| anchor s=1/3 | `../five-mark-one-third-anchor-3951/check.cjs` | `8aa444406682ac108389c92238df687e038b3b33` | full |
| anchor s=1/6 | `../five-mark-rational-anchor-chain-3952/check-one-sixth.cjs` | `a275d8ff3f5dac232e46bfbd4c4017bccabbb115` | full |
| anchor s=1/12 | `../five-mark-rational-anchor-chain-3952/check-one-twelfth.cjs` | `dbcfd8d1cee86fcc90d34be1c7a9942cb7645308` | full |
| anchor s=1/24 | `../five-mark-rational-anchor-chain-3952/check-one-twenty-fourth.cjs` | `92ff6c22241f7dabb3add69afe1642b018969050` | full |
| anchor s=1/48 | `../five-mark-rational-anchor-chain-3952/check-one-forty-eighth.cjs` | `7f10524dfbb88fd621a32538cb65d5358cc970db` | full |
| initial local-window check | `../five-mark-rational-anchor-chain-3952/check-local.cjs` | `38a06738c2a19fdb926cccb5da2d5e062c574b2c` | quick and full |
| anchor s=1/96 | `../five-mark-deep-anchor-chain-3953/check-96.cjs` | `cdcae91d89244cf83f7c92d40e7bfa8ecaebec1a` | full |
| anchor s=1/192 | `../five-mark-deep-anchor-chain-3953/check-192.cjs` | `68b5ffd649741c9e03837918c75741e0ed5d88f2` | full |
| anchor s=1/384 | `../five-mark-deep-anchor-chain-3953/check-384.cjs` | `22f95297e595557897951b62fd3f666d5b6ebaea` | full |
| anchor s=1/768 | `../five-mark-deep-anchor-chain-3953/check-768.cjs` | `fbfd379f6ca974e08e8acbfce93650a441d738d2` | full |
| anchor s=1/1536 | `../five-mark-deep-anchor-chain-3953/check-1536.cjs` | `ecd549f1dd32cd3f48e2a106f3ea216221f41440` | full |
| anchor s=1/3072 | `../five-mark-deep-anchor-chain-3953/check-3072.cjs` | `91b78f7e827c088b311d4f3e198245533fc7a629` | full |
| anchor s=1/6144 | `../five-mark-deep-anchor-chain-3953/check-6144.cjs` | `dcdefba1c11065ae30e37440dddcf77747205b6e` | full |
| anchor s=1/12288 | `../five-mark-exact-diameter-3954/check-anchor.cjs 1 6144 1720361 6144000 60` | `bb4fe858a37cbb694e6a9cc49b2478110d82ccfb` | full |
| anchor s=1/36864 | `../five-mark-exact-diameter-3954/check-anchor.cjs 1 18432 5161001 18432000 60` | `bb4fe858a37cbb694e6a9cc49b2478110d82ccfb` | full |
| anchor s=1/110592 | `../five-mark-exact-diameter-3954/check-anchor.cjs 1 55296 15482921 55296000 60` | `bb4fe858a37cbb694e6a9cc49b2478110d82ccfb` | full |
| anchor s=1/331776 | `../five-mark-exact-diameter-3954/check-anchor.cjs 1 165888 46448681 165888000 60` | `bb4fe858a37cbb694e6a9cc49b2478110d82ccfb` | full |
| strict endpoint window | `../five-mark-exact-diameter-3954/check-endpoint.cjs` | `5c6eb7937f3b0fc9d37d6ecc4fa9d15e642f4a5b` | full |
| widened local-window check | `../five-mark-exact-diameter-3954/check-local.cjs` | `d4c6086f4595febe997811319a2977d354941b5a` | quick and full |
| interval cover | `../five-mark-exact-diameter-3954/check-cover.cjs` | `524b20149145ad6046f06bfe95b7f270c30391b8` | quick and full |
| original construction regression | `../five-mark-diameter-bounds-3827/check-five-marks.cjs` | `8648509a8f8ed6d02fb0716b136ca6540d1553e7` | quick and full |
| even-parameter construction and first-collision regression | `check-even-construction.cjs` | `459ea6b47ad34e22ce1c0d6da5f362bd5e989a7d` | quick and full |
| universal endpoint contact census | `../five-mark-full-critical-lattice-classification-3959/check.cjs` | `b5cc5d8f36925b41c59916decc0acfbb80ebc10a` | quick and full |
| edge coefficient chart and angular geometry | `check-edge-geometry.cjs` | `2e92411e506521252f3b7fb13f6e4375946a0841` | quick and full |
| edge coefficient rigorous scalar enclosure | `check-edge-scalar.cjs` | `e188489939109f9d8204c71c84571dfb1eebb316` | quick and full |
