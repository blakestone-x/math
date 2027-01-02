# Exact rational-jet compression and sharp nilpotence of complete-ideal joint fiber cones on a smooth surface

**Status:** complete internally independently audited prose proof; January 2, 2027. No external priority or expert acceptance claimed.

For nonzero complete (integrally closed) primary ideals $I_i$ of the fixed local ring $k[x,y]_{(x,y)}$ over any algebraically closed field:

- The **entire nonreduced actual multigraded joint fiber cone** embeds in a finite product of polynomial rings over one-variable rational truncated jet algebras. The degree-specific valuative test retains every actual algebra relation and nilpotent.
- Its exact nilradical index is the largest $v(\mathfrak m)$ among Rees valuations of the product ideal, bounded by the largest $\operatorname{ord}(I_i)=\mu(I_i)-1$. Every positive index from one through that maximum is attained for **every prescribed order vector**, with explicit homogeneous sharp elements and the same fixed smooth center.
- The sum of all jet truncation lengths is at most one plus the sum of those orders.
- An explicit **classical-derived consequence** of the contracted-ideal generator formula and Verma's complete-ideal joint-reduction theorem is that the total-graded cone is Cohen–Macaulay of minimal multiplicity, and its original multihomogeneous relations are generated in total degree two. Thus only the pairwise generator multiplication kernels are needed.

The result applies to complete-ideal corner schemes in the established split PI square-zero scalar-fiber construction. It does not classify arbitrary noncomplete ideals, arbitrary tensor maps, arbitrary rational-jet inputs, or establish external priority. Swanson, Zariski, Lipman, Verma, Heinzer–Kim, and Cutkosky prior work is explicitly credited; Cutkosky's 2025 result concerns reduced exceptional fibers of general divisorial filtrations.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact finite diagnostic](check.py) · [Diagnostic counts](check.json)

Run the deterministic diagnostic with `python3 check.py`. It checks explicit monomial sharpness and exact integer jet identities, not the universal proof.
