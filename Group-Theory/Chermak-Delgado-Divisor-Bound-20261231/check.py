"""Finite falsification tests for the divisor and multiplicity arguments.
Python 3.10+ with assertions enabled. No third-party packages.
"""
from collections import Counter
from itertools import permutations, product
from math import prod

def factor(n):
    out = {}
    p = 2
    while n > 1:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    return out

def tau(n):
    return prod(a+1 for a in factor(n).values())

def table(elements, op):
    xs = list(elements)
    d = {x:i for i,x in enumerate(xs)}
    return tuple(tuple(d[op(x,y)] for y in xs) for x in xs)

def meta(m,n,r,s):
    # Normal form a^i b^j, b a b^-1 = a^r, b^n = a^s.
    assert pow(r,n,m)==1 and (r-1)*s % m==0
    def op(u,v):
        i,j=u
        k,l=v
        carry,jj=divmod(j+l,n)
        return (i+pow(r,j,m)*k+carry*s)%m,jj
    return table(product(range(m),range(n)),op)

def cyclic(n):
    return table(range(n),lambda x,y:(x+y)%n)

def semi(a,b,act=lambda j,x:x):
    return table(product(range(len(a)),range(len(b))),
                 lambda u,v:(a[u[0]][act(u[1],v[0])],b[u[1]][v[1]]))

def sym(n,alt=False):
    return table((x for x in permutations(range(n)) if not alt or
                  sum(x[i]>x[j] for i in range(n) for j in range(i+1,n))%2==0),
                 lambda x,y:tuple(x[i] for i in y))

def central(a,b,za,zb):
    def rep(i,j):
        return min((i,j),(a[i][za],b[j][zb]))
    return table(sorted({rep(i,j) for i in range(len(a)) for j in range(len(b))}),
                 lambda u,v:rep(a[u[0]][v[0]],b[u[1]][v[1]]))

