# Independent internal audit: path of order five, an edge and at least one cut

**PASS, batch 2276.** Signed by the independent forest referee
(AI, 2026-12-13 UTC). This is not formal verification or external
peer review. The statement is for **nineteen** distinct planar
points, exactly the two specified nontrivial diameter components
and at least one unit pair of diameter isolates. No hull-size
assumption is needed. The no-cut problem and other graphs are
outside this review.

## Exact input

SHA-256 in the author's manifest order:

```
9eb3223876ba5e43b900136736b241d148638d7a650e446ae4e112eeb3baed73  theorem.md
2fc987b645c754161f22c0e66af1f443a52550db41f8d783b1cf6bd5dc286e39  no-seam.md
4ab80e5462f49ecf5f724e225cb25fc28d5780fc3101cfccd62056ac16eab08f  seams.md
46a87025cc1f89e28315e1263b7fbaa9e3a06bf4f3a437433f5a959384ed5355  no_seam.py
f7a7b9f75d6c658844c7c9fa4b7cccfa2576e29bc0afe151985adf388226d641  seams.py
278724c866f53a22aba32cc59d0fa77016c6f335a75f72d6fdd4e73754186b5a  replay.txt
```

Raw concatenation in that order:
`c60ab39f79b0b19d58429606ebcc4404e99147fe901ddf68c770f44db5e8ec21`.
I checked all fifteen direct blob pins and reproduced the combined
two-program transcript. The dependency transfers here do not require
an eight-hull or separate seven-active case closure.

## Adversarial checks

* The half-turn of the crossing diameter word interchanges rows.
  Inserting cuts in the two indicated jumps gives the four
  specified arms per occupied jump, including both ends even when
  a list is a singleton. A simultaneous cut step separates
  components and costs one unit. Counting the active marks,
  arms, cuts and remaining supported sites gives (1) without
  paying for a cut endpoint again as a double. Comparing vector
  sums across each interface gives two cut interfaces or one
  vacant interface per jump. The five-vector ordering and the
  three path turns are sufficient; no minimum lower bound
  enters the scale argument.
* For the branch without selected seams, the occupied 67/12 jump
  has all four cross lengths below one, so the middle-contact
  and acute-scan bounds apply. I checked unit-scale visibility
  at each vertex of the polygon including all cut sites.
  The exterior comparisons on consecutive cuts use a common
  partner for single steps and opposite partners for simultaneous
  steps. The order at each active unit circle runs from the
  predecessor-side extension through the sites of the active arc
  to the successor-side extension in the terminology of the
  ordered list. In particular the first extension sees the
  polygon predecessor at D or, for a cut extension, at one;
  the last has the reversed comparison. The two extensions
  need not be of the same kind.
* The short-arc erasure test is required in **every** list at
  both ends. The partner being the predecessor forces the first
  surviving entry; the successor forces the last. The one-site
  code represents both extremes simultaneously. A single that is
  not an extreme cannot gain an extra d-pair with the unsupported
  site: that entire class is excluded separately.
* For clarity, in the unsupported-site passage of no-seam §3
  the junction bounds used are precisely the controlled ones,
  selected or virtual: the three seams and the two sides of the
  **vacant** jump. At the two breaks of the occupied jump the
  relevant bounds are actual arm points, not virtual intersections
  of the original active disks there. For one unsupported
  isolate all arms are present and both vacant legs are units.
  Thus all needed arc ends are within d and strict interpolation
  suffices. No assertion about a discarded virtual corner across
  a cut is needed. With a missing arm I kept the corresponding
  single end unrestricted.
* At both raw terminals the single cut has an endpoint with
  active contacts 6 and 2. Keep that endpoint and the two actual
  ordinary doubles, omitting its sole cut partner. This leaves
  eleven mutually low sites from which to choose the ten for
  1838. The cyclic reading 562473 has the required diameters,
  low support spans and forbidden marks 57 and 46. With a
  selected seam, the one-jump reduction first gives at most
  five cut endpoints. Deleting the smaller cut list loses at
  most two sites and none of the three needed doubles. I
  regenerated all six applicable readings. These uses are
  of the local claim allowing extra diameters.
* The cap contraction has a witness diameter in the opposite
  component, even for the isolated edge. In the mixed minimum
  argument every unit support, active or not, exposes the
  supported point against all inactive sites. If a cut endpoint
  were attached, the support-angle test would demand a diameter
  to an inactive support. The near-cap exclusion for a pair of
  diameter-linked supports uses the same opposite component.
  The independence test for saturated unsupported sites uses
  only the exposing inequalities and the stated scale bounds,
  not the active status of the support. There is no active
  attachment below σ. At equality the matching bound still
  holds; the subsequent planar count puts every occupied seam
  at the unique short length, strictly above σ. The possible
  extra contact with three unsupported sites is retained.
* With one unsupported site the four disjoint spans on eleven
  positions would total at least 29 rather than at most 28.
  For three selected seams I checked the seven witnessed
  lengths and the strict gap after the minimum; the mixed
  square below the original two-step chord reduces to
  m²<pσ. For two occupied jumps the two disjoint odd cycles
  use all four actual cut sites, so removing one active
  cannot eliminate both.
* In the remaining one-jump placements an unselected fourth
  pivot cannot attach, since its turn equals that of the
  selected second pivot. The six surviving profiles all
  require every active attached, three minimum paths and one
  cut. I checked the final cyclic order directly from the
  active support order, with either support for the image
  of 3 and either ordinary double. The bound a>3m preserves
  order at the shared support and excludes both adjacent
  image pairs. For the projected pair the two displacement
  vectors subtract **along** the original chord; the lower
  bound on its ratio to m is strictly above 1+2s. Thus exactly
  these three adjacencies are lost, including when the list
  is read across the wrap. In the 56 case the forced short
  edges are X₄ to the double and Y₅Y₆; in the 47 case they
  are Y₅ to the double and X₄Y₇. Reflection gives the half-base
  inequalities on the correct opposite sides. Ptolemy then
  yields p≤12m² contrary to m<w and 11m<√3.

## Independent reproduction

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). The diagnostic imports no author
code. It enumerates the endpoint list widths first and recurses
backwards over all monotone cut tables, then uses bit-sliced
integer addition for the single-pattern scores. The no-seam
totals are 7,669 and 4,097 shapes, 277,477 and 84,551 codes,
and the same two excluded terminals. For occupied seams it builds
the six-letter tests from matchings. A separate placement search
forms feasible **subsets** for individual paths and assembles
disjoint subsets into a full placement. It confirms 415 profiles
and six admissions. The diagnostic also checks the scale margins
and all four final support-order choices. These are necessary
condition checks, not examples of realizable point sets.
