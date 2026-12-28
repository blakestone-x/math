# Exact obstruction to a fifteenfold exclusive classification under general real nonunitary symmetries, and one Markov generator realizing all eight sign triples

Two independent mathematical/source audits passed; external review and historical priority remain provisional. This is a source-level correction plus a constructive resolution of the associated sign feasibility question. No claim about the unitary/antiunitary Bernard–LeClair quantum classification.

## 1. Exact source question and distinction

Lucas Sá, Pedro Ribeiro, Tomaž Prosen and Denis Bernard, *Symmetry classes of classical stochastic processes*, J. Stat. Phys. 192, 41 (2025), DOI 10.1007/s10955-025-03423-y, arXiv:2406.17955v2, https://arxiv.org/html/2406.17955v2 . Source Eqs. (2)–(4) require a real matrix L, nonnegative off-diagonal elements and zero **column** sums, acting on probability columns. Its shift is A=L−(tr L/N)I [Eq. (6)]. In Section 2, Eqs. (7)–(9) define

   S A S^{-1}=−A,
   R_+ A^T R_+^{-1}=A,
   R_- A^T R_-^{-1}=−A,

where S,R_+,R_- are arbitrary invertible real matrices, not required to be orthogonal. Eqs. (10)–(13) impose the following scalar normalizations with signs:

   S²=η_S I,   R_+ R_+^{-T}=η_+ I,   R_- R_-^{-T}=η_- I,
   R_+ R_-^{-T}=ε R_- R_+^{-T},                         (1)

and in the three-symmetry situation S is the derived operation R_+ R_-^{-T}, with η_S=ε η_+η_- (Eq. (14)). Their irreducibility discussion following Eq. (5) assumes lack of a nonscalar commuting **unitary** symmetry, or a single irreducible block; the source does not demand graph-irreducibility of the Markov transition network. Section 2's Table 1 explicitly calls the rows absence or presence of each symmetry, and the authors write immediately after Eq. (13) that they do not consider more than one symmetry of a given type because their composition would commute with A. They classify 15 rows as one with none, six with one, and eight with three. Section 6 leaves four classes without either analytic or numerical examples: BDI (only symmetric R_-), BDI_{+-} (η_+=−,η_-=+,η_S=+), BDI_{-+} (η_+=+,η_-=+,η_S=−), and BDI_{--} (η_+=−,η_-=+,η_S=−).

We separate two interpretations:
- If rows with 0 assert **absence of all admissible operators of that type**, and types/signs are meant to determine mutually exclusive classes intrinsically from L, the classification is invalid under literal arbitrary GL-real symmetries. In particular missing BDI is impossible as a one-symmetry class, by a classical theorem, not by a new positivity obstruction.
- If one merely requests the existence of operators satisfying specified signs, with unspecified operators permitted also to exist, then all eight signed triples do occur; one explicit 8-state Markov generator with no nonscalar commuting unitary realizes all eight simultaneously. In that reading they are not disjoint classes. This answers all three missing triple feasibility questions at once, but does not pretend that there are exclusive realizations.

## 2. First obstruction: symmetric positive-transpose symmetry always exists

Olga Taussky and Hans Zassenhaus, *On the similarity transformation between a matrix and its transpose*, Pacific J. Math. 9(3), 893–896 (1959), Theorem 1, DOI 10.2140/pjm.1959.9.893, direct primary PDF https://msp.org/pjm/1959/9-3/pjm-v9-n3-p25-s.pdf#page=2, proves over any field that every square matrix is similar to its transpose via an invertible symmetric matrix. Applied over R to A, there exists a real invertible symmetric R with R A^T R^{-1}=A. Thus R R^{-T}=I. This is exactly a valid R_+ symmetry with η_+=+ in source equations. The result is independent of positivity, Markov column sums, dimension, reducibility, or any spectral property. It persists even on unitarily irreducible real blocks to which the paper purports to apply its classification.

