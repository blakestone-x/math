# PAU-HC on induced square grid graphs

All three pre-assignment models are Sigma2P-complete on finite induced subgraphs of the square lattice. Two explicit vertex clusters repair the classical IPS construction to obtain a unique local Hamiltonian path for every allowed port pair. Each target edge's membership is constant or a single original edge literal, and one target clue of either permitted polarity can enforce either source polarity. The reduction preserves the Mixed source optimum in all three target models, for any positive survivor count.

See `manuscript.pdf` or `manuscript.tex`. Run `python verify.py` to reproduce the six exact local path counts, return edges and attachment checks. No rectangular/solid/max-degree-3 restriction or grid ETH-width lower bound asserted. Classical grid Hamiltonicity and recent parsimonious HC prior credited.
