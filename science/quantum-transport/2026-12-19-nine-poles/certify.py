"""Integer replay of passive directional four-port designs.

No numerical or symbolic library is needed. Use Python 3 with assertions enabled.
"""
from fractions import Fraction as F
from itertools import permutations
from json import loads
from math import factorial,prod
from pathlib import Path
from sys import argv

if not __debug__:
    raise RuntimeError("Assertions are required")

I=range(4)
P=[2,3,0,1]
U=10**15
S=10**32
H=160
N=128*H
Q0=F('1.5209250684555')
Qradius=F(5,10**13)
WI=[140,95,16,23,4]
W=[F(x,100) for x in WI]

# Gaussian integers
def add(*xs):
    return sum(x for x,y in xs),sum(y for x,y in xs)
def mul(z,w):
    a,b=z
    c,d=w
    return a*c-b*d,a*d+b*c
def star(z):
    return z[0],-z[1]
def neg(z):
    return -z[0],-z[1]
def norm(z):
    return z[0]**2+z[1]**2
def inner(x,y):
    return add(*(mul(star(a),b) for a,b in zip(x,y)))
def rows(matrix):
    assert all(len(row)==8 for row in matrix)
    return [list(zip(row[::2],row[1::2])) for row in matrix]
def det(M):
    terms=[]
    for p in permutations(I):
        t=((-1)**sum(p[i]>p[j] for i in I for j in range(i)),0)
        for i in I:
            t=mul(t,M[i][p[i]])
        terms.append(t)
    return add(*terms)
def background(q):
    G=q['scale']
    K=rows(q['cayley'])
    assert all(K[i][j]==neg(star(K[j][i])) for i in I for j in I)
    A=[[add((G*(i==j),0),neg(K[i][j])) for j in I] for i in I]
    B=[[add((G*(i==P[j]),0),K[i][P[j]]) for j in I] for i in I]
    den=det(A)
    assert norm(den)>0
    m=[[det([[B[k][j] if l==i else A[k][l] for l in I] for k in I])
        for j in I] for i in I]
    return den,m

def build(q):
    bg=background(q)
    G=q['scale']
    vec=rows(q['vector'])
    gates=[]
    assert len(vec)==len(q['center'])==len(q['width'])
    assert len(set(zip(q['center'],q['width'])))==len(vec)
    for a,b,u in zip(q['center'],q['width'],vec):
        c=inner(u,u)[0]
        assert c>0 and b>0
        gates.append((a,b,u,c))
    def evalpoly(k):
        # Numerators first, common denominator last. All are degree <=2d.
        den,m=bg
        for a,b,u,c in gates:
            x,y=G*k-H*a,H*b
            t=(c*x,c*y)
            den=mul(den,t)
            w=[mul((0,-2*y),inner(u,col)) for col in zip(*m)]
            m=[[add(mul(t,m[i][j]),mul(u[i],w[j])) for j in I] for i in I]
        d=norm(den)
        v=[[norm(z) for z in row] for row in m]
        assert all(sum(row)==d for row in v)
        assert all(sum(col)==d for col in zip(*v))
        return [v[i][j] for i in range(3) for j in I if i!=j]+[d]
    return evalpoly

def samples(q):
    func=build(q)
    deg=2*len(q['width'])
    vals=[func(-N+j) for j in range(deg+1)]
    diffs=[]
    for _ in range(deg+1):
        diffs.append(vals[0])
        vals=[[u-v for u,v in zip(a,b)] for a,b in zip(vals[1:],vals)]
    for k in range(-N,N+1):
        if k in (-H,0,H,N):
            assert diffs[0]==func(k)
        yield k,diffs[0]
        for a,b in zip(diffs,diffs[1:]):
            for j in range(10):
                a[j]+=b[j]

def fermi(x):
    t=abs(x)
    D=H*U*256
    assert t<=D
    e=c=S
    for k in range(1,37):
        c=c*t//(k*D)
        e+=(-1)**k*c
    assert 0<e<=S
    for _ in range(8):
        e=e*e//S
    f=e*S//(S+e)
    return f if x>=0 else S-f

