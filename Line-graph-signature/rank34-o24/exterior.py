"""Candidate-free exterior proof for rank34 O24 marked reached excess 3."""
import itertools
from collections import Counter, deque
from hashlib import sha256

ROWS=((14,0,10,11,54),(15,0,9,9,281),(15,1,9,10,8))

def generate(n,m):
    def attach(s,E):
        if s==n:
            yield tuple(E)
            return
        d=[0]*s
        for a,b in E:d[a]+=1;d[b]+=1
        for a in range(s):
            if d[a]<3:yield from attach(s+1,E+[(a,s)])
    if m==n+1:
        for a,b,c in itertools.combinations_with_replacement(range(1,n+2),3):
            if a+b<6 or a+b+c>n+1:continue
            E=[];i=2
            for length in (a,b,c):
                q=0
                for _ in range(1,length):E.append((q,i));q=i;i+=1
                E.append((q,1))
            yield from attach(i,E)
    else:
        assert (n,m)==(9,9)
        for i in range(6,n+1):yield from attach(i,[(j,(j+1)%i) for j in range(i)])
        yield tuple((a,b) for j in range(3) for a,b in ((0,2+2*j),(2+2*j,3+2*j),(3+2*j,1)))

def subdivide(n,E,C):
    G=[]
    for i,(a,b) in enumerate(E):
        if i in C:
            G.extend(((a,n),(b,n)));n+=1
        else:G.append((a,b))
    return tuple(G)

def adjacent(n,E):
    N=[set() for _ in range(n)]
    for a,b in E:
        assert a!=b and b not in N[a]
        N[a].add(b);N[b].add(a)
    return N

def source_cycles(E,n):
    C=set()
    for i,(a,b) in enumerate(E):
        e=[[] for _ in range(n)]
        for j in range(i+1,len(E)):
            u,v=E[j];e[u].append((v,j));e[v].append((u,j))
        def go(x,seen,I):
            if x==b:
                C.add(frozenset((i,)+I));return
            for y,j in e[x]:
                if y not in seen:go(y,seen|{y},I+(j,))
        go(a,{a},())
    return C

def search(n,orig,G,need,allow_root,allow_cross,allowed_cycles):
    parts=adjacent(max(n,1+max(max(e) for e in G)),G)
    counts=[3-len(s) for s in adjacent(n,orig)]+[0]*(len(parts)-n)
    def acceptable(S,b):
        seen=set()
        for i in S:
            if i in seen:continue
            q=[i];seen.add(i);t=0
            for j in q:
                t+=counts[j]-(j==b)
                for x in (parts[j]&S)-seen:seen.add(x);q.append(x)
            if t>1:return False
        for i in S:
            def cycle(x,path):
                for y in parts[x]&S:
                    if y==i and len(path)>=3 and len(path) not in allowed_cycles:return True
                    if y>i and y not in path and cycle(y,path+(y,)):return True
                return False
            if cycle(i,(i,)):return False
        return True
    def extend(S,M,k,target,b):
        if len(M)==target:return M if acceptable(S,b) else None
        for i in range(k,len(G)):
            x,y=G[i]
            if x in S or y in S:continue
            ans=extend(S|{x,y},M+(i,),i+1,target,b)
            if ans is not None:return ans
        return None
    if allow_cross:
        for p in range(n):
            if counts[p]!=1:continue
            M=extend({p},(),0,need-1,-1)
            if M is not None:return ("cross",p,M)
    for b in [-1]+([p for p in range(n) if counts[p]] if allow_root else []):
        M=extend(set(),(),0,need,b)
        if M is not None:return ("block",b,M)
    return None

def audit(n,orig,G,need,mode_ok,allowed_cycles,witness):
    # Independent endpoint counting, cut-incidence DSU, and least-edge cycle enumeration.
    mode,p,I=witness
    assert mode in mode_ok
    assert len(I)+(mode=="cross")==need
    L=[z for i in I for z in G[i]]
    assert len(L)==len(set(L)) and (mode!="cross" or p not in L)
    if mode=="cross":L.append(p)
    actual=[e for e in G if e[0] in L and e[1] in L]
    offset={a:a for a in L}
    def find(x):
        while offset[x]!=x:x=offset[x]
        return x
    for a,b in actual:offset[find(a)]=find(b)
    weights=Counter()
    for x in L:
        w=3-sum(x in e for e in orig) if x<n else 0
        if x==p and mode=="block":assert w>=1;w-=1
        weights[find(x)]+=w
    if mode=="cross":assert sum(p in e for e in orig)==2
    assert all(w<=1 for w in weights.values())
    C=source_cycles(actual,max(n,1+max(L)))
    assert all(len(c) in allowed_cycles for c in C)

def main():
    summary=Counter()
    for v,k,n,m,representations in ROWS:
        assert 24-v==n
        need=17-v
        fail=[]
        for i,E in enumerate(generate(n,m)):
            assert len(E)==m and len(E)==len({frozenset(e) for e in E})
            G=adjacent(n,E)
            assert all(len(a)<=3 for a in G)
            assert sum(3-len(a) for a in G)==3*n-2*m
            C=source_cycles(E,n)
            assert all(len(c)>=6 for c in C)
            witness=search(n,E,E,need,k==0,k==0,{6})
            if witness is None:fail.append((i,E,C));continue
            audit(n,E,E,need,{"cross","block"} if k==0 else {"block"},{6},witness)
            print(v,k,i,E,witness)
        assert i+1==representations
        if (v,k)==(14,0):
            assert len(fail)==1
            i,E,C=fail[0]
            H=[h for h in C if len(h)==6]
            assert len(H)==2 and len(H[0]&H[1])==1
            O=H[0]&H[1]
            D={O}
            D.update(frozenset((a,b)) for a in H[0]-O for b in H[1]-O)
            assert len(D)==26
            for J in sorted(tuple(sorted(s)) for s in D):
                T=subdivide(n,E,J)
                witness=search(n,E,T,need,True,True,set())
                assert witness is not None
                audit(n,E,T,need,{"cross","block"},set(),witness)
                print(v,k,i,E,J,witness)
        elif (v,k)==(15,0):
            assert len(fail)==1
            i,E,C=fail[0]
            assert len(C)==1 and len(next(iter(C)))==9 and all(sum(x in e for e in E)==2 for x in range(n))
            print(v,k,i,E,"C9-analytic")
        else:assert not fail
        print("counts",v,k,representations,len(fail),26 if (v,k)==(14,0) else 0)

if __name__=="__main__":main()
