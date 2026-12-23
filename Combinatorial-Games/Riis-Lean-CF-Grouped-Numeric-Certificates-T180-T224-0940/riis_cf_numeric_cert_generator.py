#!/usr/bin/env python3
"""Untrusted proposer's data, exact ordinary Lean checks required."""
from pathlib import Path
import riis_dyadic_lattice_proposer as p
import sys
sys.set_int_max_str_digits(0)

def resdata(T,M,mode):
 V=p.periods(T);N=len(V);target=max(2*M,M*(N+1)**(2 if mode else 1)*1024)
 for P,Q in p.convergents(target):
  p.exact_approx(P,Q);R=[]
  for z,o,a,b in V:
   a*=Q;b*=Q
   if a//p.D!=b//p.D:break
   R.append((a%p.D,b%p.D,z,o))
  if len(R)!=N:continue
  R.sort()
  g=min(R[0][0],p.D-R[-1][1],min((R[i][0]-R[i-1][1] for i in range(1,N)),default=p.D)) if mode else min(min(a,p.D-b) for a,b,z,o in R)
  if g>0 and g*Q>2*M*p.D:return P,Q,g,p.clog2(2*p.D*Q,g),R
 raise RuntimeError

def row(r):a,b,z,o=r;return f'⟨{z},{o},{a},{b}⟩'
def lst(xs):return '['+','.join(xs)+']'
def mask(T,R):
 out=0
 for a,b,z,o in R:out|=1<<(o*(11*T+1)+z)
 return out

def generate(B,T,mode):
 M=B//4+2;P,Q,g,E,R=resdata(T,M,mode)
 ns=f'RiisCFResidueT{T}'
 lines=['import RiisCFResidueCoverageFormal','open RiisDyadicNumeric',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000',
  f'def Q : Nat := {Q}',f'def P : Nat := {P}',f'def g : Nat := {g}']
 size=32
 parts=[R[i:i+size] for i in range(0,len(R),size)]
 for i,C in enumerate(parts):
  lines.extend([f'def chunk{i} : List ResRow := '+lst(map(row,C)),
   f'theorem valid{i} : chunk{i}.all (resValid {T} Q)=true := by decide +kernel',
   f'theorem range{i} : chunk{i}.all (resRange g)=true := by decide +kernel',
   f'theorem mask{i} : rowMask {T} chunk{i}={hex(mask(T,C))} := by decide +kernel'])
  if mode:
   tail=lst(map(row,parts[i+1][:1])) if i+1<len(parts) else '[]'
   lines.append(f'theorem adj{i} : adjacentResGap g (chunk{i}++{tail})=true := by decide +kernel')
 lines.append('def R : List ResRow := '+'++'.join([f'chunk{i}' for i in range(len(parts))]+['[]']))
 lines.extend([f'theorem approx : cfApprox P Q=true := by decide +kernel',
 f'theorem gapBound : 2*{M}*D<g*Q ∧ 2*D*Q≤2^{E}*g := by decide +kernel',
 f'theorem allValid : R.all (resValid {T} Q)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',valid{i}' for i in range(len(parts)))+',Bool.true_and]',
 f'theorem allRange : R.all (resRange g)=true := by\n  simp only [R,List.all_append,List.all_nil'+''.join(f',range{i}' for i in range(len(parts)))+',Bool.true_and]',
 f'theorem masks_eq : rowMask {T} R=expectedMask {T} := by\n  simp only [R,rowMask_append'+''.join(f',mask{i}' for i in range(len(parts)))+']\n  decide +kernel'])
 if mode:
  # Build list suffixes by definition; need only one literal boundary per join.
  lines.append(f'def tail{len(parts)} : List ResRow := []')
  lines.append(f'theorem tailGap{len(parts)} : adjacentResGap g tail{len(parts)}=true := by rfl')
  for i in reversed(range(len(parts))):
   lines.append(f'def tail{i} : List ResRow := chunk{i}++tail{i+1}')
   lines.append(f'theorem tailGap{i} : adjacentResGap g tail{i}=true := by\n  apply adjacentResGap_join g chunk{i} tail{i+1} _ tailGap{i+1}\n  exact adj{i}')
  lines.append('theorem allAdj : adjacentResGap g R=true := tailGap0')
 lines.append(f'theorem certificate : CFResidueCertificate {T} {M} {E} P Q g {str(mode).lower()} R := by\n  refine ⟨approx,gapBound,?_,?_,?_,masks_eq⟩\n  · exact fun r Hr=>List.all_eq_true.mp allValid r Hr\n  · exact fun r Hr=>List.all_eq_true.mp allRange r Hr\n  · intro H\n    '+('exact allAdj' if mode else 'contradiction'))
 lines.extend(['#print axioms certificate',f'end {ns}'])
 Path(ns+'Formal.lean').write_text('\n'.join(lines)+'\n')
 print('CF CERT PROPOSAL',T,M,E,len(R),len(parts),flush=True)
if __name__=='__main__':
 for B,t,m in [(20879,28,False),(20879,57,True),(2*10**50,180,False),(2*10**50,224,True)]:
  if len(sys.argv)==1 or int(sys.argv[1])==t:generate(B,t,m)
