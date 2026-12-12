# Four nontrivial diameter components, 14 hull vertices and nine diameters

For the 17-point counterexample model with exactly eight lengths, diameter forest, h=14 extreme hull vertices, m=9 diameter edges and k=4 nontrivial diameter components, no configuration exists. This is conditional on the nine-point core theorem in blakestone-x/math at 1fb9376dd79394b7e9b0d27d148b9aa0322c22b3, which implies every union of two length graphs has independence number at most eight. No claim about other h,m,k is made. All nonunit classes have at least 18 edges; at m=9 the seven have 127 edges between them, so at most one has 19. Write D>d>t for the three largest lengths.

## Primary census and dependencies

Use the exact angular-order, hull-deletion-ear, crossing, common-circle, triangle and projection reductions of the 14-hull multiear, five-component and connected-nine-core companion verifiers. Label hull vertices 0,...,13 counterclockwise and the three distinct nonextreme points X,Y,Z; they need not lie strictly inside the polygon. Enumerate all four-component forest masks up to dihedral equivalence, and all second- and third-length hull markings, including all admissible isolated second-length chords. The seven-anchor lemma requires its full clean-path hypothesis. It rejects *zero* marks here. No exclusion here assumes that the three pairwise allowed nonextreme angular signatures are simultaneously realizable. The enumeration keeps any ordered triple up to permuting X,Y,Z for which all pairs pass separately, the three relevant unions of length graphs have independence number at most eight, and the d,t multiplicities have the required capacities. The surviving profiles are therefore a necessary superset.

The standalone verifier contains the full primary census. 504 diameter forests yield 272 with a possible hull d marking and 1,232 d markings. Zero fail the preliminary D,d-independent-set test; zero have the clean forbidden seven-window. Of 101,001 enumerated hull t markings, 15,903 fail the separated-rung ladder test. After the joint tests, exactly two of 85,098 remain; both lie on forest index 226 and have 12 hull d and 12 hull t edges. The bitsets printed in the replay are decoded below. Diagnostic indexes are zero-based. For source map and proof of the geometric sieves see the 14-hull multiear (internal 834), 14-hull five-component (835) and 14-hull connected-nine-core (838) companions. The classification of nine-point cores is an external dependency, not reproved here.

## Terminal: three distinct points on two circles

The profile row [a,b,c,e,f,g,z] gives the d- and t-neighbor hull masks of each of X,Y,Z in order, followed by three flags for mutual t edges XY,XZ,YZ. Non-hull pairs not at t are strictly shorter; nonextreme points cannot be incident to a diameter or to a mutual d.

* First marking: hull 5, hull 9 and X are d from hull 0 and t from Y.
* Second marking: hull 6, hull 10 and X are d from hull 1 and t from Y.

In either case the two circle centers are distinct, as one is a hull vertex and the other nonextreme. Their common points are distinct because they are two distinct hull vertices and one further nonextreme point. Two distinct-center circles in the Euclidean plane have at most two common points. This rules out both markings without any fourth-distance multiplicity calculation. The checker reconstructs and asserts each of those six incidences from the actual enumeration.

Replay: `node verify-h14-nine-four-components.cjs` (stock Node; no dependencies). `--terminal` is only a short diagnostic that assumes the two listed profile rows. The full command checks that these are exactly the complete census before applying the terminal test.