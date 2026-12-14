"""Positive box contractor for the axially symmetric ten-cell system."""
from math import factorial
from fractions import Fraction as F
import root2544 as root
from functools import lru_cache
Q=10**12
ONE=(Q,Q)
H=Q//2
a=Q//20
PHI=(523598775598,523598775599)
third=(1047197551196,1047197551197)
def sub(x,y):return (x[0]-y[1],x[1]-y[0])
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def half(x):return x[0]//2,(x[1]+1)//2
def mul(x,y):
    assert min(x[0],y[0])>=0
    return x[0]*y[0]//Q,-(-x[1]*y[1]//Q)
def div(x,y):
    assert x[0]>=0 and y[0]>0
    return x[0]*Q//y[1],-(-x[1]*Q//y[0])
def constant(t):return t,t
N=10
DEN=factorial(2*N+3)*Q**(2*N)
def coeff(mode):
    d=int(mode in ('S','A'))
    g={'C':0,'S':0,'H':1,'A':2}[mode]
    return tuple((-1)**j*(2**(2*j+d)if mode=='A' else 1)*factorial(2*N+3)//factorial(2*j+d+g)*Q**(2*(N-j))
                 for j in range(N,-1,-1))
COEFF={x:coeff(x)for x in ('S','A','H','C')}
@lru_cache(100000)
def point(mode,x):
    assert 0<=x<=14*Q//10 and (mode!='A' or x<6*Q//10)
    v=0;y=x*x
    for c in COEFF[mode]:v=v*y+c
    k=v*(x if mode in ('S','A')else Q)//DEN
    return max(k-1,0),k+2

def trig(mode,z):
    x,y=z
    if mode in ('C','H'):x,y=y,x
    return point(mode,x)[0],point(mode,y)[1]
def fun(x):
    h=trig('H',x)
    return h,div(trig('A',x),mul(h,h))

# Each list entry: coefficient interval and tuple of factor indices.
# One equation is (positive terms)=(positive terms).
class Empty(Exception):pass

