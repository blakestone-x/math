# Referenced public certificate

This interval package consumes, but does not duplicate or modify, the reviewed
directory:

```text
stochastic-wall-transport/dimension/b1000-sharp
```

Required files and content hashes:

| File | SHA-256 | Role |
|---|---|---|
| `independent_nine_shell.py` | `56a72df9abb1dc22e1fb8a4e923002332d8150626e2d44d495f0aab2b407f0ec` | exact B-independent planar spectral verifier |
| `B1000D3.json` | `746c5b8144213e0084fd25557b59c626cb0e2916b58e7f06badac81ed09ecf28` | nine-shell dual witness |
| `dim4-1000.json` | `2292722552351d6d7c864a5ccdfbeb34af8c436b17708f8296bfc14bcfcf46ad` | physical D4 trial shape |

`certify_interval.py` refuses to run if any hash differs.  The public theorem
at exactly `B=1000` remains logically separate; this package reuses its local
dual feasibility and physical trial data to prove a new endpoint enclosure.
