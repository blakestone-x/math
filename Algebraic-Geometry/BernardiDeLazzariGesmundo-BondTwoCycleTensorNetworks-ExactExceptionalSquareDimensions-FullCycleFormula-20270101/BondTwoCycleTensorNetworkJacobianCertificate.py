"""Exact F_2 cyclic tensor-network Jacobian certificates."""
from itertools import product
WITNESSES=[
("long_binary", [
[[[1,1],[0,1]],[[1,0],[1,1]]],
[[[1,1],[0,1]],[[1,0],[0,1]]],
[[[1,0],[1,0]],[[1,0],[1,1]]],
[[[1,0],[1,1]],[[1,1],[1,0]]],
[[[1,1],[0,1]],[[0,0],[0,1]]]],21),
("square_nonexceptional", [
[[[0,0],[1,0]],[[1,0],[1,1]]],
[[[0,1],[0,0]],[[1,0],[1,0]]],
[[[1,0],[1,0]],[[0,1],[0,1]],[[1,0],[0,1]]],
[[[0,1],[1,0]],[[1,0],[1,0]],[[1,0],[1,1]]]],25),
("square_exceptional", [
[[[1,0],[0,1]],[[0,1],[1,1]]],
[[[0,1],[0,1]],[[0,0],[0,1]],[[1,1],[0,1]]],
[[[0,1],[1,1]],[[0,0],[1,0]]],
[[[1,1],[0,1]],[[1,1],[1,1]]]],20),
("square_all_binary", [
[[[0,1],[1,1]],[[1,1],[0,1]]],
[[[1,1],[0,1]],[[1,0],[1,1]]],
[[[1,1],[0,1]],[[1,0],[0,1]]],
[[[1,0],[1,0]],[[1,0],[1,1]]]],15)
]
def mm(A,B):
 return [[sum(A[i][k]*B[k][j] for k in range(2))%2 for j in range(2)] for i in range(2)]
def rank_jacobian(A):
 dims=[len(a) for a in A];d=len(A)
 off=[0]
 for s in dims:off.append(off[-1]+4*s)
 piv={};rows=0
 for inds in product(*(range(s) for s in dims)):
  row=0;rows+=1
  for i in range(d):
   C=[[1,0],[0,1]]
   for h in range(1,d):
    j=(i+h)%d
    C=mm(C,A[j][inds[j]])
   for p in range(2):
    for q in range(2):
     if C[q][p]:
      row|=1<<(off[i]+4*inds[i]+2*p+q)
  while row:
   k=row.bit_length()-1
   if k in piv:row^=piv[k]
   else:piv[k]=row;break
 return rows,off[-1],len(piv)
for label,A,expected in WITNESSES:
 rows,cols,r=rank_jacobian(A)
 print(label,tuple(map(len,A)),rows,cols,r)
 assert r==expected
print("ALL EXACT F2 CERTIFICATES PASS")
