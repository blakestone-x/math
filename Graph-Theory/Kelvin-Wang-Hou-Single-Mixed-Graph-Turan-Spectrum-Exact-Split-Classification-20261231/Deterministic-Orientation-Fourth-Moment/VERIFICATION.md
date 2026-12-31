# Verification

Two independent nonauthor analytical audits passed on 31 December 2026. Both reconstructed the trace fourth-moment inequality, surviving four-walk count, exact conditional expectation and local event convolution, polynomial arithmetic complexity, uniform cut bounds and dependence on the existing spectral comparison. The first audit independently compared 1,516 prefix states and 8,844 exhaustive completions. The second independently reconstructed the proof.

A further public checker tests exact estimator identities (not the spectrum or promised threshold). Run:

    node check-estimator.js

Expected output from the exact BigInt replay:

    {"states":1516,"completions":8844,"traceChecks":1516,"probChecks":24510,"branchChecks":748,"status":"PASS"}

All graphs through four vertices and selected complete-five-vertex prefixes are covered; for every prefix, compare conditional trace with direct trace of full completions, conditional in-degree and ordered-pair hybrid count distributions with exhaustive histograms, and one-step trace conditional averaging. This tests algebraic identities, not a numerical approximation of the theorem. The proof is analytical, not machine-formalized or externally refereed.

The spectral portion is the immutable pinned predecessor referenced in the paper. Classical conditional expectation and matrix trace-moment prior are explicitly credited; recent and older source checks found no exact application, not an exhaustive novelty certificate. The claim is deterministic successful orientation on a given sufficiently large promised support only.