For real matrices one can also see this directly via real Jordan normal form. For a real eigenvalue Jordan block, reversal of the Jordan chain is symmetric invertible and transposes the block. For a real block for a conjugate nonreal eigenvalue pair, use reversal of the chain tensored with diag(1,−1), which transposes the 2 × 2 real complex-multiplication block while reversing the nilpotent chain. Their block diagonal direct sum D is symmetric invertible and conjugates the canonical transpose to the canonical matrix. If A=PJP^{-1}, then R=PDP^T is the required real symmetric invertible matrix.

Therefore no real Markov generator can have literally absent R_+; nor can any matrix have only skew R_+ without also admitting a symmetric one. In particular the “no symmetry” AI and sole-symmetry BDI rows cannot mean absence under Eqs. (7)–(13) as written. Restricting to orthogonal transformations would remove this automatic construction, but that is not the declared general real-GL setting. This point is a direct consequence of the classical Taussky–Zassenhaus theorem, not a new transpose theorem.

## 3. Exact single irreducible-block Markov generator

Consider the following integer matrix (indices 0,...,7):

L =
[[0,0, 2, 3,  3,  3,  3,  1],
 [0,0, 2, 1,  4,  5,  5,  3],
 [0,0,-4, 0,  3,  2,  1,  1],
 [0,0, 0,-4,  2,  2,  1,  5],
 [0,0, 0, 0,-12,  0,  2,  2],
 [0,0, 0, 0,  0,-12,  4,  4],
 [0,0, 0, 0,  0,  0,-16,  0],
 [0,0, 0, 0,  0,  0,  0,-16]].

Every off-diagonal entry is nonnegative and column sums are zero. This is a legitimate finite continuous-time Markov generator in the paper's convention; it has two absorbing states, so is **not** the generator of a graph-irreducible Markov chain. Graph irreducibility is a different property from the paper's single unitary block condition, which we verify below. In particular there are two independent stationary probability vectors, allowed by source Markov conditions.

The diagonal 2 × 2 blocks are scalar with distinct eigenvalues 0,−4,−12,−16. A block-upper-triangular matrix with these scalar distinct diagonal blocks is diagonalizable over R. Explicitly an eigenvector block for eigenvalue of the j-th diagonal block has arbitrary two-vector in that block, zero below, and the preceding blocks are solved uniquely by backward substitution because all those scalar blocks are invertible after shifting by that eigenvalue. Thus P may be chosen real rational and invertible. Shifting by tr L/8=−8 gives

   P^{-1} A P = diag(8I_2,4I_2,−4I_2,−8I_2).

### Unitary irreducibility certificate

If a complex unitary U commutes with L, then U^*=U^{-1} commutes with L and taking conjugate transposes shows U commutes with L^*=L^T as well. Therefore it suffices to show the simultaneous complex-linear centralizer of L and L^T is exactly the scalars. This is stronger than absence of a nontrivial commuting unitary; it does not exclude nonunitary matrices commuting with L alone.

Let C be the 128 × 64 integer coefficient matrix for XL−LX=0 and XL^T−L^T X=0, unknowns X_{ij} in lexicographic (i,j) order starting at zero, equations in lexicographic (i,j) order for the first matrix then the second. The explicit 63 × 63 minor with columns 0,...,62 and the following rows in this order has determinant 27 modulo 101:

[2,3,4,5,6,7,64,65,10,11,12,13,14,15,72,73,
 16,17,20,21,22,23,66,67,24,25,28,29,30,31,74,75,
 32,33,34,35,38,68,39,69,40,41,42,43,46,76,47,77,
 48,49,50,51,52,53,80,81,56,57,58,59,60,61,82].

It follows rank_C(C)≥63; rank≤63 since identity is in the kernel; therefore exactly 63 and only scalar solutions. A short reproducible exact modular determinant checker accompanies this note (code in §6). The same applies to A, since shifting by scalar does not change centralizers. Thus the full 8-dimensional Markov generator is one unitary-irreducible block under the actual source criterion. There is no change-of-basis reduction by commuting unitary operators that can rescue uniqueness of the sign triple here.

## 4. A simultaneous realization of all eight triples

In the eigenbasis, reorder the four 2-dimensional eigenspaces into adjacent (+8,−8) and (+4,−4) pairs. Each pair supports a block D_b=diag(b I_2,−b I_2), b=8 or 4. Take any desired (η_+,η_-,η_S)∈{±1}³. Define

   Q=I_2 if η_+=+1;  Q=J=[[0,1],[-1,0]] if η_+=−1,
   k=η_S η_+ η_-.

