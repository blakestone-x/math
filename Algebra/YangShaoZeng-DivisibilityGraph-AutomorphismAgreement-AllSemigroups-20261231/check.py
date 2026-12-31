"""Exact finite exhaustion and constructive tests; arbitrary theorem is analytic."""
from itertools import product, permutations

def assoc(A):
 n=len(A)
 return all(A[A[x][y]][z]==A[x][A[y][z]] for x,y,z in product(range(n),repeat=3))

def ideals(A):
 n=len(A)
 return [frozenset({x}|{A[u][x] for u in range(n)}|{A[x][v] for v in range(n)}|{A[A[u][x]][v] for u,v in product(range(n),repeat=2)}) for x in range(n)]

def classes(A):
 I=ideals(A); blocks=[]
 for x,ix in enumerate(I):
  if not any(x in B for B in blocks):blocks.append(tuple(y for y,iy in enumerate(I) if iy==ix))
 where={x:i for i,B in enumerate(blocks) for x in B}
 return I,blocks,where

def aut(A,p):
 n=len(A)
 return all(p[A[x][y]]==A[p[x]][p[y]] for x,y in product(range(n),repeat=2))

def graph_aut(I,p):
 n=len(I)
 return all((I[x]<=I[y])==(I[p[x]]<=I[p[y]]) for x,y in product(range(n),repeat=2))

def description(A):
 I,B,where=classes(A); m=len(B)
 kind=[]
 for C in B:
  if len(C)==1:kind.append('-')
  elif all(A[x][y]==x for x,y in product(C,repeat=2)):kind.append('L')
  elif all(A[x][y]==y for x,y in product(C,repeat=2)):kind.append('R')
  else:return None
 T=[[where[A[C[0]][D[0]]] for D in B] for C in B]
 for a,b in product(range(m),repeat=2):
  c=T[a][b]
  for x,y in product(B[a],B[b]):
   z=A[x][y]
   if where[z]!=c:return None
   if len(B[c])==1:continue
   if a==b==c:
    if z!=(x if kind[c]=='L' else y):return None
   elif a==c:
    if z!=x:return None
   elif b==c:
    if z!=y:return None
   else:return None
 return T,kind,B

def descriptor_eq(A):
 out=description(A)
 if out is None:return False
 T,k,B=out
 I=ideals(T)
 for p in permutations(range(len(T))):
  if all(len(B[i])==len(B[p[i]]) for i in range(len(T))) and graph_aut(I,p):
   if not aut(T,p) or any(k[i]!=k[p[i]] for i in range(len(T))):return False
 return True

def direct(A):
 I,B,_=classes(A);n=len(A)
 G=[p for p in permutations(range(n)) if graph_aut(I,p)]
 M=[p for p in G if all(set(p[x] for x in C)==set(C) for C in B)]
 return all(aut(A,p) for p in M),all(aut(A,p) for p in G)

def inflate(T,w,k):
 items=[(i,j) for i in range(len(T)) for j in range(w[i])]
 idx={p:i for i,p in enumerate(items)}
 A=[]
 for x in items:
  a,i=x;row=[]
  for y in items:
   b,j=y;c=T[a][b]
   if w[c]==1:z=(c,0)
   elif a==b==c:z=x if k[c]=='L' else y
   elif a==c:z=x
   else:
    assert b==c;z=y
   row.append(idx[z])
  A.append(row)
 return A,items

nassoc=nker=neq=ninflate=nfull=nsmall=0
for n in range(1,4):
 N=K=E=0
 for flat in product(range(n),repeat=n*n):
  A=[flat[i*n:(i+1)*n] for i in range(n)]
  if not assoc(A):continue
  N+=1
  ker,eq=direct(A)
  assert ker==(description(A) is not None)
  assert eq==descriptor_eq(A)
  K+=ker;E+=eq
  I=ideals(A)
  if len(set(I))!=n:continue
  eligible=[A[e][e]==e and all(a==e or b==e or A[a][b]!=e for a,b in product(range(n),repeat=2)) for e in range(n)]
  for w in product(*[(1,2,3) if ok else (1,) for ok in eligible]):
   for k in product(*[('L','R') if wt>1 else ('-',) for wt in w]):
    B,items=inflate(A,w,k)
    assert assoc(B)
    I2,C,where=classes(B)
    assert len(C)==n and all(where[i]==a for i,(a,j) in enumerate(items))
    assert description(B) is not None
    assert all((I2[i]<=I2[j])==(I[a]<=I[b]) for i,(a,_) in enumerate(items) for j,(b,_) in enumerate(items))
    # All compatible base permutations and within-block transpositions generate the graph group.
    for U in C:
     for x,y in zip(U,U[1:]):
      p=list(range(len(B)));p[x],p[y]=p[y],p[x]
      assert aut(B,p)
    predicted=all(aut(A,p) and all(k[i]==k[p[i]] for i in range(n)) for p in permutations(range(n)) if graph_aut(I,p) and all(w[i]==w[p[i]] for i in range(n)))
    assert descriptor_eq(B)==predicted
    ninflate+=1;nfull+=predicted
    if len(B)<=6:
     assert direct(B)==(True,predicted);nsmall+=1
 print('n=',n,'associative tables',N,'kernel',K,'full equality',E)
 nassoc+=N;nker+=K;neq+=E
# Base J-trivial order-automorphism obstruction.
A=[[0]*4 for _ in range(4)]
A[2][2]=A[2][3]=A[3][2]=1
assert assoc(A) and len(set(ideals(A)))==4
assert direct(A)==(True,False)
# Infinite exact examples: t^k, k>=1, and a two-element special block.
for regular in (False,True):
 Z=('z',0);B0=('e',0);B1=('e',1)
 vals=[('t',i) for i in range(1,13)]+[B0,B1]+([] if regular else [Z])
 def mul(x,y):
  if x[0]=='t' and y[0]=='t':return ('t',x[1]+y[1])
  if x==Z or y==Z:return Z
  if x[0]=='e' and y[0]=='e':return x if regular else Z
  if x[0]=='t':return ('e',(x[1]+y[1])%2)
  return x
 def flip(x):return ('e',1-x[1]) if x[0]=='e' else x
 for x,y,z in product(vals,repeat=3):
  assert mul(mul(x,y),z)==mul(x,mul(y,z))
 for x,y in product(vals,repeat=2):
  assert flip(mul(x,y))==mul(flip(x),flip(y))
 assert mul(('t',1),B0)==B1
 print('infinite example regular=',regular,'exact triple tests',len(vals)**3)
print('PASS',nassoc,'associative labeled tables;',nker,'kernel;',neq,'full;',ninflate,'inflations;',nfull,'full inflation;',nsmall,'direct small inflation group comparisons')
