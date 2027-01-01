"""Rational certificates for the local dodecagon theorem. Python 3.10+."""
from math import comb, factorial
from intervals import Box, S, interval, trig, pi, var

if not __debug__:
    raise SystemExit("Run without -O. Assertions are part of the proof.")

def dot(p,q):
    return p[0]*q[0]+p[1]*q[1]
def cross(p,q):
    return p[0]*q[1]-p[1]*q[0]
def rotate(p):
    x,y=p
    return (x*rt3-y)/2,(x+y*rt3)/2

rt3=interval(3).sqrt()
cs=((2+rt3)/4).sqrt()
sn=((2-rt3)/4).sqrt()
R=(pi/3).sqrt()
a,b=R*cs,R*sn
prefix="3831712243963647954070004891209693730744409640128"
unit=10**(len(prefix)-1)
lo=interval(int(prefix))/unit
hi=interval(int(prefix)+1)/unit
k=Box(lo.a,hi.b)
assert k.b*R.b<4*S*S and k.b*b.b*10<11*S*S
vertices=[(interval(1),interval(0))]
for _ in range(5):
    vertices.append(rotate(vertices[-1]))
directions=[(cs,sn)]
for _ in range(5):
    directions.append(rotate(directions[-1]))

def normal_value(t):
    return 4*b/t*sum(x*trig(t*a*x,"sin")[0]*trig(t*b*y,"sinc")[0]
                     for x,y in vertices)

def root():
    lower,upper=normal_value(lo),normal_value(hi)
    assert lower.a>0 and upper.b<0
    print("Root bracket numerator",int(prefix),int(prefix)+1,"denominator",unit)
    print("Endpoint values times 10^49",lower*10**49,upper*10**49)
    def moment(j):
        avg=interval(comb(2*j,j))/(4**j)
        return avg*12*a*b/(j+1)*sum(comb(j,i)*a**(2*(j-i))*b**(2*i)/(2*i+1)
                                    for i in range(j+1))
    m2,m4,m6,m8=(moment(j) for j in range(1,5))
    disc=(m6/60)**2-4*(m8/1680)*(m4/6)
    assert disc.b<0
    radial=m2-k**2*m4/6+k**4*m6/120-k**6*m8/5040
    assert radial.a*10>S
    print("Radial lower bound",radial,"derivative discriminant",disc)

def weight():
    # Coefficients of cos(k a cos theta) cos(k b sin theta * t).
    terms=[(trig(k*a*x,"cos")[0],k*b*y) for x,y in vertices]
    c=[(-1)**r*sum(C*u**(2*r) for C,u in terms)/(6*factorial(2*r))
       for r in range(11)]
    poly=[sum(c[r]*(r-j)/((2*r+1)*(2*r+2)) for r in range(j+1,11))
          for j in range(10)]
    # The full polynomial factor at each r has norm < 1 on [-1,1].
    # The tail with r>=11 has successive ratios below 1/2.
    err=interval(2*11**22)/(10**22*factorial(22))
    bound=poly[0]-sum(t.upper_abs() for t in poly[2:])-err
    assert poly[1].a>0 and 10**6*bound.a>36*S
    print("Side factor lower bound",bound,"linear coefficient in t^2",poly[1])

def normalized(direction):
    p=[(var(x,2*i),var(y,2*i+1)) for i,(x,y) in enumerate(vertices)]
    p.append((-p[0][0],-p[0][1]))
    area=sum(cross(p[i],p[i+1]) for i in range(6))
    scale=(pi/area).sqrt()
    theta=var(0,12)
    u,v=direction
    e=(u*theta.trig("cos")-v*theta.trig("sin"),
       v*theta.trig("cos")+u*theta.trig("sin"))
    edges=[]
    for x,y in zip(p,p[1:]):
        d=(y[0]-x[0],y[1]-x[1])
        mid=(y[0]+x[0],y[1]+x[1])
        arg=scale*k*dot(e,mid)/2
        dif=scale*k*dot(e,d)/2
        edges.append(cross(e,d)*arg.trig("sin")*dif.trig("sinc"))
    return 2*scale*sum(edges)/k

def matrix():
    jets=[normalized(e) for e in directions]
    h=jets[0].dd(12,12)
    h.inside(50,51,10**6)
    for jet in jets:
        assert jet.v.a<=0<=jet.v.b and jet.g[12].a<=0<=jet.g[12].b
        jet.dd(12,12).inside(50,51,10**6)
    angular=5*pi*4**24/factorial(24)
    assert angular.b*10**8<S and h.a>288*angular.b
    print("Angular curvature",h,"high harmonic bound",angular)
    V=[t for v in vertices for t in v]
    W=[t for x,y in vertices for t in (-y,x)]
    def entry(i,j):
        value=sum(r.dd(i,12)*r.dd(j,12)/r.dd(12,12)-r.dd(i,j)
                  for r in jets)/6
        value+=100000*sum(r.g[i]*r.g[j] for r in jets)
        value+=V[i]*V[j]+W[i]*W[j]
        if i==j:
            value-=interval(1)/1000
        return value
    A=[[entry(i,j) for j in range(12)] for i in range(12)]
    for i in range(12):
        pivot=A[i][i]
        assert pivot.a>0,(i,pivot)
        print("Pivot",i+1,pivot)
        for j in range(i+1,12):
            for l in range(i+1,12):
                A[j][l]-=A[j][i]*A[i][l]/pivot

if __name__=="__main__":
    root()
    weight()
    matrix()
    print("PASS")
