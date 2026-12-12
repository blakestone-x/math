# Local forest bridge at nine diameter edges

Use the same [offset and forced-edge argument](../full-fifteen-ten-850/bridge/local-forest-bridge.md) as for ten diameter edges, but select exactly nine edges. The recursion on the thirty possible chords tracks the fifteen short choices, adds their forced long neighbors, and only includes compatible long chords. Each labeled graph is generated once: its set of short edges determines the outer loop, and its optional long edges determine the inner choices.

Run `node verify-local-forest-nine.cjs`. Of 29,730 labeled pairwise incident-or-crossing graphs, none have a cycle. Counts by nontrivial components (one through six): 510, 4,875, 11,650, 9,600, 2,850, 245. Therefore the rank-three proof can enumerate forests without assuming the global diameter-forest theorem.
