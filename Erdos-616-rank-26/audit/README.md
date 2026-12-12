# Independent checks of the rank-26 recursive test

These checks exercise the intersection keys in `Node::possible` and the refinement of a candidate trace in `Node::split`. They use direct intersections of labeled point sets and exhaustive enumeration of small sets of points as references. The certificate still requires the complete [rank-26 verifier](../replay.cpp).

## Reproduce

From this directory, run the following with a C++17 compiler supporting UndefinedBehaviorSanitizer, a POSIX shell, `mktemp`, `sed` and `cmp`.

```sh
sh check.sh > observed.txt && cmp observed.txt expected.txt
```

Set `CXX` to choose a compiler. The optional first argument to `check.sh` gives an alternative path to the verifier source. The script takes the definitions before `main()` in the parent directory's `replay.cpp` verbatim, appends [tests.cpp](tests.cpp) in a temporary file, compiles with `-fsanitize=undefined -fno-sanitize-recover=undefined`, then runs the tests. The certificate file is unnecessary for this separate check.

## What is compared

- **Intersection keys.** For each of five through eight assigned labels, the program draws 1,000 samples of 26-element sets on 64 labeled points, including one further proposed set. It computes the verifier's allowed triple and quartet keys independently by intersecting the sets as bit vectors. It also enters exclusions for the keys of five sets with a common point when these keys are distinct from all required empty-intersection keys. A short intersection between the newest two sets must cause rejection. Otherwise the initial test must succeed. Removing each required triple or quartet key, or forbidding each required five-set key, must then cause rejection on its own. Every key change is undone before the next test.
- **Trace refinements.** For each of the same four depths, 500 small instances assign 16 labeled points to cells. Five points are forbidden. Enumerating the subsets of the other eleven gives the exact set of possible refinements subject to the parent counts and six-point overlap. The remaining exterior count can always be supplied by fresh points. These instances use small artificial cell sizes to isolate the splitting rule. The test enables all triple and quartet keys found by explicit enumeration and checks the entire output of `split` for missing, extra or repeated traces. It fails if the verifier's cutoff of 60 would truncate a test.

The seeds and shuffle steps are fixed in the source. [expected.txt](expected.txt) records the counts from a successful run. These tests cover selected inputs to the recursive phase and do not independently verify the mathematical reduction or all branches of the certificate.
