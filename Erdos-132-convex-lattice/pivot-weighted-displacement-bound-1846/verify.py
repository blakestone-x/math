"""Local pivot packing: exact finite checks, standard Python 3.9+."""
from fractions import Fraction as F
from collections import Counter,defaultdict
from itertools import permutations,combinations,product
from bisect import bisect_left

counts=Counter()


def sub(x,y):
    return x[0]-y[0],x[1]-y[1]


def add(x,y):
    return x[0]+y[0],x[1]+y[1]


def sq(x):
    return x[0]*x[0]+x[1]*x[1]


def trial(P,g):
    m=len(P)
    assert len(set(P))==m and m>=8*g
    lengths=sorted({sq(sub(x,y)) for x,y in product(P,repeat=2)})
    n=max(m,len(lengths))
    rank={d:i for i,d in enumerate(lengths)}
    R=[[rank[sq(sub(p,q))] for q in P] for p in P]
    for i,j,k in combinations(range(m),3):
        if min(j-i,k-j)>=g:
            assert R[i][k]>=max(R[i][j],R[j][k])
    short,long=defaultdict(dict),defaultdict(dict)
    for i,j in permutations(range(m),2):
        v=sub(P[j],P[i])
        (short if abs(i-j)<g else long)[v][i]=j
    assert max(map(len,long.values()))<=4*g
    bad=set()
    for y,dy in long.items():
        for (k,i),(l,j) in permutations(dy.items(),2):
            a,b=abs(k-l),abs(i-j)
            assert min(a,b)<g
            if max(a,b)<g:
                continue
            z=sub(P[l],P[k])
            assert z==sub(P[j],P[i])
            assert (k in short[z] and i in long[z]) or (i in short[z] and k in long[z])
            key=(z,k,i)
            assert key not in bad
            bad.add(key)
    assert len(bad)<=2*sum(len(short[v])*len(long[v]) for v in set(short)&set(long))
    assert len(bad)<=16*m*g*g
    counts["mixed connector pairs"]+=len(bad)
    col={}
    for i in range(m):
        col[i]={}
        for k in range(m):
            if abs(k-i)<2*g:
                continue
            vals=[R[j][k] for j in range(max(0,i+1-g),min(m,i+g))]
            col[i][k]=min(vals),max(vals)
    cost={i:sum(b-a for a,b in row.values()) for i,row in col.items()}
    assert sum(cost.values())<=6*g*m*n
    # Examine several different repeated shifts, including singleton orbits.
    for v in sorted(short,key=lambda u:-len(short[u]))[:5]:
        sites=short[v]
        r=len(sites)
        rows=defaultdict(list)
        for i,j in sites.items():
            if cost[i]*r>24*g*m*n:
                continue
            for k in col[i]:
                if abs(R[i][k]-R[j][k])*r<=24*g*n:
                    rows[sub(P[i],P[k])].append((i,k))
        assert 8*sum(map(len,rows.values()))>=r*m
        assert len(rows)*r<=100*g*n*n
        pivots=defaultdict(lambda:defaultdict(dict))
        rep={}
        loss=0
        for y,data in rows.items():
            def conflicts(p):
                return sum(max(abs(i-p[0]),abs(k-p[1]))>=g for i,k in data)
            iy,ky=min(data,key=conflicts)
            rep[y]=iy,ky
            nbad=sum(map(conflicts,data))
            discard=conflicts((iy,ky))
            assert discard**2<=nbad
            loss+=discard
            blocks=set()
            for i,k in data:
                if max(abs(i-iy),abs(k-ky))<g:
                    blocks.add(k//g)
                    pivots[k//g][y][k]=i
            assert len(blocks)<=3
        assert loss*loss<=len(rows)*len(bad)
        assert sum(map(len,pivots.values()))<=3*len(rows)
        counts['mixed incidences removed']+=loss
        for aid,lists in pivots.items():
            A=list(range(aid*g,min(m,(aid+1)*g)))
            # An integer squared radius h+1/3 avoids all integral ties.
            # Sorting by rank gives compressed Hamming words.
            C=sum(cost[rep[y][0]] for y in lists)
            words={k:[] for k in A}
            for y,occ in lists.items():
                iy=rep[y][0]
                for t,(lo,hi) in col[iy].items():
                    for k in A:
                        z=add(P[k],y)
                        target=sq(sub(z,P[t]))
                        # Number of thresholds strictly below target,
                        # clipped to the active interval.
                        value=max(0,min(hi,bisect_left(lengths,target))-lo)
                        words[k].append(value)
                        if k in occ:
                            assert z==P[occ[k]] and value==R[occ[k]][t]-lo
                            assert abs(occ[k]-t)>=g
                        else:
                            counts['label outside incidence list']+=1
            def dist(k,l):
                return sum(abs(u-v) for u,v in zip(words[k],words[l]))
            counts['pivot blocks']+=1
            for den in (1,4,32):
                classes={}
                for k in A:
                    a=next((j for j in classes if den*dist(k,j)<=C),k)
                    classes.setdefault(a,[]).append(k)
                bound=weighted=mass=0
                supported=defaultdict(set)
                for a,Z in classes.items():
                    bound+=2*sum(dist(a,k) for k in Z)
                    for y,occ in lists.items():
                        active=[k for k in Z if k in occ]
                        tlen=len(active)
                        if tlen<2:
                            continue
                        counts['weighted local classes']+=1
                        counts['varying inverse-degree weights']+=int(tlen>2)
                        wt=F(1,tlen)
                        mass+=tlen-1
                        for k,l in permutations(active,2):
                            i,j=occ[k],occ[l]
                            for t in col[rep[y][0]]:
                                r1,r2=R[i][t],R[j][t]
                                x=sub(P[i],P[t])
                                assert add(x,sub(P[l],P[k]))==sub(P[j],P[t])
                                assert long[x][t]==i
                                assert sub(P[i],P[k])==y
                                supported[k,l,r1,r2].add(x)
                                weighted+=wt*abs(r1-r2)
                                counts['exact translated tests']+=1
                                counts['tied ranks']+=int(r1==r2)
                assert weighted<=bound
                assert mass>=sum(map(len,lists.values()))-len(classes)*len(lists)
                assert max(map(len,supported.values()),default=0)<=2
                counts['Hamming comparisons']+=1


def exponents():
    # Exponents in (r,g,m,n). H, column count and average width.
    r=(1,0,0,0)
    g=(0,1,0,0)
    m=(0,0,1,0)
    n=(0,0,0,1)
    def mix(*args):
        return tuple(sum(F(k)*u[j] for k,u in args) for j in range(4))
    H=mix((1,m),(2,r),(-1,g),(-2,n))
    Y=mix((2,g),(2,n),(-1,r),(-1,m))
    C=mix((1,Y),(1,g),(1,m),(1,n),(-1,r))
    W=mix((-F(1,2),H),(1,C),(-1,r),(-1,m))
    lhs=mix((1,r),(1,m),(1,H),(-2,g),(-1,n))
    assert W==(-4,F(7,2),-F(3,2),4)
    assert mix((1,lhs),(-1,W))==(7,-F(13,2),F(7,2),-7)
    assert F(1,2)+F(13,14)*F(7,13)==1


if __name__=="__main__":
    assert __debug__
    for sign in (1,-1):
        P=[]
        for j in range(10):
            pattern=[(0,0),(4,0),(8,0),(12,0)]
            if j==0:
                pattern=[(0,0),(4,0),(8,0),(16,0),(12,0)]
            elif j in (2,5,7):
                pattern=[(0,0),(0,2),(4,0),(4,2)]
            elif j==3:
                pattern=[(0,0),(2,0),(6,0),(12,0)]
            elif j==9:
                pattern=[(0,1),(4,1),(8,1),(12,1)]
            elif sign<0 and j%2:
                pattern=pattern[::-1]
            P.extend((2**j*1000+x,y) for x,y in pattern)
        trial(P,4)
    exponents()
    for k in sorted(counts):
        print(k,counts[k])
    assert min(counts.values())>0
