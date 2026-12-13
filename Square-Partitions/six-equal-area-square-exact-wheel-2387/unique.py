#!/usr/bin/env python3
"""An interval-Jacobian uniqueness proof using rational balls."""
from fractions import Fraction as F
from lengths import PI,ERR,NEXT,PREV,DELTA
from contract import TE,angles,error,isolate
N=30
Z=[F(x,10**24) for x in (
393568684806658611220831,393568684806658611220831,226963930140447223621289,
166346852712761529197488,226963930140447223621289,
317284295019565841644661,235827104083188505674946,371797832906999123060215,
371797832906999123060215,235827104083188505674946,
-453712033390064802725043,453712033390064802725043,98089282639059479990658,
0,-98089282639059479990658,
-139773484416468140704129,167976024847293550342722,425509492959239393086449,
425509492959239393086449,167976024847293550342722,
-1152815381165175093962327,1152815381165175093962327,432180049835940855829778,
0,-432180049835940855829778,
-440530737293028594619371,712284643872146499342956,1144464693708087355172734,
1144464693708087355172734,712284643872146499342956)]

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
    x,t,K=var[:10],var[10:20],var[20:]
    c=Z[10:20];r=rad[10:20]
    assert all(abs(a)+b<1 for a,b in zip(c,r))
    features=[]
    for i,(v,g) in enumerate(angles(c)):
        val=Ball(v,TE+error(i,c,r)+sum(abs(w)*r[k] for k,w in g.items()))
        grad={}
        for k,w in g.items():
            if i<5:de=r[k]/3
            elif i<15:de=(r[i%5]+r[NEXT[i%5]])/2
            else:de=(abs(c[k])+r[k])*r[k]*F(2,5 if i<20 else 80)
            grad[10+k]=Ball(w,TE+de)
        z=Jet(val,grad)
        if i<15:
            k=i if i<5 else 5+i%5
            features.append(x[k]*z)
        else:
            k=i-15
            features.append(x[k]*x[k]*z)
    h,X,Y,A,G=[features[i:i+5] for i in range(0,25,5)]
    m=[h[i]+Y[i] for i in range(5)]
    n=[h[j]+X[i] for i,j in enumerate(NEXT)]
    out=[]
    for i,j in enumerate(NEXT):
        base=(h[0]+h[1])*X[0]/2 if not i else m[i]*n[i]-X[i]*Y[i]/2
        out.append(base+A[j]-A[i]-G[i]-F(1,6))
    out.extend([m[0]-h[1],m[4]+X[0]+n[1]-1])
    out.extend(m[i]+n[i+1]-1 for i in range(1,4))
    out.extend(t[i]-K[i]*x[i] for i in range(10))
    out.extend(t[5+i]+t[i]-t[j]-Jet(Ball(DELTA[i],ERR)) for i,j in enumerate(NEXT))
    out.extend(K[i]-K[5+i]+K[5+PREV[i]] for i in range(5))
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
    rho=F(1,10**22)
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
    print("PASS: ||I-CJ||_infinity < 1/4; ||C F(center)||_infinity < 5e-23.")
    # Physical reconstruction from the smaller cube.
    f=jets([rho]*N)[1]
    for i,lo,hi in ((0,380,381),(2,226,227),(3,166,167),
                    (5,317,318),(6,114,115),(7,247,248),
                    (11,205,206),(12,273,274)):
        v=f[i].v
        assert F(lo,1000)<v.c-v.r and v.c+v.r<F(hi,1000)
    # Reflected center, turn sectors, and wall-tip displacement bounds.
    for i in range(5):
        j=(1-i)%5;k=(-i)%5
        assert Z[i]==Z[j] and Z[10+i]==-Z[10+j] and Z[20+i]==-Z[20+j]
        for a in (5,15,25):assert Z[a+i]==Z[a+k]
    assert min(Z[:10])>rho
    for k,lo,hi in [(10,-454,-453),(11,453,454),(12,98,99)]:
        assert F(lo,1000)<Z[k]-rho and Z[k]+rho<F(hi,1000)
    for i,lo,hi in [(0,-71,71),(1,970,1150),(2,2190,2620)]:
        p=PI*(4 if i==2 else 1)/6+Z[10+i]
        for angle in (p,p+Z[15+i]):
            assert F(lo,1000)<angle-2*rho-ERR and angle+2*rho+ERR<F(hi,1000)
    assert F('.340')-(Z[0]+rho)*(abs(Z[10])+rho)/2>F('.250')
    assert F('.587')+(Z[2]+rho)*(abs(Z[12])+rho)/2<F('.599')
    assert F('.381')+F('.071')*(Z[5]+rho)<F('.404')
    print("PASS: positive lengths, symmetric cube, embedding sectors and tip margins.")
    total=sum(Z[:10])
    left=F('2.939946251606914297')
    assert left<total-10*rho and total+10*rho<left+F(1,10**18)
    print("PASS: root within 1e-22 of center in each variable.")
    print("2.939946251606914297 < length < 2.939946251606914298")

if __name__=="__main__":main()

