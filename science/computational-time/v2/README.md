# Clocks from information

Research draft of 19 December 2026. Start with Clocks-from-information.pdf. The main claim is conditional. Circuits have a direction of composition, the ensemble contains a choice of gates, and the longest possible chain need not be a necessary computation. A theory identifying such chains with physical time remains open. The mathematics here has had internal checks. No publication priority or independent peer review is claimed.

## Three reading paths

1. **Can interaction select three state coordinates?** Read Reversible-gates.pdf, especially page 3. The first four pages address transitive single-wire controls, unequal dimensions and reversible gates outside the identity component when no three-ball wires are present. The last three pages extend the argument to arbitrary mixtures. The source arguments are heterogeneous.md and mixed.md. The established theorem with full rotations and connected gates and the conjecture about weakening it are in Krumm and Müller, [Theorem 1 and Appendix B](https://arxiv.org/pdf/1804.05736). Check the group classification, the trace argument for the exceptional action and the normalizer step first.
2. **What can an observer record?** Read Circuit-records.pdf. The first four pages show how filters compose, how a uniform gate distribution arises, which fixed probe preparations can reproduce all interval hits, and how a known route admits a much shallower readout. Pages 5–7 prove the shared count classification and a quantitative obstruction. The sources are records.md and classification.md. The second witness in context.md is separate and uses conditional probabilities. The direct witness on page 6 uses no conditioning.
3. **What forces relativistic duration?** Read leakage.md for the pair experiment and depthshape.md for the chain limit and four-event criterion. Read stability.md and distortion.md for different notions of error. The order on possible extensions is weaker than a physical dependency law. The qubit realization requires ordinary complex quantum operations beyond the ball dimension theorem.

## Additional checks and arguments

- gates.md, weakergates.md and polarization.md document restricted results or alternative proofs. extension.md and alternate.md give auxiliary arguments for mixed dimensions. Treat these as supporting drafts. The two parts of Reversible-gates.pdf are the primary dimension argument.
- orientations.md is an exploratory result about the identity component on a fixed register. Its conclusion only concerns a common choice of representation of the connected gates. It does not construct a quantum state space or assume every unitary is available.
- probes.md gives the spectrum-wise bound for destructive measurements. filters.md studies serial calibration and retained quantum references. factory.md analyzes an exact Poisson counter with only classical probability queries. The query models differ.
- experiment.md specifies sampling, estimators, controls and limitations. effects.csv contains all 364 trials, and summary.csv has the five group means and standard errors. The first 12-page PDF has the illustrated overview. Its Markdown source uses figure placement comments.
- The algebra checks are finite identities or numerical examples. They do not mechanize the proofs, validate a spacetime model against nature or certify originality. Source references appear in the papers and the corresponding notes.

## Run the checks

Use a normal Python interpreter with assertions enabled, Python 3.10 or later, NumPy, and a C++17 compiler for the full regeneration. The reference environment used Python 3.12.16, NumPy 2.3.5 and GCC 14.2.0. No network or private data is needed. From this directory run

~~~sh
python3 verify.py
python3 verify.py --full
~~~

The quick command executes every file ending in _check.py, verifies trial-level consistency and compares the regenerated summary table with summary.csv. The full command first compiles effects.cpp in a temporary directory and regenerates the raw data with fixed pseudorandom seeds. It can take several minutes. Floating-point details can affect the strict comparisons across platforms. The CXX environment variable may select another compiler.

verification.txt records the full simulation reproduction with the initial checks. verification-latest.txt includes the subsequently added orientation, circuit, parity and binary-tree checks, rerun on the same data. The packaged files include SHA256SUMS for integrity checking by running the following command with a compatible utility.

~~~sh
sha256sum -c SHA256SUMS
~~~
