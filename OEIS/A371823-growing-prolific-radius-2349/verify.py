"""Finite diagnostics only; see theorem.md for the asymptotic argument."""
from itertools import permutations, combinations, product
from collections import defaultdict
from functools import lru_cache

def rank(vals):
    lookup = {x:i for i,x in enumerate(sorted(vals))}
    return tuple(map(lookup.__getitem__,vals))

@lru_cache(None)
def masks(n):
    return tuple(tuple(i for i in range(n) if b>>i&1) for b in range(1<<n))

def pattern(p,X):
    return rank(tuple(p[i] for i in X))

def types(p):
    return {pattern(p,X) for X in masks(len(p))}

def check_hosts():
    hosts=pairs=steps=bits=0
    for n in range(1,7):
        for p in permutations(range(1,n+1)):
            hosts+=1
            P=types(p)
            old=defaultdict(set)
            for a in P:
                if a:
                    where=a.index(len(a)-1)
                    old[a[:where]+a[where+1:]].add(where)
            for g in range(n+1):
                R=defaultdict(set)
                for X in masks(n):
                    R[pattern(p,X)].add(sum(i<g for i in X))
                q=p[:g]+(n+1,)+p[g:]
                assert len(types(q))==len(P)+sum(len(R[a]-old[a]) for a in P)
                steps+=1
            for z in range(n):
                seen={}
                for X in masks(n):
                    for target in (0,1):
                        Y=tuple(i for i in range(n) if (target if i==z else i in X))
                        a=pattern(p,Y)
                        r=sum(i<z for i in Y)
                        s=sum(p[i]<p[z] for i in Y)
                        key=target,a,r,s,z in X
                        t=pattern(p,X)
                        assert seen.setdefault(key,t)==t
                        bits+=1
            for i,j in combinations(range(n),2):
                support={h for h in range(n) if i<=h<=j or
                         min(p[i],p[j])<=p[h]<=max(p[i],p[j])}
                assert len(support)<=j-i+abs(p[j]-p[i])
                for X in masks(n):
                    if support.intersection(X)!={i}:continue
                    Y=tuple(sorted(set(X)^{i,j}))
                    assert pattern(p,X)==pattern(p,Y)
                    assert all(sum(h<g for h in X)!=sum(h<g for h in Y)
                               for g in range(i+1,j+1))
                    pairs+=1
    print("hosts, slots, bit records, switching masks:",hosts,steps,bits,pairs)

