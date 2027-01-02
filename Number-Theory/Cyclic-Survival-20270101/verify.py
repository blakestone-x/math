"""Independent finite checks for Cyclic survival and binary mirrors. Python 3.10+.
Run python3 verify.py. No imports from the source repository.
Finite tests cannot establish priority, prove limits or certify all large records.
"""
from collections import Counter, defaultdict
from itertools import accumulate, product
from math import comb, gcd, isqrt, lcm, prod

if not __debug__:
    raise RuntimeError("Run without -O to enable assertions.")


def A(k, mods):
    """Negative product sector, binomial formula."""
    if k % 2:
        return 0
    F = min((f for f in mods if f%2), default=k+1)
    if F >= k+1:
        return 1 << (k-1)
    n = F+1
    return (1 << (k-1)) - n//2 * sum(comb(k,j) for j in range(k+1)
                                      if (k-2*j) % (2*n) == n)


def E(k, mods, repeats=1):
    return sum(comb(k-1,j) for j in range(1,k)
               if all((repeats*(k-2*j)) % f not in (1,f-1) for f in mods))


def count(k, *mods):
    """Labelled signs, excluding the all-positive word."""
    if k < 2 or not mods or min(mods)<3:
        raise ValueError("k >= 2 and at least one modulus >= 3 required")
    return E(k, mods) + A(k, mods)


def orbits(k, mods):
    total = 0
    for i in range(k):
        d = gcd(i,k)
        r = k//d
        total += E(d,mods,r) + (A(d,mods) if r%2 else 2**(d-1))
    assert total % k == 0
    return total//k


def rotate(g, i):
    return g[i:] + g[:i]


def brute_windows(k):
    for signs in product((1,-1),repeat=k):
        if -1 not in signs:
            continue
        sums = []
        for i in range(k):
            x = y = 1
            for s in rotate(signs,i):
                x *= s
                y += x
            sums.append(y)
        yield prod(signs), tuple(sums), all(signs <= rotate(signs,i) for i in range(k))