Then Q^T=η_+ Q, Q²=η_+ I, and Q is orthogonal. On each pair set

  B_+ = diag(Q,k Q),
  B_- = [[0,I_2],[η_- I_2,0]].

Both are real orthogonal and invertible. Their transpose signs are B_+^T=η_+ B_+, B_-^T=η_- B_-, so the squares in (1) match η_+,η_-. Also B_+ commutes with D_b and B_- anticommutes with D_b; D_b is symmetric, giving the required transpose relations. Define B_S=B_+ B_-^{-T}=B_+ B_-, where the second equality uses orthogonality. This anticommutes with D_b, and block multiplication gives

  B_S² = (k η_+η_-) I_4 = η_S I_4.

For the compatibility relation use B_+^{-T}=B_+, B_-^{-T}=B_-. Multiplication shows B_+ B_-=k B_- B_+ (since k²=1). Thus ε=k and εη_+η_-=η_S as required.

Take the direct sums of these matrices over both eigenvalue pairs. To return to the original computational Markov basis, use the re-ordered eigenbasis matrix P and put

   R_+=P B_+ P^T,
   R_-=P B_- P^T,
   S=P B_S P^{-1}.

A=P D P^{-1} with D real diagonal. Direct cancellation gives R_+ A^T R_+^{-1}=A and R_- A^T R_-^{-1}=−A, with R_±^T=η_± R_±. It also gives S=R_+ R_-^{-T} and S²=η_S I, and the same compatibility sign ε=k since both products in (1) transform by similarity P(⋅)P^{-1}. Thus every equation of the source, with any of the eight sign triples, holds exactly for this one fixed L. P can be taken rational by the preceding triangular argument. No numerical optimization or floating threshold is involved.

In particular the three missing triple rows BDI_{+-}, BDI_{-+}, BDI_{--} are feasible if interpreted simply as the existence of compatible prescribed signs. However they are **not disjoint intrinsic classes** under arbitrary invertible real operators, since all eight are present for exactly the same unitary-irreducible Markov generator. One can also choose individual S and R_± of either sign from these realizations; this does not make one-symmetry absence assertions true.

## 5. The source's irreducibility reasoning and actual limits of this correction

Products of two arbitrary invertible real R/S symmetries generally give an invertible operator commuting with A, not necessarily a unitary one. Absence of commuting nonscalar unitaries does not imply the full GL commutant is scalar; for example every invertible polynomial in A commutes with A. The source's use of irreducibility to force a scalar product and declare uniqueness of the symmetry type is thus not valid with its simultaneous relaxation of the symmetry implementers to nonunitary GL operators. Our example shows the defect is not merely abstract: it satisfies the scalar sign normalizations already imposed, yet possesses conflicting signs in precisely the unitary-irreducible regime. Scalar rescaling of a real matrix does not change any transpose sign or normalized S² sign. Congruence/similarity transformation under changes of real basis also preserves these signs; one cannot identify the eight families merely by the source scalar normalization. They may be different choices of structures on one generator, not intrinsic different generators.

For a truly graph-irreducible finite Markov chain, the stationary eigenvalue 0 of L has algebraic multiplicity one. A skew R_+ symmetry forces every eigenvalue algebraic multiplicity even: R_+^T=−R_+, A R_+=R_+ A^T, so (A−zI)R_+ is skew-symmetric. Its determinant is the square of its Pfaffian. Since det(R_+)≠0, the characteristic polynomial of A is a square up to a nonzero constant. The source already identifies Kramers-type doubling; this is only the known doubling obstruction applied to the stronger graph-irreducibility assumption, not a new spectral degeneracy theorem. Our L instead has two absorbing states and double eigenvalues throughout, consistent with that obstruction. No claim is made of attaining skew-R_+ classes with a graph-irreducible transition graph or a unique stationary probability law.

