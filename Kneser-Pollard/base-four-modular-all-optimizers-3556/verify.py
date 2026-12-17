# Python 3, standard library only
from itertools import product
I, S, N = (0,1,2,3), (0,2,3,5), (1,2,3,8)
units = range(1,16,2)
def aff(A,u,t):
    return tuple(sorted((u*(a+t))%16 for a in A))
universe = {tuple(sorted(i+4*x for i,x in enumerate(t))) for t in product(range(4),repeat=4)}
orbits = [{aff(A,u,t) for u in units for t in range(16)} for A in (I,S,N)]
assert list(map(len,orbits)) == [64,64,128] and set.union(*orbits)==universe
def poly(exps):
    p=[0]*8
    for e in exps:
        e%=16
        p[e%8]+=1 if e<8 else -1
    return tuple(p)
def mul(a,b):
    p=[0]*8
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            k=i+j
            p[k%8]+=x*y*(1 if k<8 else -1)
    return tuple(p)
def power(x,n):
    y=poly([0])
    while n:
        if n%2:y=mul(y,x)
        x=mul(x,x)
        n//=2
    return y
def odd_trace(n):
    return 8*mul(power(poly(N),n),poly([-a for a in N]))[0]
assert all(poly([3*a for a in N]) != poly([j-3*a for a in N]) for j in range(16))
f=lambda k:sum(pow(3,(k*a)%16,17) for a in N)%17
assert pow(3,8,17)==16
assert sum(pow(f(k),9,17)*f(-k) for k in units)%17==1
assert 120*31**65 < 36**65
assert 11*9**65 < 10**65
# Exact rational enclosures of all Fourier absolute values, using real/imaginary rectangles.
K=10000
# cos(pi*j/8) for j=0,...,4
c=[(K,K),(9238,9240),(7070,7072),(3826,3828),(0,0)]
L,U=14142,14143
assert L**2 < 2*K*K < U**2
assert 2*c[1][0]**2 < (2*K+L)*K//2 < (2*K+U)*K//2 < 2*c[1][1]**2
assert 2*c[2][0]**2 < K*K < 2*c[2][1]**2
assert 2*c[3][0]**2 < (2*K-U)*K//2 < (2*K-L)*K//2 < 2*c[3][1]**2
def ci(j):
    j%=16
    j=min(j,16-j)
    if j<=4:return c[j]
    a,b=c[8-j]
    return -b,-a
def sq(a,b):
    return (0 if a<=0<=b else min(a*a,b*b),max(a*a,b*b))
def sqabs(A,k):
    x=[ci(a*k) for a in A]; y=[ci(4-a*k) for a in A]
    p=sq(sum(l for l,u in x),sum(u for l,u in x))
    q=sq(sum(l for l,u in y),sum(u for l,u in y))
    return p[0]+q[0],p[1]+q[1]
def bounds(A,k,l,u):
    a,b=sqabs(A,k)
    assert (l*100)**2<a<=b<(u*100)**2,(A,k,l,u,a,b)
bounds(I,1,360,365);bounds(S,1,300,310);bounds(N,3,256,258)
for A in (I,S,N):
    for k in (1,2,3,5,6,7):
        if k!=1 or A==N:
            assert sqabs(A,k)[1] < (270*100)**2
for k in (1,5,7):
    assert sqabs(N,k)[1] < (230*100)**2
# Exhaustively independently check branch formula up to the analytic cutoff.
v={A:[1]+[0]*15 for A in universe}
for n in range(1,64):
    for A in universe:
        v[A]=[sum(v[A][(j-a)%16] for a in A) for j in range(16)]
    vals={A:sum(v[A][a] for a in A) for A in universe}
    maximum=max(vals.values())
    winners={A for A in universe if vals[A]==maximum}
    r=(n-1)%32
    if n==1: expected=universe
    elif r%8:
        ds=[min((r*(2*t+3))%32,(-r*(2*t+3))%32) for t in range(16)]
        expected={aff(I,u,t) for t in range(16) if ds[t]==min(ds) for u in units}
    elif r==0: expected=orbits[0]
    elif r==16: expected=orbits[2]
    else:
        D=odd_trace(n)
        assert D
        expected={aff(N,u,t) for t in range(16) if (1-2*(t%2))*D>0 for u in units}
    assert winners==expected,(n,len(winners),len(expected))
print('256 orbit coverage; 16128 exact finite optimizer checks; all guards pass.')