def cyclic_checks():
    assert word((1,1,2,2,2,2,2)) == 5463
    assert (1, (6,-4,6,6,6,6,6), True) in list(brute_windows(7))
    cases = 0
    for k in range(2,15):
        rows = list(brute_windows(k))
        old = sum(0 not in v for q,v,m in rows)
        assert old == (2**k-1 if k%2==0 else 2**(k-1)-1-comb(k,k//2))
        for mods in [(n,) for n in range(3,33)] + [(3,4),(3,5,7),(4,8),(5,6),(6,10,11)]:
            ok = [(q,first) for q,v,first in rows if all(x%f for f in mods for x in v)]
            n = len(ok)
            assert sum(q<0 for q,_ in ok)==A(k,mods)
            assert sum(q>0 for q,_ in ok)==E(k,mods)
            assert n == count(k,*mods)
            assert sum(first for _,first in ok) == orbits(k,mods)
            assert (n == 0) == (k%2 == 1 and (k == 3 or 4 in mods))
            dangerous = any(t%f==0 for f in mods for t in range(k-1,0,-2))
            assert (old == n) == (not dangerous)
            cases += 1
    for k in range(2,201):
        s3 = (2**(k-1)+(-1)**k)//3 - int(k%3==0) + (0 if k%2 else 2**(k//2))
        assert s3 == count(k,3)
    print("Cyclic formula, both sectors, orbits, extinction, agreement:",cases,"cases")
    for k in [3,5,7,9,11,19]:
        print("k, exact-zero, F=3,4,5, F=3 orbits:",k,count(k,k+2),
              count(k,3),count(k,4),count(k,5),orbits(k,(3,)))
    batches=0
    for base,m in [(2,0),(3,0),(2,1),(2,2),(7,0),(3,1)]:
        F=base**(2**m)+1
        for k in range(2,10):
            live = 0
            for g in product((1<<m,2<<m),repeat=k):
                if min(g)>1<<m:
                    continue
                live += all(word(rotate(g,i),base)%F for i in range(k))
            assert live==count(k,F)
            batches+=1
    print("Direct gap-sum checks:",batches)


def multiply(x,y,m):
    p,u,v=x
    q,s,t=y
    return p*q%m, (u+p*s)%m, (t+q*v)%m


def transfer(base,alphabet,m,k,accept,cyclic):
    """Two-sided transfer with sparse transitions and an optional rotation filter."""
    e=(1,0,0)
    letters=[(pow(base,g,m),1,1) for g in alphabet]
    elements={e}
    for _ in range(k):
        elements |= {multiply(u,d,m) for u in elements for d in letters}
    preimages=defaultdict(list)
    for d,v in product(set(letters),elements):
        preimages[d,multiply(d,v,m)].append(v)
    dp=Counter({(e,z):1 for z in elements if accept(z)})
    for i in range(k):
        nxt=Counter()
        for (u,v),w in dp.items():
            for d in letters:
                new_u=multiply(u,d,m)
                for new_v in preimages[d,v]:
                    if not cyclic or accept(multiply(new_v,new_u,m)):
                        nxt[new_u,new_v]+=w
        dp=nxt
    return sum(w for (u,v),w in dp.items() if v==e)


def word(g,base=2):
    return sum(base**j for j in accumulate(g,initial=0))


def transfer_checks():
    done=0
    for base,alphabet,m in [(2,(1,2,3),3),(3,(1,2),4),(2,(1,2,3),8),
                             (2,(1,2),5),(3,(1,2,3),6),(2,(1,3),7)]:
        for k in range(2,7):
            for cyclic in (True,False):
                for mirror in (False,True):
                    def predicate(z):
                        p,u,v=z
                        return bool((p+u)%m and (not mirror or (p+v)%m))
                    n=transfer(base,alphabet,m,k,predicate,cyclic)
                    total=0
                    for g in product(alphabet,repeat=k):
                        total+=all(word(rotate(g,i),base)%m and
                                   (not mirror or word(rotate(g,i)[::-1],base)%m)
                                   for i in range(k if cyclic else 1))
                    assert n==total
                    done+=1
    print("Two-sided transfer vs direct rotations:",done,"cases")


def table(n):
    t=bytearray([1])*(n+1)
    t[:2]=bytes(2)
    for d in range(2,isqrt(n)+1):
        if t[d]:
            t[d*d::d]=bytes((n-d*d)//d+1)
    return t


def sig(n,real=True):
    x=0 if n%2==0 else 1 if n%8 in (1,7) else -1
    y=(0,1,-1)[n%3]
    if real:
        y=0 if n%2==0 or n%3==0 else 1 if n%12 in (1,11) else -1
    return x,y,(0,1,-1,-1,1)[n%5]


def quartet(g):
    s=3<<sum(g)
    x,y=word(g),word(g[::-1])
    return x,y,s-x,s-y


def alive(row,pins=(3,5,7,13)):
    return all(v%p for v in row for p in pins)


def L(n,u):
    return sum(comb(n,i) for i in range(n+1) if (2*i-n-u)%5==0)


U={1:[(-2,-2),(-1,1),(1,-1),(2,2)],3:[(-2,2),(-1,0),(0,1),(1,-1)]}


def joint(h,r):
    return 2**(h-1)*sum(L(h,u)*L(h-1,v)+L(h-1,u)*L(h,v) for u,v in U[r])


def joint_checks():
    for r in U:
        d=pow(2,-r,5)
        assert U[r]==[(u,v) for u,v in product(range(-2,3),repeat=2)
                      if (1+d+d*(u+2*v))%5 in (1,2) and (1+d+u-2*v)%5 in (1,2)]
    for k in range(2,9):
        tally=Counter()
        for g in product(range(3,7),repeat=k):
            r=sum(g)%4
            if r%2==0 or not all(word(rotate(g,i))%3 for i in range(k)):
                continue
            tally[r]+=1
            if {sig(x) for x in quartet(g)}=={(1,a,b) for a,b in product([-1,1],repeat=2)}:
                tally[r,'face']+=1
        if k%2:
            assert not tally
        else:
            h=k//2
            for r in U:
                assert tally[r]==2**(3*h-1) and tally[r,'face']==joint(h,r)
    a,b,c=1,0,0
    for h in range(1,101):
        s,t=joint(h,1),joint(h,3)
        D=a*a-a*b+a*c+2*b*b-2*b*c-c*c
        assert t-s==2**h*D and (D>0)==(h<18 or h%2==1)
        assert (s>0)==(h>=3) and t>0
        if h in (1,2,3,4,5,16,17,18,19,20):
            print("h, Q1, Q3, normalized difference:",h,s,t,D)
        a,b,c=2*b,a+c,b+c
    print("Joint law vs direct gaps k=2..8, recurrence and signs through h=100")


def mod3_check():
    for a in range(2,17):
        brute=Counter(n.bit_count() for n in range(2**a+1,2**(a+1),2) if n%3==0)
        m=(a-1)//2
        T=[1]
        for _ in range(m):
            T=[sum(T[max(0,j-2):j+1]) for j in range(len(T)+2)]
        T.append(0)
        for k in range(a):
            corr=2*(-1)**k*T[k] if a%2 else (-1)**(k+1)*(T[k]-T[k-1])
            assert comb(a-1,k)+corr==3*brute[k+2]
    print("Weight / mod 3 formula through a=16")


def small_checks(primes):
    def hit(p,d,sign):
        return any((pow(2,2*b+d+(sign==-1),p)+sign*(pow(2,b,p)+1))%p==0
                   for b in range(p-1))
    plus=(3,5,7,11,13,31,41)
    minus=(3,5,7,13)
    for M,pins in [(60,plus),(12,minus)]:
        assert all(pow(2,M,p)==1 for p in pins)
        left=[d for d in range(M) if not any(hit(p,d,1 if M==60 else -1) for p in pins)]
        assert left==([37,49] if M==60 else [])
    assert all(hit(61,d,1) for d in (37,49))
    for d,sign,v in [(-743,1,61),(-23,1,59),(1,-1,13)]:
        assert next(p for p in range(3,62) if primes[p] and hit(p,d,sign))==v
    for sign in (1,-1):
        assert all(any(hit(p,r,sign) for p in (3,5) for r in (d,-d)) for d in range(4))
    for pins,denominator in [(minus,24),(plus,4800)]:
        periods = [next(j for j in range(1,p) if pow(2,j,p) == 1) for p in pins]
        assert prod(periods) == denominator*lcm(*periods)
    print("Diagonal ceilings and image fractions checked on complete periods")
    scores=Counter()
    for p in range(5,3000):
        if not primes[p]:
            continue
        H=set()
        u=1
        while u not in H:
            H.add(u)
            u=2*u%p
        blocked=[set(),set()]
        for u in H:
            for i,x in enumerate((-1-u,2*u-1)):
                if x%p and (v:=pow(x,-1,p)) in H:
                    blocked[i].update([(u,v),(v,u)])
        diff=len(blocked[0])-len(blocked[1])
        scores[(diff>0)-(diff<0)]+=1
        o=len(H)
        if o%2==0 or 2*o==p-1:
            assert diff==(2 if o%2==0 else 3)-2*(o%3==0)
    assert (scores[1],scores[0],scores[-1])==(293,110,25)
    print("Minus-family wins, ties, losses:",scores[1],scores[0],scores[-1])
    for b,c in product(range(1,90),repeat=2):
        x,y,z,t=quartet((b,c))
        if (b-c)%3:
            assert gcd(x,y)==(3 if b%2==c%2==0 else 1)
        if b!=c:
            assert (2**abs(b-c)-1)%gcd(z,t)==0
    for q,target in [(31,5),(89,4),(127,7)]:
        # Fewest tokens in a zero sum using powers of two. Repeated powers
        # can be separated by a whole period to use distinct bit positions.
        powers={pow(2,j,q) for j in range(q-1)}
        possible={0}
        for depth in range(1,target+1):
            possible={(u+v)%q for u in possible for v in powers}
            assert (0 in possible)==(depth==target)
    assert 49141==157*313 and pow(2,24570,49141)==49140
    print("Mirror gcd checks for b,c through 89. Minimum weights for 31,89,127 are 5,4,7.")


def residue_checks():
    rows={12:((3,5,7,13),(30,60,12)),20:((3,5,11,31,41),(114,174,42)),
          24:((3,5,7,13,17,241),(120,218,36)),36:((3,5,7,13,19,37,73,109),(234,460,78))}
    for M,(pins,expected) in rows.items():
        assert all(pow(2,M,p)==1 for p in pins)
        sets=[set(),set(),set()]
        for b,c in product(range(1,M+1),repeat=2):
            q=quartet((b,c))
            for s,part in zip(sets,[q[:2],q[2:],q]):
                if alive(part,pins):
                    s.add((b%M,c%M))
        assert tuple(map(len,sets))==expected
        if M==12:
            base=sets[2]
            assert [sorted(set(range(12))-{(b-c)%12 for b,c in s}) for s in sets]==[
                [2,6,10],[],[0,2,3,6,9,10]]
        if M==24:
            assert len({tuple(sorted(g)) for g in sets[2]}) == 18
            assert Counter(sum(g)%4 for g in sets[2]) == {2:12, 3:24}
            for b,c in base:
                lifts=[quartet((b+12*i,c+12*j)) for i,j in product((1,2),repeat=2)]
                assert all(alive(q,(241,)) and alive(q[:2],(17,)) for q in lifts)
                assert sum(alive(q,(17,)) for q in lifts)==3
        print("M, plus, minus, joint:",M,*expected)
    live=0
    floors=Counter()
    for g in product(range(1,13),repeat=3):
        if all(alive([quartet(rotate(g,i))[2]]) for i in range(3)):
            assert all(x%2==0 for x in g)
            live+=1
        if alive(quartet(g)):
            floors[sum(g)%12]+=1
    assert live==69 and sum(floors.values())==144 and set(range(12))-set(floors)=={7}
    print("Three gaps, minus cyclic / four mirrors:",live,sum(floors.values()))


def mirror_checks(primes):
    for real,counts in [(True,[1,4,8,8]),(False,[1,6,12,8])]:
        points={sig(n,real) for n in range(120)}
        assert [sum(x.count(0)==z for x in points) for z in (3,2,1,0)]==counts
    assert [n for n in range(120) if sig(n)==(1,1,1)]==[1,49,71,119]
    seen=defaultdict(set)
    for b,c in product(range(3,7),repeat=2):
        q=quartet((b,c))
        for family,pair in enumerate([q[:2],q[2:]]):
            if alive(pair,(3,5)):
                x,y=map(sig,pair)
                seen[(b+c)%4,family].add(tuple(u*v for u,v in zip(x,y)))
        if alive(q,(3,5)):
            assert ((b+c)%4,len(set(map(sig,q)))) in [(2,2),(3,4)]
    for r in range(4):
        for i in range(2):
            expected={(1,1 if r%2==0 else -1,1 if r==2 else -1)}
            assert seen[r,i]==(set() if r==i==0 else expected)
    v=[len(set(map(sig,quartet(g)))) for g in product(range(3,7),repeat=3)
       if alive(quartet(g),(3,5))]
    assert len(v)==13 and max(v)==3
    shifted = [2**47+2**17+1, 2**47+2**30+1, 2**49-2**17-1, 2**49-2**31-1]
    assert len(set(map(sig,shifted))) == 3
    assert sig(shifted[1]) == sig(shifted[3]) == (1,1,-1)
    print("Character products and low weights checked on all 16 and 64 classes")
    for a in range(5,17):
        for n in range(2**a+1,2**(a+1),2):
            r=int(bin(n)[2:][::-1],2)
            q=[n,r,3*2**a-n,3*2**a-r]
            x,y=[v*pow(2,-a,5)%5 for v in (n,r)]
            ok=(n%3!=0 and x in (1,2) and y in (1,2)
                and (a+((n>>1)&1)+((n>>(a-1))&1))%2==1)
            full={sig(v) for v in q+[x+60 for x in q]}==set(product([-1,1],repeat=3))
            assert full == ok
            face = {sig(v) for v in q} == {(1,b,c) for b,c in product((1,-1),repeat=2)}
            assert face == (ok and (n%8 in (1,7)) and (r%8 in (1,7)))
    print("Any-weight character criterion for all endpoint-fixed words, a=5..16")
    f=quartet((9,10))
    hits=Counter()
    for k in range(-1999,2000,2):
        for kind,sg in [('I',-1),('II',1)]:
            eight=f+tuple(n+j*60*k for n,j in zip(f,(1,1,sg,sg)))
            assert len({sig(n) for n in eight})==8
            assert sum(eight)==8*(786432+(0 if sg<0 else 30*k))
            if all(primes[n] for n in eight):
                hits[kind]+=1
    assert hits=={'I':7,'II':11}
    print("Eight-prime sets, balanced / parallel:",hits['I'],hits['II'])
    first=None
    for a in range(3,22,2):
        edges=set()
        pairs=0
        for bits in product((0,1),repeat=(a-1)//2):
            n=1+2**a+sum(2**(i if b else a-i) for i,b in enumerate(bits,1))
            r=3*2**a-n
            if n<r and primes[n] and primes[r]:
                pairs+=1
                if sig(n)[2]!=sig(r)[2]:
                    edges.add(sig(n)[:2])
        if len(edges)==4 and first is None:
            first=a
        if a in (19,21):
            assert pairs=={19:13,21:21}[a]
    assert first==19
    extra=[525913,632321,1046951,940543]
    assert all(primes[n] for n in extra) and len(set(map(sig,extra)))==4
    n=extra[0]
    r=int(bin(n)[2:][::-1],2)
    assert n.bit_count()==7 and extra==[n,r,3*2**19-n,3*2**19-r]
    g = (3,1,2,3,1,9)
    assert list(quartet(g)) == extra
    assert [word(rotate(g,i))%3 for i in range(6)] == [1,2,1,2,1,2]
    assert [sig(x) for x in extra] == [(1,1,-1),(1,-1,1),(1,1,1),(1,-1,-1)]
    print("First complete equatorial example at a=19. Weight-seven quartet verified.")
    row = [1,1]
    for n in range(2,101):
        row = [1]+[a-b for a,b in zip(row,row[1:])]+[1]
        assert sum(row) == 2
        assert sum(max(0,x) for x in row[1:-1]) == 2**(n-1)//3
        assert row[1] == n%2
    print("Difference triangle checked through row 100.")


if __name__=="__main__":
    cyclic_checks()
    transfer_checks()
    joint_checks()
    primes=table(2**22)
    mod3_check()
    small_checks(primes)
    residue_checks()
    mirror_checks(primes)
    print("All finite checks passed.")

