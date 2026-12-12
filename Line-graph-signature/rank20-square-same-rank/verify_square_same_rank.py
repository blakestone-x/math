#!/usr/bin/env python3
"""Exact bounded replacement-profile checks on the three residual square orbits."""
from functools import lru_cache
from itertools import combinations
from hashlib import sha256
import json,sys

PORTS=4
PORTMASK=(1<<PORTS)-1
PAIRS=tuple(combinations(range(PORTS),2))
SQUARE=((4,5),(5,6),(6,7),(7,4),(0,4),(1,5),(2,6),(3,7))
REPS=(0,16,48)
BRANCHES=((0,1),(0,2),(0,3))
ONCE_CAP,ALL_CAP=75,165
# Frozen exact results from the separately written profile paths.
ORIG_EXPECT={
    0:(140,"c9f72a95220dd019eeba4011c25ae9d82430e5aa3581535712e4ebfebe2aef08"),
    16:(173,"61f07ea2cf9043998994805376bd24903426c149097e32e46eba8f542e8f19d4"),
    48:(206,"c54db74618d43f74601ef5466e06d8a7da843bc2abb11940d4977ce8fd5e53e0"),
}
STAGE_EXPECT={
    (0,False):(15,0,"fa95c68a10e26312313bf57b9df1ed34fd47d534344abe97dcccb5711c720996"),
    (16,False):(30,1,"fa41184155e6ded714c144e039a6a08679d3066ffbc556c02c9e5f0b0eb252af"),
    (48,False):(30,2,"a0c68c272b4438db82b959472b38dc7753e00afe9b0a7e038623e2fa01826b9e"),
    (0,True):(0,0,"4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945"),
}

def bits(s):
    while s:
        j=s&-s;s-=j
        yield j.bit_length()-1

def decorate(edges,n,lengths):
    out=[];start=n
    for (u,v),ell in zip(edges,lengths,strict=True):
        for j in range(ell):
            out.append((u,n));u=n;n+=1
        out.append((u,v))
    out=tuple(sorted(tuple(sorted(e)) for e in out))
    assert len(out)==len(set(out)) and n==start+sum(lengths) and all(0<=a<b<n for a,b in out)
    return n,out

def graph(n,edges):
    adj=[0]*n
    for a,b in edges:
        adj[a]|=1<<b;adj[b]|=1<<a
    assert all(adj[v].bit_count()==1 for v in range(PORTS))
    return adj

