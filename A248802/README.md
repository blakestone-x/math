# Wu's A248802 progression formulas

[Proof and source attribution](proof.md) · [Exact dual checker](verify.py) · [Frozen output](replay.txt)

The package proves C2, C3 and C7, refutes and exactly corrects C5,
and gives a full correction to the previously refuted C6. It also
recovers the known C1/C4, with explicit credit. It determines the
least factor at every source progression parameter, including omitted
residues for C2, C3, C5 and C7, and gives the exact classification on
the original C6 domain. The umbrella table tests every prime at
most 2383, not every index up to some bound.

Run from this directory with standard-library Python 3:

    sha256sum -c SHA256SUMS
    python3 -B verify.py | diff -u replay.txt -

No repository change or submission was made in preparing this package.
