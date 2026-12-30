# Reproduction and proof scope

Two mathematical passes independently checked the argument, including sharp radical bounds, multisocle exclusion, the finite simple-group order cutoff, Burness–Scott Lemmas 2.14 and 2.16, and Mehmood Tables 1–2. The proof uses CFSG and the primary GAP Character Table Library.

The exact arithmetic checker replays all 18 entries from CTblLib 1.3.4 without a GAP installation. Obtain the unmodified Debian package https://deb.debian.org/debian/pool/main/g/gap-ctbllib/gap-character-tables_1.3.4-1_all.deb (SHA256 b4ac000f6eacee22965e008a91a0719a2161db01ddaf5092b7da40b85e0435d0), extract with dpkg-deb -x, then run:

    python3 check_tables.py extracted/usr/share/gap/pkg/CtblLib/data

Independent replay: all 18 primary entries and arithmetic passed. Checker SHA256 97b2803985b677b9e1f06806d90b8494302a5ef513aa0a65d6d9a99a876a0231. Prior-art checks on December 30, 2026 included the source, Halder–Ballal's recent preprint and direct repository searches. The source conjectures the candidate; earlier first two minima and coprime coset formula are credited in the text.
