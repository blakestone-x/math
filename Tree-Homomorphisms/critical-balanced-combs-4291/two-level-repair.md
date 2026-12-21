# Two-level repair at the last K=2,p=4 residue

Together with [the affine criterion](../nonaffine-folded-certificate-4287/affine-criterion.md) at residues 1,3 and the [single-level repair](../nonaffine-folded-certificate-4287/theorem.md) at residue 5, this covers every odd residue in the growing K=2,p=4 balanced-comb family for sufficiently large targets. No finite cutoff, general conjecture, or p<2K claim.

Set m=8h+7, r=(m+1)/2, L=8h+4, B=L/2, n2=4h+4, ell=2/(L+2), and E=16h+9. Denote X by X, remaining branch vertices by B', terminal parents by T, all other degree-two vertices by O, nonterminal leaves by A and terminal leaves by Z. Edge types X–B' (X–Y), X–O, B'–O, B'–T, B'–A, T–Z. There are L−4 nonterminal leaves, (L−4)/2 ordinary degree-two vertices, and all four terminal parents and leaves in their respective types.

Use the baseline affine profile from the exact-affine note with g_X=−1+2a, g_B'=−1, g_T=g_O=c, g_A=1+ell+a, g_Z=1−ell c. Solve the two exact balance/charge equations
(L+4−4ell)c = L−2−ell(L−4)−(L+6)a, 
(L−10)a = 6−ell(L−4−4c).
For sufficiently large L this gives a unique solution: with C=[L−2−ell(L−4)]/(L+4−4ell) and A=(L+6)/(L+4−4ell), c=C−Aa and a=[6−ell(L−4−4C)]/[L−10+4ell A]. In particular a=2ell+O(ell²)>0, c=1−6ell+O(ell²), and 0<c≤1/(1+ell). The first equation exactly sets sum d g=0 (the 5-degree X gives the 10a correction to degree weighting). The second exactly sets 2 sum g=2(m−1) by charge (X has charge −3; its offset gives the correction −6a).

Take q=(L−5)a/(L−4), w=max(0,q−ell(2+ell+a))=O(ell²), and q2=(L−5)w/(L−4). Add z to level 1 and wvec to level 2, subtracting z+wvec from center. For type order [X,B',T,O,A,Z] the z-vector is [0,a,0,−3a,q,0] and wvec is [0,w,0,−3w,q2,0]. Each vector r has sum (2−d)r=0 since (L−4)r_A=(L−5)r_B'; also sum d r=0 because total B' degree 2L−7 plus coefficient L−5 gives 3(L−4), canceled by O's total degree L−4 times its coefficient −3. Thus both shifts preserve aggregate marginals and capacities. All marginals remain nonnegative since g≥−1, interior baseline tends to 2 uniformly up to O(ell) shifts, and E≥m.

For oriented lower-u-to-upper-v boundary flow, the perturbation is 0 at cut 0, z_u at cut 1, z_u−wvec_v at later odd cuts, and −z_v+wvec_u at positive even cuts. This is the exact P,Q formula with level 1/2 shifts. The baseline smaller-g to larger-g directed flow is 1+g_small+(i ell/2)(g_large−g_small) at even cuts and 1−g_large−ell g_small+((i−1)ell/2)(g_large−g_small) at odd cuts; reverse equals this plus (1−i ell)(g_large−g_small). For large h check as follows; strict constant margins withstand O(ell) perturbations.

- X–B': g_X≥g_B'. At even cuts lower X→B' has baseline 2a−i ell a≥a and loses exactly a. Lower B'→X is nonnegative and gains w. Odd baselines tend uniformly to 2, so shifts are harmless.
- B'–A: at even cuts lower B'→A baseline (i ell/2)(2+ell+a)≥ell(2+ell+a) at i≥2. It changes by −q+w and remains nonnegative by definition of w. Reverse is at least [2+g_A+g_B']/2≥1 and loses at most a. At odd cuts lower B'→A baseline −a+((i−1)ell/2)(2+ell+a), and gains a at i=1 and a−q2 thereafter. For i≥3 the leftover is ≥ell(2+ell+a)−q2>0. Reverse baseline is at least [2−(1+ell)(g_B'+g_A)]/2→1 and hence tolerates O(ell) perturbations.
- X–O and B'–O: g_X,g_B' are the smaller endpoints eventually. Their even baseline flows to O are nonnegative and gain 3a+wvec_u. Reverse baseline stays ≥[2+g_small+c]/2→1, so can lose O(ell). Odd smaller-direction baseline converges uniformly from below to 0 or higher (its smallest value is 1−c−ell g_small =7ell+O(ell²)>0), and gains the nonnegative z_small−wvec_O. Odd reverse baseline stays ≥[2−(1+ell)(g_small+c)]/2→1.
- B'–T: identical reasoning to B'–O except z_T=wvec_T=0, so the small even direction only gains w, and small odd direction gains a.
- T–Z: no shifts. The baseline meets the exact affine pair condition since g_Z≥c and g_Z+ell c=1; both marginals meet the −1 lower bound. This edge alone meets all boundary and center conditions from the affine lemma.

The last nonloop cut r−2 is even, so the baseline loop is 1−(1+ell)(g_u+g_v)/2, and the shift subtracts wvec_u+wvec_v. Every edge but T–Z has uniformly positive baseline loop (minimum limit ≥1), and the T–Z loop was already handled. Hence the folded exact certificate is admissible for all sufficiently large h. Direct double-precision endpoint replay h=1..1000 found the formula works for h≥3 within 1e−9; the statement here uses the analytic sufficiently-large proof only (no claim for h=1,2 nor exact finite threshold).

A separate internal audit checked mass balance and cut/loop signs. This proof is eventual, not a certificate for a specified finite cutoff.
