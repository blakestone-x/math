"""Generate the graph6 atlas input or trees for audit_trees.cpp."""
import sys

import networkx as nx

if sys.argv[1:] == ["atlas"]:
    for g in nx.graph_atlas_g():
        if len(g) > 1 and nx.is_connected(g):
            sys.stdout.buffer.write(nx.to_graph6_bytes(g, header=False))
elif sys.argv[1:] == ["trees"]:
    for n in range(4, 14):
        for g in nx.nonisomorphic_trees(n):
            print(n, *(v for e in g.edges for v in e))
else:
    sys.exit("usage: python3 inputs.py atlas|trees")
