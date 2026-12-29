from fractions import Fraction as F
from itertools import combinations

e=F(1,1000)
l=[(1,0),(0,1),(2,3),(-1,4),(3,-2),(-4,-1),(-1-e,-5-e),(e,e)]
l=[list(map(F,v)) for v in l]
a=list(map(F,[-2,0,1,-3,-2,-5,-4,15]))
b=list(map(F,[-3,-2,3,-2,1,5,-5,-F(301,100)]))
r=list(map(F,[F(501,500),F(501,500),1,1,1,1,1,-1]))
Ug=[l[i]+[a[i]] for i in range(8)]
Bg=[l[i]+[b[i]] for i in range(8)]
Vg=[[r[i]*x for x in Bg[i]] for i in range(8)]
U=[[-1,-7,1,1,0,0,0,0],[-7,22,-4,0,5,0,0,0],
   [-6,-34,13,0,0,5,0,0],[-6999,6999,6002,0,0,0,5000,0],[1]*8]
V=[[3500,-8500,-501,2505,0,0,0,0],[-5500,8000,-1002,0,2505,0,0,0],
   [7000,-2000,1503,0,0,2505,0,0],[-2099500,2100000,1804101,0,0,0,1503000,0],[1]*8]

def rank(A):
    A=[list(map(F,x)) for x in A]
    k=0
    for j in range(len(A[0])):
        p=next((i for i in range(k,len(A)) if A[i][j]),None)
        if p is None: continue
        A[k],A[p]=A[p],A[k]
        pivot=A[k][j]
        A[k]=[x/pivot for x in A[k]]
        for i in range(k+1,len(A)):
            t=A[i][j]
            if t:A[i]=[x-t*y for x,y in zip(A[i],A[k])]
        k+=1
        if k==len(A):break
    return k
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def det2(x,y):return x[0]*y[1]-x[1]*y[0]
def sign(x):return '+' if x>0 else '-' if x<0 else '0'

assert all(det2(l[i],l[j])!=0 for i,j in combinations(range(8),2))
assert all(sum(col)==0 for M in (Ug,Vg) for col in zip(*M))
for M in (Ug,Vg):
    assert all(rank([M[i] for i in I])==3 for I in combinations(range(8),3))
assert rank([l[i]+[a[i],b[i]] for i in range(8)])==4
for image,g in ((U,Ug),(V,Vg)):
    assert rank(image)==5 and image[-1]==[1]*8
    assert all(dot(row,col)==0 for row in image for col in zip(*g))

patterns=[]
for i in range(8):
    q=[det2(l[i],l[k]) for k in range(8)]
    assert q[i]==0 and all(q[k] for k in range(8) if k!=i)
    if i==7:w=q
    else:
        h=0 if l[i][0] else 1
        v=[b[k]-b[i]*l[k][h]/l[i][h] for k in range(8)]
        assert v[i]==0 and v[7]!=0
        w=[q[k]-2*q[7]*v[k]/v[7] for k in range(8)]
    rw=[r[k]*w[k] for k in range(8)]
    assert list(map(sign,q))==list(map(sign,rw))
    assert all(dot(row,q)==0 for row in U)
    assert all(dot(row,rw)==0 for row in V)
    patterns.append(''.join(map(sign,q)))
assert patterns==['0+++---+','-0-+-++-','-+0+-+--','---0-++-',
                  '++++0--+','+---+0+-','+-+-+-0+','-+++-+-0']

M=[[Ug[i][p]*Bg[i][q] for p in range(3) for q in range(3)] for i in range(8)]
f0=[0,-1,0,1,0,0,0,0,0]
assert rank(M)==8 and all(dot(row,f0)==0 for row in M)
print("generic image matrices, all eight Radon agreements, rank-eight unique Gale form: PASS")

t=[1-e,1-e,1,1,1,1,1,2]
X0=[]
for j in range(2,7):
    row=[F(0)]*8;row[j]=1;row[0]=-l[j][0];row[1]=-l[j][1];X0.append(row)
X0.append(t)
X=[[x/t[j] for j,x in enumerate(row)] for row in X0]
Y2=[[x*r[j] for j,x in enumerate(row)] for row in V]
P=[]
for Y in (U,Y2):
    camera=[[F(row[j])-F(row[7])/2 for j in range(2,7)]+[F(row[7])/2] for row in Y]
    assert rank([row[:5] for row in camera])==5
    for row,img in zip(camera,Y):
        assert all(dot(row,col)==z for col,z in zip(zip(*X0),img))
        assert all(dot(row,col)==F(z)/t[j] for j,(col,z) in enumerate(zip(zip(*X),img)))
    P.append(camera)
assert X[-1]==[1]*8 and rank(X0)==6 and rank(P[0]+P[1])==6
assert all(rank([[row[j] for j in I] for row in X])==6 for I in combinations(range(8),6))
print('explicit finite ordinary cameras and generic affine scene: PASS')

Xref=[[-x for x in X[0]]]+X[1:]
Pref=[[[-row[0]]+row[1:] for row in cam] for cam in P]
for old,new in zip(P,Pref):
    assert all(dot(a,b)==dot(c,d) for a,c in zip(old,new) for b,d in zip(zip(*X),zip(*Xref)))
    assert rank([row[:5] for row in new])==5
assert Xref[-1]==[1]*8
print('common reflection yields ordinary positive camera handedness, preserves images and depths: PASS')

