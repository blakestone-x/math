# Referee check for u=27

The finite proof applies with s=5.26, a=-6.26, u=27 and d in {1,0.9999}. The independent rerun of refined.py matched refined.txt byte for byte. I found no gap. For d=0.9999 the residual eigenvalue in the constant direction is 0.00276676, ensuring a positive-definite joint law.

For Y>0 the alternative exceeds 53, above every threshold. For Y<0 it is 27+(-6.26-v)/27. Its opposite tail starts at 1451.74. The bound subtracts the cost there and two opposite-null penalties with the correct signs and normalization. The gain and left penalty both cut at −56, safely above −729. The smallest denominator in J exceeds 0.819. Both D values exceed 27. Using 34 nodes gives degree 67 and a remainder power of 68. The respective panel half-widths are 1 for the 35 baseline panels on [−46,24] and about 0.972553 for 24 gain panels on [−56,a−t₂]. The errors are below 2.51e-17 and 3.51e-12 respectively.

The floating point cross-check in refined_check.py uses 480-node binomial thinning and adaptive gain integration. Its baseline, gains, and final diagnostic all agree with Arb to within 3e-14. The two opposite-pass penalties are too small for double precision and were omitted only in the diagnostic. The rigorous lower bounds in refined.py exceed 1.0000020528 (simplex) and 1.0000020214 (positive definite).
