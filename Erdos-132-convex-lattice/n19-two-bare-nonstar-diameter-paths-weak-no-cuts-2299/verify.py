"""Unpruned paths: actual high blocks, candidate d pairs, simultaneous exclusions.
The row and controller filters adapt 2242 section 3. Run Python 3 with assertions.
"""
from itertools import combinations
from math import comb
assert __debug__
from collections import Counter
def e(a,b):return (a,b) if a<b else (b,a)
def choices(n,k):
    if k==1:
        yield (n,)
    else:
        for x in range(n+1):
            for tail in choices(n-x,k-1):
                yield (x,)+tail
def nb(A,j):return {x for x in V if e(j,x) in A}
def plus(j,k=1):return (j+k)%N
def after(j):return e(j,plus(j))
def before(j):return e(j,plus(j,-1))


def longpath(t,start,offset=0):
    L=[[offset+start,offset+1-start]]
    for k in range(t-1):
        W=L[-1].copy();W[(start+k)%2]=k+2+offset;L.append(W)
    return L
def path(t,r,start):
    global V,G,D,O,N,windows
    L=longpath(t,start)
    S=longpath(r,0,t+1)
    R=L+S
    Z=[v[h] for h in range(2) for i,v in enumerate(R) if not i or v[h]!=R[i-1][h]]
    N=len(Z);V=range(N)
    def edge(x,y):return e(Z.index(x),Z.index(y))
    D={edge(*v) for v in R}
    marks={edge(i,i+3) for i in [*range(t-2),*range(t+1,t+r-1)]}
    ctrl={}
    for H,T in [(L[-1],S[0]),(S[-1],L[0][::-1])]:
        for j in range(2):
            marks.add(edge(H[j],T[1-j]))
            ctrl[edge(H[j],T[j])]=set(edge(H[1-j],T[1-j]))
    G={after(j) for j in V}
    O=set(ctrl)
    assert len(O)==4 and not G&(marks|D) and len(marks)==N-2
    windows=[]
    for seq in (range(t+1),range(t+1,t+r+2)):
        for k in range(len(seq)-5):
            windows.append([Z.index(v) for v in seq[k:k+6]])
    for J in combinations(sorted(O),3):
        yield set(J),marks,ctrl.copy(),0
    for m in sorted(marks):yield O,marks-{m},ctrl.copy(),0
    for i in (0,1):
        if 19>=N+i+4:yield O,marks,ctrl.copy(),i
