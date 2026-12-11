from itertools import product
C=[55,978,-78848,185192,32350560,-254580608,-5080783360,56605956096,280495972352,-4555145707520,-1650631114752,144197302616064,-230333727375360,-1370695862845440,3206175906594816]
w=6;S=1<<w;W=[2**t.bit_count() for t in range(S)]
E=[[s for s in range(S) if not(s&(t<<1) or s&(t>>1))] for t in range(S)]
V=[W]
for n in range(30): V.append([W[t]*sum(V[-1][s] for s in E[t]) for t in range(S)])
A=list(map(sum,V));d=len(C)
assert all(V[d][t]==sum(C[j-1]*V[d-j][t] for j in range(1,d+1)) for t in range(S))
print('width 6, alphabet 0..2, order 15: all 64 vector residuals zero')
print('compatible ordered pairs:',sum(map(len,E)))
# Exact fraction-free determinant; pivoting included.
def det_bareiss(M):
 M=[r[:] for r in M];n=len(M);prev=1;sign=1
 for k in range(n-1):
  if M[k][k]==0:
   i=next((i for i in range(k+1,n) if M[i][k]),None)
   if i is None:return 0
   M[k],M[i]=M[i],M[k];sign=-sign
  pivot=M[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    num=M[i][j]*pivot-M[i][k]*M[k][j]
    assert num%prev==0
    M[i][j]=num//prev
  for i in range(k+1,n):M[i][k]=0
  prev=pivot
 return sign*M[-1][-1]
H=[[A[i+j+1] for j in range(d)] for i in range(d)]
det=det_bareiss(H);assert det!=0
print('Hankel H[i,j]=a(i+j+1), 0<=i,j<15 determinant:',det)
# Independent modular Gaussian elimination confirms exact determinant residue.
p=1000000007; B=[[x%p for x in r] for r in H];moddet=1
for k in range(d):
 i=next(i for i in range(k,d) if B[i][k])
 if i!=k:B[i],B[k]=B[k],B[i];moddet=-moddet
 pivot=B[k][k];moddet=moddet*pivot%p;inv=pow(pivot,-1,p)
 for i in range(k+1,d):
  scale=B[i][k]*inv%p
  for j in range(k,d):B[i][j]=(B[i][j]-scale*B[k][j])%p
assert det%p==moddet%p!=0
print('independent determinant mod',p,':',moddet%p)
# Displayed A206472 column 5, read directly from its table.
expected=[7225,958441,23707161,1693734025,61244865529,3420616959081,144660587865049,7310031634630729]
assert A[1:9]==expected
print('canonical A206472 displayed width-six entries n=1..8 match:',A[1:9])
# A literal ternary-row engine, with actual permanent multiplication.
rows=list(product(range(3),repeat=6));v=[1]*len(rows)
F=[[i for i,s in enumerate(rows) if all(s[j]*t[j+1]+s[j+1]*t[j]==0 for j in range(5))] for t in rows]
for n in range(5):
 assert sum(v)==A[n]
 v=[sum(v[i] for i in e) for e in F]
print('independent 729-state literal ternary engine: heights 1..5 PASS')
# Transpose: height 6, widths 2..9.
for width in range(2,10):
 S2=1<<width;weights=[2**t.bit_count() for t in range(S2)];v=weights[:]
 edges=[[s for s in range(S2) if all(not((s>>j&1) and (t>>(j+1)&1)) and not((s>>(j+1)&1) and(t>>j&1)) for j in range(width-1))] for t in range(S2)]
 for _ in range(5):v=[weights[t]*sum(v[s] for s in edges[t]) for t in range(S2)]
 assert sum(v)==A[width-1]
print('transposed support counts 6-by-width, width 2..9 PASS')
print('ALL EXACT CHECKS PASS')