def profile_branch(n,edges):
    """Enumerate matching endpoints by edge/leave recursion, then flood actual selected adjacency."""
    adj=graph(n,edges)
    endpoints=set()
    def rec(left,used):
        if not left:endpoints.add(used);return
        u=next(bits(left));left^=1<<u
        rec(left,used)
        for v in bits(left&adj[u]):rec(left^(1<<v),used|(1<<u)|(1<<v))
    rec((1<<n)-1,0)
    out=[{} for _ in range(16)]
    for y in sorted(endpoints):
        for x in range(16):
            if x&y:continue
            S=y|x;unseen=S;components=[]
            while unseen:
                Q=unseen&-unseen;unseen^=Q;C=0
                while Q:
                    u=next(bits(Q));Q^=1<<u;C|=1<<u
                    z=adj[u]&unseen;unseen^=z;Q|=z
                components.append(C)
            # count each literal induced edge once
            if sum(bool(S&(1<<a)) and bool(S&(1<<b)) for a,b in edges)!=S.bit_count()-len(components):
                continue
            z=sum(1<<i for i,(a,b) in enumerate(PAIRS)
                  if any(((1<<a)|(1<<b)) & ~C==0 for C in components))
            key=(y&PORTMASK,z);out[x][key]=max(out[x].get(key,-1),y.bit_count()//2)
    return out

def profile_endpoints(n,edges):
    """Independent endpoint-perfect-matching DP, literal-edge union, and port root inspection."""
    adj=graph(n,edges)
    @lru_cache(None)
    def perfect(Y):
        if not Y:return True
        if Y.bit_count()%2:return False
        a=Y.bit_length()-1
        t=Y^(1<<a)
        return any(perfect(t^(1<<b)) for b in bits(adj[a]&t))
    out=[{} for _ in range(16)]
    for x in range(16):
        for y in range(1<<n):
            if x&y or not perfect(y):continue
            S=x|y
            par=list(range(n))
            def root(u):
                while u!=par[u]:u=par[u]
                return u
            for u,v in edges:
                if S&(1<<u) and S&(1<<v):
                    a,b=root(u),root(v)
                    if a==b:break
                    par[b]=a
            else:
                C=sum(1<<i for i,(a,b) in enumerate(PAIRS)
                      if (S & ((1<<a)|(1<<b)))==((1<<a)|(1<<b)) and root(a)==root(b))
                key=(y&PORTMASK,C)
                out[x][key]=max(out[x].get(key,-1),y.bit_count()//2)
    return out

def stable(t):
    return tuple(tuple(sorted((Y,C,k) for (Y,C),k in row.items())) for row in t)

def checks(old,new):
    # For each actual extrema of a replacement state, keep external row X,
    # remove at most local port choices/connections and lose no matching edge.
    for X,row in enumerate(old):
        for (Y,C),k in sorted(row.items()):
            best=max((h for (A,B),h in new[X].items() if not(A&~Y or B&~C)),default=-1)
            if best<k:return X,Y,C,k,best
    return None

def independent_pass(replacement,original):
    # Relational inclusion and occupancy via set conversions instead of bit expressions.
    for ex in range(16):
        prescribed=[(set(bits(o)),{PAIRS[i] for i in bits(c)},h) for (o,c),h in original[ex].items()]
        for (o,c),h in replacement[ex].items():
            occ=set(bits(o)); pairs={PAIRS[i] for i in bits(c)}
            if not any(a<=occ and b<=pairs and k>=h for a,b,k in prescribed):return False
    return True

def orbit(m):
    assert not m&15
    out=set()
    for b in range(4):
        for d in (-1,1):
            out.add(sum(1<<(4+(d*i+b)%4) for i in range(4) if m>>(i+4)&1))
    return out

def parts(q,n):
    if n==1:
        yield (q,);return
    for i in range(q+1):
        for tail in parts(q-i,n-1):yield (i,*tail)

def once(q):
    for elig in combinations(range(5),q):
        yield tuple(int(j in elig) for j in range(5))

def hash_record(x):
    return sha256(json.dumps(x,separators=(",",":")).encode()).hexdigest()

def main():
    assert __debug__
    orbits=[orbit(m) for m in REPS]
    assert [len(z) for z in orbits]==[1,4,4]
    assert set.union(*orbits)=={0,16,32,48,64,96,128,144,192}
    originals={};t=0;once_fails=[]
    for m in REPS:
        OG=decorate(SQUARE,8,tuple(m>>j&1 for j in range(8)))
        raw=profile_branch(*OG);cross=profile_endpoints(*OG)
        assert raw==cross
        assert (sum(map(len,raw)),hash_record(stable(raw)))==ORIG_EXPECT[m]
        originals[m]=raw
        print("square",m,"orbit",*sorted(orbit(m)),"profile",sum(map(len,raw)),hash_record(stable(raw)))
    def stage(m,repeats):
        nonlocal t
        q=m.bit_count()+1
        groups=[]
        for p in BRANCHES:
            right=tuple(i for i in range(4) if i not in p)
            E=((4,5),*((4,i) for i in p),*((5,i) for i in right))
            for L in (parts(q,5) if repeats else once(q)):
                if repeats and max(L)<=1:continue
                t+=1;assert t<=(ALL_CAP if repeats else ONCE_CAP)
                G=decorate(E,6,L)
                a=profile_branch(*G);z=profile_endpoints(*G)
                assert a==z
                c=checks(a,originals[m])
                assert (c is None)==independent_pass(z,originals[m])
                groups.append((p,L,c,hash_record(stable(a))))
        n=sum(x[2] is None for x in groups)
        assert (len(groups),n,hash_record(groups))==STAGE_EXPECT[m,repeats]
        print("stage",m,"repeats" if repeats else "once","tested",len(groups),"passes",n,"trials-sha",hash_record(groups))
        for p,L,c,h in groups:
            if c is None:print("certificate",m,"partition",*p,"lengths",*L,"replacement-profile",h)
            else:print("obstructed",m,"partition",*p,"lengths",*L,"state-X-Y-C-size-max",*c)
        return n
    for m in REPS:
        if stage(m,False)==0:once_fails.append(m)
    assert t==ONCE_CAP
    once_covered=len(REPS)-len(once_fails)
    remaining=[]
    for m in once_fails:
        if stage(m,True)==0:remaining.append(m)
    assert t==75 and once_covered==2 and remaining==[0]
    print("scope masks",*REPS,"once-trials",ONCE_CAP,"total-trials",t,"once-covered",once_covered,"total-covered",len(REPS)-len(remaining))
    print("unclosed orbit representatives",*remaining)
if __name__=="__main__":
    assert len(sys.argv)==1
    main()
