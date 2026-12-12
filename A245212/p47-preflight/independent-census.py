# Independently reproduce A245212 v2=36 smallest-prime-47 support partition only.
import hashlib, json, math
p,A,t=47,37,2**37
G,J=36*t+1,t-1
def prime(n):
    return n>1 and all(n%d for d in range(2,math.isqrt(n)+1))
primes=[n for n in range(3,10456,2) if prime(n)]
fixed=[];near=[];positive=[];negative=[];last=0
for q in primes:
    if q<=p:continue
    H=G*p*q
    D=A*t*(p-1)*(q-1)
    if H*q<=D*(q-1):break
    last=q
    if H>D:
        def local(v,e):
            X=v**e;U=(e+1)*X;S=(v*X-1)//(v-1)
            return (v*U-S)//(v-1),U
        k=1
        while k<=256:
            hp,up=local(p,k);hq,uq=local(q,k)
            if G*hp*hq>A*t*up*uq:break
            k*=2
        assert k<=256
        positive.append([q,k])
    else:
        assert H<D
        R=(D-1)//(D-H)
        assert R<=10455
        rr=[(p,q,r) for r in primes if q<r<=R and H*r>D*(r-1)]
        (near if R>=5000 else fixed).extend(rr)
        negative.append([q,R,len(rr)])
def digest(data):
    return hashlib.sha256(''.join(','.join(map(str,a))+'\n' for a in data).encode()).hexdigest()
f,n=digest(fixed),digest(near)
assert (last,len(fixed),len(near))==(337,2301,1238)
assert f=='6d12260d6e5cbc2618a31d67bb69c150a4c095bd419208601a8257ddd6e49a88'
assert n=='ed00b4eff27980501ba5b001ea8be7a61101d8293279d892725df0f9d0c59b20'
assert [a for a in negative if a[1]>=5000]==[[173,10455,1238]]
assert [a for a in positive if a[1]>64]==[[163,128],[167,256]]
print(json.dumps(dict(lastQ=last,fixed=len(fixed),negativeNear=len(near),positive=positive,negative=negative,fixedSHA=f,negativeNearSHA=n),separators=(',',':')))
