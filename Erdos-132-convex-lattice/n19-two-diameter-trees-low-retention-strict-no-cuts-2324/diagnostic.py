"""Independent reconstruction for 2324, from oriented diameter runs."""
from itertools import combinations as C, permutations as P, product
from collections import Counter
from fractions import Fraction as F

V=tuple(range(9))
def pair(a,b):return frozenset((a,b))
def path(T):return {pair(a,b) for a,b in zip(T,T[1:])}

def charge(i):
    E=list(C(range(i),2))
    return max(sum(deg)+sum(mask) for mask in product((0,1),repeat=len(E))
               for deg in product((2,3),repeat=i)
               if all(not bit or min(deg[x],deg[y])==2 for bit,(x,y) in zip(mask,E)))
cost=[charge(i) for i in range(4)]
assert cost==[0,3,6,10]
def length(sh):return 5 if sh[0]==5 else 7
def path_test(sh,k,a,b,q,support):
    if k!=1:return True
    reach=[{j for j in range(b) if abs(z-j)>=length(sh)} for z in range(b)]
    if q==a and not all(reach):return False
    return q+support<=a+sum(map(bool,reach))
def raw(sh):
    r=sum(sh)
    piv=r-4
    marks=4+sum(max(x-3,0) for x in sh)
    rows=set()
    for a in range(9,20):
        u=a-r
        for b in range(20-a):
            i=19-a-b
            for sing in range(b+1):
                j=b-sing
                if j>r or sing+2*j+marks<20:continue
                assert i<=3 and 2<=b<=10
                for ms in range(sing+1):
                    for md in range(min(piv,j)+1):
                        q=ms+md
                        if q>a:continue
                        for eps in range(u+sh.count(3)+1):
                            for edges in range(b):
                                if eps+q+edges+cost[i]>=20:
                                    rows.add((a,i,b,j,q,b-edges,eps))
    return rows

# Reading a path in order (or reversed), every internal pivot
# inserts its extra leaves between its two neighbors, in their
# opposite row. Interchange the two rows as well.
def blocks(T,r,attachment):
    blocks=set()
    for run in (T,T[::-1]):
        extras=[tuple(r+j for j,h in enumerate(attachment) if h==x) for x in run]
        for inserts in product(*(P(v) for v in extras)):
            side=[[],[]]
            for i,x in enumerate(run):
                side[i%2].append(x)
                side[1-i%2].extend(inserts[i])
            blocks.add(tuple(map(tuple,side)))
            blocks.add(tuple(map(tuple,side[::-1])))
    return blocks
def orders(T,U,r,attachment):
    E=path(T)|path(U)|{pair(r+j,h) for j,h in enumerate(attachment)}
    result=set()
    for (a,b),(c,d) in product(blocks(T,r,attachment),blocks(U,r,attachment)):
        w=a+c+b+d
        z=w.index(0)
        result.add(w[z:]+w[:z])
    return E,result
def allowed(T,U,r,attach,w,G):
    # Mark test in the original labels, not the retained order.
    def cross(e,f):
        x,y,z,t=[w.index(v) for v in (*e,*f)]
        return ((z-x)%9<(y-x)%9)!=((t-x)%9<(y-x)%9)
    def slot(e):
        for f in G:
            if not e.isdisjoint(f) or cross(e,f):continue
            a,b,c,d=[z for z in w if z in e|f]
            if pair(a,c) not in G or pair(b,d) not in G:return False
        return True
    assert all(not e.isdisjoint(f) or cross(e,f) for e,f in C(G,2))
    M={e for i,j in C(V,2) for e in [pair(i,j)] if e not in G and slot(e)}
    rings=[z for z in w if z<r]
    gaps=path(rings+rings[:1])
    assert not gaps & (M|G) and len(gaps)==r
    rows={}
    for x in w:
        s=w.index(x)
        rows[x]=[z for z in w[s+1:]+w[:s] if pair(x,z) in G]
    assert {z for row in rows.values() for z in row[1:-1]}==set(range(r,9))
    piv={x:pair(row[0],row[-1]) for x,row in rows.items() if len(row)>1}
    leaf={x for x,row in rows.items() if len(row)==1}
    possible={e for row in rows.values() for e in path(row) if e<=leaf}
    assert len(piv)==r-4 and set(piv.values())<=gaps

    # Start from an ordered triple of disjoint *actual* diameters.
    rules=set()
    for F0,F1,F2 in P(G,3):
        if len(F0|F1|F2)!=6:continue
        for B,P0,K in product(F0,F1,F2):
            F,=F0-{B};Q,=F1-{P0};O,=F2-{K}
            letters=(B,P0,K,F,Q,O)
            pos=[w.index(x) for x in letters]
            drops=sum(a>b for a,b in zip(pos,pos[1:]+pos[:1]))
            if drops not in (1,5):continue
            need=frozenset((pair(B,P0),pair(F,Q),pair(P0,K)))
            ban=frozenset((pair(B,Q),pair(P0,F))) & M
            if need<=gaps and ban:
                assert len(need)==3 and all(len(e&set(letters))==2 for e in need)
                rules.add((need,ban))
    return gaps,M,piv,possible,rules

