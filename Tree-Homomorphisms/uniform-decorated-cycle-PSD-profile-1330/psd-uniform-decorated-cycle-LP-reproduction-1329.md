# Reproduction of exact PSD uniform-decoration joint LP certificates (1329)

Corresponding theorem: `psd-arbitrary-uniform-decorated-cycle-joint-tropical-LP-1326.md`; standalone review document `psd-uniform-decorated-cycles-selfcontained-review-1330.tex`. The theorem is for individually bounded PSD kernels on a probability space, without a shared fixed sup-norm bound. Each cycle in the input has a fixed rooted bush attached identically to every core vertex; decorations can differ between cycles. It is not the arbitrary nonuniform-decoration problem.

Copy `psd-uniform-decorated-cycle-LP-builder-1329.py` and `psd-uniform-decorated-cycle-LP-certificates-1329.json` into the same directory. With Python 3, no external packages are required for checking the existing certificate suite:

```
python psd-uniform-decorated-cycle-LP-builder-1329.py --verify-suite psd-uniform-decorated-cycle-LP-certificates-1329.json
```

Expected output: `Exact replay PASS 29`. This was reproduced both by the author and independently by the research coordinator.

For an individual case, the JSON schema is:
```json
{"trees":[{"edges":[[0,1]],"left":4}],"decorated_cycles":[{"length":4,"bush":[],"root":0,"right":1}]}
```

The left and right fields are nonnegative integer multiplicities, omitted fields default to zero. A bush is a rooted tree specified by its nonempty edge list and root vertex, or the empty edge list for the ordinary cycle. All edges must describe simple trees. Canonical isomorphic tree and rooted-bush duplicates are merged. The script first applies the independent-sign/parity gate and then constructs the homogeneous rational LP including exact moment inequalities, PSD Gram, spectral affine-line and tree-cycle coupling constraints.

To inspect the LP use `--input example.json --dump-lp`. To propose a result, install SciPy and run `--input example.json`; save its JSON output as `result.json`. Independently verify the result using `--input example.json --verify result.json`, which is a standard-library-only exact check (Fraction). Optional `--selftest` proposes and verifies 29 known examples and emits the certificate suite. Floating-point optimization is used only to propose certificates; the exact verifier checks every equation and inequality. Failed rational reconstruction is explicitly reported unverified, never as a mathematical determination.

The suite includes ordinary and paired decorations, odd decorations, independent sign parity, mixed even and odd decoration interpolation, off-diagonal tree-cycle couplings, reversed false inequalities, and canonically duplicated descriptions. These are regression fixtures for the proven theorem; they do not prove the theorem or replace its mathematical audit.
