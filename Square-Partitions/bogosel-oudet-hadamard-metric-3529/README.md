# Shape derivatives when the shortest interface is not unique

[Theorems and proof](theorem.md) · [Independent mathematical audit](independent-audit.md) · [Cold reconstruction](root-audit.md)

When an optimal partition is not unique, calculating the response of any one minimizer need not give the response of the optimal value. We prove that the right derivative is the **smallest** directional slope over all exact minimizers, and the left derivative is the **largest**. For example, squashing a circular container into an ellipse gives different derivatives on the two sides because different diameters are selected.

This supplies the rigorous calculation requested in [Bogosel’s 2024 habilitation, §4.5](https://beniamin-bogosel.github.io/pdfs/Habilitation.pdf#page=62) for the fixed-diffuseness affine models, including their quartic potential. We also prove the sharp-interface version with metric tensions, including wetting ties and a simultaneous change in volume fractions. It does not settle the globally optimal container or generally pass derivatives through the zero-diffuseness limit. Both audits are internal.
