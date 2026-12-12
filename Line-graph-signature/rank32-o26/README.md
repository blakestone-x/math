# Rank 32: complete ordinary-order-26 high-girth case

Let a simple connected bridgeless cubic seed on 26 vertices have ordinary girth at least six. Subdivide eighteen distinct seed links once, and assume the decorated girth is at least seven. Then there are fifteen acyclic matching edges.

The [first deficiency proof](first-deficiencies.md) handles deficiency zero, deficiency two with fewer than two exposed ordinary vertices, and saturated deficiency six. The [completion proof](completion.md) handles deficiency two with two exposed ordinary vertices and all deficiency-four cases. Its [eleven-vertex dense-shore proof](eleven-vertex-reached-shore.md) gives and verifies the local finishing witnesses. The three local replay programs enumerate only small exterior kernels or quotient fixtures, not the whole seed or its markings.

```sh
for f in min2.py unicyclic-and-theta.py small-ports.py; do python3 "$f"; done > observed.txt
cmp replay.txt observed.txt
```
