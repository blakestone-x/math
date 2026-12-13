"""Finite diagnostic for the uniform deletion-radius profile.

No computation of a new OEIS row. All tests are exact, assertions required.
Positions in the slot and lifetime routines use one-based labels and distances.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import isqrt


def budget():
    # Universal numerical comparisons in section 2; finite scale samples
    # supplement the analytic monotonicity argument rather than replacing it.
    assert 8*33**3 < 9*32**3   # (33/32)^3 / 2 < (3/4)^2
    assert 20*21 < 7*64
    assert 8*7 < 2**38 and 8*5378 < 2**38
    assert 2689*4 < 2**38
    count=0
    for exp in range(16,101):
        B=2**exp
        for j in range(31):
            t=2**(80+3*exp+j)
            b=B+128*(80+3*exp+j)
            L=4096*t
            J=1+isqrt(400*b*L-1)
            assert 2**76*b**3 <= t
            assert 8*20*b*J < L
            assert 4*b*(2*J+1)<t
            assert (2*J+1)**2 <= 2689**2*b*t
            count+=1
    print('exact budget samples',count)


def prefix():
    # For each pair of binary histories compare the oscillation of the rank
    # difference to the sum of the two individual centered oscillations.
    count=0
    for n in range(1,9):
        paths=[]
        for mask in product((0,1),repeat=n):
            p=[0]
            for bit in mask:
                p.append(p[-1]+bit)
            V=[2*z-i for i,z in enumerate(p)]
            paths.append((p,max(V)-min(V)))
        for p,h in paths:
            for q,k in paths:
                err=[2*(x-y) for x,y in zip(p,q)]
                assert max(err)-min(err)<=h+k
                count+=1
    print('ordered short trajectory pairs',count)


def children(heavy):
    return ((0,0),(0,1),(1,0),(1,1)) if heavy else ((0,0),)


def potential(bits,M):
    n=len(bits)
    positions=[i for i,z in enumerate(bits) if z]
    if not positions:
        return 0
    gaps=[b-a for a,b in zip(positions,positions[1:]+[positions[0]+n])]
    return sum(min(M+1,x) for x in gaps)


def global_test():
    tally=Counter()
    for n in range(2,11):
        for bits in product((0,1),repeat=n):
            for i,z in enumerate(bits):
                for child in children(z):
                    post=bits[:i]+child+bits[i+1:]
                    # The new vertex is between slots i and i+1, zero-based.
                    a=next((d for d in range(n+1) if post[(i-d)%(n+1)]),None)
                    b=next((d for d in range(n+1) if post[(i+1+d)%(n+1)]),None)
                    for M in (1,2,3,5,8):
                        change=potential(post,M)-potential(bits,M)
                        if sum(child)>z:
                            assert change==1
                            tally['branch']+=1
                        elif sum(child)<z:
                            assert change>=-2*(M+1)
                            tally['death']+=1
                        else:
                            assert change in (0,1)
                            if a is not None and a+b+1<n+1 and a+b+1<=M:
                                assert change==1
                                tally['two-sided gain']+=1
    print('global split checks', sorted(tally.items()))


def slots():
    # Slot j is the edge from vertex j-1 to vertex j. A heavy identifier is
    # its old slot number for this one-step invariant check. New tokens use -1.
    C=Counter()
    for T in range(1,11):
        for bits in product((0,1),repeat=T):
            old=[0]+[i if v else 0 for i,v in enumerate(bits,1)]
            r=max(old)
            for i in range(1,T+1):
                token=old[i]
                for child in children(bool(token)):
                    if child==(1,1):
                        repl=[token,-1]
                    else:
                        repl=[token*x for x in child]
                    post=old[:i]+repl+old[i+1:]
                    keep=post[:T+1]
                    exits=int(post[T+1]>0)
                    special=(sum(child)!=bool(token))
                    death=int(token>0 and not any(child))
                    assert sum(x>0 for x in keep)==sum(bits)-death-exits
                    assert keep.count(-1)<=int(child==(1,1))
                    C['transitions']+=1
                    C['exit simultaneous with branch/death']+=int(exits and special)
                    C['new branch child outside']+=int(post[T+1]==-1)
                    following=next((j for j in range(i+1,T+1) if keep[j]),None)
                    for j in range(1,T+1):
                        if not old[j] or old[j] not in keep:
                            continue
                        after=keep.index(old[j])
                        # All possible earlier vertices assigned to this token.
                        for k in range(1,j):
                            if any(old[k+1:j]):
                                continue
                            k2=k+int(k>=i)
                            assert k2<after and not any(keep[k2+1:after])
                            C['retained earlier vertex']+=1
                            if following==after:
                                lo,hi=sorted((k2,i))
                                assert 0<hi-lo<=T and not any(post[lo+1:hi+1])
                                C['bounded hit pair']+=1
                    if not special and not exits and following is None:
                        assert old==keep
                        assert i>r or (i==r and child==(1,0))
                        for k in range(max(1,r),T+1):
                            k2=k+int(k>=i)
                            lo,hi=sorted((k2,i))
                            assert 0<hi-lo<=T and not any(post[lo+1:hi+1])
                            C['tail pair']+=1
                            C['tail pair using T+1']+=int(hi==T+1)
    print('local token checks',sorted(C.items()))

def lifetimes():
    # Every oriented history up to seven labels: fix label 1 first on the
    # final circle, then restrict the circular order to each earlier row.
    # Good-row flags below are arbitrary; no greedy behavior is assumed.
    C=Counter()
    n=7
    for tail in permutations(range(2,n+1)):
        circle=(1,)+tail
        dist={}
        for m in range(2,n+1):
            word=[x for x in circle if x<=m]
            for i,x in enumerate(word):
                for j,y in enumerate(word):
                    dist[m,x,y]=(j-i)%m
                    if m>max(2,x,y):
                        assert dist[m,x,y]>=dist[m-1,x,y]
        for M in (2,3,4):
            active={1:{}}
            for m in range(2,n+1):
                A={}
                for a,b in permutations(range(1,m+1),2):
                    if dist[m,a,b]+abs(a-b)<=M:
                        A.setdefault(max(a,b),[]).append((a,b))
                assert set(A)-set(active[m-1])<={m}
                active[m]=A
            for flags in product((0,1),repeat=n-1):
                G=[i for i,on in enumerate(flags,2) if on]
                if not G:
                    continue
                lives={}
                for x in range(2,n+1):
                    times=[t for t in G if x in active[t]]
                    if times:
                        lives[x]=(times[0],times[-1])
                C['good subsets']+=1
                for t in range(G[0],G[-1]+1):
                    last=max(g for g in G if g<=t)
                    assert {x for x,(s,e) in lives.items() if s<=t<=e}<=set(active[last])
                    if t not in G:
                        C['interior bad rows']+=1
                for x,(s,e) in lives.items():
                    for m in G:
                        if not s+2<=m<=e:
                            continue
                        for a,b in active[m][x]:
                            for z in (m-1,m):
                                if min(dist[m,a,z],dist[m,z,a],dist[m,b,z],dist[m,z,b])<=1:
                                    assert s<z<=m and x<z
                                    assert min(dist[z,x,z],dist[z,z,x])<=1+M
                                    C['recent-neighbor charges']+=1
                    for H in (2,3,4):
                        if e-s+1>=H:
                            C['long']+=1
                            continue
                        if s==G[0] or e==G[-1]:
                            C['boundary']+=1
                            continue
                        u,w=G[G.index(s)-1],G[G.index(e)+1]
                        if s-u>=H or w-e>=H:
                            C['drought']+=1
                            continue
                        assert u<x<=s and x not in active[w]
                        a,b=active[s][x][0]
                        l=dist[x,a,b]
                        t=next(t for t in range(x+1,w+1) if dist[t,a,b]>l)
                        assert t-x<=3*H
                        for j,k in ((a,t),(t,b)):
                            assert 1<=dist[t,j,k]<=l
                            if dist[n,j,k]<=H:
                                assert dist[n,j,k]+abs(j-k)<=M+4*H
                                y=min(j,k)
                                assert max(j,k)==t and y<=x<=y+M
                        C['fast']+=1
    print('all seven-label histories',sorted(C.items()))


if __name__=='__main__':
    budget()
    prefix()
    global_test()
    slots()
    lifetimes()
