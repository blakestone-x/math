# Cyclic Sidon sets and bases with generating differences

12 December 2026 · AI-assisted proof proposal for review

[Three-page proof](proof.pdf) · [LaTeX](proof.tex) · [Illustrative computations](example.py) · [Output](examples.txt)

For fixed $d$, choose $d+1$ elements in a finite cyclic group with the extra condition that **each difference of distinct elements generates the entire group**. In a group of order $N$ this means that every such difference is coprime to $N$.

| Requirement on the sums of $h$ elements, with repetitions | Extremum | Formula up to additive error $O_d(h^{d-1}\log h/\log\log h)$ |
|---|---|---|
| Distinct multisets have distinct sums | Least group order | $h^d/(d!\,\delta_L)$ |
| Every group element is represented | Greatest group order | $h^d/(d!\,\vartheta_L)$ |

Here $\delta_L$ and $\vartheta_L$ are the optimal lattice packing and covering densities of a $d$-simplex. The constructions are separate. The proof also lets one require every member of a fixed finite list of nontrivial linear combinations of the $d$ nonzero marked elements to generate the group. The error constant may then depend on this list.

## The argument

An integer matrix $A$ gives a group $\mathbb Z^d/A\mathbb Z^d$ with marked elements the images of zero and the standard basis. An integer vector $v$ generates the quotient precisely when adjoining $v$ to the columns of $A$ gives full rank modulo **every prime**. An essentially geometric problem therefore has an arithmetic constraint at every prime.

The lemma on page two approximates any real matrix of height at most $H$ within $O(\log H/\log\log H)$ per entry while satisfying all the requested generator conditions. It uses two independent entries appearing separately in two minors with a shared nonzero linear coefficient. Revealing the first minor bounds the number of possible large primes. Each remaining prime forbids at most one choice of the second entry. The construction applies directly at each large scale, allowing a quantitative perturbation of an optimal packing or covering.

## Prior work and scope

[Kovačević and Tan](https://arxiv.org/abs/1610.01341) proved the leading constants for finite abelian groups and posed the cyclic question for Sidon sets in §3.3. [Paz and Schnorr](https://doi.org/10.1007/3-540-18088-5_33) gave an earlier cyclic lattice approximation method. [Schubr’s public abstract](https://research.luminaryoddities.org/all-research?edition=1&paper=least-cyclic-groups-three-four-element-bh-sets) already reports the cyclic leading constant in every dimension. The proposed refinements here are the error estimate and simultaneous generator conditions. Priority and independent review remain unconfirmed. No new value of an unknown simplex density is claimed.

The proof is analytic. To inspect examples for three elements, run the following command using Python 3.

~~~sh
python3 -B example.py | diff -u examples.txt -
~~~

The program searches a small rounding window, checks pairwise differences by gcd, and enumerates the represented residues. Its outputs are witnesses with no claim to optimality. For example, at order 100, the 5,151 sums from $\{0,50,101\}$ are distinct modulo 7,651. Separately, the sums from $\{0,33,67\}$ cover all residues modulo 3,467. Build the manuscript with Tectonic or two passes of pdfLaTeX.
