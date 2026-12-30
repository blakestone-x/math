# Verification and provenance
The explicit witness and least-conductor theorem were independently mathematically reviewed; the review reconstructed the period basis, multiplication matrices, gap-orbit norm and split-prime reduction criteria, and exact exhaustive integer algorithms. An independent replay of both Python scripts matched their output. The C++ finite bounds were independently reviewed for exact sieve, factorization completeness, modular multiplication, overflow-checked signed Bareiss arithmetic and exact trial primality. The source's actual Question 11 (p. 24) asks the degree-five, six, seven existence cases and a separate infinitude question; this packet answers only seven globally and proves finite exclusion bounds for five and six.

Historical credit: Gauss, classical cyclotomic numbers and period arithmetic; Evans 1983 Sec. 3 orbit-norm factorization, and Lehmer–Lehmer 1984 eq. (2) period multiplication. The original Forgotten II text reports earlier witnesses at degrees ≥8 and finite searches for five, six, seven. The new contribution is the explicit degree-seven witness, least conductor and unique split prime at that conductor, and larger exact finite exclusion bounds. No claim first period arithmetic algorithm.

Current and historical priority screen (December 30, 2026): direct exact queries for conductor 23899, split prime 95597 and Gauss period collision yielded no matching earlier result; only unrelated arithmetic hits. Direct own-repository queries were zero for these exact data; the broader TOP-RESULTS reference was incidental. The live WRS index returned no corresponding Gauss-period/Forgotten II entry. The source author's public repository issue listing had no issues at the time of checking. This bounded screening is not an absolute priority guarantee.

## SHA-256
- manuscript.tex 558e16a55e54566209d313115eaf6c5ea6a158ef5cf43fedeefc42cc3a06b40a
- manuscript.pdf fd4122616b58d8177e69654eaf3187c288a4881b528fdbfc701036f7c77b9e91
- verify.py 00092afd9996514525e907f5cfa60a406f9cb4429f4519572eb8f7083c8758c6
- verify.log 507b012f98849e35fc6279e547f9751e86e4dd08ffa6d86af6fa3969c9bd2c9b
- exact_seven.py 916061197a63f2c19c8bcb959d179d99db8bbdb096e90f80f4ca479a60cde72f
- exact_seven.log 61cf9d2558a41720d3b8b7b23c44204b4a48422caabc4a2ea7db3a9107a7dcd7
- scan_exact.cpp e0aa0e1d9404b2dddd1c24cee4e52440be4fd5183fcade3e0bee365c9da0a0eb
- exact5.log 26cb48daf7b4e759753523a8957ba19283d96ba5f6cf5b4128e00e086bc1e246
- exact6.log b4b811c2627829d727848ee83f4f702ffeb98867e2c771f13c7788642e0404a7