def weak(J,marks,ctrl,i,t,r,start):
    high0=D|marks
    for g in G:
        a,b=g
        if g not in O:
            ctrl[g]=nb(D,a)&nb(D,b)
            assert len(ctrl[g])==1
        else:
            c,d=sorted(ctrl[g])
            assert e(c,d) in O and ctrl[e(c,d)]=={a,b}
            assert any(e(v,w) in marks for v in g for w in (c,d))
            assert sum(e(v,w) in D for v in g for w in (c,d))==2
    flank={};left={};right={}
    for a in V:
        h=nb(high0,a)
        Z=[t for t in range(1,N) if plus(a,t) in h]
        assert Z==list(range(min(Z),max(Z)+1)) and 1<min(Z)<=max(Z)<N-1
        flank[a]={plus(a,min(Z)-1),plus(a,max(Z)+1)}
        left[a]=list(nb(marks,a)&nb(D,plus(a,-1)))
        right[a]=list(nb(marks,a)&nb(D,plus(a)))
        assert len(left[a])<=1 and len(right[a])<=1
        assert sorted(left[a]+right[a])==sorted(nb(marks,a))
    base=[(a,b) for a,b in combinations(V,2) if a in flank[b] and b in flank[a]]
    tally=Counter()
    highsets=[nb(high0,a) for a in V]
    single=[set().union(*(ctrl[g] for g in (before(a),after(a)) if g not in J)) for a in V]
    for ns in choices(19-N-len(J)-i,N):
        near=[s.copy() for s in highsets]
        slots=[[] for a in V];jj={};control={};candidates=list(base)
        for a in V:
            for _ in range(ns[a]):
                x=len(near);slots[a].append(x);near.append({a});near[a].add(x)
                control[x]=single[a]
                candidates.extend([(plus(a,-1),x),(plus(a),x)])
            if after(a) in J:
                x=len(near);jj[after(a)]=x;near.append(set(after(a)))
                for v in after(a):near[v].add(x)
                control[x]=ctrl[after(a)]
                candidates.extend([(plus(a,-1),x),(plus(a,2),x)])
        assert len(near)==19-i
        for x,y in combinations(range(N,len(near)),2):
            if near[x]&control[y] and near[y]&control[x]:
                candidates.append((x,y))
        tests=[[] for _ in near]
        for a in V:
            row=left[a]+([jj[before(a)]] if before(a) in J else [])+slots[a]+([jj[after(a)]] if after(a) in J else [])+right[a]
            for k,x in enumerate(row):
                tests[x].append((a,set(row[:k]),set(row[k+1:])))
        def allowed(x,y):
            for a,L,R in tests[x]:
                if (y==plus(a) or L-near[y]) and (y==plus(a,-1) or R-near[y]):return False
            return True
        C={(x,y) for x,y in candidates if allowed(x,y) and allowed(y,x)}

        cost=len(C)+2*i
        tally['all']+=1
        if cost>=20:
            assert cost<=21
            tally[cost]+=1
            conf=[]
            for a,b in sorted(O):
                if e(a,b) not in J or tuple(sorted(ctrl[e(a,b)])) not in J:continue
                if not all(e(v,w) in high0 for v in (a,b) for w in ctrl[e(a,b)]):continue
                for w,n in [(a,b),(b,a)]:
                    for x in slots[w]:
                        if e(n,x) not in C:continue
                        for y in range(N,19-i):
                            if near[y] & (ctrl[e(w,n)]|{w}):continue
                            if e(x,y) in C:
                                conf.append({e(x,y),e(n,x)})
            def can(c,k):
                if not c:return True
                if not k:return False
                return any(can([q for q in c if x not in q],k-1) for x in c[0])
            if not can(conf,cost-20):
                tally['radial']+=1
                continue
            assert (t,r,cost)==(6,3,20)
            # Two adjacent singles supported at C,D' in the six-vertex window.
            def window():
                for v,w,x,y,z,u in windows:
                    if not {e(v,y),e(w,z),e(x,u)}<=marks:continue
                    for h in slots[x]:
                        for l in slots[y]:
                            q={e(h,l),e(h,v),e(h,z),e(l,w),e(l,u)}
                            if q<=C:return (v,w,x,y,z,u,h,l)
                return None
            witness=window()
            assert witness is not None
            tally['flanks']+=1
            print("gate",start,"active candidates",sorted((v,b) for v,b in C if b<N),"singles",ns,"window",witness,flush=True)
    assert tally['all']==comb(18-i-len(J),N-1)
    return tally

from fractions import Fraction as F
assert F(1732,1000)**2<3 and F(578,1000)**2>F(1,3)
def coslo(q):return 1-q*q/2+q**4/24-q**6/720
T=F(28,25)
assert coslo(F(328,1000))>(1+1/T)/2
assert coslo(F(465,1000))>1/T
assert 4*F(793,1000)>F(22,7)
assert 2*(1-T*F(578,1000))>F(4,5)**2
assert F(1,2)+(T*T-1)*F(578,1000)/F(8,5)<F(3,5)
assert F(578,1000)-1/(T+1)<F(107,1000)
assert F(107,1000)/(2*F(4,5)**2)<F(84,1000)<1/(2*(T+1))
keys=['all',20,21,'radial','flanks']
print("t r",*keys)
total=Counter()
for t in range(4,12):
    for r in range(3,min(t+1,15-t)):
        c=Counter()
        for start in range(2):
            for J,M,ctrl,i in path(t,r,start):
                if N+i+len(J)>19:continue
                c.update(weak(J,M,ctrl,i,t,r,start))
        assert c['radial']+c['flanks']==c[20]+c[21]
        print(t,r,*(c[k] for k in keys),flush=True)
        total.update(c)
print("total",*(total[k] for k in keys))
