"""Independent exact directional check of the 9+2+1 construction."""
import itertools
import numpy as np
import sympy as sp
T=64
# Reconstruct the core by shifting G0.
R=np.array([[0,2,1,-3,0,1],[2,1,-2,-1,2,-3],[1,-2,2,2,1,-1],
            [-3,-1,2,5,2,-4],[0,2,1,2,7,2],[1,-3,-1,-4,2,-4]],dtype=object)
G=np.zeros((12,12),dtype=object)
G[0,1]=G[1,0]=1
G[2,2]=T*T
G[4,0]=-T*T
G[3,1]=T*T
G[8,2]=T*T
G[:3,3:]=G[3:,:3].T
G[3:9,3:9]=T**3*R
S=np.eye(12,dtype=object)
for j in range(3):
 S[3*j:3*j+3,3*j:3*j+3]=np.roll(np.eye(3,dtype=object),1,axis=0)
A=[G,S@G@S.T,S@S@G@S.T@S.T]
for a,H in enumerate(([[-2,-3],[-3,-6]],[[-1,2],[2,2]],[[1,2],[2,5]])):
 A[a][9:11,9:11]=T*np.array(H,dtype=object)
 A[a][11,11]=-T
A.append(T*T*np.eye(12,dtype=object))
E=np.zeros((12,12),dtype=object)
E[9,[0,2]]=256
E[10,[1,2]]=256
A.append(E+E.T)
A=np.array(A)
assert np.all(A.transpose((0,2,1))==A)
# Direct directional expansion, using disjoint real and imaginary fields.
def Q(z):
 x,y=z[0],z[1]
 q0,q1,q2=0,0,0
 for i,j in itertools.combinations(range(3),2):
  u=A[:,i,j]
  du=A[:,i,:]@x[j]+A[:,j,:]@x[i]
  dv=A[:,i,:]@y[j]-A[:,j,:]@y[i]
  ddu=x[i]@A@x[j]+y[i]@A@y[j]
  dS=sum(r[k]@r[k] for r in (x,y) for k in (i,j))
  q0+=u@u
  q1+=2*(u@du)
  q2+=du@du+dv@dv+2*(u@ddu)-(u@u)*dS
 assert q0==3 and q1==0
 return int(q2)
V=[]
sizes=[]
for j,k in ((0,9),(9,11),(11,12)):
 for s in (0,1):
  start=len(V)
  for i in range(3):
   for a in range(j,k):
    if a==i:continue
    z=np.zeros((2,3,12),dtype=object)
    z[s,i,a]=1
    V.append(z)
  sizes.append(len(V)-start)
n=len(V)
M=sp.zeros(n)
d=[Q(z) for z in V]
for i,j in itertools.combinations_with_replacement(range(n),2):
 M[i,j]=M[j,i]=Q(V[i]+V[j])-d[i]-d[j]
out=[]
start=0
for b in sizes:
 assert M[start:start+b,start+b:].is_zero_matrix
 H=M[start:start+b,start:start+b]
 determinants=[1]+[H[:i,:i].det(method='domain-ge') for i in range(1,b+1)]
 if 0 in determinants:
  # generic change of basis if a leading minor vanishes
  L=sp.Matrix(np.random.default_rng(183).integers(-10,11,size=(b,b)))
  assert L.det()!=0
  H=L.T*H*L
  determinants=[1]+[H[:i,:i].det(method='domain-ge') for i in range(1,b+1)]
 assert 0 not in determinants
 idx=sum(1 for a,c in zip(determinants,determinants[1:]) if a*c<0)
 out.append(idx)
 print(b,idx, ''.join('+' if x>0 else '-' for x in determinants))
 start+=b
print(out)
assert out==[3,4,1,0,1,1]
