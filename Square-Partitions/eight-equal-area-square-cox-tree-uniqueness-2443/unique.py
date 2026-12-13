#!/usr/bin/env python3
"""Rational interval Jacobian: injectivity on the entire contracted tree box."""
from fractions import Fraction as F
from lengths import ERR,G,THETA
from contract import TE,angles,error,angular_radius,isolate,SIG,rotate
N=39

class Ball:
    def __init__(self,c=0,r=0):
        self.c=F(c);self.r=F(r)
        assert self.r>=0
    def __neg__(self):return Ball(-self.c,self.r)
    def __add__(self,b):return Ball(self.c+b.c,self.r+b.r)
    def __sub__(self,b):return self+(-b)
    def __mul__(self,b):
        return Ball(self.c*b.c,self.r*(abs(b.c)+b.r)+abs(self.c)*b.r)
    def bound(self):return abs(self.c)+self.r

class Jet:
    def __init__(self,v,g=None):
        self.v=v
        self.g={} if g is None else g
    def __add__(self,b):
        if not isinstance(b,Jet):b=Jet(Ball(b))
        g=dict(self.g)
        for i,u in b.g.items():g[i]=g.get(i,Ball())+u
        return Jet(self.v+b.v,g)
    def __neg__(self):return Jet(-self.v,{i:-w for i,w in self.g.items()})
    def __sub__(self,b):return self+(-b)
    def __mul__(self,b):
        v=self.v*b.v
        g={i:u*b.v for i,u in self.g.items()}
        for i,u in b.g.items():g[i]=g.get(i,Ball())+u*self.v
        return Jet(v,g)
    def __truediv__(self,d):return self*Jet(Ball(F(1,d)))

def jets(Z,rad):
    var=[Jet(Ball(c,r),{i:Ball(1)}) for i,(c,r) in enumerate(zip(Z,rad))]
    x,t,K=var[:13],var[13:26],var[26:]
    c=Z[13:26];r=rad[13:26]
    assert all(abs(a)+b<1 for a,b in zip(c,r))
    features=[]
    for i,(v,g) in enumerate(angles(c)):
        val=Ball(v,TE+error(i,c,r)+sum(abs(w)*r[k] for k,w in g.items()))
        grad={}
        for k,w in g.items():
            if i<8:de=r[k]/3
            elif i<18:
                j=(i-8)%5
                de=angular_radius(j,r)+r[8+j]
            else:de=(abs(c[k])+r[k])*r[k]*F(2,5 if i<26 else 80)
            grad[13+k]=Ball(w,TE+de)
        z=Jet(val,grad)
        if i<18:
            k=i if i<8 else 8+(i-8)%5
            features.append(x[k]*z)
        else:
            k=i-18
            features.append(x[k]*x[k]*z)
    h,X,Y,A,B=features[:8],features[8:13],features[13:18],features[18:26],features[26:]
    one=Jet(Ball(1))
    out=[t[i]-K[i]*x[i] for i in range(13)]
    out.append(sum(K[:8],Jet(Ball())))
    for j in range(4):out.append(K[8+j]+K[2*j+1]+K[(2*j+2)%8])
    out.append(K[12]-K[8]-K[9])
    for i in range(7):
        w=Jet(Ball(-THETA[i],ERR))
        for (p,q),angle in zip(G,t):
            if p==i:w=w+angle
            if q==i:w=w-angle
        out.append(w)
    P=[]
    for j in range(4):
        a,b=2*j+1,(2*j+2)%8
        sx,sy=rotate(one/2-h[b],h[a]-one/2,j)
        P.append((sx-X[j],sy-Y[j]))
        out.append(h[a]*h[b]+A[b]-A[a]-F(1,8))
    for k,D in enumerate((X,Y)):
        out.extend([P[0][k]-P[1][k],P[2][k]-P[3][k],P[0][k]-P[3][k]-D[4]])
    def det(a,b):return X[a]*Y[b]-X[b]*Y[a]
    for j in range(3):
        s=Jet(Ball(SIG[j]))
        a,b=2*j,2*j+1
        base=(h[a]+h[b])*(one-h[(a-1)%8]-h[(b+1)%8])
        base=base+det((j-1)%4,j)+s*(det(4,(j-1)%4)+det(4,j))
        out.append(base/2+A[b]-A[a]+B[(j-1)%4]-B[j]+s*B[4]-F(1,8))
    assert len(out)==N
    return out

def inverse(J):
    # Invert a rounded point matrix by rational row operations.
    a=[[F(round(10**12*v.c),10**12) for v in row]+[F(int(i==j)) for j in range(N)]
       for i,row in enumerate(J)]
    for i in range(N):
        j=max(range(i,N),key=lambda j:abs(a[j][i]))
        a[i],a[j]=a[j],a[i]
        p=a[i][i];assert p
        a[i]=[v/p for v in a[i]]
        for k in range(N):
            if k!=i and a[k][i]:
                a[k]=[y-a[k][i]*v for y,v in zip(a[k],a[i])]
    return [row[N:] for row in a]

def main():
    if not __debug__:raise RuntimeError("Enable assertions")
    l,u=isolate(True)
    assert len(l)==len(u)==N
    z=[(a+b)/2 for a,b in zip(l,u)]
    r=[(b-a)/2 for a,b in zip(l,u)]
    J=[[g.g.get(i,Ball()) for i in range(N)] for g in jets(z,r)]
    C=inverse(J)
    norms=[]
    for i,row in enumerate(C):
        norms.append(sum(abs(F(int(i==j))-sum(p*v.c for p,v in zip(row,col)))+
                         sum(abs(p)*v.r for p,v in zip(row,col)) for j,col in enumerate(zip(*J))))
    assert max(norms)<F(1,100)
    print("PASS: ||I-CJ||_infinity < 1/100 throughout the final 39-box.")

if __name__=="__main__":main()
