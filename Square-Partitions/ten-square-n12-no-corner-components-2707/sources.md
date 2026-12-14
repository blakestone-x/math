# Exact dependencies and replay for 2707

Run `python3 -IB verify.py` and compare exact stdout to replay.txt. The numerical checks are rational bounds for pressure/area and majorization arithmetic; the analytic assumptions and proof are in theorem.md. Each anchored-corner area used pointwise is attributed only to its own exterior label until the proof establishes a contrast bound for every exterior label.

Immutable public mathematical inputs (file bytes fetched and SHA-256 checked):

- corner-debit and pressure theorem: commit 0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b, Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md, SHA-256 65929e826a2da88a7079627574a3784382966d9eec9d5f1f969eaa515127339c.
- fragmented topology v2: commit 614efed68997b2c738e212abdee188a6379c511f, Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md, SHA-256 8a73ad71146c5edc53d447901e4e95fc3d47b753104e8a52231c13ec13b7a54b.
- connected-label topology: commit 920e922e36953f261d55f0050ed06b9dfb15af53, Square-Partitions/ten-square-connected-label-20-interface-2676/theorem.md, SHA-256 61bcd88aedea7add9f6dc2004ffe30f5849ffc4b87acae69e49e71c458e599c3.
- rational competing construction: commit 93a4c6484635a5d9f23fdc0275fa4405edb562f4, Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md, SHA-256 c35409f9d4699910bb25e026b51665f4036cdb67391fe6ee9faa33859a2c72ec.

This result concerns actual globally minimizing ten-square partitions. It does not assert label connectedness, rule out twelve interior triples themselves, classify the remaining topologies, or prove the global minimum.
