#!/usr/bin/env python3
"""An interval-Jacobian uniqueness proof using rational balls."""
from fractions import Fraction as F
from lengths import PI,ERR,NEXT,PREV,DELTA
from contract import TE,angles,error,isolate
N=36
Z=[F(x,10**36) for x in (
343319053124234388932123740970106635,343319053124234388932123740970106635,227431959031356186654227868520189179,
343319053124234388932123740970106635,343319053124234388932123740970106635,227431959031356186654227868520189179,
328653406776800553479427790536806082,198819880039921240995775720938591533,198819880039921240995775720938591533,
328653406776800553479427790536806082,198819880039921240995775720938591533,198819880039921240995775720938591533,
-414878804240337329939930473723280282,414878804240337329939930473723280282,0,
-414878804240337329939930473723280282,414878804240337329939930473723280282,0,
-217439942715923086274353513646607064,108719971357961543137176756823303532,108719971357961543137176756823303532,
-217439942715923086274353513646607064,108719971357961543137176756823303532,108719971357961543137176756823303532,
-1208435128970858864999035400635746965,1208435128970858864999035400635746965,0,
-1208435128970858864999035400635746965,1208435128970858864999035400635746965,0,
-661608668075039230619980283633806847,546826460895819634379055117001940117,546826460895819634379055117001940117,
-661608668075039230619980283633806847,546826460895819634379055117001940117,546826460895819634379055117001940117,
)]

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

def jets(rad):
    var=[Jet(Ball(c,r),{i:Ball(1)}) for i,(c,r) in enumerate(zip(Z,rad))]
    x,t,K=var[:12],var[12:24],var[24:]
    c=Z[12:24];r=rad[12:24]
    assert all(abs(a)+b<1 for a,b in zip(c,r))
    features=[]
    for i,(v,g) in enumerate(angles(c)):
        val=Ball(v,TE+error(i,c,r)+sum(abs(w)*r[k] for k,w in g.items()))
        grad={}
        for k,w in g.items():
            if i<6:de=r[k]/3
            elif i<18:de=(r[i%6]+r[NEXT[i%6]])/2
            else:de=(abs(c[k])+r[k])*r[k]*F(2,5 if i<24 else 80)
            grad[12+k]=Ball(w,TE+de)
        z=Jet(val,grad)
        if i<18:
            k=i if i<6 else 6+i%6
            features.append(x[k]*z)
        else:
            k=i-18
            features.append(x[k]*x[k]*z)
    h,X,Y,A,G=[features[i:i+6] for i in range(0,30,6)]
    m=[h[i]+Y[i] for i in range(6)]
    n=[h[j]+X[i] for i,j in enumerate(NEXT)]
    out=[]
    for i,j in enumerate(NEXT):
        base=(h[i]+h[j])*X[i]/2 if i in (0,3) else m[i]*n[i]-X[i]*Y[i]/2
        out.append(base+A[j]-A[i]-G[i]-F(1,7))
    out.extend([m[0]-h[1],m[3]-h[4],m[5]+X[0]+n[1]-1,m[1]+n[2]-1,
                m[2]+X[3]+n[4]-1,m[4]+n[5]-1])
    out.extend(t[i]-K[i]*x[i] for i in range(12))
    out.extend(t[6+i]+t[i]-t[j]-Jet(Ball(DELTA[i],ERR)) for i,j in enumerate(NEXT))
    out.extend(K[i]-K[6+i]+K[6+PREV[i]] for i in range(6))
    assert len(out)==N
    return out,features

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
    rho=F(1,10**31)
    assert len(Z)==N
    assert all(a<=c-rho and c+rho<=b for a,b,c in zip(l,u,Z))
    R=[max(c-a,b-c) for a,b,c in zip(l,u,Z)]
    J=[[g.g.get(i,Ball()) for i in range(N)] for g in jets(R)[0]]
    C=inverse(J)
    val=[v.v for v in jets([F(0)]*N)[0]]
    norms=[];defects=[]
    for i,row in enumerate(C):
        # Infinity row sum of I-CJ, all radii charged after multiplication.
        norms.append(sum(abs(F(int(i==j))-sum(p*v.c for p,v in zip(row,col)))+
                         sum(abs(p)*v.r for p,v in zip(row,col)) for j,col in enumerate(zip(*J))))
        defects.append(abs(sum(p*v.c for p,v in zip(row,val)))+
                       sum(abs(p)*v.r for p,v in zip(row,val)))
    assert max(norms)<F(1,4)
    assert max(defects)<rho/2
    print("PASS: ||I-CJ||_infinity < 1/4; ||C F(center)||_infinity < 5e-32.")
    # Reconstruction checks within the smaller cube.
    f=jets([rho]*N)[1]
    for i,lo,hi in ((0,333,334),(2,227,228),(6,328,330),
                    (7,108,109),(13,166,167)):
        v=f[i].v
        assert F(lo,1000)<v.c-v.r and v.c+v.r<F(hi,1000)
    for i in range(6):
        j=(1-i)%6;k=(-i)%6
        assert Z[i]==Z[j] and Z[12+i]==-Z[12+j] and Z[24+i]==-Z[24+j]
        for a in (6,18,30):assert Z[a+i]==Z[a+k]
        for a in (0,6,12,18,24,30):assert Z[a+i]==Z[a+(i+3)%6]
    assert min(Z[:12])>rho
    for k,lo,hi in [(12,-415,-414),(19,108,109)]:
        assert F(lo,1000)<Z[k]-rho and Z[k]+rho<F(hi,1000)
    for i,lo,hi in [(0,-109,109),(1,938,1048)]:
        p=PI/6+Z[12+i]
        for angle in (p,p+Z[18+i]):
            assert F(lo,1000)<angle-2*rho-ERR and angle+2*rho+ERR<F(hi,1000)
    assert F('.335')-(Z[0]+rho)*(abs(Z[12])+rho)/2>F('.26')
    assert F('.334')+(Z[6]+rho)*F('.109')<F('.37')
    print("PASS: positive lengths, reflection/half-turn invariance, embedding margins.")
    total=sum(Z[:12])
    left=F('3.280726464272935999978909165')
    assert left<total-12*rho and total+12*rho<left+F(1,10**27)
    print("PASS: root within 1e-31 of center in each variable.")
    print("3.280726464272935999978909165 < length < 3.280726464272935999978909166")

if __name__=="__main__":main()