This correction does not address the separate steady-state-block conjecture following Eq. (5); TruReturing has already given a Lean-certified counterexample, see https://www.trureturing.org/research/sa-ribeiro-prosen-bernard-2024-steady-state-block-refutation/ . We explicitly distinguish and credit that result. Our example is already one full unitary-irreducible Markov block. Nor does this invalidate the ordinary unitary quantum symmetry classifications. A revised classification could retain orthogonality/isometry of symmetry operators, or classify explicitly chosen symmetry structures instead of generators alone. No new exclusive classification under stricter assumptions is claimed.

## 6. Reproducible certificate code

The following self-contained JavaScript verifies the Markov conditions and integer minor determinant. All intermediate values in the modular computation are below 10,201 in magnitude after reduction, so ordinary exact integer operations in JS are sufficient.

```js
const L=[
[0,0,2,3,3,3,3,1],[0,0,2,1,4,5,5,3],
[0,0,-4,0,3,2,1,1],[0,0,0,-4,2,2,1,5],
[0,0,0,0,-12,0,2,2],[0,0,0,0,0,-12,4,4],
[0,0,0,0,0,0,-16,0],[0,0,0,0,0,0,0,-16]];
const rs=[2,3,4,5,6,7,64,65,10,11,12,13,14,15,72,73,
16,17,20,21,22,23,66,67,24,25,28,29,30,31,74,75,
32,33,34,35,38,68,39,69,40,41,42,43,46,76,47,77,
48,49,50,51,52,53,80,81,56,57,58,59,60,61,82];
const n=8,p=101,M=[];
const mod=x=>((x%p)+p)%p;
function inv(a){for(let b=1;b<p;b++)if(mod(a*b)===1)return b;
throw Error('noninvertible');}
for(let j=0;j<n;j++){
  if(L.reduce((s,r)=>s+r[j],0)!==0)throw Error('column sum');
  for(let i=0;i<n;i++)if(i!==j&&L[i][j]<0)throw Error('rate');
}
for(const tr of [false,true])for(let i=0;i<n;i++)for(let j=0;j<n;j++){
  const row=Array(n*n).fill(0);
  for(let k=0;k<n;k++){
    row[i*n+k]+=tr?L[j][k]:L[k][j];
    row[k*n+j]-=tr?L[k][i]:L[i][k];
  }
  M.push(row);
}
const B=rs.map(i=>M[i].slice(0,63).map(mod));
let det=1;
for(let c=0;c<63;c++){
  let r=B.findIndex((row,j)=>j>=c&&row[c]!==0);
  if(r<0)throw Error('zero pivot');
  if(r!==c){[B[c],B[r]]=[B[r],B[c]];det=mod(-det);}
  const d=B[c][c];det=mod(det*d);
  const iv=inv(d);
  for(let j=c+1;j<63;j++){
    const m=mod(B[j][c]*iv);
    B[j]=B[j].map((x,k)=>mod(x-m*B[c][k]));
  }
}
if(det!==27)throw Error('determinant');
console.log('PASS: Markov generator; centralizer minor mod101 =',det);
```

## 7. Priority and source gate

Current source v2 exact Eqs. (5)–(14), Table 1 and Section 6 checked directly. Taussky–Zassenhaus (1959) theorem is direct classical prior for the first obstruction. The separate Steady-state-block refutation is already by TruReturing and is credited, not used. Exact current repository search for 2406.17955 returned no match. Direct WRS catalog 13,749 papers/13,943 versions: source ID 2406.17955 gave zero; Markov symmetry classes gave only two adjacent titles (mirror diagnostics/coarse Markov information; effective-affinity dissipation), not present source. Direct Diderot search Markov generator yielded no match among 330 works. Conventional source-ID and targeted Taussky/classification searches retrieved the original article and classical transpose theorem, but no exact prior for this combined feasibility/irreduci­bility example. Priority remains provisional, not a first-ever claim. This is a proposed source correction under the literal general real nonunitary definitions and a concrete eight-sign feasibility result. External peer review and historical priority remain provisional; both internal audits and independent exact modular determinant checks passed.


[Complete intrinsic Jordan sign-set criterion](Jordan-Sign-Set-Criterion.md) · [Exact JS checker](check-witness.js) · [Energy witness audit](Audit-Witness-Energy.md) · [Hypercube audit](Audit-Hypercube.md).