def greedy():
    rows=[(1,),(1,2),(3,1,2),(3,1,4,2),(2,5,3,1,4),
          (2,5,3,6,1,4),(3,6,1,4,7,2,5),(2,5,8,3,6,1,4,7),
          (6,1,9,4,7,2,5,8,3),(7,2,10,5,8,3,6,1,9,4)]
    for tie in ("displayed", "tuple-lex"):
        p=rows[0]; profiles=[]
        for n in range(2,len(rows)+1):
            words=set()
            for j in range(n-1):
                q=p[:j]+(n,)+p[j:]
                for r in range(n):
                    words.add(q[r:]+q[:r])
            rotated=[p[j:]+p[:j] for j in range(n-1)]
            assert words=={q[:g]+(n,)+q[g:] for q in rotated for g in range(n)}
            scores={v:len(types(v)) for v in words}
            high=max(scores.values())
            winners=sorted(v for v,d in scores.items() if d==high)
            p=rows[n-1] if tie=="displayed" else winners[0]
            assert p in winners
            if n==3:assert rows[2]==(3,1,2) and winners[0]==(1,3,2)
            b=min(j-i+abs(p[i]-p[j]) for i,j in combinations(range(n),2))
            two=sum(len(a)==n-2 for a in types(p))
            if n>2:assert (b>=4)==(two==n*(n-1)//2)
            profiles.append((n,b,two))
        print(tie,"(n,breadth,two-deletion types):",profiles)

def coverage():
    checked=0
    for increments in product((0,1),repeat=15):
        p=[0]
        for x in increments:p.append(p[-1]+x)
        blocks=[set(p[i:i+4]) for i in range(0,16,4)]
        flat=sum(len(block)==1 for block in blocks)
        for j in range(p[-1]+1):
            assert sum(j in block for block in blocks if len(block)>1)<=2
        for k in (1,2):
            best=sum(sorted((p.count(j) for j in set(p)),reverse=True)[:k])
            assert best<=4*(flat+2*k)
        checked+=1
    print("binary rank paths (16 gaps, block length 4):",checked)

def arc(a,b,pos):
    return (pos[b]-pos[a])%len(pos)

def potential(flags,q):
    H=[i for i,flag in enumerate(flags) if flag]
    if not H:return 0
    return sum(min((j-i)%len(flags) or len(flags),q+1)
               for i,j in zip(H,H[1:]+H[:1]))

def forest():
    paths=checks=paired=starts=0
    for moves in product(*(range(n) for n in range(4,8))):
        paths+=1
        rows=[(1,2,3,4)]
        for j in moves:
            w=rows[-1]; rows.append(w[:j+1]+(len(w)+1,)+w[j+1:])
        positions=[{x:i for i,x in enumerate(w)} for w in rows]
        final=positions[-1]
        # Split lifetimes at EVERY possible pattern of good/bad rows.
        short=[]
        for pos in positions:
            short.append({(x,y) for x in pos for y in pos if x!=y and
                          arc(x,y,pos)+abs(x-y)<=4})
        for good in range(1<<len(rows)):
            last=set()
            for i,S in enumerate(short):
                if not good>>i&1:
                    last=set()
                    continue
                if i>0 and good>>(i-1)&1:
                    assert all(len(rows[i]) in pair for pair in S-last)
                starts+=len(S-last)
                last=S
        for threshold in (2,3,4):
            flags=[]
            for w in rows:
                flags.append([arc(a,b,final)>=threshold for a,b in zip(w,w[1:]+w[:1])])
            inc=[sum(b)-sum(a) for a,b in zip(flags,flags[1:])]
            assert all(abs(s)<=1 for s in inc)
            assert inc.count(1)<=inc.count(-1)<=len(moves)//(threshold-1)
            for q in (1,2,3):
                previous={}
                for step,j in enumerate(moves):
                    w=rows[step]
                    w1=rows[step+1]
                    f=flags[step]; h=flags[step+1]
                    delta=potential(h,q)-potential(f,q)
                    assert delta>=-2*(q+1)
                    if inc[step]==1:assert delta==1
                    if inc[step]==0:
                        assert delta>=0
                        for offset in range(q):
                            left=[h[(j-a)%len(h)] for a in range(offset+1)]
                            right=[h[(j+1+a)%len(h)] for a in range(q-offset)]
                            if any(left) and any(right):assert delta==1
                    for x in w:
                        for direction in (1,-1):
                            def slots(row,F):
                                start=row.index(x)-(direction<0)
                                return tuple(i+1 for i in range(q)
                                    if F[(start+i*direction)%len(row)])
                            before=slots(w,f); after=slots(w1,h)
                            key=x,direction
                            if inc[step] or before!=after:
                                if not inc[step]:
                                    assert sum(q+1-i for i in after)<sum(q+1-i for i in before)
                                previous.pop(key,None)
                                continue
                            y=len(w1)
                            distance=(direction*(w1.index(y)-w1.index(x)))%len(w1)
                            if distance>q:continue
                            assert distance>=max(after or (1,))
                            if key in previous:
                                v=previous[key]
                                a,b=sorted((y,v),key=lambda u:direction*(w1.index(u)-w1.index(x))%len(w1))
                                if direction<0:a,b=b,a
                                assert arc(a,b,final)<=q*(threshold-1)
                                paired+=1
                            previous[key]=y
                            checks+=1
    print("forests, lifetime starts, slot-stable hits, hit pairs:",paths,starts,checks,paired)

if __name__=="__main__":
    check_hosts()
    greedy()
    coverage()
    forest()
