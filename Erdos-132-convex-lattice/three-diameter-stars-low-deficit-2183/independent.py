from itertools import product
from math import isqrt
from fractions import Fraction as R
from collections import Counter

def check(pattern,arms):
    # A consecutive block is a singleton or two leaves. A non-vacancy here
    # has one cut. This check is supplemental; it assumes the order laws.
    blocks=[];cuts=[];seq=[]
    for i in range(6):
        b=[len(seq)];seq+=b
        if pattern[i%3]==1+i//3:
            b.append(len(seq));seq.append(b[-1])
        blocks.append(b)
        cuts.append([])
        if arms[i%3]>=4:
            cuts[-1].append(len(seq));seq.append(cuts[-1][0])
    n=len(seq)
    unit=[set() for _ in seq];high=[set() for _ in seq]
    def edge(x,y,u):
        high[x].add(y);high[y].add(x)
        if u:
            unit[x].add(y);unit[y].add(x)
    skip=set()
    reg=[];seams=[]
    for i in range(3):
        for x in blocks[i]:
            for y in blocks[i+3]:edge(x,y,False)
        if pattern[i]==0:
            reg.append((blocks[i][0],blocks[i+3][0]))
        else:
            b=blocks[i+(pattern[i]-1)*3]
            seams+=list(zip(b,b[::-1]))
        p=blocks[i][-1];q=blocks[i+1][0]
        u=blocks[i+3][-1];v=blocks[(i+4)%6][0]
        for x in [p,q]+cuts[i]:
            for y in [u,v]+cuts[i+3]:
                skip.add(tuple(sorted((x,y))))
        mask=arms[i]
        if mask<4:
            if mask&1:edge(p,v,True)
            if mask&2:edge(q,u,True)
        else:
            x,y=cuts[i][0],cuts[i+3][0]
            edge(x,y,True)
            for a,(r,t) in enumerate(((p,y),(q,y),(u,x),(v,x))):
                if (mask-4)>>a&1:edge(r,t,True)
    adj=[{(i-1)%n,(i+1)%n} for i in seq]
    for x in seq:
        assert high[x].isdisjoint(adj[x])
        assert sum(((y+1)%n not in high[x]) for y in high[x])==1
    used=set()
    for x in seq:
        for y in {z for k in high[x] for z in adj[k]}-high[x]:
            if y<=x or (x,y) in skip or high[y].isdisjoint(adj[x]):continue
            why=[]
            for a,b in ((x,y),(y,x)):
                for t,l in seams:
                    if l==a and t in unit[b]:why.append([(t,l)])
                for t,u in reg:
                    if t in adj[a] and u in adj[b] and a in unit[u] and b in unit[t]:why.append([(t,a),(u,b)])
            assert len(why)==1,(pattern,arms,x,y,why)
            w=why[0]
            assert not used.intersection(w)
            used.update(w)
            count['seam' if len(w)==1 else 'regular']+=1
            if y in adj[x]:count['side']+=1
    count['pattern']+=1
count=Counter()
for pat in product(range(3), repeat=3):
    if pat==(0,0,0):continue
    for arms in product(range(20), repeat=3):check(pat,arms)
print('cyclic scans',sorted(count.items()))
# Rational enclosures at binary precision, with submitted guard tables
# rederived and checked against printed (not rounded displayed) bounds.
def f(s):return R(str(s))
def lo(a):return R(isqrt((a.numerator<<160)//a.denominator),1<<80)
def hi(a):return lo(a)+R(1,1<<80)
def short(x):return (x.numerator*10**9)//x.denominator
def cs(s):
    z=f(s)
    return sum((-1)**i*z**(2*i)/__import__('math').factorial(2*i) for i in range(8))
def pi4():
    def at(q,t):return sum(R((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(t))
    return 16*at(5,11)-4*at(239,4)
def tsum(p,d,r,sigma=False):
    q=f(p);D=lo(1+q)
    for x,k in r: assert 2*D*cs(x)>(2-k+k*d)
    assert 2*sum(f(x) for x,k in r)+(q/hi(1+q) if sigma else 0)>pi4()
d=hi(1-(lo(1+f(.255))-1)*(lo(R(3))+1-lo(1+f(.255))))
tsum(.255,d,[(.467,0),(.467,0),(.640,2)])
tsum(.255,d,[(.467,0),(.559,1),(.559,1)])
tsum(.2,hi(1-f(.2)*f(.844)),[(.42,0),(.586,2),(.586,2)])
tsum(.25,hi(1-f(.25)/hi(R(4,3))),[(.463,0),(.463,0),(.655,2)])
tsum(.28,R(1),[(.486,0)]*3,True)
tsum(.25,hi(1-f(.25)*f(.67)),[(.463,0),(.463,0),(.544,1)],True)
print('six strict turn tests pass')
vals=[]
for l,h,bound in [(0,.05,.306),(.05,.10,.302),(.10,.15,.295),(.15,.20,.285),(.20,.23,.280),(.23,.255,.272)]:
    l,h,bound=map(f,(l,h,bound))
    D=hi(1+h); d=lo(1-h);sg=lo(1+l)-1
    s=(1/d-d/3)/(4*lo(f(.75)-h))
    r=R(3,2)/lo(1-s*s)
    assert 0<s<1 and 0<r*h<d
    v=(sg+f(.965))*(1+(1-(r*h/d)**2)/D)/(2*r*(D+1))
    assert v>bound
    vals.append(short(v))
print('forward 1e-9 floors',vals)
a=f(.24); b=f(.11); c=f(.495)
assert 6*(a-b)-c>0 and 3*(a*a-b*b)-2*c*a<0
assert 6*(a-b)-c+(3*(a*a-b*b)-2*c*a)/5-c*a*a/25>0
assert (1/f(2.096)+f(.89)/2)/hi(R(3))-f(.625)*f(.562)>f(.18)
xi=1/(lo(1+f(.172))*(1+lo(1+f(.172))))
v=f(.52)+f(.25)/(lo(R(3))*f(.52))
for z,wi,lbd in [(f(1),1/lo(R(3)),1),(f(.5),f(.25)/f(1.968),.968),(f(.26),f(.125)/f(1.992),.992)]:
    if lbd!=1:assert f(lbd)**2+(wi*(1+f(lbd)))**2<1
    assert xi*v/z+f(1.56)*wi < 2*lo(R(5))/3
print('EE and strip guards pass')
vals=[]
for l,h,bound in [(0,.25,.079),(.25,.30,.096),(.30,.35,.061),(.35,.375,.044),(.375,.40,.034),(.40,.425,.033),(.425,.45,.023),(.45,.55,.030)]:
    l,h,bound=map(f,(l,h,bound));k=max(f(.68),1-(f(.25)+2*h*h)/f(2.1));z=f(.941)/(2+k)
    if l: z=min(z,1/(8*l))
    a=k/(1+k)-(1-k)
    v=(a-max(f(.045)*k,f(1.29)*k*z*(f(1.76)*z-l/2)))/k
    assert v>bound
    vals.append(short(v))
print('four-charge 1e-9 floors',vals)
