"""Exact finite corroboration of the single-VT asymmetric-patch construction.
The algorithmic theorem is the accompanying proof; no finite test establishes it.
Uses only the Python standard library.
"""
from functools import lru_cache
from itertools import product

def choices(q, i, prefix):
    if i < len(prefix):
        yield int(prefix[i] >= q//2), 1
    else:
        yield 0, q//2
        yield 1, q-q//2

def vt(q, w):
    return sum((i+1)*int(v>=q//2) for i,v in enumerate(w)) % (len(w)+1)

@lru_cache(None)
def s_counts(q,s,prefix=()):
    ell=s+1
    dp=[0]*ell; dp[0]=1
    for i in range(s):
        nxt=[0]*ell
        for b,w in choices(q,i,prefix):
            for a,v in enumerate(dp):
                nxt[(a+(i+1)*b)%ell]+=w*v
        dp=nxt
    return tuple(dp)

@lru_cache(None)
def hit_counts(q,ell,prefix=()):
    # Sum counts over the unique projected first-of-run deletion position.
    total=[0]*ell
    for j in range(ell):
        dp={(-1,0):1}
        for i in range(ell):
            nxt={}
            for b,w in choices(q,i,prefix):
                for (prev,a),v in dp.items():
                    if i==j and i>0 and b==prev:
                        continue
                    change=(i+1)*b if i<j else i*b if i>j else 0
                    key=(b,(a+change)%ell)
                    nxt[key]=nxt.get(key,0)+w*v
            dp=nxt
        for (_,a),v in dp.items():
            total[a]+=v
    return tuple(total)

def hit_counts_online(q,ell,prefix=()):
    # Independent finite recurrence: guess canonical deletion during scan.
    dp={(-1,0,0):1}
    for i in range(ell):
        nxt={}
        for b,w in choices(q,i,prefix):
            for (prev,e,a),v in dp.items():
                key=(b,e,(a+(i+1-e)*b)%ell)
                nxt[key]=nxt.get(key,0)+w*v
                if e==0 and (i==0 or b!=prev):
                    key=(b,1,a)
                    nxt[key]=nxt.get(key,0)+w*v
        dp=nxt
    total=[0]*ell
    for (_,e,a),v in dp.items():
        if e: total[a]+=v
    return tuple(total)

@lru_cache(None)
def choose(q,ell):
    S=s_counts(q,ell-1)
    H=hit_counts(q,ell)
    for a in range(ell):
        if ell*S[a] <= 16*q**(ell-1) and 3*(q**ell-H[a]) <= 2*q**ell:
            return a
    raise AssertionError("Markov existence failed")

def scount(q,ell,prefix):
    return s_counts(q,ell-1,prefix)[choose(q,ell)]

def fcount(q,ell,prefix):
    return q**(ell-len(prefix))-hit_counts(q,ell,prefix)[choose(q,ell)]

def rank_set(q,w,count):
    ans=0
    pref=()
    for v in w:
        for j in range(v):
            ans+=count(pref+(j,))
        pref+=(v,)
    assert count(pref)==1
    return ans

def unrank_set(q,n,index,count):
    assert 0<=index<count(())
    pref=()
    for i in range(n):
        for v in range(q):
            z=count(pref+(v,))
            if index<z:
                pref+=(v,); break
            index-=z
        else: raise AssertionError('rank out of bounds')
    assert index==0 and count(pref)==1
    return pref

def raw_rank(q,w):
    a=0
    for b in w: a=a*q+b
    return a

def raw_unrank(q,n,a):
    w=[]
    for i in range(n):
        a,b=divmod(a,q); w.append(b)
    assert a==0
    return tuple(reversed(w))

@lru_cache(None)
def cover_count(q,n):
    if n<=2: return q**n
    L=(n+1)//4; M=n+1-L
    return scount(q,L,())*q**M + fcount(q,L,())*cover_count(q,M-1)

def find(q,n,y):
    assert len(y)==n+1
    if n<=2: return raw_rank(q,y[:n])
    L=(n+1)//4; M=n+1-L
    u,v=y[:L],y[L:]
    a=choose(q,L)
    for j in range(L):
        x=u[:j]+u[j+1:]
        if vt(q,x)==a:
            return rank_set(q,x,lambda p:scount(q,L,p))*q**M+raw_rank(q,v)
    return (scount(q,L,())*q**M
            + rank_set(q,u,lambda p:fcount(q,L,p))*cover_count(q,M-1)
            + find(q,M-1,v))

def read(q,n,index):
    assert 0<=index<cover_count(q,n)
    if n<=2: return raw_unrank(q,n,index)
    L=(n+1)//4; M=n+1-L
    first=scount(q,L,())*q**M
    if index<first:
        ar,br=divmod(index,q**M)
        return unrank_set(q,L-1,ar,lambda p:scount(q,L,p))+raw_unrank(q,M,br)
    ar,br=divmod(index-first,cover_count(q,M-1))
    return unrank_set(q,L,ar,lambda p:fcount(q,L,p))+read(q,M-1,br)

def subword(x,y):
    i=0
    for a in y:
        if i<len(x) and x[i]==a:i+=1
    return i==len(x)

def main():
    tests=0
    for q in range(2,6):
        for ell in range(1,7 if q<=3 else 5):
            for p in range(min(ell,2)+1):
                for u in product(range(q),repeat=p):
                    H=[0]*ell
                    for rest in product(range(q),repeat=ell-p):
                        y=u+rest
                        synd={vt(q,y[:j]+y[j+1:]) for j in range(ell)}
                        for a in synd:H[a]+=1
                    assert tuple(H)==hit_counts(q,ell,u)==hit_counts_online(q,ell,u)
                    tests+=1
    print("exact prefix coverage counts, brute / canonical-position / online DPs agree:",tests)
    checks=0
    for q,maxn in [(2,11),(3,7)]:
        for n in range(maxn+1):
            assert (n+1)*cover_count(q,n)<=1152*q**n
            for y in product(range(q),repeat=n+1):
                a=find(q,n,y)
                x=read(q,n,a)
                assert len(x)==n and subword(x,y)
                checks+=1
    print("all target words explicitly found/read and verified:",checks)
    for q in (2,3,5,7,16):
        for n in range(1,51):
            a=choose(q,n)
            assert n*s_counts(q,n-1)[a]<=16*q**(n-1)
            assert 3*(q**n-hit_counts(q,n)[a])<=2*q**n
    print("selected syndrome thresholds verified: 250 (alphabet,length) pairs")
if __name__=="__main__": main()
