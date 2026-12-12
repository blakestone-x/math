from itertools import combinations
from collections import Counter
import sys
pairs=list(combinations(range(5),2));core=(3,12,5,10,9,6)
def cols(base,aa):
 C=[[0,0,1,1,2,2,2,3,3]]
 for i,h in enumerate(base):
  cm=core[h//3];other=[x for x in range(5) if x!=i];j=1+h%3;p={other[0],other[j]}
  C.append([0 if cm>>x&1 else 1 for x in range(4)]+[0 if x==i else 2 if x in p else 3 for x in range(5)])
 for k in aa:
  e,v=divmod(k,1024);row=[(v>>(2*(4-j)))&3 for j in range(5)]
  assert [pairs[q] for q in range(10) if row[pairs[q][0]]==row[pairs[q][1]]]==[pairs[e]]
  C.append(list(range(4))+row)
 return C
def audit():
 n=0;seen=set()
 for l in sys.stdin:
  if not l.startswith('BASE '):continue
  a=l.split();b=tuple(map(int,a[1:6]));q=tuple(map(int,a[7:]));assert (b,q) not in seen;seen.add((b,q))
  C=cols(b,q);assert len(C)==12 and all(sorted(Counter(c).values())==[2,2,2,3] for c in C)
  W=[sum(col[i]<<(2*j) for j,col in enumerate(C)) for i in range(9)]
  assert all(sum(c[i]!=c[j] for c in C)==10 for i,j in combinations(range(9),2))
  assert W[0]^W[1]^W[2]^W[3]==0
  basis={}
  for x in W[1:]:
   v=W[0]^x
   while v and v.bit_length() in basis:v^=basis[v.bit_length()]
   if v:basis[v.bit_length()]=v
  assert len(basis)==7;n+=1
 print('decoded distinct listed representatives:',n,'pairwise Hamming checks:',36*n,'all affine rank 7')
if __name__=='__main__':audit()