count=Counter();final=Counter();last=Counter()
for sh in ((4,4),(6,2),(5,3),(5,2)):
    r=sum(sh); T=V[:sh[0]];U=V[sh[0]:r]
    numbers=raw(sh)
    count["raw"]+=len(numbers)
    rem=[]
    for a,i,b,j,q,k,eps in numbers:
        if not path_test(sh,k,a,b,q,min(r,j+1)):continue
        assert a==9
        rem.append((i,b,j,q,k,eps))
    count["span"]+=len(rem)
    templates=implications=0
    for attach in product(T[1:-1]+U[1:-1],repeat=9-r):
        if tuple(sorted(attach))!=attach:continue
        if sh[0]==5 and not (set(attach)&set(T)):continue
        G,words=orders(T,U,r,attach)
        for w in words:
            templates+=1
            gaps,M,piv,possible,rules=allowed(T,U,r,attach,w,G)
            implications+=len(rules)
            for i,b,j,q,k,eps in rem:
                if eps>len(possible):continue
                for choice in C(gaps,j):
                    selected=set(choice)
                    count["masks"]+=1
                    marks={e for e in M if not any(e in ban and need<=selected
                           for need,ban in rules)}
                    if len(marks)+b+j<20:continue
                    count["spokes"]+=1
                    # Enumerate actual sibling-minimum subsets and
                    # possible choices of matched doubles and singles.
                    eligible=[x for x,e in piv.items() if e in selected]
                    assignments=set()
                    for short in C(possible,eps):
                        for ns in range(b-j+1):
                            if ns>q:continue
                            for matched in C(eligible,q-ns):
                                if len({piv[x] in short for x in matched})>1:continue
                                assignments.add((ns,matched))
                    if not assignments:continue
                    count["match"]+=1
                    S=len(set().union(*selected))
                    if not path_test(sh,k,9,b,q,S):
                        last[sh,k,b,j,q,S]+=1
                        continue
                    count["finish"]+=1
                    assert k==1 and 2 not in attach and sh[0]==5
                    assert all(ns==b-j and {1,2,3}<=set(md) for ns,md in assignments)
                    final[sh,i,b,j,b-q,q,eps]+=1
    print(sh,"integer",len(numbers),"path",len(rem),"templates",templates,"rules",implications)
assert [count[s] for s in ('raw','span','masks','spokes','match','finish')]==[58,38,14540,2584,160,112]
print("counts",sorted(count.items()))
print("late rejections",sorted(last.items()))
for x in sorted(final.items()):print(x)
for b in (9,10):
    assert not [x for x in range(1,b-1) if x>=5 and b-1-x>=5]
print("no separated middle match when the flanking pair is broken")

# The sharp hinge identity after multiplying by 2 D^2,
# with p=D^2-1, v=m^2. Both sides are quadratics.
for p,v in product(range(3),repeat=2):
    assert (2+p-v)**2-4*(1+p)+v==(p-v)**2-3*v
assert (1325*10-1568*7)**2<100*159*327
assert (2*7*F(3,25))**2<3 and (2*5*F(4,25))**2<3
assert 4*(F(54,25)**2)*F(4,25)<3 and F(4,3)<F(29,25)**2
print("strict scale and hinge guards: pass")
