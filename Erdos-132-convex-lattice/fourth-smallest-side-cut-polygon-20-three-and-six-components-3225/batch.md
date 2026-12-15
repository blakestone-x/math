# Batch 3225: Fourth-smallest sides at three or six components

This packet contains the theorem and reproducible checks. The
theorem treats the weak 20-site active-or-cut polygon at orders 25
and 26, with a genuine cut and vacancy, a long retained diameter
path, and an original active side of the fourth-smallest length.
It excludes failures with exactly three or exactly six original
edge-bearing components.

The rank-four anchor forces an 8/10 split at every cut, an original
matching with one cut per occupied jump, and both genuinely full
arm pairs. The three-component proof separates one and two occupied
jumps and uses actual terminal roles and a strict virtual angular
comparison at the short-centered fork or the single hidden mate.
The six-component contradiction is its actual balanced shores.
The stated remaining component/jump alternatives are not closures.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3225.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact arithmetic, interval and population checks supplement
the analytic proof. No unrestricted conjecture, formal verification,
priority or external peer-review claim is made.