def L(m,d):return (m,d)
def row(box,l,r):
    B=[]
    for data in [l,r]:
        A=[]
        for (c,d),J in data:
            lo=c*Q**(3-len(J)); hi=d*Q**(3-len(J))
            for i in J:
                lo*=box[i][0]; hi*=box[i][1]
            A.append((lo,hi,J,c,d))
        B.append((sum(v[0] for v in A),sum(v[1] for v in A),A))
    for (l0,l1,A),(r0,r1,_) in (B,B[::-1]):
        if l0>r1:raise Empty
        for lo,hi,J,c,d in A:
            t0=r0-l1+hi; t1=r1-l0+lo
            for j,i in enumerate(J):
                m,n=box[i]
                low=c*Q**(3-len(J));high=d*Q**(3-len(J))
                for k,h in enumerate(J):
                    if j!=k:low*=box[h][0];high*=box[h][1]
                if n*high<t0 or m*low>t1:raise Empty
                if t0>0:m=max(m,t0//high)
                if low:n=min(n,-(-t1//low))
                if m>n:raise Empty
                box[i]=m,n
h,k,Y,U,D,E,C,s,u,v,w,t=range(12)
def T(*j):return ONE,j

def coeffs(box):
    theta=add(third,half(box[u]))
    zv=half(box[v]); zu=half(box[u])
    ry=mul(trig('H',zu),trig('S',theta))
    rx=mul(trig('H',zu),trig('C',theta))
    G=half(sub(div(rx,ry),div(trig('A',zu),mul(ry,ry))))
    phi=sub(third,half(add(box[u],box[w])))
    d=mul(trig('H',zv),trig('C',phi))
    e=mul(trig('H',zv),trig('S',phi))
    nu=half(trig('A',zv))
    hu,fu=fun(box[u])
    hw,fw=fun(box[w])
    ht,ft=fun(box[t])
    assert G[0]>0
    return d,e,hu,fu,hw,fw,ht,ft,ry,rx,nu,G
def contract(box):
    row(box,[T(u),T(v)],[T(w)])
    row(box,[T(w),T(t)],[(PHI,())])
    row(box,[T(h),T(D),T(U)],[(constant(H),())])
    row(box,[T(k),T(E),T(Y)],[(constant(H),())])
    row(box,[T(s,C)],[T(v)])
    d,e,hu,fu,hw,fw,ht,ft,ry,rx,nu,G=coeffs(box)
    row(box,[(d,(C,))],[T(D)])
    row(box,[(e,(C,))],[T(E)])
    row(box,[T(Y,h),(G,(Y,Y)),(fu,(h,h))],[(constant(a),())])
    row(box,[T(U,k),(fw,(U,U)),(ft,(k,k))],[(constant(a),())])
    row(box,[T(h,k),T(h,E),T(k,D),(constant(H),(D,E))],
        [(constant(2*a),()),(fu,(h,h)),(ft,(k,k)),(nu,(C,C))])
    row(box,[T(s,Y,h)],[(ry,(u,h)),(hu,(u,Y))])
    row(box,[T(s,k,U),(hw,(w,k))],[(ht,(t,U))])
def start():
    return [(0,H),(8*Q//1000,H),(0,H),(0,H),(0,H),(0,H),(0,Q),(0,66*Q)]+[(0,PHI[1])]*4

def bigbox(bx):
    ry,rx=coeffs(bx)[8:10]
    R=div(bx[Y],ry)
    a=sub(sub(constant(H),bx[h]),mul(R,rx))
    g=div(bx[U],trig('H',bx[w]))
    r=div(bx[h],trig('H',bx[u]))
    b=div(bx[k],trig('H',bx[t]))
    box=[a,R,bx[C],g,r,b,bx[u],bx[v],bx[t]]
    return box
def analytic_constants():
    pil,pih=F(root.PI.a,root.Q),F(root.PI.b,root.Q)
    for divi,(aa,bb) in [(6,PHI),(3,third)]:
        assert F(aa,Q)<pil/divi<pih/divi<F(bb,Q)
    assert F(1732,1000)**2<3
    assert pih/3-F(1732,2000)<F('.182')
    assert F('.5')*F('.008')+F('.182')*(F('.5')**2+F('.008')**2)<F('.05')
    assert pih/6<F('.524') and F('.524')/F('.008')<66
    assert 1-F('.262')**2/6>F('.98') and F('.98')**2>F(1,2)
    x=F(7,5);y=F(3,5)
    for residual in (x**22/factorial(22),x**23/factorial(23),
                     x**22/factorial(23),(2*y)**23/factorial(25)):
        assert residual<F(1,Q)
    assert F(1,3)-F(3*8,factorial(5))*y*y>0

def big_contraction():
    root.check(F(1,10**31))   # Bind to the same exact existence box as 2544.
    m=F(1,200)*root.Q
    assert m.denominator==1
    m=m.numerator
    box=[v+root.I(-m,m) for v in root.C0]
    variables=[root.Jet(v,{i:root.pt(1)}) for i,v in enumerate(box)]
    rows=root.model(variables,root.Jet(root.PI),root.jets)[0]
    P=root.inverse(rows)
    columns=[[y.g.get(i,root.pt(0)) for y in rows] for i in range(9)]
    maxnorm=max(sum((int(i==j)-sum((p*r for p,r in zip(row,col)),root.pt(0))).mag()
                    for j,col in enumerate(columns)) for i,row in enumerate(P))
    assert maxnorm*200<137*root.Q
    print('exact 2544 root; uniqueness box radius 0.005 has Lipschitz bound <0.685')

def rounding_regression():
    # Scaled endpoints enclose real factors; the grid is not a restriction.
    # In 3x=1 the unique root is strictly between these adjacent grid points.
    bx=[(0,Q)]
    row(bx,[(constant(3*Q),(0,))],[(ONE,())])
    assert bx==[(Q//3,-(-Q//3))]
    print('outward row regression: 3x=1 lies between adjacent scaled endpoints')

def run():
    rounding_regression()
    analytic_constants()
    big_contraction()
    count=0; alive=0; depth=0
    init=start()
    stack=[(init,0)]
    low=[10*Q]*(9); high=[0]*(9)
    center=[F(x,10**43) for x in root.CENTER]
    r0=F(1,200)
    while stack:
        bx,d=stack.pop()
        count+=1;depth=max(depth,d)
        if count>10000:raise RuntimeError('No certified cover')
        try:
            for _ in range(6):contract(bx)
        except Empty:continue
        exact=bigbox(bx)
        if all(q-r0 < F(aa,Q) <= F(bb,Q) < q+r0
               for (aa,bb),q in zip(exact,center)):
            alive+=1
            for i,(aa,bb) in enumerate(exact):low[i]=min(low[i],aa);high[i]=max(high[i],bb)
            continue
        choices=[h,k,Y,U,u,w,C]
        j=max(choices,key=lambda i:bx[i][1]-bx[i][0])
        x,y=bx[j];m=(x+y)//2
        if x==m:raise RuntimeError('Unclosed leaf')
        assert x<m<y
        for interval in [(x,m),(m,y)]:
            new=bx[:];new[j]=interval
            stack.append((new,d+1))
    assert alive
    assert max(abs(q-F(xx,Q)) for q,ll,hh in zip(center,low,high) for xx in [ll,hh])<F('.004963')
    print('initial box covered; boxes, retained leaves, depth',count,alive,depth)
    print('all surviving candidates within 0.004963 of the exact replay center')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without -O')
    run()
