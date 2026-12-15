# Reproducing the connected retained nine-path interval cover

This packet's four replays cover the closed real-scale interval [8.5,10.8]. The proof of the original scale, original selected-path scope, and local upper cover starts in [theorem.md](theorem.md). This is not a replay of the P10 theorem or its angle bound.

## 1. Exact files and toolchain

Run commands from the directory containing this document. Use Python 3.9 or newer with assertions enabled (do not use -O), an LP64 system using 64-bit signed long, 32-bit unsigned int and a C++20 compiler supporting signed 128-bit integers, and GNU sha256sum. The matching cold runs used g++ 14.2.0 (Debian 14.2.0-19) with C++20, -O3, -fsanitize=undefined, -fno-sanitize-recover=undefined, and assertions enabled. The native inputs are the two interval endpoints as integer tenths via -DLO10 and -DHI10. These are not decimal floating-point flags.

    sha256sum -c 3272.sha256
    python3 -IB build-source.py --output work
    python3 -IB replay.py manifests | cmp - replay.txt

The build-source command fetches only the exact immutable public 3194 source listed in [antecedents.tsv](antecedents.tsv), checks its SHA-256, and applies the explicit P9-only byte transformation in [build-source.py](build-source.py). The resulting files are:

| Materialized file | SHA-256 | Use |
|---|---|---|
| verify-base.cpp | ee8d0896155b1a705c36b7e149cd9b71a1d818b34d0f8d2b75f175a060d72db5 | [10,10.8], exactly unchanged 3194 source |
| verify-p9.cpp | 536c5934f36ad38e993d2109b81575f1ba985b9751518e8d39138f3a6cf1c7a5 | first three bands, requiring the original ninth vertex |

The transformation and verified input pin are the complete source representation; the prior public base is not duplicated. For entirely offline source materialization, supply an existing exact copy of that pinned source:

    python3 -IB build-source.py --base-file path/to/exact-3194-verify.cpp --output work

Once the files have been materialized, the remainder of the replay does not use the network. To preserve both audited byte hashes, the C++'s historical opening comments are unchanged; the required hypotheses and certification status are the ones stated in the current theorem and this guide.

The manifests command checks internal consistency and prints the expected fingerprints only; it does **not** run native code or verify that native logs exist. The optional command
    python3 -IB replay.py radix all
independently regenerates the exact radial word stream and ordered root inputs without a native replay.

## 2. Build and run the exhaustive cover

    python3 -IB replay.py build all --work work
    python3 -IB replay.py run all --work work
    python3 -IB replay.py verify all --work work | cmp - replay.txt

Supply --cxx with the compiler executable to select a different name than g++. The build command verifies source bytes and records the source and executable hashes. This is substantial computation, not a smoke test; the exact cold stdout files total about 1.25 GB. Allow at least 2 GB of work space. The driver runs shards serially, and starts no native work on an already validated shard. It accepts a completed shard only after zero program exit, empty sanitizer stderr, and verification of its exact recorded stdout digest. Completed logs are renamed atomically from a partial file. A separate, deterministic shard can be run with, for example:

    python3 -IB replay.py build 85 --work work
    python3 -IB replay.py run 85 --part 0 --work work

The repeatable --part option selects only those shard indices; it does not count as a proof of a whole band. Omit it to resume the whole band. The four immutable expected partition files and parameters are:

| Band key | Real M interval | Source | Number of shards B | Root count T | Complete range manifest |
|---|---|---|---:|---:|---|
| 85 | [8.5,9] | verify-p9.cpp | 337 | 810,612 | [ranges-85.tsv](ranges-85.tsv) |
| 90 | [9,9.5] | verify-p9.cpp | 307 | 737,594 | [ranges-90.tsv](ranges-90.tsv) |
| 95 | [9.5,10] | verify-p9.cpp | 233 | 505,714 | [ranges-95.tsv](ranges-95.tsv) |
| 100 | [10,10.8] | verify-base.cpp | 227 | 447,447 | [ranges-100.tsv](ranges-100.tsv) |

Shard i (0≤i<B) is **exactly** [floor(Ti/B),floor(T(i+1)/B)) in indexed input-root space. The outgoing indexed root intervals are half-open; the real scale intervals and integer search subdivisions are closed. Thus the roots never overlap within a band and shared real endpoints intentionally occur in both neighboring bands. A native diagnostic run over a proper subset of root indices is not a band certificate.

## 3. What is verified

For each band, [replay.py](replay.py) independently implements the weak-combination radix generating all 149,226 original radial words and their exact directed radial capacity precheck. It rebuilds, in order, the kept word records (including raw indices and root starts) and every (root index, displacement rank, span rank) tuple. It checks zero radial survivors at the inherited floor 33.5 separately, as the native assertion does. For each expected complete shard it checks empty stderr, the exact native stdout SHA-256 stored in the range manifest, the entire independently generated radix record ordering, actual closure at every indexed root, every per-root splits-to-leaves identity, and the exact final range, band, depth and rejection counts. It enforces a complete gap-free partition before accepting a band. The tree check is 1+splits = algebra + population + path + prefix for each closed root.

The word-stream SHA-256 is for the exact concatenation of w lines in precedence order **once**, not once per shard; each shard must reproduce that stream. The root-stream SHA-256 is for every r line concatenated in increasing indexed-root order, without word lines or the terminal per-shard summary. The per-shard digest, in contrast, covers the **entire** native stdout including all word lines and the final summary. The four delivered TSV tables preserve all independently generated per-shard records. The verifier hashes each TSV and reconstructs the original exact independently generated range JSON bytes (indentation two and final LF) to check the original range JSON digest as well; [bands.json](bands.json) also pins the canonical summary JSON for each band (indentation two, final LF, keys in SUMMARY_KEYS order) and the bandwise replay output. The portable verifier prints the exact four canonical band blocks in [replay.txt](replay.txt).

The native runs and comparisons were done separately against the independently prepared author expectations, not by reusing the original author search logs as a substitute for a cold replay. An additional check used the unchanged [3196 join checker][3196-checker] on those same independently produced logs. It can optionally be fetched from its immutable pin and run, for example, as:

    python3 -IB check-join.py band85 85 90 810612 29080 work/band-85/part-*.log

That earlier checker verifies contiguous disjoint completion and canonical streams. The new portable verifier additionally checks the independently generated radix including the exact tuple per root and all full per-shard digests. It does not trust aggregate counts in lieu of the actual zero-open records. No large original logs are bundled; the exact complete per-shard digests and runnable source representation specify every replay, without reliance on private machines, notes, or mutable branches.

[3196-checker]: https://github.com/blakestone-x/math/blob/8108ce354ee00705b1e644ea3fadd38210dcce71/Erdos-132-convex-lattice/connected-ten-order25-and26-3196/check-join.py
