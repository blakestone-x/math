# Batch 3201 v2: skipped-extension indices

The first frozen version mistakenly treated the vacant positions zero
and r+1 as shore sites after the skipped extension. In particular that
put a nonexistent reference class 6.5 in both r=10, i=5 lists.
This was a material gap flagged in independent review; v1 is not an
accepted proof.

Version two keeps the same theorem and corollary scopes. In the
skipped-extension branch the original list on each side consists of
its actual cut endpoint, a missing class, and its uninterrupted tail
of actual shore vertices. The shorter start gives a common genuine
tail from index B+2.5 through r+0.5. The rank argument counts only
this tail. The radial comparison now uses the distances at B+2.5
and B+3.5, forced to ranks B+3 and B+4. The checker enumerates actual
vertices only and explicitly tests r=10 at both boundary pivots and
the middle pivot.

No other proof argument or public pin changed. Version two must be
audited independently from its frozen bytes.
