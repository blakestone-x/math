# Source and mathematical proof checks

Cho–Han–Ng–Salomaa, *Outfix-guided insertion*, Theoretical Computer Science 701 (2017),70–84, DOI 10.1016/j.tcs.2017.03.040, arXiv:1707.04651v1. Their actual Theorem 6.2 gives the PCP reduction with the two displayed languages. The final paragraph of §6 asserts the first is not deterministic context-free and leaves DPDA closure decidability open. This note explicitly credits their existing reduction and corrects that deterministic-recognition assertion. The proof additionally uses fixed eight-letter input encoding of index symbols. Classical binary PCP undecidability is credited to Post.

Root and prior lane cold-reconstructed all steps of the exact frozen proof (SHA-256 99e4d682e7e59e199e4f7658c5e96acb74bf88f418077dd9316420489c0de3af): first and second sequential stack comparisons, empty data/tiles, deterministic code parsing and internal subroutines, disjoint initial-symbol dispatch, marker and delimiter argument for PCP equivalence. The prior lane identified the source correction independently. Current/historical source search and WRS/AIRR exact checks did not surface a matching DCFL correction. This is a correction of an existing reduction, not a first PCP gadget.

PDF compiled twice without warnings and inspected.