def named():
    q=meta(4,2,3,2)
    d=meta(4,2,3,0)
    yield 'S3',sym(3)
    yield 'C3 : C32',meta(3,32,2,0)
    yield 'Q8',q
    yield 'D8',d
    yield 'Q16',meta(8,2,7,4)
    yield 'SD16',meta(8,2,3,0)
    yield 'Q8 x C3',semi(q,cyclic(3))
    yield 'Q8 * Q8',central(q,q,4,4)
    yield 'Q8 * D8',central(q,d,4,4)
    yield 'Q8 * C4',central(q,cyclic(4),4,2)
    yield 'S4',sym(4)
    yield 'S5',sym(5)
    yield 'A5',sym(5,True)
    yield 'A4 x S3',semi(sym(4,True),sym(3))
    yield 'Q8 x S3',semi(q,sym(3))
    yield 'S3 x S3',semi(sym(3),sym(3))
    # In the normal form for Q8, i=2, j=1 and ij=3.
    rotate=(0,3,1,2,4,7,5,6)
    def rot(h,x):
        for _ in range(h): x=rotate[x]
        return x
    yield 'Q8 : C3',semi(q,cyclic(3),rot)
    # The 3-action on C9 fixes C3. On Q8 it cycles the three order-four groups.
    def combined(h,x):
        i,j=divmod(x,9)
        return 9*rot(h,i)+(pow(4,h,9)*j)%9
    yield '(Q8 x C9) : C3',semi(semi(q,cyclic(9)),cyclic(3),combined)
    yield 'Q8 x (C7 : C3)',semi(q,meta(7,3,2,0))
    # Automorphism i <-> j, ij -> -ij.
    swap=(0,2,1,7,4,6,5,3)
    def flip(h,x):
        i,j=divmod(x,3)
        return x if not h else 3*swap[i]+(-j)%3
    yield '(Q8 x C3) : C2',semi(semi(q,cyclic(3)),cyclic(2),flip)
    # Natural action of S3 = GL(2,2) on two copies of the two-dimensional module.
    e=table(range(16),lambda a,b:a^b)
    perm=list(permutations(range(3)))
    def diagonal(h,x):
        def image(z): return perm[h][z-1]+1 if z else 0
        return image(x//4)*4+image(x%4)
    yield 'C2^4 : S3',semi(e,sym(3),diagonal)
    yield 'C8 x C8',semi(cyclic(8),cyclic(8))
    yield 'inversion t=4',meta(16,8,15,8)
    yield 'C9 : C9',meta(9,9,4,0)
    yield 'C25 : C5',meta(25,5,6,0)

def inspect(t,name,stats,show=False):
    n=len(t)
    G=frozenset(range(n))
    one=frozenset([0])
    assert list(t[0])==list(range(n)) and all(t[i][0]==i and set(t[i])==G for i in G)
    for x in G:
        for y in G:
            assert t[t[x][y]]==tuple(t[x][z] for z in t[y])
    inverse=[row.index(0) for row in t]
    def mult(A,B):
        return frozenset(t[x][y] for x in A for y in B)
    def span(A):
        while True:
            B=mult(A,A)
            if A==B: return A
            A=B
    cyclics={span(one|{x}) for x in G}
    # Join by set products. In a finite group a product of the expected
    # size that is closed under multiplication is already a subgroup.
    subs=set([one])
    frontier=[one]
    while frontier:
        H=frontier.pop()
        if H==G: continue
        for K in cyclics:
            if K<=H: continue
            A=mult(H,K)
            if A in subs: continue
            if any(t[y][x] not in A for y in K for x in H):
                A=span(A)
            if A not in subs:
                subs.add(A)
                frontier.append(A)
    assert cyclics<=subs and G in subs
    comm=[frozenset(y for y in G if t[x][y]==t[y][x]) for x in G]
    def C(A):
        return frozenset.intersection(*(comm[x] for x in A))
    measures={A:len(A)*len(C(A)) for A in subs}
    best=max(measures.values())
    cd={A for A,m in measures.items() if m==best}
    om=subs-cd
    f=factor(n)
    q8=n==8 and len([A for A in subs if len(A)==2])==1 and G not in cyclics
    assert q8 or len(om)>=sum(f.values()),name
    assert q8 or len(om)>=tau(n)-1,name
    def normal(A,H):
        return all(t[t[inverse[x]][y]][x] in A for x in H-A for y in A)
    def nil(A):
        for p,a in factor(len(A)).items():
            if sum(1 for H in subs if len(H)==p**a and H<=A)!=1: return False
        return True
    nils={A for A in subs if nil(A)}
    if G not in nils:
        assert len(om & nils)>=tau(n),name
        assert len(om)>=tau(n)+1,name
        if G in cd: assert len(om & nils)>=tau(n)+2,name
        # In the equality family the Sylow 3-subgroup is normal of order 3,
        # and a cyclic Sylow 2-subgroup acts on it by inversion.
        sharp=(set(f)=={2,3} and f[3]==1
               and sum(len(H)==3 for H in subs)==1
               and any(len(H)==2**f[2] for H in cyclics))
        assert sharp==(len(om & nils)==tau(n))==(len(om)==tau(n)+1),name
        if len(om & nils)==tau(n): stats['nilpotent bound attained']+=1
        if len(om)==tau(n)+1: stats['total bound attained']+=1
        stats['nonnilpotent']+=1
    top=frozenset.union(*(cd & nils)) if cd & nils else one
    assert top in nils and normal(top,G)
    assert not (cd & nils) or top in cd
    stats['tables']+=1
    stats['subgroups']+=len(subs)
    if show:
        print(f'{name:20} {n:4} {len(subs):5} {len(cd):4} {len(om):5} {len(om & nils):4} {tau(n):4} {len(top):4}')
    syl={p:[P for P in subs if len(P)==p**a] for p,a in f.items()}
    for p,Ps in syl.items():
        for P in Ps:
            inside=[X for X in subs if X<=P]
            good=[X for X in inside if X!=one and X in cyclics and X in cd]
            if sum(X in om for X in inside)<f[p]:
                assert p==2 and len(P)==8 and P in cd and P not in cyclics
                assert sum(len(H)==2 for H in inside)==1
            for X in good:
                if len(X)!=max(map(len,good)) or (p==2 and len(X)==4): continue
                for H in inside:
                    if not X<=H or H in cyclics: continue
                    for J in inside:
                        if len(J)*p==len(H) and X<=J<H:
                            stats['Q3 chain steps']+=1
                            assert sum(U<=H and not U<=J for U in om)>=2
    # Independently form the iterated Frattini subgroups as intersections
    # of maximal subgroups. Test all cyclic products, including unequal orders.
    for K in subs-cyclics:
        ff=factor(len(K))
        if len(ff)!=1: continue
        p=next(iter(ff))
        fac=[U for U in cyclics if U<K]
        pairs=[(U,V) for i,U in enumerate(fac) for V in fac[:i]
               if len(U)*len(V)==len(K)*len(U&V)]
        if not pairs: continue
        stats['bicyclic products']+=len(pairs)
        D=[K]
        while D[-1]!=one:
            H=D[-1]
            D.append(frozenset.intersection(*(U for U in subs if U<H and len(U)*p==len(H))))
        D.append(one)
        def power(x):
            z=0
            for _ in range(p): z=t[z][x]
            return z
        for U,V in pairs:
            for H in D[1:]:
                U=frozenset(map(power,U))
                V=frozenset(map(power,V))
                assert mult(U,V)==H
        for i in range(1,len(D)-2):
            stats['power layers']+=1
            for x in D[i]:
                for y in K:
                    commutator=t[inverse[t[y][x]]][t[x][y]]
                    assert commutator in D[i+1]
                    if y in D[1]: assert commutator in D[i+2]
                    if y in D[i]:
                        assert t[inverse[power(t[x][y])]][t[power(x)][power(y)]] in D[i+2]
    for T in nils:
        if not normal(T,G): continue
        stats['normal nilpotent choices']+=1
        tsize=len(T)
        target=tau(n)-tau(tsize)
        outside={U for U in nils if not U<=T}
        co=sum(U in cyclics for U in outside)
        assert co>=target+(G not in nils),(name,'relative')
        # Quotient cyclic objects are identified with their full preimages.
        images={mult(T,U) for U in cyclics if not U<=T}
        W=0
        for H in images:
            support=set(factor(len(H)//tsize))
            w=prod(b+1 for p,b in factor(tsize).items() if p not in support)
            W+=w
            assert sum(U in cyclics and mult(T,U)==H for U in outside)>=w
        assert target<=W<=co
        if T!=G and G not in images: assert target<W
        bonus=0
        for p,a in f.items():
            b=factor(tsize).get(p,0)
            if a==b: continue
            N=next(H for H in subs if H<=T and len(H)==p**b)
            R=next(H for H in subs if H<=T and len(H)*len(N)==tsize)
            P=syl[p][0]
            pk={U for U in subs if U<=P and not U<=N}
            pureimages={mult(T,U) for U in pk if U in cyclics}
            u=len(pk)-len(pureimages)
            bonus+=u*tau(len(R))
            if N not in cyclics:
                stats['noncyclic overlap']+=1
                is_q8=(p==2 and b==3 and sum(len(V)==2 and V<=N for V in subs)==1)
                assert u>=a-b+1+is_q8
                for Y in subs:
                    if not Y<=R: continue
                    stats['slices']+=1
                    bad=sum(mult(X,Y) in om for X in subs if X<=N)
                    fav={X for X in subs if X<=N and mult(X,Y) in cd}
                    if fav:
                        stats['nonempty good families']+=1
                        assert len(fav)==1 or one not in fav
                        for X in fav:
                            assert all(mult(X,V) in fav and X&V in fav for V in fav)
                            assert all(len(V)*len(C(V)&X)<=len(X)*len(C(X)&X)
                                       for V in subs if V<=X)
                    assert bad>=(1 if is_q8 else b-(a-b))
                    assert bad+u>=b+1,(name,'slice',p,b,a,bad,u)
            elif P not in cyclics:
                assert u>=max(1,b)
        assert len(outside)>=max(W,target+(G not in nils))+bonus,(name,'surplus')
        if T==top:
            assert outside<=om
            if T in cd:
                for H in cd:
                    if H<=T:
                        U=mult(H,C(T)&T)
                        assert U in cd and len(U)*len(C(U)&T)==len(T)*len(C(T)&T)
                M=frozenset.intersection(*cd)
                Z=C(T)&T
                if all(a==f[p] or any(len(U)==p**a and U<=T for U in cyclics)
                       for p,a in factor(tsize).items()):
                    stats['full noncyclic components']+=1
                    assert set(factor(len(M)))==set(factor(tsize))
                    for p in factor(len(Z)//len(M)):
                        assert syl[p][0] not in cyclics
                        stats['central losses']+=1
                    if G not in nils and G in cd:
                        assert any(P not in cyclics and not P<=T for Ps in syl.values() for P in Ps)
                        stats['nonnilpotent G maximizing in full case']+=1
            stats['maximizing cores']+=1
            if any(p in factor(n//tsize) and any(len(H)==p**b and H<=T and H not in cyclics
                   for H in subs) for p,b in factor(tsize).items()):
                stats['noncyclic overlap at top']+=1

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Run with assertions enabled')
    stats=Counter()
    print('Group                 |G|   |L| |CD| delta  nil  tau  |T|')
    for name,t in named(): inspect(t,name,stats,True)
    print('Named',dict(sorted(stats.items())))
    stats=Counter()
    for m in range(2,65):
        for n in range(2,64//m+1):
            for r in range(1,m):
                if pow(r,n,m)!=1: continue
                for s in range(m):
                    if (r-1)*s % m==0:
                        inspect(meta(m,n,r,s),(m,n,r,s),stats)
    print('Cyclic extensions through order 64',dict(sorted(stats.items())))