def integrate(q):
    v,a,b,d,e=q['state']
    bounds=[0]*6
    current_grad=0
    flow=[0]*6
    J=[[0]*5 for _ in range(6)]
    for k,values in samples(q):
        z=[v*H+k*(U//2),a*H+k*b,d*H+k*e,v*H+k*U]
        f=[fermi(x) for x in z]
        g=[x*(S-x)//S for x in f]
        den=values[-1]
        assert den>0
        shifts=[0,WI[1]*H+WI[2]*abs(k),WI[3]*H+WI[4]*abs(k),WI[0]*H]
        for i in range(3):
            current=0
            u=[0,0,0,0]
            for j in I:
                if i==j:continue
                t=S*values[3*i+j-(j>i)]//den
                assert 0<=t<=S
                current+=t*(f[i]-f[j])
                u[i]-=t*g[i]
                u[j]+=t*g[j]
            # v varies only in the cold logit 2*v0-v+x. The energy origin stays fixed.
            grad=[-u[3],u[1],k*u[1],u[2],k*u[2]]
            second=sum(abs(t)*p*p for t,p in zip(u,shifts))
            bounds[2*i]+=second
            if i==0:
                bounds[1]+=second*abs(k*U+2*v*H)
                current_grad+=sum(abs(t)*p for t,p in zip(u,shifts))
            else:
                bounds[2*i+1]+=abs(k)*second
            flow[2*i]+=current
            flow[2*i+1]+=k*current
            for l in range(5):
                J[2*i][l]+=grad[l]
                J[2*i+1][l]+=k*grad[l]
    flow=[F(t,S*S*H**(1+i%2)) for i,t in enumerate(flow)]
    J=[[F(t,S*S*H**(1+i%2+(j in (2,4)))) for j,t in enumerate(row)]
       for i,row in enumerate(J)]
    # Absolute node sums used to bound Hessians on the whole parameter box.
    D=H*S*S*(100*H)**2
    H0=[F(t,D*(H if i%2 else 1)*(U if i==1 else 1)) for i,t in enumerate(bounds)]
    H0=[F(7,5)*t+F(1,10**10) for t in H0]
    D0=F(7,5)*F(current_grad,H*S*S*100*H)+F(1,10**10)
    HP=F(8,5)*H0[0]+2*W[0]*D0
    return flow,J,H0[2:]+[H0[1]],HP

def matrixnorm(A):
    return max(sum(map(abs,row)) for row in A)

def reference():
    # Independent enclosure of the direct maximum-power heat.
    v0,v1=F('1.144554440911904'),F('1.144554440911907')
    def expminus(v,k):
        return sum((-v)**j/factorial(j) for j in range(k+1))
    W=10**24
    t0=F(int(W*expminus(v1,31)),W)
    t1=F(int(W*expminus(v0,32))+1,W)
    assert 0<t0<t1<1
    def series(t,p,k):
        return sum((-1)**(j+1)*t**j/j**p for j in range(1,k+1))
    # Check signs using *separate* exponential intervals at the two voltages.
    for v,sgn in ((v0,1),(v1,-1)):
        lo=F(int(W*expminus(v,31)),W)
        hi=F(int(W*expminus(v,32))+1,W)
        if sgn==1:assert series(lo,1,60)>v*hi/(1+hi)
        else:assert series(hi,1,61)<v*lo/(1+lo)
    assert Q0-Qradius<2*v0*series(t0,1,60)+3*series(t0,2,60)
    assert Q0+Qradius>2*v1*series(t1,1,61)+3*series(t1,2,61)

def check(name):
    q=loads(Path(__file__).with_name(name).read_text())
    deg=len(q['width'])
    G=q['scale']
    v,a,b,d,e=[F(x,U) for x in q['state']]
    radius=F(1,10**10)
    assert all(radius<x<2-radius for x in (v,a,d))
    assert all(F('.5')+radius<x<1-radius for x in (b,e))
    strip=F(1,16)
    widths=[F(x,G) for x in q['width']]
    assert min(widths)>strip
    amplification=prod((t+strip)/(t-strip) for t in widths)
    assert amplification<30
    print("degree",deg,"minimum width",float(min(widths)),
          "strip bound",float(amplification),"delay bound",float(sum(2/b for b in widths)),flush=True)
    transmission=build(q)(H//2)
    # C to A is i=1,j=3. A to C follows by column conservation.
    ca=F(transmission[5],transmission[-1])
    ac=1-F(transmission[0]+transmission[7],transmission[-1])
    # Column A also uses the diagonal entry AA. Read it from row A.
    ac-=1-F(sum(transmission[3:6]),transmission[-1])
    print("at x=.5, A to C",float(ac),"C to A",float(ca),flush=True)
    assert ac>F('.887') and ca<F('.005')
    flow,J,HF,HP=integrate(q)
    heat=flow[1]+2*v*flow[0]
    residual=flow[2:]+[heat-Q0]
    derivative=J[2:]+[[J[1][j]+2*v*J[0][j] for j in range(5)]]
    Y=[[F(x,10**8) for x in row] for row in q['fixed_inverse']]
    err=F(1,10**14)
    assert F('1.51')<v<F('1.55') and 1<a<F('1.3') and F('1.6')<d<F('1.8')
    assert F('.86')<b<F('.89') and F('.52')<e<F('.54')
    assert max(HF+[HP])<160
    assert abs(flow[0])+v*sum(map(abs,J[0]))<900
    y=matrixnorm(Y)
    fixed=max(abs(sum(p*z for p,z in zip(row,residual))) for row in Y)+y*(err+Qradius)
    lin=[[int(i==j)-sum(Y[i][k]*derivative[k][j] for k in range(5))
          for j in range(5)] for i in range(5)]
    rate=matrixnorm(lin)+y*(5*err+100000*radius)
    assert rate<F('.01') and fixed+rate*radius<radius
    power=v*flow[0]
    lo=power-err-1000*radius
    hi=power+err+1000*radius
    assert lo>F('.370380774062')
    print("center residual",float(max(map(abs,residual))),"fixed",float(fixed),
          "contraction",float(rate))
    print("power center",float(power),"certified range",
          int(lo*10**8)/10**8,(int(hi*10**8)+1)/10**8,flush=True)

    # Uniform self-return extension.
    rho=F(13,1000)
    assert rho*(W[1]+128*W[2])<F('.28')
    assert max(W[0],W[3]+128*W[4])<W[1]+128*W[2]
    assert b-rho*W[2]>F('.5') and e-rho*W[4]>F('.5')
    assert v+rho*W[0]<F('1.6')
    hY=[sum(abs(x)*h for x,h in zip(row,HF)) for row in Y]
    ep=[sum(abs(t)*w for t,w in zip(row,W))+sum(map(abs,Y[i]))*err*sum(W)
        for i,row in enumerate(lin)]
    base=max(abs(z) for z in residual)+err
    ratio=max((ep[i]+rho*hY[i])/W[i] for i in range(5))
    assert ratio<F('.7')
    for i in range(5):
        assert abs(Y[i][4])+ep[i]+rho*hY[i]/2 < W[i]
        assert y*(base+Qradius)<(W[i]-ep[i]-rho*hY[i]/2)*F(1,10**9)
    dP=[v*t for t in J[0]]
    dP[0]+=flow[0]
    lam=[sum(x*row[j] for x,row in zip(dP,Y)) for j in range(5)]
    loss=sum(abs(x)*h for x,h in zip(lam,HF))+HP
    mismatch=sum(abs(x-sum(t*row[j] for t,row in zip(lam,derivative)))*W[j]
                 for j,x in enumerate(dP))+(1+sum(map(abs,lam)))*err*sum(W)
    assert mismatch<F(1,10**5)
    assert loss<F('8.4')
    assert sum(map(abs,lam))<2
    assert base<F(1,10**12)
    assert abs(lam[4])<1
    assert lam[4]>F('.06')
    def lower(z):
        qshift=(Q0-Qradius)*z/(1-z)
        R=(Q0+Qradius)*z/(1-z)+F(1,10**9)
        assert R<rho
        return (1-z)*(power-F(1,10**11)+lam[4]*qshift-mismatch*R-loss*R*R/2)
    z={9:F('.00014'),11:F('.0055'),13:F('.007')}[deg]
    robust=min(lower(0),lower(z))
    assert robust>F('.370380774062')
    print("weighted contraction",float(ratio),"loss bound",float(loss),
          "uniform return",float(z),"power above",int(robust*10**8)/10**8,flush=True)

if __name__=='__main__':
    assert factorial(37)>S
    assert sum(F(60**k,factorial(k)) for k in range(120))>10**26
    assert sum(F(64**k,factorial(k)) for k in range(120))>10**27
    reference()
    for item in argv[1:] or ['degree9.json','degree11.json','degree13.json']:
        check(item)
