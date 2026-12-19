"""Integer verification of reciprocal repeated-pole four-port equilibria."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

I=range(4)
S=10**30
B=10**5
G=10**11
h=8
N=96*h


def scaled(x,s):
    assert (x*s).denominator==1
    return int(x*s)


# Gaussian integers as pairs. All amplitudes at each node share a denominator.
def mul(x,y):
    a,b=x
    c,d=y
    return a*c-b*d,a*d+b*c


def conj(x):
    return x[0],-x[1]


def sq(x):
    return x[0]**2+x[1]**2


def times(n,x):
    return n*x[0],n*x[1]


def add(xs):
    a=b=0
    for c,d in xs:
        a+=c
        b+=d
    return a,b


def minor(X,i,j):
    return [[a for l,a in enumerate(row) if l!=j] for k,row in enumerate(X) if k!=i]


def det(X):
    if len(X)==1:
        return X[0][0]
    return add(times((-1)**j,mul(x,det(minor(X,0,j)))) for j,x in enumerate(X[0]))


def mat(X,Y):
    return [[add(mul(X[i][k],Y[k][j]) for k in I) for j in I] for i in I]


def prepare(row):
    vals=iter([scaled(z,B) for z in row['matrix']])
    H=[[None]*4 for _ in I]
    for i in I:
        for j in range(i,4):
            H[i][j]=(next(vals),next(vals) if i!=j else 0)
            H[j][i]=conj(H[i][j])
    assert len(row['matrix'])==16
    X=[[(B*(i==j)+H[i][j][1],-H[i][j][0]) for j in I] for i in I]
    D=det(X)
    assert sq(D)>0
    adj=[[times((-1)**(i+j),det(minor(X,j,i))) for j in I] for i in I]
    A=[[add((times(2*B,adj[i][j]),times(-int(i==j),D))) for j in I] for i in I]
    U=mat(A,[[(int(i==j)+int(i+j==3),int(i==j)-int(i+j==3)) for j in I] for i in I])
    factors=[]
    for a,b in row["vectors"]:
        w=[(scaled(c,B),scaled(d,B)) for c,d in zip(a,b,strict=True)]
        norm=sum(map(sq,w))
        assert norm>0 and len(w)==4
        factors.append((norm,[[mul(x,conj(y)) for y in w] for x in w]))
    return U,times(2,D),factors


def scatter(pieces,r,z0,z1):
    # R(z), z=z0/z1.
    R,D,proj=pieces
    f=add((z0,times(-1,z1)))
    for norm,P in proj:
        X=[[add((times(norm*(i==j),z1),mul(P[i][j],f))) for j in I] for i in I]
        R=mat(X,R)
        D=mul(D,times(norm,z1))
    U=[[mul(R[i][j],z0 if j<r else z1) for j in I] for i in I] if r else R
    return mat(U,list(zip(*R))),mul(mul(D,D),z1 if r else (1,0))


def fermi(a,b,j):
    # Ordered Taylor magnitudes for exp(-y), 0<=y<=1.
    x=a*h+b*j
    y=abs(x)
    den=128*h*G
    assert y<=den
    total=S
    term=S
    for k in range(1,34):
        term=term*y//(den*k)
        total+=(-1)**k*term
    assert 0<total<=S
    for _ in range(7):
        total=total*total//S
    f=S*total//(S+total)
    return f if x>=0 else S-f


def matrix_norm(A):
    return max(sum(map(abs,row)) for row in A)


def test(name,power):
    row=json.loads(Path(__file__).with_name(name+'.json').read_text(),parse_float=F)
    k,r,v=row['k'],row['r'],row['v']
    assert len(row['vectors'])==k and k>=1 and 0<=r<4 and 2*k+r<=6
    assert 1<v<F("1.5") and 2<row["b"]<3
    pieces=prepare(row)
    leading=scatter(pieces,r,(1,0),(1,0)) # unitary at infinity
    assert all(sum(map(sq,u))==sq(leading[1]) for u in leading[0])
    # Extract leading coefficient by homogeneous evaluation with z1=0.
    assert any(sq(x) for u in scatter(pieces,r,(1,0),(0,0))[0] for x in u)
    A=scaled(row['a'],B)
    W=scaled(row['b'],B)
    a,b,c,d=row['center']
    radius=F(1,10**9)
    assert radius<a<2-radius and radius<c<2-radius
    assert F(".5")+radius<min(b,d)<=max(b,d)<1-radius
    states=[(v,F(".5")),(a,b),(c,d),(v,F(1))]
    states=[(scaled(u,G),scaled(w,G)) for u,w in states]
    flow=[0]*6
    deriv=[[0]*4 for _ in range(6)]
    for j in range(-N,N+1):
        X=B*j//h-A
        Z,D=scatter(pieces,r,(X,-W),(X,W))
        denom=sq(D)
        f=[fermi(u,w,j) for u,w in states]
        g=[t*(S-t)//S for t in f]
        for i in range(3):
            for l in I:
                if i==l:
                    continue
                T=S*sq(Z[i][l])//denom
                assert 0<=T<=S
                for m in (0,1):
                    idx=2*i+m
                    weight=T*j**m
                    flow[idx]+=weight*(f[i]-f[l])
                    for node,sign in ((i,-1),(l,1)):
                        if node in (1,2):
                            for e in (0,1):
                                deriv[idx][2*node-2+e]+=weight*sign*g[node]*j**e
    flow=[F(t,S*S*h**(i%2+1)) for i,t in enumerate(flow)]
    J=[[F(t,S*S*h**(i%2+l%2+1)) for l,t in enumerate(u)] for i,u in enumerate(deriv)]
    J=J[2:]
    Y=row["inverse"]
    assert len(Y)==4 and all(len(y)==4 for y in Y)
    err=F(1,10**12)
    y=matrix_norm(Y)
    fixed=max(abs(sum(Y[i][j]*flow[2+j] for j in I)) for i in I)+y*err
    linear=[[int(i==l)-sum(Y[i][j]*J[j][l] for j in I) for l in I] for i in I]
    contraction=matrix_norm(linear)+y*(4*err+10000*radius)
    assert fixed+contraction*radius<radius and contraction<F(".01")
    # Symmetric part of negative residual Jacobian exceeds .1 I throughout.
    Q=[[-(J[i][j]+J[j][i])/2-F(".11")*(i==j) for j in I] for i in I]
    while Q:
        t=Q[0][0]
        assert t>0
        Q=[[x-u[0]*w/t for x,w in zip(u[1:],Q[0][1:])] for u in Q[1:]]
    assert 4*(err+10000*radius)<F(".01")
    current,moment=flow[:2]
    dev=err+1000*radius
    lower=v*(current-dev)
    upper=moment+dev+2*v*(current+dev)
    assert lower>F(power)>F(".31634672")
    assert upper<F("1.51981") and moment-dev+2*lower>0
    print(name,"location",float(row['a']+2*v),float(-row['b']),"order",2*k+int(r>0),"determinant",2*k+r)
    print("fixed correction <=",float(fixed),"contraction <=",float(contraction))
    print("P above",float(lower),"Q below",float(upper),"efficiency above",float(lower/upper))


if __name__=="__main__":
    assert B%h==0 and factorial(34)>S
    assert sum(F(48**j,factorial(j)) for j in range(100))>10**20
    test("five",".32142")
    test("design",".31896")
    test("extra",".32570")
