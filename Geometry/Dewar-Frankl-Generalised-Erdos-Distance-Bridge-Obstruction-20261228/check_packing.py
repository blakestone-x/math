"""Exact finite diagnostics for grouping rotations in two-powers.md.

Products are exponentiated weighted logs. No floating-point comparisons,
external modules, or random numerical approximations are used.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import gcd, isqrt, prod
from random import Random


def least_norm():
    # The first omitted Taylor term times a geometric bound controls the tail.
    value = term = F(1)
    for k in range(1,81):
        term *= F(16,k)
        value += term
    upper = value + term*F(16,81)/(1-F(16,82))
    assert int(value)==int(upper)
    return int(value)+1


CUTOFF = least_norm()


def measure(bases, v):
    return prod(F(p)**a for p,a in zip(bases,v))


def sizes(bases, ell):
    return (prod(p**max(0,x) for p,x in zip(bases,ell)),
            prod(p**max(0,-x) for p,x in zip(bases,ell)))


def distance(bases, u,v, sign=1):
    return prod(p**abs(x-sign*y) for p,x,y in zip(bases,u,v))


def common_kernel(bases, u,v):
    return prod(p**max(0,-max(x,y)) for p,x,y in zip(bases,u,v))


@lru_cache(maxsize=None)
def eligible(q,t):
    return q>=CUTOFF and q**99<=t**100<=q**101


def grouped(bases, ell, stats, rng):
    # Arbitrary test weights. The count must work for every ordering.
    q_t = {u:sizes(bases,u) for u in ell}
    costs = {u:rng.randrange(1000000) for u in sorted(q_t)}
    todo = {u for u in q_t if eligible(*q_t[u])}
    labels = {}
    centers = []
    while todo:
        center = max(todo,key=lambda u:(costs[u],u))
        H = q_t[center][0]
        for other in centers:
            assert distance(bases,center,other)**8 > max(H,q_t[other][0])
        centers.append(center)
        cell = {u for u in todo
                if distance(bases,u,center)**8<=max(H,q_t[u][0])}
        todo -= cell
        for u in cell:
            assert distance(bases,u,center)**7<=H and costs[u]<=costs[center]
            labels[u] = center
        for u,v in combinations(sorted(cell),2):
            d = distance(bases,u,v)
            t = common_kernel(bases,u,v)
            # Check the stated fractional margins in exponentiated form.
            assert d**7<=H**2
            assert t**700>=H**493    # 99/100 - 2/7
            assert t>4*d
            stats['distinct_types_in_same_cell']+=1
        stats['cells']+=1
        stats['grouped_types']+=len(cell)
    return labels


def norm(z):
    return z[0]**2+z[1]**2


def conj(z):
    return z[0],-z[1]


def mul(z,w):
    a,b=z
    c,d=w
    return a*c-b*d,a*d+b*c


def gaussian_power(z,n):
    ans=(1,0)
    for _ in range(n):
        ans=mul(ans,z)
    return ans


def divide(z,pi):
    a,b=mul(z,conj(pi))
    p=norm(pi)
    if a%p or b%p:
        return None
    return a//p,b//p


def ord_int(n,p,k):
    j=0
    while j<k and n%p==0:
        n//=p
        j+=1
    return j


def bases_for(block):
    # A split prime is listed by a Gaussian generator and an inert prime
    # by its integer value. Every prime in these examples is odd.
    return tuple(n for pi,k in block for n in
                 ((pi*pi,) if isinstance(pi,int) else (norm(pi),)*2))


def extract(z,block):
    # The rotation is z/conj(z), with coprime Gaussian numerator and
    # denominator. Remove all split factors in this block from z.
    rest=z
    ell=[]
    for pi,k in block:
        if isinstance(pi,int):
            assert pi%4==3
            ell.append(-ord_int(z[1],pi,k))
            continue
        a=[]
        for prime in (pi,conj(pi)):
            j=0
            while (w:=divide(rest,prime)) is not None:
                rest=w
                j+=1
            a.append(j)
        assert min(a)==0
        if any(a):
            ell.extend(a)
        else:
            ell.extend([-ord_int(z[1],norm(pi),k)]*2)
    return tuple(ell),rest


def unit_class(z):
    return min(mul(z,w) for w in [(1,0),(0,1),(-1,0),(0,-1)])


def global_check(points,blocks,stats,rng):
    bases=[bases_for(block) for block in blocks]
    data={}
    for z in sorted(points):
        assert gcd(*z)==1 and norm(z)%2 and z[1]!=0
        vec=[]
        outside=z
        for block in blocks:
            u,moved=extract(z,block)
            vec.append(u)
            removed=divide(z,moved)
            assert removed is not None
            outside=divide(outside,removed)
            assert outside is not None
        q=prod(sizes(g,u)[0] for g,u in zip(bases,vec))
        T=prod(sizes(g,u)[1] for g,u in zip(bases,vec))
        assert q*norm(outside)==norm(z) and (4*z[1]**2)%T==0
        data[z]=vec,unit_class(outside)
    stats['gaussian_rotations']+=len(data)
    maps=[grouped(g,[vals[0][i] for vals in data.values()],stats,rng)
          for i,g in enumerate(bases)]
    keys=Counter()
    for z,(vec,outside) in data.items():
        tags=tuple(('cell',m[u]) if u in m else ('exact',tuple(max(0,v) for v in u))
                   for m,u in zip(maps,vec))
        keys[tags,outside]+=1
    for (tags,_),number in keys.items():
        if any(kind=='cell' for kind,_ in tags):
            assert number==1
            stats['unique_grouped_keys']+=1
        else:
            assert number<=4
            stats['ungrouped_keys']+=1

    for z,w in combinations(data,2):
        # Reduce (z/conj(z))/(w/conj(w)) directly as a Gaussian fraction.
        a,b=mul(z,conj(w))
        common=gcd(a,b)
        a,b=a//common,b//common
        assert b!=0 and (a*a+b*b)%2
        q_ratio=a*a+b*b
        vu,oz=data[z]
        vv,ow=data[w]
        T=prod(common_kernel(g,u,v) for g,u,v in zip(bases,vu,vv))
        assert (4*b*b)%T==0 and T<=4*b*b<=4*q_ratio
        stats['reduced_ratio_checks']+=1
        stats['nontrivial_common_kernels']+=T>1
        if oz==ow:
            dist=prod(distance(g,u,v) for g,u,v in zip(bases,vu,vv))
            assert q_ratio<=dist
            stats['equal_external_changes']+=1


def labels(ell,block):
    # Recover a and b from the positive parts at a split prime.
    a=[]
    for pi,_ in block:
        if isinstance(pi,int):
            a.append(0)
        else:
            j=len(a)
            i=max(0,ell[j])-max(0,ell[j+1])
            a.extend([i,-i])
    return a,[x-y for x,y in zip(a,ell)]


def pairing_checks(block,profiles,stats):
    g=bases_for(block)
    for u,v in combinations_with_replacement(sorted(set(profiles)),2):
        a,b=labels(u,block)
        c,d=labels(v,block)
        qu,tu=sizes(g,u)
        qv,tv=sizes(g,v)
        assert measure(g,a)==measure(g,c)==1
        assert measure(g,b)==F(tu,qu) and measure(g,d)==F(tv,qv)
        # Evaluate both possible local pairings. Store exp(4 * exponent).
        direct=reverse=outer=F(1)
        for base,A,B,C,D in zip(g,a,b,c,d):
            direct*=F(base)**(2*min(A+D,C+B))
            reverse*=F(base)**(2*min(A+C,D+B))
            outer*=F(base)**(2*min(-B+C-D,-D+A-B))
        sigma=F(tu*tv,qu*qv)
        dif=distance(g,u,v)
        add=distance(g,u,v,-1)
        assert direct==sigma/dif
        assert reverse==sigma/add
        assert outer==1/(sigma**2*distance(g,a,c))
        assert add**3>=qu*tu*qv*tv
        stats['three_pairing_identities']+=1
        if not (eligible(qu,tu) and eligible(qv,tv)):
            continue
        Q=max(qu,qv)
        assert reverse**10*Q<=1
        if dif**8>Q:
            assert direct**10*Q<=1
            stats['separated_E_pairs']+=1
        if Q>=min(qu,qv)**2:
            assert outer**5*Q**4<=1
            stats['separated_F_pairs']+=1


def near_types(p,r):
    pairs=[]
    powers=[r**(200*h) for h in range(1,105)]
    for j in range(10,105):
        q=p**j
        lo,hi=q**99,q**101
        for h,t in enumerate(powers,1):
            if q>=CUTOFF and lo<=t<=hi:
                pairs.append((j,h))
    return pairs[:10]+pairs[20:30]+pairs[-15:]


def build_points(blocks):
    # Choose changing factors first. Multiply by a short Gaussian integer
    # congruent to their conjugate modulo each desired inert power. The
    # resulting numerator has imaginary part divisible by those powers.
    pi,r=blocks[0][0][0],blocks[0][1][0]
    rho,t=blocks[1][0][0],blocks[1][1][0]
    left,right=near_types(norm(pi),r),near_types(norm(rho),t)
    points=set()
    for i,(j,h) in enumerate(left):
        k,s=right[(11*i)%len(right)]
        base=mul(gaussian_power(pi,j),gaussian_power(rho,k))
        m=r**h*t**s
        for off in range(2):
            made=False
            for x,y in product(range(10),repeat=2):
                extra=(base[0]%m+(x+10*off)*m,(-base[1])%m+y*m)
                z=mul(base,extra)
                if not norm(z)%2 or gcd(*z)!=1 or not z[1]:
                    continue
                if gcd(norm(extra),norm(pi)*norm(rho))!=1:
                    continue
                if gcd(z[1]//m,r*t)!=1:
                    continue
                assert z[1]%m==0
                points.update([z,conj(z)])
                made=True
                break
            assert made
    return points


def prime(n):
    return n>=2 and all(n%f for f in range(2,isqrt(n)+1))


def internal_examples():
    # All signed changes are internal. Include unit multiples, which
    # preserve the signed change but generally lose the large kernel.
    block=[(3,12)]
    rotations=set()
    for h in (8,9):
        found=0
        for x in range(2,300,2):
            z=(x,3**h)
            if not prime(norm(z)):
                continue
            block.append((z,3))
            for w in (z,conj(z)):
                rotations.update((w,mul((0,1),w)))
            found+=1
            if found==4:
                break
        assert found==4
    return rotations,[block]


def main():
    stats=Counter()
    rng=Random(275041)
    blocks=[[((2,1),120),(3,120)],[((3,2),120),(7,120)]]
    points=build_points(blocks)
    global_check(points,blocks,stats,rng)
    for block in blocks:
        pairing_checks(block,[extract(z,block)[0] for z in points],stats)
    extra,large_block=internal_examples()
    global_check(extra,large_block,stats,rng)
    pairing_checks(large_block[0],[extract(z,large_block[0])[0] for z in extra],stats)
    # An independent stress test allows both positive and negative entries
    # on different split primes and also zero on unchanged inert primes.
    mixed=[((2,1),80),((3,2),80),(7,80)]
    profiles=[]
    for _ in range(53):
        u=[]
        for j in range(2):
            v=rng.randrange(1,81)
            u.extend(rng.choice([(v,0),(0,v),(-v,-v)]))
        profiles.append(tuple(u+[-rng.randrange(81)]))
    pairing_checks(mixed,profiles,stats)
    for key in ('distinct_types_in_same_cell','equal_external_changes',
                'unique_grouped_keys','separated_E_pairs','separated_F_pairs'):
        assert stats[key]>0
    print('Integer cutoff for log norm at least 16',CUTOFF)
    for key,value in sorted(stats.items()):
        print(key,value)
    print('All exact packing and pairing checks passed.')


if __name__=='__main__':
    assert __debug__
    main()
