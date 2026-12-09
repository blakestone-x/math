# Rank 34: ordinary order 26

Every reduced simple connected bridgeless cubic seed of ordinary order 26 and girth at least six with 20 distinct once-subdivided links admits a 16-edge acyclic matching. Decorated girth six is covered by the [bare-hexagon transfer](../rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed), using the [constructive rank-32 theorem](../rank-thirty-two-exact-max.md). The proofs below assume decorated girth at least seven. Tutte–Berge and degree parity leave deficiencies zero, two, four and six.

| Maximum matching deficiency and exposure case | Certificate |
|:--|:--|
| Zero; two with two exposed ordinary vertices | [Quotient proof](quotient-and-dense-base.md) |
| Two with none or one exposed ordinary | [Two free dimers](deficiency-two-t0.md), [one exposed ordinary](deficiency-two-t1.md) |
| Four with two exposed ordinaries | [Connected or tree-containing quotient](quotient-and-dense-base.md), [two cyclic shores](deficiency-four-two-shores.md) |
| Four or six with reached excess at least four | [Dense base cases](quotient-and-dense-base.md), [connectedness of reached dense graphs](dense-reachability.md) |
| Four with one, or six with three exposed ordinaries | [Large reached shores](large-dense-shores.md), [short reached shores](short-dense-shores.md) |
| Remaining four or six | [Quotient proof](quotient-and-dense-base.md) |

The bounded exact programs operate only on exterior shores after the inside forest has been chosen. They use the exposed port types, never enumerate markings of an order-26 ambient seed, and verify the matching on the literal decorated exterior. The dummy hub tests the possible attachments to the inside forest; a marked crossing includes the owner-to-hub adjacency whenever that owner is selected.

## Replay the local certificates

```sh
set -eu
for f in bicyclic-local.js v15-local.js high-dense-local.js short-dense-local.js v11-local.js; do
  node "$f" > replay.txt
  diff -u "$f.receipt" replay.txt
done
```

The corrected short and order-11 shore checks were independently replayed end to end, including the additional cutoff-attachment check for marked crossing links.
