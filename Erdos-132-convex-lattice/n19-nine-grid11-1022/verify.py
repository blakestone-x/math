from collections import Counter
from math import isqrt

p=353
N=11
assert all(p%q for q in range(2,isqrt(p)+1)) and (p-1)%44==0
t=next(x for x in range(2,p) if pow(x,44,p)==1
       and all(pow(x,d,p)!=1 for d in (22,4)))
Z=pow(t,2,p)
I=pow(t,11,p)
assert I*I%p==p-1 and pow(Z,22,p)==1 and pow(Z,11,p)==p-1
sq={i*i%p:i for i in range(p)}
ext=next(i for i in range(2,p) if i not in sq)
iv=pow(ext,-1,p)
iv2=pow(2,-1,p)
i2=pow(2*I,-1,p)

def P(k):
    a,b=pow(Z,k%22,p),pow(Z,(-k)%22,p)
    return ((a+b)*iv2%p,(a-b)*i2%p)

def mul(x,y):
    return ((x[0]*y[0]+ext*x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0])%p)

def add(x,y):
    return ((x[0]+y[0])%p,(x[1]+y[1])%p)

def sub(x,y):
    return ((x[0]-y[0])%p,(x[1]-y[1])%p)

def scal(x,y):
    return (x[0]*y%p,x[1]*y%p)

def d2(x,y):
    a=sub(x[0],y[0]); b=sub(x[1],y[1])
    return add(mul(a,a),mul(b,b))

palette={((2-2*P(2*j)[0])%p,0) for j in range(1,6)}
assert len(palette)==5 and not ({(0,0),(1,0)}&palette)
G=[tuple((q,0) for q in P(2*i)) for i in range(11)]
assert len(set(G))==11
C=G[1:]
origin=((0,0),(0,0))
sites={}
nassign=0
for j in range(N):
    x,y=P(j)
    for i in range(1,11):
        u=2*P(2*i-j)[0]%p
        for a,_ in sorted(palette):
            nassign+=1
            D=(u*u-4*(1-a))%p
            assert D
            s=(sq[D],0) if D in sq else (0,sq[D*iv%p])
            for r in {scal(add((u,0),s),iv2),scal(sub((u,0),s),iv2)}:
                Q=(scal(r,x),scal(r,y))
                if Q in C: continue
                L=[d2(Q,v) for v in C]
                F=set(L)-palette
                if len(F)>4: continue
                hits=tuple(k for k,d in enumerate(L) if d in palette)
                if len(hits)<2: continue
                if Q not in G:
                    assert Q!=origin and len(hits)==2
                sites[Q]=(F,hits)
assert nassign==550 and G[0] in sites
W=sorted(sites)
npairs=0
for i,Q in enumerate(W):
    for T in W[:i]:
        npairs+=1
        new=(sites[Q][0]|sites[T][0]|{d2(Q,T)})-palette
        assert len(new)>4
print('prime / primitive root / nonsquare:',p,t,ext)
print('two distinct roots for each anchor assignment:',nassign)
print('finite noncore candidates:',len(W),'new-color counts:',sorted(Counter(len(sites[q][0]) for q in W).items()))
print('all nongrid candidates have exactly two old hits; incompatible residue pairs:',npairs)
assert len(W)==46 and npairs==1035
print('PASS at most one noncentral additional point; R11 plus center attains twelve.')
