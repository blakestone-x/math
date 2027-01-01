"""Finite checks for the prime-multiplicity bound. Python 3.10+, standard library."""
from itertools import product, permutations
from collections import Counter
from math import gcd

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask -= bit

def sub(u, v):
    return u & v == u

def factors(n):
    fs = Counter()
    p = 2
    while n > 1:
        while n % p == 0:
            n //= p
            fs[p] += 1
        p += 1
    return fs

def table(xs, op):
    xs = list(xs)
    ids = {x:i for i,x in enumerate(xs)}
    return [[ids[op(x,y)] for y in xs] for x in xs]

def extension(m, n, r, s):
    # Normal forms a^i b^j, b a b^-1=a^r and b^n=a^s.
    assert pow(r,n,m)==1 and (r-1)*s % m==0
    def op(x,y):
        i,j=x
        k,l=y
        carry,u=divmod(j+l,n)
        return ((i+pow(r,j,m)*k+carry*s)%m,u)
    return table(product(range(m),range(n)),op)

def direct(t,u):
    return table(product(range(len(t)),range(len(u))),
                 lambda x,y:(t[x[0]][y[0]],u[x[1]][y[1]]))

def cyclic(m):
    return table(range(m),lambda x,y:(x+y)%m)

def sl2(q):
    elements = {x for x in product(range(q),repeat=4)
                if (x[0]*x[3]-x[1]*x[2])%q==1}
    e=(1,0,0,1)
    def op(x,y):
        a,b,c,d=x
        f,g,h,i=y
        return tuple(k%q for k in [a*f+b*h,a*g+b*i,c*f+d*h,c*g+d*i])
    return table([e]+sorted(elements-{e}),op)

def central_product(t,u,z1,z2):
    def rep(a,b):
        return min((a,b),(t[a][z1],u[b][z2]))
    elements = sorted({rep(i,j) for i in range(len(t)) for j in range(len(u))})
    return table(elements,lambda x,y:rep(t[x[0]][y[0]],u[x[1]][y[1]]))

