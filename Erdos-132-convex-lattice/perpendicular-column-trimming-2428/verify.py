"""Independent finite diagnostics for the capped-column transfer."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product


def exponents():
    # The (a,delta) domain has triangular closure. Each difference tested
    # here is affine; checking all three vertices suffices.
    for a, d in ((F(7,10), F(0)), (F(13,16), F(0)), (F(13,16), F(9,16))):
        b = 5*a - F(7,2) - d
        eta = d/132
        ell = d/42
        assert 0 <= b <= F(9,16) and eta < F(2,11)
        powers = ((2*b - 10*a + 7)/11 + 2*eta, (b-2*a+1)/3,
                  b-1, 1-2*a)
        assert powers[0] == -d/6
        assert powers[1] <= -F(1,48)-d/3
        assert powers[2] <= -F(7,16)-d
        assert max(powers) <= -d/6
        assert a-2*ell > 0 and 1-d/6+6*ell == 1-ell and d/12>=ell
    for s in (F(0), F(1,16)):
        a, d = F(3,4)+s, 6*s
        assert 5*a - F(7,2) - d == F(1,4)-s and d/42==s/7
    for u in (F(0), F(1,80)):
        a, d = F(4,5)+u, 4*u
        b = 5*a - F(7,2)-d
        assert a<=F(13,16) and b==F(1,2)+u
        assert 2-2*b==1-2*u<=1-d/42
    print("uniform exponent and corollary comparisons OK")


def rowsets(S):
    rows = defaultdict(set)
    for x,y in S:
        rows[y].add(x)
    return rows


def squared(S):
    return {(x-y)**2+(a-b)**2 for (x,a),(y,b) in product(S,repeat=2)}


def trimmed_comparison(S, P, tau, tally):
    rows = rowsets(S)
    base = min(rows, key=lambda y:(-len(rows[y]),y))
    X = rows[base]
    m = len(X)
    n = len(S)
    L = 2
    P_rows = rowsets(P)
    B = {(x,y-base) for x,y in P if L*len(P_rows[y])<m}
    if base not in P_rows:
        tally["original row removed"] += 1
    if len(B)==len(P):
        tally["no retained heavy row"] += 1
    M = Counter()
    gaps = Counter()
    for x, (y,g) in product(X,B):
        d = (x-y)**2+g*g
        M[d] += 1
        gaps[d,g*g] += 1
    same = sum(v*v for v in gaps.values())
    assert same*L <= 4*m*m*len(B)
    Q = sum(v*v for v in M.values())
    assert Q>=same and (m*len(B))**2<=Q*len(M)
    if 0 in M:
        tally["zero distance counted"] += 1
    tally["unequal-height comparisons"] += Q-same
    if m<L*L or len(B)==len(P):
        return
    u = F(m,L)
    levels = []
    choices = {}
    while u<=max(map(len,P_rows.values())):
        heights = sorted(y for y in P_rows if len(P_rows[y])>=u)
        for y in heights:
            choices[y-heights[0]] = len(levels)
        levels.append((u, heights[0], int(u/L)))
        u *= F(L+1,L)
    hh = sorted((len(v) for v in P_rows.values() if L*len(v)>=m),reverse=True)
    G = sorted(choices,key=lambda g:(-choices[g],g))[:len(hh)]
    assert len(G)==len(hh)
    assert all(levels[choices[g]][0]*(L+1)>=w*L for g,w in zip(G,hh))
    assert sum(F(1,s) for u,a,s in levels)<=F(4*L**3,m)
    Z = {}
    support = set()
    for g in G:
        u,a,s = levels[choices[g]]
        assert s>=1 and 2*s*L>=u
        C = Counter((x-y)**2 + g*g
                    for x,y in product(P_rows[a],P_rows[a+g]))
        assert sum(min(v,2*s) for v in C.values())>=s*(len(P_rows[a])+len(P_rows[a+g])-s)
        Z[g] = {d:F(v,2*s) for d,v in C.items()}
        support.update(C)
    assert support<=squared(S)
    mass = sum(min(v,1) for c in Z.values() for v in c.values())
    assert 2*(L+1)*mass >= (2*L-1)*(len(P)-len(B))
    cross = F(0)
    for g,h in combinations(sorted(G),2):
        j,k = choices[g],choices[h]
        a,b = levels[j][1],levels[k][1]
        target = {(x,y-u) for x,y in P for u in (a,b)}
        assert len(target)<=2*n and max(Counter(x for x,y in target).values())<=2*tau
        assert all((x,g) in target for x in P_rows[a+g])
        assert all((x,h) in target for x in P_rows[b+h])
        cross += sum(v*Z[h].get(d,0) for d,v in Z[g].items())
        tally["trimmed translated gap pairs"] += 1
    assert len(support)>=mass-cross
    tally["trimmed star selections"] += 1


def trim():
    # All subsets of a 4-column 3-row grid, and all choices of which
    # points to retain subject to capacity one or two per column.
    tally=Counter()
    for tau in (1,2):
        options=[]
        for mask in range(8):
            ys = [y for y in range(3) if mask>>y&1]
            for keep in combinations(ys,min(tau,len(ys))):
                options.append((ys,keep))
        for cols in product(options,repeat=4):
            S={(x,y) for x,(ys,_) in enumerate(cols) for y in ys}
            if not S: continue
            P={(x,y) for x,(_,ys) in enumerate(cols) for y in ys}
            assert len(P)==sum(min(len(ys),tau) for ys,_ in cols)
            assert len(S)-len(P)==sum(max(0,len(ys)-tau) for ys,_ in cols)
            trimmed_comparison(S, P, tau, tally)
            tally["column selections"] += 1
    assert tally["original row removed"] and tally["trimmed translated gap pairs"]
    print("retained-target checks:", sorted(tally.items()))


def directions():
    grid=list(product(range(4),range(3)))
    examples=intersections=0
    for mask in range(1,1<<len(grid)):
        S={v for j,v in enumerate(grid) if mask>>j&1}
        for tau in (1,2,3):
            H=[]
            sizes=[]
            clipped=[]
            for f in (lambda x,y:x, lambda x,y:y, lambda x,y:x-y):
                cols=Counter(f(x,y) for x,y in S)
                tall={x for x,v in cols.items() if v>tau}
                sizes.append(len(tall))
                H.append({p for p in S if f(*p) in tall})
                clipped.append(sum(min(v,tau) for v in cols.values()))
                assert len(H[-1])==len(S)-clipped[-1]+tau*len(tall)
                assert len(tall)*(tau+1)<=len(S)
            overlap=0
            for i,j in combinations(range(3),2):
                common=len(H[i]&H[j])
                assert common<=sizes[i]*sizes[j]
                overlap+=common
            assert 3*len(S)-sum(clipped)<=sum(map(len,H))<=len(S)+overlap
            intersections+=overlap
            examples+=1
    print("three-direction configurations, counted intersections:",examples,intersections)


if __name__=="__main__":
    assert __debug__, "enable assertions"
    exponents()
    trim()
    directions()
