from math import pi,sin,cos,sqrt
from cmath import exp
from itertools import combinations,product
from collections import Counter
t=pi/5;a=sin(t/2);H=cos(t/2);R=1/(2*H)
core=[R*exp(4j*k*t) for k in range(5)]
def leaf(k,x):
    O=core[k];U=core[(k+1)%5];V=core[k-1]
    return O+(U-O)*(sin(t-x)/sin(t))+(V-O)*(sin(x)/sin(t))
def sqf(x,y):
    return 1-abs(leaf(0,x)-leaf(1,t-y))**2
q0=abs(leaf(0,t/2)-core[2])
assert .809<q0<.810
def labels(C):
    return [(i,j,abs(C[i]-C[j])) for i in range(len(C)) for j in range(i)]
def eq(x,y): return abs(x-y)<1e-9
def nn(T,p,v): return sum(eq(x[2],v) and p in x[:2] for x in T)
cnt=Counter()
def check(U):
    k=len(U)
    A=core+[leaf(i,x) for i,x in U]
    L=labels(A)
    assert sum(v>.999999999 for i,j,v in L)==5+k and max(v for i,j,v in L)<1+1e-10
    q=max(v for i,j,v in L if v<.999999999)
    assert q>=q0-1e-10
    bridges=[]
    for i in range(5):
        xs=[(x,h+5) for h,(j,x) in enumerate(U) if j==i]+[(t,(i-1)%5)]
        ys=[(t-x,h+5) for h,(j,x) in enumerate(U) if j==(i+1)%5]+[(t,(i+2)%5)]
        x,u=min(xs);y,v=min(ys)
        val=sqrt(1-8*sin(x/2)*sin(y/2)*cos((x+y)/2))
        assert eq(abs(A[u]-A[v]),val)
        if eq(val,q):bridges.append(tuple(sorted((u,v))))
    e=len(bridges)
    assert e==len(set(bridges)) and sorted(bridges)==sorted((j,i) for i,j,v in L if eq(v,q))
    cnt['active']+=1
    if e<=k:return
    w=H-sqrt(q*q-a*a)
    J=[(R-w)*x/R for x in core]
    for mi in range(32):
        for i in (0,1,2):
            N=A+[x for h,x in enumerate(J) if mi>>h&1]+[0]*i
            if e+2*mi.bit_count()<=len(N):continue
            assert i<=1
            cnt['rich']+=1
            T=labels(N)
            assert max(v for l,r,v in T if l>=len(A))<q+1e-9
            assert sum(eq(v,q) for _,_,v in T)==e+2*mi.bit_count()
            m=min(v for l,r,v in T)
            assert sum(eq(v,m) for _,_,v in T)<=len(N)
            assert m<=w+1e-9 and sum(eq(v,m) for _,_,v in L)<=1
            dup=len(set(j for j,x in U))<k
            if dup:
                cnt['dup']+=1
                assert m<w-1e-9 and k==4 and not i
            if i:
                cnt['unsupported']+=1
                assert k==2 and eq(q,q0) and eq(m,w)
for l in range(1,5):
    for U in combinations(product(range(5),[j*t/6 for j in range(1,6)]),l):check(U)
lo=0;hi=t/2
for it in range(55):
    x=(lo+hi)/2
    if sqf(x,t)<sqf(t-x,t-x):lo=x
    else:hi=x
for k in range(5):
    check([(k,x),(k,t-x),((k+2)%5,t-x),((k+3)%5,x)])
print('Euclidean diagnostics:',sorted(cnt.items()))
print('Duplicate transition: x %.9f, p %.9f, w %.9f, separation %.9f' %(x,sqf(x,t),H-sqrt(1-sqf(x,t)-a*a),2*sin(t/2-x)))
