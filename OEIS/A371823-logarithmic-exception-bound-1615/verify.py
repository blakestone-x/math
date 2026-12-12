"""Finite tests of the two heavy-forest charges. Python 3.9+, assertions on.
No asymptotic bound or greedy-choice premise is inferred from enumeration.
P stands for both the fixed arc length in §3 and the slot radius in §4.
Use small exact test scales H >= 2P, not the asymptotic choice as a function of T.
"""
from itertools import permutations
from random import Random
from collections import Counter
counts=Counter()

def potential(heavy,p):
    places=[i for i,c in enumerate(heavy) if c]
    if not places:return 0
    return sum(min(v-u,p+1) for u,v in
               zip(places,places[1:]+[places[0]+len(heavy)]))

def test(final,initial,P,H):
    N=len(final)
    S=H//P
    assert S>=2 and P<initial<N
    loc={x:j for j,x in enumerate(final)}
    def gap(x,y):
        return (loc[y]-loc[x])%N
    def state(n):
        a=[x for x in final if x<=n]
        weights=[gap(x,y) for x,y in zip(a,a[1:]+a[:1])]
        assert min(weights)>0 and sum(weights)==N
        heavy=[z>=S for z in weights]
        return a,weights,heavy,potential(heavy,P)
    def slots(n,i,d,mark):
        offset=0 if d==1 else -1
        return tuple(j+1 for j in range(P) if mark[(i+offset+j*d)%n])

    old,w,hh,phi=state(initial)
    start=sum(hh)
    branch=death=charged=0
    previous_hits={}
    for t in range(initial+1,N+1):
        cur,v,kk,psi=state(t)
        n=t-1
        j=cur.index(t)
        i=old.index(cur[j-1])
        assert w[i]==v[j-1]+v[j]
        split=kk[j-1]+kk[j]-hh[i]
        assert split==sum(kk)-sum(hh)
        assert split in (-1,0,1)
        if split==1:
            branch+=1
            assert psi==phi+1
        elif split==-1:
            death+=1
            assert psi>=phi-2*(P+1)
        else:
            assert phi<=psi<=phi+1
        # All P possible parent arcs through the split, whether or not
        # created at that length, with final daughter lengths read directly.
        children=set()
        useful=False
        for z in range(P):
            x=old[(i-z)%n]
            y=old[(i-z+P)%n]
            assert gap(x,t)+gap(t,y)==gap(x,y)
            for pair in [(x,t),(t,y)]:
                assert pair not in children
                children.add(pair)
            counts["parent arcs"]+=1
            if min(gap(x,t),gap(t,y))>H:
                useful=True
                left=[kk[(j-r)%t] for r in range(1,z+2)]
                right=[kk[(j+r)%t] for r in range(P-z)]
                assert any(left) and any(right)
                if split==0:
                    assert psi==phi+1
        if useful and split==0:
            charged+=1
            counts["ordinary charged splits"]+=1

        # Treat every old vertex and both directions as potential histories,
        # over all steps, not just vertices that are endpoints of short arcs.
        newpos={x:k for k,x in enumerate(cur)}
        for q,x in enumerate(old):
            for direction in (1,-1):
                key=x,direction
                s=slots(n,q,direction,hh)
                r=slots(t,newpos[x],direction,kk)
                def wt(row):
                    return sum(P+1-y for y in row)
                if split==0:
                    assert wt(r)<=wt(s)
                    if r!=s:
                        assert wt(r)<wt(s)
                        counts["strict slot drops"]+=1
                if split or s!=r:
                    previous_hits.pop(key,None)
                    continue
                place=(direction*(j-newpos[x]))%t
                if place>P:continue
                assert place>=max((1,)+r)
                if key in previous_hits:
                    b=previous_hits[key]
                    a1=(direction*(newpos[b]-newpos[x]))%t
                    lo,hi=sorted((place,a1))
                    assert max((1,)+r)<=lo<hi<=P+1
                    def label(z):return cur[(newpos[x]+direction*z)%t]
                    for a in range(lo,hi):
                        assert direction*(loc[label(a+1)]-loc[label(a)])%N<S
                    distance=direction*(loc[label(hi)]-loc[label(lo)])%N
                    assert distance<=H
                    counts["stable consecutive hit pairs"]+=1
                    if t-b<=H:
                        assert distance+t-b<=2*H
                        counts["terminal short pair charges"]+=1
                previous_hits[key]=t
        old,w,hh,phi=cur,v,kk,psi
    assert phi==0 and start+branch==death
    assert death*(S-1)<=N-initial
    assert charged<=2*(P+1)*death
    counts["branches"]+=branch
    counts["deaths"]+=death
    counts["scale tests"]+=1

if __name__=='__main__':
    assert __debug__
    for tail in permutations(range(2,9)):
        for p in (1,2):
            test((1,)+tail,3,p,4)
        counts["rooted eight-site orders"]+=1
    rng=Random(520026)
    for mode in range(16):
        a=[1]
        for n in range(2,121):
            if mode==0:i=len(a)
            elif mode==1:i=1
            elif mode==2:i=n//2
            elif mode==3:i=a.index(n-1)+(n%2)
            elif mode==4:i=1+(n%5)%len(a)
            elif mode==5:i=(n*37)%len(a)
            else:i=rng.randrange(len(a))
            a.insert(i,n)
        for p in range(1,6):
            test(tuple(a),12,p,12)
        counts["larger histories"]+=1
    assert counts["ordinary charged splits"] and counts["stable consecutive hit pairs"]
    for k in sorted(counts):
        print(k,counts[k])
