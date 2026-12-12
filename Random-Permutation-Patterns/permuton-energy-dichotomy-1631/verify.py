"""Finite diagnostics for the permuton energy dichotomy.

All probabilities below are rational or compared by integer arithmetic.
No module outside the Python 3.10+ standard library is used.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations
from math import comb, factorial, prod


def compositions(m):
    if not m:
        yield ()
    for i in range(2, m + 1):
        for c in compositions(m - i):
            yield (i,) + c


def anchored():
    """Test injectivity of the two-copy code, not just its numerical bound.

    Vertices 0..m-1 are the original paths. A copied unknown v is v+m;
    common fixed vertices start at 2m. Condition on the prescribed vertices'
    slots and labels before recording the code used in the proof.
    """
    trials = positive = profiles = overlapping = 0
    for m in range(2, 6):
        for comp in compositions(m):
            starts = tuple(sum(comp[:j]) for j in range(len(comp)))
            paths = [set(range(x, x + h)) for x, h in zip(starts, comp)]
            ends = {x + h - 1 for x, h in zip(starts, comp)}
            moves = {x: x + 1 for x in range(m) if x not in ends}
            role = tuple((int(x in moves), int(x not in starts)) for x in range(m))
            for r in range(1, m):
                b = m - r
                if 2*b < len(moves):
                    continue
                for aa in combinations(range(m), r):
                    A = set(aa)
                    if any(path.isdisjoint(A) for path in paths):
                        continue
                    B = set(range(m)) - A
                    for F in range(3):
                        fixed = tuple(range(2*m, 2*m+F))
                        allslots = (*range(m), *(x+m for x in sorted(B)), *fixed)
                        if len(allslots)>8:
                            continue
                        profiles += 1
                        codes = set()
                        for word in permutations(allslots):
                            trials += 1
                            code = []
                            for c in (0, 1):
                                w = [x % m if x<2*m else x for x in word
                                     if x in A or x>=2*m or x//m==c]
                                image = [moves.get(x,x) for x in w if x not in ends]
                                if image != [x for x in w if x not in starts]:
                                    break
                                code.append(tuple((role[x],x in A) for x in w if x<m))
                            if len(code)!=2:
                                continue
                            positive += 1
                            anchors = tuple((i,x) for i,x in enumerate(word) if x in A)
                            stops = [-1] + [i for i,x in anchors] + [len(word)]
                            data = []
                            for i,j in zip(stops,stops[1:]):
                                interval = word[i+1:j]
                                ix = [t for t,x in enumerate(interval) if x>=2*m]
                                if ix:
                                    assert ix[-1]-ix[0]+1==len(ix)
                                    data.append((ix[0],len(interval)-1-ix[-1]))
                                    overlapping += (ix[0]>0 and ix[-1]+1<len(interval))
                                else:
                                    data.append((len(interval),0))
                            assert sum(l+r0 for l,r0 in data)==2*b
                            colors = tuple(x//m for x in word if x<2*m and x not in A)
                            order = tuple(x for x in word if x>=2*m)
                            key = (anchors,*code,tuple(data),colors,order)
                            assert key not in codes
                            codes.add(key)
                        assert len(codes) <= (factorial(len(allslots))//factorial(F+2*b)
                                 *6**(2*m)*2**(2*b)*comb(2*m+1,2*r+1)*factorial(F))
    assert overlapping>0
    print("two-copy profiles",profiles,"orders",trials,"successful",positive,
          "intervals occupied at both ends",overlapping)


def grid(n,u):
    """Exact occupancy moments from multinomial weights vs isolation formulas.

    Entries u are integers with common margin D; cell mass is u[i,j]/(nD).
    """
    D=sum(u[0])
    assert all(sum(row)==D for row in u)
    assert all(sum(row)==D for row in zip(*u))
    cells=[(i,j) for i in range(n) for j in range(n) if u[i][j]]
    den=n*D
    R=[sum(t*t for t in row) for row in u]
    S=[sum(t*t for t in col) for col in zip(*u)]
    assert D**2<=sum(R)<=n*D**2
    assert sum(R[i]*S[j]*u[i][j] for i,j in cells)<=sum(R)*D**3
    est1=est2=0
    for i,j in cells:
        q=2*D-u[i][j]
        est1+=comb(n,2)*u[i][j]**2*(den-q)**(n-2)
        if n>=4:
            for r,s in cells:
                if i==r or j==s:
                    continue
                left=den-q-2*D+u[r][s]+u[i][s]+u[r][j]
                est2+=comb(n,2)*comb(n-2,2)*u[i][j]**2*u[r][s]**2*left**(n-4)
    mass=m1=m2=occ=0
    for data in combinations_with_replacement(cells,n):
        occ+=1
        counts=Counter(data)
        wt=factorial(n)//prod(factorial(v) for v in counts.values())
        wt*=prod(u[i][j] for i,j in data)
        isolated=sum(v==2 and all((i,j)==(r,s) or (i!=r and j!=s)
                                   for r,s in counts)
                     for (i,j),v in counts.items())
        mass+=wt
        m1+=wt*isolated
        m2+=wt*isolated*(isolated-1)
    assert (mass,m1,m2)==(den**n,est1,est2)
    return occ, Q(sum(R),D**2), Q(m1,mass), Q(m2,mass)


def grids():
    occ=profiles=0
    for n in range(2,6):
        for mode in range(4):
            u=[[(1, int(i==j), 1+2*int(i==j),
                 int((i-j)%n==1)+2*int(i+j==n-1))[mode]
                 for j in range(n)] for i in range(n)]
            size,energy,m1,m2=grid(n,u)
            profiles+=1
            occ+=size
            if n==5:
                print("grid",mode,"Q",energy,"mean",m1,"second factorial",m2)
    print("grid profiles",profiles,"occupancy vectors",occ)


def pair_count(m,h,v):
    if m<=max(h,v):
        return Q(0)
    return Q(2*(m-h)*(m-v),m*(m-1))


def cross(m,n,h):
    return sum(m<=i+h<n for i in range(m))


def blocks():
    """Two disjoint diagonal squares of sides 1/3 and 2/3 have I=2.

    Conditional on m points in the first, the host is a direct sum of
    independent uniform permutations of lengths m and n-m. Compare
    literal rank counts with the within- and cross-block formulas.
    """
    hosts=tests=0
    for n in range(2,7):
        density=total=Q(0)
        for m in range(n+1):
            prob=Q(comb(n,m)*2**(n-m),3**n)
            mult=factorial(m)*factorial(n-m)
            counts=Counter()
            D=0
            for left in permutations(range(m)):
                for right in permutations(range(m,n)):
                    pi=left+right
                    hosts+=1
                    for i,j in combinations(range(n),2):
                        counts[j-i,abs(pi[i]-pi[j])]+=1
                    types=set()
                    for k in range(n+1):
                        for X in combinations(range(n),k):
                            types.add((k,tuple(pi[i]<pi[j] for i,j in combinations(X,2))))
                    D+=len(types)
            total+=prob
            density+=prob*Q(D,mult*2**n)
            for h in range(1,n):
                for v in range(1,n):
                    rhs=pair_count(m,h,v)+pair_count(n-m,h,v)
                    if 0<m<n:
                        rhs+=Q(cross(m,n,h)*cross(m,n,v),m*(n-m))
                    assert rhs==Q(counts[h,v],mult)
                    tests+=1
        assert total==1 and 0<density<=1
        print("diagonal two-block n",n,"mean normalized count",density)
    print("two-block ordered hosts",hosts,"rank-pair comparisons",tests)


if __name__=="__main__":
    assert __debug__
    anchored()
    grids()
    blocks()
