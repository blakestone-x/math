# Comparison and reproducibility

Literature check: 2026-12-13 UTC. No priority claim or claim of external review.

* S. J. Cox, M. F. Vaz and D. Weaire, [*Topological changes in a two-dimensional foam cluster*](https://users.aber.ac.uk/sxc/WORK/epje02152.pdf), Eur. Phys. J. E 11 (2003), 29–35, [DOI](https://doi.org/10.1140/epje/i2002-10126-9), especially §§2–3. They describe the buckling point at zero central excess pressure, the hinged polygon of centers and the infinitesimal versus finite mode count. They compare ejection energies numerically in Fig. 4 and discuss the discrepancy between topological transitions and buckling. That distinction matters: finding a strictly cheaper configuration of another topology is not a second-variation argument.
* M. A. Fortes, M. Fátima Vaz, S. J. Cox and P. I. C. Teixeira, [*Instabilities in two-dimensional flower and chain clusters of bubbles*](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf), [journal record](https://www.sciencedirect.com/science/article/abs/pii/S0927775707001549), Appendix A. The symmetric one-shell energy at the zero-pressure point, including the constant $\pi/3+\sqrt3/2$, is a known calculation. A minimum as the central area varies in the symmetric family does not settle unrestricted global minimality at a fixed area.
* F. Morgan, [*The Space of Planar Soap Bubble Clusters*](https://arxiv.org/pdf/1605.07423#page=2), pp. 2–3, discusses the example of a necklace around a zero-pressure chamber and its fixed-pressure degrees of freedom. The [structure proof](structure.md) uses the actual oriented arc endpoints and does not assume a deformation from the regular member.
* A. Heppes and F. Morgan, [*Planar clusters and perimeter bounds*](https://doi.org/10.1080/14786430412331323546), Philos. Mag. 85 (2005), 1333–1345, give background on regular-hexagon comparison clusters. The elementary row counts here are derived directly.

The scoped results are a derivation of equal petal pressures and a central-area bound starting from the embedded graph, equal petal areas and zero center pressure, and a strict perimeter comparison for every admissible size including nonsymmetric necklaces. The comparison changes topology and permits disconnected pieces carrying one label. Earlier work already treats instability, the flower energy and the physical mechanism of ejection. We have not checked every possible equivalent formulation.

Run from this directory with Python 3.8 or newer, assertions enabled, no nonstandard packages:

```
python3 -IB check.py
```

Compare [replay.txt](replay.txt). The only computer-assisted part is the scalar comparison in [§3 of the competitor proof](comparison.md). The script uses exact integers and fractions for all constants, all $n=7,\ldots,255$, and one sufficient tail inequality. No finite search is used for equilibrium shapes. The program prints selected angle witnesses, checks every one, and reports the smallest certified area slack rounded down in millionths.
