# Exact, candidate-free p43 prime census for A245212 at valuation 36.
import hashlib, json, math
p,A,t=43,37,2**37
G=36*t+1
def prime(n):
    return n>1 and all(n%d for d in range(2,math.isqrt(n)+1))
def local(v,e):
    X=v**e; U=(e+1)*X; S=(v*X-1)//(v-1)
    return (v*U-S)//(v-1),U
def digest(data):
    return hashlib.sha256(''.join(','.join(map(str,z))+'\n' for z in data).encode()).hexdigest()
primes=[n for n in range(3,17000,2) if prime(n)]
fixed=[];near={};positive=[];negative=[];last=0
for q in primes:
    if q<=p: continue
    H=G*p*q
    D=A*t*(p-1)*(q-1)
    if H*q<=D*(q-1): break
    last=q
    if H>D:
        k=1
        while k<=2048:
            hp,up=local(p,k);hq,uq=local(q,k)
            if G*hp*hq>A*t*up*uq:break
            k*=2
        assert k<=2048
        positive.append([q,k])
    else:
        assert H<D
        R=(D-1)//(D-H)
        assert R<=16964
        rows=[(p,q,r) for r in primes if q<r<=R and H*r>D*(r-1)]
        if R>=5000:near[q]=rows
        else:fixed.extend(rows)
        negative.append([q,R,len(rows)])
assert (last,len(fixed),len(positive))==(509,3684,41)
assert [x for x in negative if x[1]>=5000]==[[263,16964,1900],[269,6941,833],[271,5827,707]]
assert [x for x in positive if x[1]>64]==[[233,128],[239,128],[241,128],[251,256],[257,1024]]
print(json.dumps(dict(lastQ=last,firstExcludedQ=q,fixed=len(fixed),fixedSHA=digest(fixed),negativeNear=[(q,len(rows),digest(rows)) for q,rows in near.items()],negative=negative,positive=positive),separators=(',',':')))
