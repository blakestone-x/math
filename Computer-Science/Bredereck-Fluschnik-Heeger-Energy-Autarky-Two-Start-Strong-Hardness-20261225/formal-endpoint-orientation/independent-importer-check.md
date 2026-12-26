# Independent local object and importer verification: Energy Autarky finite endpoint reduction

25 December 2026 UTC. This is independent check of the director's fresh wrapper build artifacts and actual importer, following the author stdin proof elaboration. Public GitHub source replay is not yet claimed.

Exact local files were hashed independently:
- EnergyAutarky.lean 9,920 B SHA256 e768b7d990dcd33efe051d5c57c0dac2551325945e2f7dbe6a6588f3bd24f390
- Check.lean 878 B SHA256 427a4bb25565a472152e74a310c63fe13fdda6c7c8432e5bcbf4d2d959dc6a92
- EnergyAutarky.olean 717,360 B SHA256 5132af955a5edccd0d66f033e1c79ae99b63532bb538195b1951adb934b73ef8
- EnergyAutarky.log 775 B SHA256 0fa825d537228d8a72fe73d4cfe1bb864d54cb561c7ee8f9be1ae882c5fd3549
- Check.log 3,721 B SHA256 c42899b0b4b728734de344f39cc6d95c01669654fa1c133b2e8c40a493cb9be9

Both logs independently inspected: eight + eight exact declared theorem axiom reports, each only propext, Classical.choice and/or Quot.sound. No sorryAx, admit or nonstandard new axiom. Exact theorem signatures from standalone importer match the manuscript finite endpoint equivalence, including the actual existence iff in schedule_iff_orientation and converse graph_to_schedule_iff. Independently reran exact Check.lean as a read-only stdin import, using the director-built local object as sole EnergyAutarky module and the nine pinned dependency libraries, Lean 4.30.0-rc1; EXIT0, same signatures and eight standard-only axiom reports.

The finite scope remains as recorded in the author receipt: arbitrary finite forced/flexible job types; valid natural releases, deadlines, length and positive rational weights; actual inclusive-time activity; flexibility classification and weighted endpoint decomposition; exact feasibility equivalence with arbitrary rational residual capacities; reverse graph-to-scheduling construction; zero-battery step criterion. The Lean proposition does not prove classical NP-hardness, parameterized reduction, max-flow, profile DP, or multiple-release/deadline distinctions. Not a public-source replay or fresh network dependency bootstrap.
