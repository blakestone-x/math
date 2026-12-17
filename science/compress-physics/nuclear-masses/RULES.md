# Rules (v1): compress the nuclear mass table

**Data.** `data/ame2020_gs.csv` holds the 2,549 ground-state mass excesses that
NUBASE2020 lists as measured (no `#`), with their uncertainties, in keV. 12C is left
out because its mass excess is zero by definition.

**Submission.** One Python file that defines `predict(Z, N, sigma, known)` and,
optionally, `order(nuclides)`.

- `order(nuclides)` receives the list of `(Z, N, sigma)` for every nuclide, in table
  order (by A, then Z). It returns a permutation of the indices: the order in which
  the masses are decoded. Default: table order.
- `predict` is called once per nuclide, in that order. `known` is a read-only dict
  `{(Z, N): mass_excess_keV}` holding the nuclides already decoded. It returns
  `(mu, s)` or `(mu, [(w1, s1), ..., (wk, sk)])` with k at most 8: a Gaussian, or a
  scale mixture of Gaussians, for the true mass excess in keV.
- Module-level state is allowed, so a model may learn from `known` as it goes.

**Score.** `total_bits = program_bits + data_bits`. Lower is better.

- `data_bits` is the sum over nuclides of `-log2(q(x) * sigma)`, where
  `q = sum_k w_k Normal(mu, s_k^2 + sigma^2)` is the model's distribution for the true
  value blurred by the measurement error, `x` is the measured value and `sigma` its
  uncertainty. A perfect prediction costs about 2 bits.
- `program_bits` is read off the file's syntax tree: 5 bits per node, plus
  `ceil(log2 V)` bits for each use of an identifier (V is the number of distinct
  identifiers in the file). An integer costs `2 * bit_length + 2` bits. A float costs
  `ceil(3.32 * digits) + cost(exponent) + 1` bits, with digits counted as written.
  A string costs 8 bits per byte plus 8. Comments and bare string statements are free.

**Not allowed.** Imports other than `math` and `numpy`; any file, network or
random-number access; introspection (names or attributes that start with `_`,
`getattr`, `eval` and the rest of the list in `checker/check.py`). A run must be
deterministic and finish within 600 seconds.

**Why this is a fair code.** A decoder holding the program, the list of nuclides and
their uncertainties can rebuild the table one mass at a time, because each prediction
uses only masses already rebuilt. Everything a model knows is either written in the
program, and paid for in `program_bits`, or learned from masses already decoded, and
paid for in `data_bits`. Fitting a parameter to the full table and writing it into the
program is allowed; its digits are charged.

**Free side information.** Which nuclides were measured, and each uncertainty.

**Run.** `python3 checker/check.py path/to/model.py` prints one JSON object.
Add `--detail out.csv` for the bits spent on each nuclide.
