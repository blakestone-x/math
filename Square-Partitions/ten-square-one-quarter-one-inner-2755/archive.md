# Plain static witness archive (2755)

A witness is an explicit ordered list of nine bodies, indexed by the eight numbered wall runs and then the interior chamber. A body is a nonempty list of pairs of signed integer planar coordinates. Body rows are ordinary ASCII JSON arrays, **not encoded, compressed, or executable data**. They are test anisotropy hull inputs, not physical partition vertices.

For word index i, concatenate the files `word-ii-00.txt`, `word-ii-01.txt`, and so on, in order. The very first line is the literal eight-digit labeled wall-word header; every later line is one complete JSON array of integer geometry. Each line, including the last, ends in a single LF. Every segment after the first starts directly with an integer body array. No word or body line is split between files. The verifier checks the wall word and rebuilds the full target masks itself, then tests pair compatibility anew for every proposed body. No witness-to-target assignment or coverage assertion is read in the inputs.

| Word index | Weighted word | Numbered text parts | Canonical plaintext bytes | SHA-256 of concatenated plaintext |
|---:|---|---:|---:|---|
| 00 | 00001112 | 2 | 201605 | `94b7c7e14b9c6a014b4784ae401518e3a3fcc8b807188dbd1a4787b16a1ad3e6` |
| 01 | 00001121 | 2 | 334990 | `8be8b57de1ec71cfbff0158a709a3fc5710794a298fbefbe4391a49aac88ae0b` |
| 02 | 00010112 | 3 | 401467 | `46d3e997e9ae420478874540f7193df2112997ac05ed90aa50c8d59a9e92fc33` |
| 03 | 00010121 | 3 | 519334 | `2aa5092fb242664a5f56bcb1f0ea0d7e76bd04c2a9ff43575d0bb3c08f948fd4` |
| 04 | 00010211 | 3 | 508694 | `e799997e78a090f6eaabcd5498948033ab5b957e0d1aadf1d811e211b6bf4cad` |
| 05 | 00011012 | 4 | 628563 | `ac3678c7e0594b2e14bd649268dcd8a35dda7eb107b49422bf2aa754e2f02bbf` |
| 06 | 00011021 | 4 | 736030 | `3db0ad8898fadde065647a400d51f885aa9f76e0d916c15f9a1b2dc8fda01559` |
| 07 | 00011102 | 3 | 412200 | `2941218ad6e7bde8ad5901a123d2d749a12c1a691035a516889b17fff1470396` |
| 08 | 00100112 | 3 | 511432 | `d25c9b4f6ac5e9c52f62113de991a90695b66987ac3d3b28f99c595097945ae8` |
| 09 | 00100121 | 2 | 341779 | `5420b85b8ef5e73010c1a34e8cf706de62e2d7423a44d7e9a569378a35588a28` |
| 10 | 00101012 | 4 | 751094 | `90f50d7a7c68152a9b17602b51097c9d5c9893bc1e89b59a1089b25e7dafcd7d` |
| 11 | 00101021 | 5 | 823289 | `8c6445a1f87d9ce91b8275e46a7fe6fb24bece9a73164879081a7924ffbfddbe` |
| 12 | 00101102 | 4 | 734945 | `738fd1d9e75e6f8b1accfbb961cc1d432f082993306527ca10f3b7bb287f13e2` |
| 13 | 00101201 | 4 | 751067 | `10118ca5dfad6373e6d836832b380422338f94bb13860a0181c065ed43cb0fa5` |
| 14 | 00102011 | 5 | 815763 | `c45fa255c8cd86a629acec833e50ff63b1857a5700b86dc8aacdea7f38d7df82` |
| 15 | 00110012 | 5 | 839176 | `ff07a9a301a6de2ba1ee7ccd988fd88f95b087f3209e622f67977577c62f00a4` |
| 16 | 00110102 | 5 | 789333 | `9b0983eed95c8a74a87ff0473080a8d3b5baca38dfdb33fca1bfa6fac954f818` |
| 17 | 00111002 | 2 | 307835 | `2ff8cde9e4d0cd20a3478226a0172989289334a382546bc2a4ad14ed71aae5d3` |
| 18 | 01010102 | 3 | 472817 | `594e82c0d289389857a3874a6ac9dace3c253b01e0f4a53f3ae2343cf85ff199` |

Total: 66 literal text segments, 10881413 bytes. `SHA256SUMS` pins each part individually as well as the supporting text and program leaves. The mathematical replay uses only the standard library and exact integer/fraction arithmetic.

Provenance: the optional `generate.py` gives the numerical proposal procedure with Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0 (SLSQP in fixed normal grids, followed by rounding to integer vertices). It emits only the same readable numeric body arrays. An alternative floating optimizer, machine or version is not required to emit identical proposals; to reproduce the proof, replay the frozen data rather than rerun the proposal search. All 19 concatenated data streams were fed unchanged to a fresh isolated exact-checker process and matched the replay hashes. No encoded transport artifact is part of this packet.
