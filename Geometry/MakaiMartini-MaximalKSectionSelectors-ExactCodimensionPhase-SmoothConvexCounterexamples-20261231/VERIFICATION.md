# Verification and source scope — 2026-12-31

## Exact claim

Directionwise maximal affine k-plane selectors over the Grassmannian cannot universally be continuous for any k≤d−2, d≥3, even among convex bodies with C∞ boundary. The hyperplane positive result is credited to the companion weighted theorem, with the related geometric Meyer prior explicitly acknowledged. The smooth counterexample need not be strictly convex. Classical strict convexity does ensure unique continuous choices.

The paper also proves arbitrary continuous even height realization by longest chords in one smooth strictly convex three-dimensional body, and excludes every curvature-independent common modulus across smooth positively curved bodies with fixed inner and outer ball bounds in each higher codimension.

## Mathematical verification

The exact stepped-lift and all-codimension smooth counterexample were independently reconstructed by root, prior-research lane and proof lane. The strict-convex arbitrary-height and no-common-modulus refinements were independently reconstructed by root and prior-research lane. Written proof, not a complete Lean formalization.

- Extreme points of the disk force unique lifted fibers away from jumps; antipodal heights agree on the open arcs. Longest chords attain the full projected diameter only at the prescribed height.
- Smooth convex hinge sums converge locally with every derivative; their nonnegative zero set is exactly the stepped convex hull by strict separation. Vertical hinge terms give coercivity, and positive level of the convex function is regular since the minimum is zero.
- In every higher codimension the section projects into a unit k-ball with equality only at zero transverse displacement and with both prescribed axial endpoints. Compactness and full volume force the entire projected ball. This proves unique maximizing offset on open arcs and jump discontinuity.
- For continuous even prescribed height, at every point outside the convex graph hull a strict separating normal with nonzero vertical component makes g_zz positive. Changing horizontal coordinates prevents boundary segments by strict convexity of the squared horizontal norm, and the only remaining zero-level vertical fibers are singletons at extreme disk points. Strict convexity follows.
- The no-common-modulus claim passes unique maximizing offsets of smooth positive-curvature approximants through an Arzelà–Ascoli limit. Upper slice compactness and lower slice shrinkage toward an interior point preserve actual maximality, contradicting the fixed nonsmooth-selector example.

## Prior and scope checks

- Makai–Vrećica–Živaljević, *Plane sections of convex bodies of maximal volume*, DCG25 (2001), 33–49, author PDF https://www.renyi.hu/~makai/vrzi.pdf p.8, proof of Theorem 6: explicitly establishes continuous unique maximizing offsets under strict convexity, then approximates general convex bodies for transversals. The Matoušek example at p.15 concerns nonconvex sets and common transversals, not the smooth convex selector failure.
- Makai–Martini, *On maximal k-sections and related common transversals of convex bodies*, CMB47 (2004), 246–256, credited for maximal-section/transversal framework.
- Arocha–Bracho–Montejano–Ramírez Alfonsín, *Transversals to the convex hulls of all k-sets of discrete subsets of Rⁿ*, JCTA118 (2011), 197–207, p.201 (primary author PDF): describes affine diameters of a strictly convex body as a continuous system of lines.
- Meyer 1998, *Two maximal volume hyperplane sections of a convex body generally intersect*, DOI10.1023/A:1004637927164, primary publisher title/metadata checked, full article and abstract unavailable. No first geometric hyperplane intersection or selector assertion.
- Companion marginal-mode theorem, immutable commit c5f9b2f43fa6cab166f99e2ff3fed686cc43973a, provides hyperplane positive selection by an explicit weighted Neumann argument and anisotropic support bound.
- The smooth convex nonnegative function with a prescribed convex zero set is a standard elementary construction; novelty is not asserted for that ingredient alone.
- Focused current/historical and own-repository searches for continuous maximal-k-section and affine-diameter selectors, arbitrary prescribed heights and smooth convex discontinuity found no competing precise counterexample/theorem. Direct live WRS index (14,045 entries) exact selector regex returned zero. These are scoped checks, not exhaustive priority certification.

## Artifact validation

Five pages compiled twice with pdflatex without warnings, undefined references or overfull boxes. All pages rendered and visually inspected, and text files scanned for malformed control bytes.

Exact SHA-256:
- manuscript.tex: f592c758446d693ad5ed558ed26338fef38f36f32238b289b594323e890d7fcd
- manuscript.pdf: 1203619d76d6558ad06e93e27a6158c999b70c7e3f7da39159009f9983d80917
