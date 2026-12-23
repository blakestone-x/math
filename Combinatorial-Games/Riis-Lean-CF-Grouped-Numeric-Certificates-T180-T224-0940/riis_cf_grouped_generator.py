#!/usr/bin/env python3
"""Memory-bounded untrusted CF residue proposal generator. All proof fields
are ordinary Lean kernel checks; no native_decide or computed axioms."""
from pathlib import Path
from riis_cf_numeric_cert_generator import resdata,row,lst,mask
import sys
sys.set_int_max_str_digits(0)

def generate(B,T,mode,group_size=384,chunk_size=24):
 M=B//4+2;P,Q,g,E,R=resdata(T,M,mode);ns=f'RiisCFResidueT{T}Grouped'
 groups=[R[i:i+group_size] for i in range(0,len(R),group_size)]
 params=['import RiisCFResidueCoverageFormal','open RiisDyadicNumeric',f'namespace {ns}',f'def Q : Nat := {Q}',f'def P : Nat := {P}',f'def g : Nat := {g}',f'theorem approx : cfApprox P Q=true := by decide +kernel',f'theorem gapBound : 2*{M}*D<g*Q ∧ 2*D*Q≤2^{E}*g := by decide +kernel',f'end {ns}']
 Path(ns+'Params.lean').write_text('\n'.join(params)+'\n')
 for gi,G in enumerate(groups):
  gn=f'{ns}G{gi}';parts=[G[i:i+chunk_size] for i in range(0,len(G),chunk_size)];nextrow=groups[gi+1][:1] if gi+1<len(groups) else []
  lines=[f'import {ns}Params','open RiisDyadicNumeric '+ns,f'namespace {gn}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000']
  for i,C in enumerate(parts):
   lines.extend([f'def chunk{i} : List ResRow := '+lst(map(row,C)),
    f'theorem valid{i} : chunk{i}.all (resValid {T} Q)=true := by decide +kernel',
    f'theorem range{i} : chunk{i}.all (resRange g)=true := by decide +kernel',
    f'theorem mask{i} : rowMask {T} chunk{i}={hex(mask(T,C))} := by decide +kernel'])
   if mode:
    tail=parts[i+1][:1] if i+1<len(parts) else nextrow
    lines.append(f'theorem adj{i} : adjacentResGap g (chunk{i}++{lst(map(row,tail))})=true := by decide +kernel')
  lines.append('def R : List ResRow := '+'++'.join([f'chunk{i}' for i in range(len(parts))]+['[]']))
  lines.extend([f'theorem allValid : R.all (resValid {T} Q)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',valid{i}' for i in range(len(parts)))+',Bool.true_and]',
    f'theorem allRange : R.all (resRange g)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',range{i}' for i in range(len(parts)))+',Bool.true_and]',
    f'theorem maskR : rowMask {T} R={hex(mask(T,G))} := by\n  simp only [R,rowMask_append'+''.join(f',mask{i}' for i in range(len(parts)))+']\n  decide +kernel'])
  if mode:
   lines.extend([f'def boundary : List ResRow := {lst(map(row,nextrow))}',f'def tail{len(parts)} : List ResRow := boundary',f'theorem tailGap{len(parts)} : adjacentResGap g tail{len(parts)}=true := by rfl'])
   for i in reversed(range(len(parts))):
    lines.append(f'def tail{i} : List ResRow := chunk{i}++tail{i+1}')
    lines.append(f'theorem tailGap{i} : adjacentResGap g tail{i}=true := by\n  apply adjacentResGap_join g chunk{i} tail{i+1} _ tailGap{i+1}\n  exact adj{i}')
   # R++boundary vs tail0 differs only parentheses; simp with assoc and nil.
   lines.append('theorem allAdjBoundary : adjacentResGap g (R++boundary)=true := by\n  simpa only [R,'+','.join(f'tail{i}' for i in range(len(parts)+1))+',List.append_assoc,List.nil_append] using tailGap0')
  lines.extend(['#print axioms allValid','#print axioms allRange','#print axioms maskR']+(['#print axioms allAdjBoundary'] if mode else [])+[f'end {gn}'])
  Path(gn+'.lean').write_text('\n'.join(lines)+'\n')
 lines=[*(['import RiisCFResidueWitnessFormal'] if T>=180 else []),*[f'import {ns}G{i}' for i in range(len(groups))],f'open RiisDyadicNumeric {ns}',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000']
 lines.append('def R : List ResRow := '+'++'.join([f'{ns}G{i}.R' for i in range(len(groups))]+['[]']))
 lines.extend([f'theorem allValid : R.all (resValid {T} Q)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',{ns}G{i}.allValid' for i in range(len(groups)))+',Bool.true_and]',
 f'theorem allRange : R.all (resRange g)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',{ns}G{i}.allRange' for i in range(len(groups)))+',Bool.true_and]',
 f'theorem masks_eq : rowMask {T} R=expectedMask {T} := by\n  simp only [R,rowMask_append'+''.join(f',{ns}G{i}.maskR' for i in range(len(groups)))+']\n  decide +kernel'] if T<180 else [f'theorem allValid : R.all (resValid {T} Q)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',{ns}G{i}.allValid' for i in range(len(groups)))+',Bool.true_and]', f'theorem allRange : R.all (resRange g)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',{ns}G{i}.allRange' for i in range(len(groups)))+',Bool.true_and]'])
 if T>=180:
  ends=[max((z for a,b,z,y in R if y==o),default=0) for o in range(1,T//4+1)]
  lines.extend(['def ends : List Nat := '+lst(map(str,ends)),f'theorem ends_len : ends.length={T}/4 := by decide +kernel',f'theorem ends_check : endChecks {T} 1 ends=true := by decide +kernel',f'theorem masks_eq : rowMask {T} R=fastMask {T} 1 ends := by\n  simp only [R,rowMask_append'+''.join(f',{ns}G{i}.maskR' for i in range(len(groups)))+']\n  decide +kernel'])
 if mode:
  lines.extend([f'def tail{len(groups)} : List ResRow := []',f'theorem tailGap{len(groups)} : adjacentResGap g tail{len(groups)}=true := by rfl'])
  for i in reversed(range(len(groups))):
   lines.append(f'def tail{i} : List ResRow := {ns}G{i}.R++tail{i+1}')
   lines.append(f'theorem tailGap{i} : adjacentResGap g tail{i}=true := by\n  apply adjacentResGap_join g {ns}G{i}.R tail{i+1} _ tailGap{i+1}\n  exact {ns}G{i}.allAdjBoundary')
  lines.append('theorem allAdj : adjacentResGap g R=true := by\n  simpa only [R,'+','.join(f'tail{i}' for i in range(len(groups)+1))+',List.append_assoc,List.nil_append] using tailGap0')
 if T<180:
  lines.append(f'theorem certificate : CFResidueCertificate {T} {M} {E} P Q g {str(mode).lower()} R := by\n  refine ⟨approx,gapBound,?_,?_,?_,masks_eq⟩\n  · exact fun r Hr=>List.all_eq_true.mp allValid r Hr\n  · exact fun r Hr=>List.all_eq_true.mp allRange r Hr\n  · intro H\n    '+('exact allAdj' if mode else 'contradiction'))
 else:
  lines.append(f'theorem certificate : CFResidueWitness {T} {M} {E} P Q g {str(mode).lower()} R := by\n  refine ⟨approx,gapBound,?_,?_,?_,?_⟩\n  · exact fun r Hr=>List.all_eq_true.mp allValid r Hr\n  · exact fun r Hr=>List.all_eq_true.mp allRange r Hr\n  · intro H\n    '+('exact allAdj' if mode else 'contradiction')+f'\n  · exact fast_period_coverage {T} Q ends R ends_len ends_check masks_eq (fun r Hr=>List.all_eq_true.mp allValid r Hr)')
 lines.extend(['#print axioms certificate',f'end {ns}']);Path(ns+'Formal.lean').write_text('\n'.join(lines)+'\n')
 order=[ns+'Params',*[ns+f'G{i}' for i in range(len(groups))],ns+'Formal'];Path(ns+'-order.txt').write_text('\n'.join(order)+'\n')
 print('GROUPED CF PROPOSAL',T,len(R),len(groups),flush=True)
if __name__=='__main__':
 T=int(sys.argv[1]); M={28:(20879,False),57:(20879,True),180:(2*10**50,False),224:(2*10**50,True)}[T];generate(M[0],T,M[1],int(sys.argv[2]) if len(sys.argv)>2 else 384)
