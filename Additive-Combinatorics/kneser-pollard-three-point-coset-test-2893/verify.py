"""Exact diagnostics, not a proof. Python 3.10+, standard library only."""
from itertools import product


def data(mod):
    pts = list(product(*(range(m) for m in mod)))
    n = len(pts)
    q = range(n)
    add = [[pts.index(tuple((a+b)%m for a,b,m in zip(x,y,mod)))
            for y in pts] for x in pts]
    def shift(P, x):
        return sum(1 << add[x][i] for i in members[P])
    allQ = (1 << n)-1
    members = [tuple(i for i in q if P >> i & 1) for P in range(1 << n)]
    subgroups = [K for K in range(1,allQ,2)
                 if all(shift(K,x)==K for x in members[K])]
    cosets = {shift(K,x) for K in subgroups for x in q}
    thin = [all((P & D).bit_count() <= 2 for D in cosets) for P in range(1 << n)]
    aper = [not any(shift(P,x)==P for x in range(1,n)) for P in range(1 << n)]
    cut_ok = [thin[P] and (len(members[P]) != 2 or
                           not any(P & D == P for D in cosets))
              for P in range(1 << n)]
    return n,add,members,subgroups,thin,aper,cut_ok


def binary(mod):
    n,add,S,sub,T,aper,C = data(mod)
    full = (1 << n)-1
    trials = cuts = violations = exceptional = 0
    bad_U = set()
    for u in range(1,full+1):
        a = len(S[u])
        for v in range(1,full+1):
            b = len(S[v])
            R = [0]*n
            for x,y in product(S[u],S[v]):
                R[add[x][y]] += 1
            for j in range(max(1,a+b-n),min(a,b)+1):
                trials += 1
                D = j*(a+b-j)-sum(min(j,r) for r in R)
                if D <= 0:              # every fixed test is at most D
                    continue
                violations += 1
                if T[u] or T[v]:
                    exceptional += 1
                    assert D == 1 and j not in R
                    assert not aper[sum(1<<i for i,r in enumerate(R) if r>=j)]
                    for k in (u,v):
                        if T[k]:
                            assert (len(S[k]),j) in ((2,1),(4,1),(4,3))
                for W in range(1,full):
                    if not aper[W]:
                        continue
                    cuts += 1
                    J = sum(R[i]-j for i in S[W])-(a-j)*(b-j)
                    if J <= 0:
                        continue
                    assert not (T[u] or T[v] or T[full^u] or T[full^v]
                                or C[W] or C[full^W])
                    bad_U.add(u)
    for P in range(full+1):
        assert T[P] == (not any(P & U == U for U in bad_U))
    print("binary",mod,"level tests, positive deficits, thin exceptions, cuts:",
          trials,violations,exceptional,cuts)


def weights(mod,h):
    n,add,S,_,T,aper,C = data(mod)
    full = (1 << n)-1
    def normalize(w):
        return all(w <= tuple(w[z] for z in add[i]) for i in range(1,n))
    arrays = [w for w in product(range(h+1),repeat=n) if normalize(w) and any(w)]
    def small(w):
        return T[sum(1<<i for i,z in enumerate(w) if z)] or \
               T[sum(1<<i for i,z in enumerate(w) if z<h)]
    trials = pos = 0
    for k,f in enumerate(arrays):
        for g in arrays[:k+1]:
            R = [0]*n
            for i,j in product(range(n),repeat=2):
                R[add[i][j]] += f[i]*g[j]
            Wsmall = small(f) or small(g)
            for t in range(1,min(sum(f),sum(g))+1):
                W = sum(1<<i for i,r in enumerate(R) if r >= h*t)
                if not aper[W] or not (Wsmall or C[W] or C[full^W]):
                    continue
                trials += 1
                D = sum(R[i]-h*t for i in S[W])-(sum(f)-t)*(sum(g)-t)
                if D <= 0:
                    continue
                pos += 1
                s,u = divmod(t-1,h)
                u += 1
                assert 0<u<h and u not in f+g
                ell = sum(z for z in f+g if z < u)
                rho = sum(h-z for z in f+g if z > u)
                assert ell < u and rho < h-u
                assert D <= (u-ell)*(h-u-rho)
                L = [0]*n
                for i,j in product(range(n),repeat=2):
                    if f[i]>u and g[j]>u:
                        L[add[i][j]] += 1
                assert all((L[z] > s) == bool(W >> z & 1) for z in range(n))
                assert all(h*r-rho > t if r>s else h*r+ell<t for r in L)
    print("weights",mod,h,"tests, positive:",trials,pos)


def example():
    # Q=C2^2, H=C4. XOR adds in Q.
    A = set(product(range(3),range(4)))
    B = A | {(3,0)}
    A.remove((0,0))
    R = {(i,j):0 for i in range(4) for j in range(4)}
    for (x,a),(y,b) in product(A,B):
        R[x^y,(a+b)%4] += 1
    assert {z for z,v in R.items() if v>=10} == set(product([0],range(4)))
    assert min(R.values()) >= 2
    assert 10*(len(A)+len(B)-10)-sum(min(10,v) for v in R.values()) == 1
    print("noncyclic quotient example: exact")


for groups in ((2,),(3,),(4,),(2,2),(5,),(6,),(7,),(8,),(4,2),(2,2,2),(9,),(3,3)):
    binary(groups)
for groups,h in (((4,),4),((2,2),4),((6,),2),((8,),2),((2,2,2),2)):
    weights(groups,h)
example()
