"""Exact pair-separation certificate in Q[t]/(t^3-3t+1), no floating point."""
import json
from pathlib import Path
P=Path(__file__).resolve().parent
Z=(0,0,0);one=(1,0,0);t=(0,1,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def scale(k,a):return tuple(k*x for x in a)
def mul(a,b):
 c=[0]*5
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for i in [4,3]:c[i-2]+=3*c[i];c[i-3]-=c[i];c[i]=0
 return tuple(c[:3])
def norm(a):
 cols=[mul(a,(1,0,0)),mul(a,(0,1,0)),mul(a,(0,0,1))]
 M=[[cols[j][i]for j in range(3)]for i in range(3)]
 return M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0])
t2=mul(t,t);q=add(t2,t)
T=[t,sub(t2,scale(2,one)),neg(one),sub(scale(2,one),q)]
c=[sub(scale(2,one),x)for x in T]
assert c==[(2,-1,0),(4,0,-1),(3,0,0),(0,1,1)]
assert mul(t,t2)==(-1,3,0)
rows=[]
def certify(kind,i,j,A,B):
 N=sub(mul(A,A),mul(q,mul(B,B)));v=norm(N);assert v!=0
 rows.append(dict(kind=kind,i=i,j=j,A=A,B=B,relative_norm=N,rational_norm=v))
# s_i=q+2-T_i+(T_i-2)L, with L^2=q.
for i,Ti in enumerate(T,1):
 for j,cj in enumerate(c,1):certify('leaf-core-vs-core',i,j,sub(sub(add(q,scale(2,one)),Ti),cj),sub(Ti,scale(2,one)))
# r^2=q+1-2L; distinct leaves have squared distance r^2*c_k.
for k,ck in enumerate(c,1):
 for kind in ['core','leaf-core']:
  for j in range(4):
   baseA=c[j]if kind=='core'else sub(add(q,scale(2,one)),T[j])
   baseB=Z if kind=='core'else sub(T[j],scale(2,one))
   certify('leaf-leaf-vs-'+kind,k,j+1,sub(mul(add(q,one),ck),baseA),sub(scale(-2,ck),baseB))
expected=[333,9,9,9,9,-72,9,9,81,81,-963,729,9,-639,657,9,-27,-27,-639,-27,9,-639,-27,-72,-999,-27,576,-27,333,9,-27,9,24309,1629,-2187,-639,-72,333,333,657,-999,-1728,-1611,-27,9,-2664,-27,9]
assert len(rows)==48 and [r['rational_norm']for r in rows]==expected
out=json.dumps(rows,indent=2)+'\n'
import sys
if '--freeze'in sys.argv:(P/'certificates.json').write_text(out)
else:assert (P/'certificates.json').read_text()==out
print('PASS48 exact nonzero norm certificates:16 leaf-core/core comparisons,32 leaf-leaf/palette comparisons; all4 distinct-parent separations; integer arithmetic only.')
