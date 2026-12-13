"""Finite diagnostics for translation packing. Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations

totals=Counter()
O=(0,0)


def d(u,v):
    return u[0]-v[0],u[1]-v[1]


def sq(x):
    return x[0]**2+x[1]**2


def lattice(P,g):
    m=len(P)
    assert m==len(set(P)) and m>=8*g
    D=[[sq(d(x,y)) for x in P] for y in P]
    lengths=sorted(set(sum(D,[])))
    pos={t:i for i,t in enumerate(lengths)}
    R=[[pos[x] for x in row] for row in D]
    n=max(m,len(lengths))
    for i,j,k in combinations(range(m),3):
        if min(j-i,k-j)>=g:
            assert R[i][k]>=max(R[i][j],R[j][k])
            totals["rank comparisons"]+=1
    S,L=defaultdict(dict),defaultdict(dict)
    for i,j in permutations(range(m),2):
        u=d(P[j],P[i])
        (L if abs(i-j)>=g else S)[u][i]=j
    assert O not in S and O not in L
    assert sum(map(len,S.values()))<=2*m*g
    full=Counter({u:len(I) for u,I in L.items()})
    full.update({u:len(I) for u,I in S.items()})
    for u,M in L.items():
        assert len(M)<=4*g
        for i,k in M.items():
            for j,l in M.items():
                v=d(P[j],P[i])
                assert v==d(P[l],P[k])
                if i==j:
                    assert k==l and v==O
                    totals["zero connectors"]+=1
                    continue
                assert len({i,k,j,l})==4 and v!=O
                totals["distinct long pairs"]+=1
                assert abs(i-j)<g or abs(k-l)<g
                if (j-i)*(l-k)<0:
                    totals["connector order reversed"]+=1
                if max(abs(i-j),abs(k-l))>=g:
                    totals["exactly one short connector"]+=1
                if (i<j<k<l) or (l<k<j<i):
                    totals["interlaced long endpoints"]+=1
    Es=sum(len(M)**2 for M in S.values())
    El=sum(len(M)**2 for M in L.values())
    assert El<=m*m+2*sum(len(M)*full[u] for u,M in S.items())
    assert El<=m*m+2*Es+16*m*g*g
    # Build actual test disks in the translation plane. A cut of
    # squared radius u+1/3 separates integral squared distances
    # ranked at u and the next distinct value, avoiding every tie.
    columns=[]
    groups={}
    for i in range(m):
        J=range(max(i+1-g,0),min(i+g,m))
        for k in range(m):
            if abs(k-i)<2*g:
                continue
            Ls=[R[j][k] for j in J]
            start=len(columns)
            for h in range(min(Ls),max(Ls)):
                columns.append((d(P[k],P[i]),3*lengths[h]+1))
            groups[i,k]=(start,len(columns))
    C=len(columns)
    assert C<=6*g*m*n
    totals["active columns"]+=C
    family=dict(S)
    family[O]={i:i for i in range(m)}
    words={}
    for v in family:
        buf=bytearray((C+7)//8)
        for h,(p,cut) in enumerate(columns):
            if 3*sq(d(v,p))<cut:
                buf[h//8]|=1<<(h%8)
        words[v]=int.from_bytes(buf,"little")
    for v,w in combinations(family,2):
        diff=words[v]^words[w]
        bases=set(family[v])&set(family[w])
        if not bases:
            continue
        mass=0
        counts=defaultdict(set)
        for i in bases:
            a,b=family[v][i],family[w][i]
            for k in range(m):
                if abs(i-k)<2*g:
                    continue
                assert min(abs(a-k),abs(b-k))>=g
                p,q=groups[i,k]
                hw=((diff>>p)&((1<<(q-p))-1)).bit_count()
                assert hw==abs(R[a][k]-R[b][k])
                mass+=hw
                y=d(P[a],P[k])
                assert y!=O and L[y][k]==a
                counts[R[a][k],R[b][k]].add(y)
                totals["translated rank differences"]+=1
                totals["equal ranks"]+=int(not hw)
        assert max(map(len,counts.values()))<=2
        assert mass<=diff.bit_count()<=C
        if w==O:
            t=len(bases)
            # The one-vector CS argument with its concrete window.
            good=Counter()
            for i in bases:
                for k in range(m):
                    if abs(i-k)>=2*g and abs(R[family[v][i]][k]-R[i][k])*t<=24*g*n:
                        good[d(P[i],P[k])]+=1
            z=sum(good.values())
            assert 4*z>=t*m and z*z<=len(good)*El
            assert len(good)*t<=2*n*(48*g*n+t)
            totals["single-vector energy checks"]+=1
    # Representative packing, allowing the empty alphabet.
    for den in (1,4,16,64,256,1024):
        classes={}
        for v in family:
            key=next((w for w in classes if
                      den*(words[v]^words[w]).bit_count()<=C),v)
            classes.setdefault(key,[]).append(v)
        assert len(classes)<=342*den**2
        for V in classes.values():
            for v,w in combinations(V,2):
                assert den*(words[v]^words[w]).bit_count()<=2*C
                totals["packing class pairs"]+=1
        totals["multiple classes"]+=int(len(classes)>1)
        totals["one class"]+=int(len(classes)==1)
    print("m g n columns Es El:",m,g,n,C,Es,El)


def main():
    assert __debug__
    for U in [[O], [O,(1,0)], [O,(4,-1),(-4,1)],
              [O,(1,0),(0,1),(1,1)], [O,(1,0),(-1,0),(0,1),(0,-1)]]:
        P=[]
        for h in range(1,9):
            # Unique coarse displacements, repeated microstructure.
            for x,y in (U if h%2 else U[::-1]):
                P.append((h*100+x,h*h*100+y))
        lattice(P,len(U))
    # Nonuniform connectors. Only one short side is guaranteed.
    X=[0,32,105,219,567,990,1000,1001,1004,1014,1032]
    X.extend(10**i for i in range(4,25))
    lattice([(x,0) for x in X],4)
    # The rank and rectangle assumptions do not follow from one another.
    # Equally spaced sites have monotone separated distances but the
    # two long intervals (0,4),(2,6) violate the rectangle rule for g=2.
    assert 4-0==6-2 and min(2-0,6-4)>=2
    # A reordered Sidon list has no repeated nonzero vector but fails
    # monotonicity at indices (0,1,2) for g=1.
    V=[1,8,2,4,16,32,64,128]
    assert len({x-y for x,y in permutations(V,2)})==len(V)*(len(V)-1)
    assert abs(V[2]-V[0])<abs(V[1]-V[0])
    for k in ["exactly one short connector","connector order reversed",
              "interlaced long endpoints","equal ranks","multiple classes",
              "one class","zero connectors"]:
        assert totals[k]>0
    for name in sorted(totals):
        print(name,totals[name])
    # Equal powers in the short-energy balance, then division by m^2
    # and taking a cube root. Coordinates refer to m, g, n.
    R=[F(1,4),F(3,8),F(1,2)]
    energy=[x+y for x,y in zip(R,[1,1,0])]
    assert energy==[x-7*y for x,y in zip([3,4,4],R)]
    result=[(x+y)/3 for x,y in zip(energy,[-2,1,2])]
    assert result==[-F(1,4),F(19,24),F(5,6)]
    assert result[0]+result[2]+result[1]/2==F(47,48)
    assert (1-result[0]-result[2])/result[1]==F(10,19)
    print("half-power test: 47/48; second-term threshold: 10/19")


if __name__=="__main__":
    main()