def check(t,label,counters,printrow=False):
    n=len(t)
    allmask=(1<<n)-1
    assert t[0]==list(range(n))
    assert all(row[0]==i and sorted(row)==t[0] for i,row in enumerate(t))
    # Product tables come from group constructions. Also test associativity.
    for x in range(n):
        for y in range(n):
            a,b,c=t[t[x][y]],t[x],t[y]
            assert all(a[i]==b[c[i]] for i in range(n))
    def closure(gens):
        q=[0]
        mask=1
        for x in q:
            for y in gens:
                z=t[x][y]
                if not (mask>>z)&1:
                    q.append(z)
                    mask |= 1<<z
        return mask
    cycs = {closure([x]): x for x in range(n)}
    gens = {1:()}
    queue = [1]
    for u in queue:
        todo=allmask ^ u
        while todo:
            x=(todo & -todo).bit_length()-1
            todo &= ~sum(1<<t[y][x] for y in bits(u))
            new=gens[u]+(x,)
            v=closure(new)
            if v not in gens:
                gens[v]=new
                queue.append(v)
    assert cycs.keys() <= gens.keys()
    cent=[sum(1<<j for j in range(n) if t[i][j]==t[j][i]) for i in range(n)]
    def C(u):
        m=allmask
        for x in gens[u]:
            m &= cent[x]
        return m
    measures={u:u.bit_count()*C(u).bit_count() for u in queue}
    best=max(measures.values())
    cd={u for u in queue if measures[u]==best}
    omitted=gens.keys()-cd
    counts=Counter(u.bit_count() for u in queue)
    q8=n==8 and counts==Counter({1:1,2:1,4:3,8:1})
    total=sum(factors(n).values())
    assert len(omitted)>=total or q8, label
    if q8:
        assert len(omitted)==1
    counters['groups']+=1
    counters['subgroups']+=len(queue)
    for p,a in factors(n).items():
        for P in queue:
            if P.bit_count()!=p**a:
                continue
            counters['Sylow subgroups']+=1
            inside=[u for u in queue if sub(u,P)]
            good=[u for u in inside if u!=1 and u in cycs and u in cd]
            local=sum(u not in cd for u in inside)
            if not good:
                assert local>=a
                continue
            c=max(u.bit_count() for u in good)
            if p==2 and c==4:
                counters['order-four cases']+=1
                T=closure([cycs[u] for u in good])
                assert T in cd
                if T.bit_count()==8 and sum(1 for u in inside if
                      u.bit_count()==2 and sub(u,T))==1:
                    counters['quaternion spans']+=1
                if local<a:
                    assert P==T and P.bit_count()==8 and local==1
                continue
            assert local>=a
            for X in good:
                if X.bit_count()!=c:
                    continue
                above=[u for u in inside if sub(X,u)]
                for H in above:
                    if H in cycs:
                        continue
                    for J in above:
                        if H.bit_count()!=p*J.bit_count() or not sub(J,H):
                            continue
                        count=sum(sub(u,H) and not sub(u,J) for u in omitted)
                        counters['two-omission tests']+=1
                        if count==2:
                            counters['tight steps']+=1
                        assert count>=2,(label,H,J,X)
    # For every pair of distinct cyclic subgroups of equal prime-power
    # order with nontrivial intersection, inspect all generator choices.
    cyclic_of={x:closure([x]) for x in range(n)}
    inv=[row.index(0) for row in t]
    def comm(x,y):
        return t[t[inv[x]][inv[y]]][t[x][y]]
    def powelt(x,e):
        a=0
        while e:
            if e%2: a=t[a][x]
            e//=2
            x=t[x][x]
        return a
    for U in cycs:
        f=factors(U.bit_count())
        if len(f)!=1:
            continue
        p,height=next(iter(f.items()))
        if height<2:
            continue
        for W in cycs:
            if W>=U or U.bit_count()!=W.bit_count() or (U&W)==1:
                continue
            K=closure([cycs[U],cycs[W]])
            if K.bit_count()*(U&W).bit_count()!=U.bit_count()*W.bit_count():
                continue
            counters['equal cyclic products']+=1
            x,y=cycs[U],cycs[W]
            D=[closure([powelt(x,p**i),powelt(y,p**i)]) for i in range(height+1)]
            for i in range(1,height):
                for g in gens[D[i]]:
                    for h in gens[K]:
                        assert D[i+1]>>comm(g,h)&1
                    for h in gens[D[1]]:
                        assert D[min(height,i+2)]>>comm(g,h)&1
            for xx in bits(U):
                if cyclic_of[xx]!=U:
                    continue
                for yy in bits(W):
                    if cyclic_of[yy]!=W:
                        continue
                    counters['generator pairs']+=1
                    if not all(cyclic_of[t[xx][powelt(yy,j)]].bit_count()==p**height
                               for j in range(1,p)):
                        continue
                    assert p==2
                    if height>=3:
                        counters['unbalanced pairs']+=1
                        assert K not in cd
                        assert (U&C(K)).bit_count()!=(W&C(K)).bit_count()
                        c=comm(xx,yy)
                        if not (D[2]>>t[inv[c]][powelt(xx,2)]&1):
                            u,v=yy,xx
                        else:
                            u,v=xx,yy
                        for i in range(1,height-1):
                            left=comm(powelt(u,2**i),v)
                            right=comm(u,powelt(v,2**i))
                            assert D[i+2]>>t[inv[left]][powelt(u,2**(i+1))]&1
                            assert D[i+2]>>right&1
                    else:
                        assert K.bit_count()==8
                        assert sum(t[i][i]==0 for i in bits(K))==2
                        counters['quaternion pairs']+=1
    if printrow:
        print(f'{label:22} {n:4} {len(queue):4} {len(cd):4} {len(omitted):4} {total:4}')
    return len(omitted)

def main():
    if not __debug__:
        raise RuntimeError('Assertions must be enabled.')
    named=Counter()
    q8=extension(4,2,3,2)
    d8=extension(4,2,3,0)
    print('Group                   |G|  |L| |CD|  del  Om')
    cases=[
        ('Q8',q8), ('D8',d8), ('Q16',extension(8,2,7,4)),
        ('Q8 x C2',direct(q8,cyclic(2))),('Q8 x C3',direct(q8,cyclic(3))),
        ('Q8 * D8',central_product(q8,d8,4,4)),
        ('Q8 * Q8',central_product(q8,q8,4,4)),
        ('Q8 * C4',central_product(q8,cyclic(4),4,2)),
        ('SL(2,3)',sl2(3)),('SL(2,5)',sl2(5)),
        ('M16',extension(8,2,5,0)),('M27',extension(9,3,4,0)),
        ('C9 semidirect C9',extension(9,9,4,0)),
        ('inversion, t=3',extension(8,4,7,4)),
        ('inversion, t=4',extension(16,8,15,8)),
        ('S4',table(permutations(range(4)),lambda a,b:tuple(a[i] for i in b)))]
    for name,t in cases:
        check(t,name,named,True)
    print('Named examples',dict(sorted(named.items())))
    # All parameters in these ranges, including isomorphic repetitions.
    # m,n are prime powers of the same prime, both nontrivial.
    for p,limit in [(2,6),(3,4),(5,3)]:
        stats=Counter()
        for a in range(1,limit):
            for b in range(1,limit-a+1):
                m,n=p**a,p**b
                for r in range(1,m):
                    if gcd(m,r)!=1 or pow(r,n,m)!=1:
                        continue
                    for s in range(m):
                        if (r-1)*s % m:
                            continue
                        check(extension(m,n,r,s),(m,n,r,s),stats)
        print('Cyclic extensions',p,limit,dict(sorted(stats.items())))

if __name__=='__main__':
    main()
