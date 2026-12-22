# Human-readable analytical certificate for 1913 counterexample
Full disproof of arXiv:2612.35205v1 Conjecture1.16 (fractional+1), NOT ordinary Conj1.10. Same 11-element rank6 binary matroid pair, gap 7/6. This note supplies noncomputational proof of noncolorability and density; accompanying exact checker still useful independent validation.

## Define matroids by relation codes
Let E=[11], GF2^E. Let L_M be span of five indicator vectors of sets
A1={1,3,4,5,6,7}, A2={1,4,8}, A3={4,5,9}, A4={2,6,10}, A5={2,3,11}.
Let L_N span indicators of sets
B1={1,2,5}, B2={2,4,7}, B3={2,8,9}, B4={3,4,10}, B5={4,6,11}.
Each five are independent: A1,A2,A3,A4,A5 respectively have private coordinates 7,8,9,10,11; B1,B2,B3,B4,B5 private coordinates 1,7,8,3,6. Define M and N by images of standard basis vectors in quotient GF2^E/L_M and GF2^E/L_N. Rank exactly 11−5=6. For subset S, r(S)=|S|−dim L[S], where L[S] are codewords supported on S. Explicit column representations equivalent:
M=[9,23,10,52,57,37,43,61,13,50,29]; N=[39,41,59,34,14,9,11,45,4,25,43], each column as binary integer. To show no nonzero codeword weight≤2, sufficient that these columns pairwise distinct and nonzero, and each listed relation XOR sums zero. Since the relation span is subset of kernel, any weight≤2 codeword would violate column distinction. No need even verify kernel equality for this step.

## Analytical strict density bound by support of subspaces
Write G_M,G_N for 5×11 generator matrices of chosen relation bases. Their columns as five-bit integers (least significant bit first)
G_M=[3,24,17,7,5,9,1,2,4,8,16],
G_N=[1,7,8,26,1,16,2,4,4,8,16].
For any d-dimensional subspace U of L (via injective linear map from coefficient GF2^5), support consists of coordinates whose G column is not orthogonal to all coefficient vectors in U; complement consists of columns in U^⊥, dim 5−d.
For d=1 support≥3 by distinct nonzero representation columns as above.
For d=2, choose basis u,v. All u,v,u+v nonzero weight≥3; each support coordinate is nonzero in exactly two of these, so support ≥ceil(9/2)=5.
For d=3, any 2D subspace has exactly three nonzero five-bit vectors. M generator columns distinct nonzero, so can contain ≤3 cols (support≥8). N duplicates only standard units 1,4,8,16, each twice, other singles 7,26,2. If two duplicated units lie in same 2D subspace, third nonzero vector is their sum, weight2, absent from list, hence ≤4 cols. If at most one duplicated unit, ≤2+1+1=4 cols. Thus N support≥7.
For d=4, orthogonal dimension1, at most2 repeated columns (all nonzero); support≥9.
For d=5 orthogonal0, no zero columns so support11.
Thus in both matroids every support of d-dimensional relation subspace has size at least (3,5,7,9,11) for d=1..5, in particular ≥11d/5. For any S with d=dim L[S], |S|≥11d/5 (or d=0 trivial). Therefore 6|S|≤11(|S|−d)=11r(S). Uniform vector6/11 on E lies in both matroid independence polytopes by Edmonds rank inequalities; by Edmonds intersection polytope theorem (primary Thm1.15) lies in common independence polytope. Gives fractional cover mass11/6 (scale convex decomposition by11/6). No common independent set >6, so total coverage requires mass≥11/6. Hence rho*(M∩N)=11/6 exactly.

## Human certificate no two-coloring
Use 13 true dependency sets C_j; each would be monochromatic only if corresponding color class dependent. Verify each set below has XOR sum zero in indicated column representation (or belongs to relation span).
1 M {1,4,8}
2 M {4,5,9}
3 N {1,2,5}
4 N {2,4,7}
5 N {2,8,9}
6 M {2,6,10}
7 M {2,3,11}
8 N {3,4,10}
9 M {3,5,6,7,8}
10 M {1,7,9,10,11}
11 N {4,6,11}
12 M {1,3,6,7,9}
13 M {5,7,8,10,11}
Nonmonochromatic requirement on each C_j. Whenever all but one of its colors fixed and equal, last vertex forced opposite. Fix color of vertex1 to 0 by complement symmetry. Table below lists all 8 possibilities for vertices2,3,4, splitting one by vertex6; nine rows exhaustive. Each row lists subsequent forced vertex=color [forcing circuit number], in order, then final monochromatic circuit. Initial fixed 1=0 implicit.

(2,3,4)=(0,0,0): 5=1[3],11=1[7],8=1[1],7=1[4],10=1[8]; C13 all1.
(0,0,1): 5=1[3],11=1[7],9=0[2],8=1[5],6=0[11],7=1[12],10=0[13]; C6 all0.
(0,1,0): 5=1[3],8=1[1],7=1[4],6=0[9],11=1[11],10=0[13]; C6 all0.
(0,1,1): 5=1[3],9=0[2],8=1[5],10=0[8],6=1[6],7=0[9],11=1[10]; C11 all1.
(1,0,0): 8=1[1],9=0[5],10=1[8],5=1[2],6=0[6],11=1[11],7=1[12]; C13 all1.
(1,0,1),6=0: 7=0[4],9=1[12],5=0[2],8=0[5]; C9 all0.
(1,0,1),6=1: 7=0[4],10=0[6],11=0[11],9=1[10],5=0[2],8=0[5]; C13 all0.
(1,1,0): 11=0[7],8=1[1],9=0[5],6=1[11],5=1[2],10=0[6],7=0[9]; C10 all0.
(1,1,1): 11=0[7],7=0[4],10=0[8],9=1[10],5=0[2],8=0[5]; C13 all0.
Every case contradiction. Thus no two common independent colors. Three-color explicit partition {1},{2,3,4,5,6},{7,8,9,10,11}; Gaussian elimination or absence of nonzero dependency supported in either size5 set verifies, and alternatively primary Observation1.18 proves 3 colors from density≤2. Hence rho=3 and rho−rho*=7/6>1. All steps analytical, small exact arithmetic only, original exhaustive checker corroboration optional. Cold audit requested for table and dual column support argument.