"""Independent finite stress tests for the leaf ledger, not a geometry proof."""
from collections import Counter
from itertools import combinations, product


def words(n):
    if n==0:
        yield ()
        return
    for a,b in ((1,0),(0,1),(1,1)):
        if a+b<=n:
            for w in words(n-a-b): yield ((a,b),)+w


def between(x,y,z,n):return 0<(z-x)%n<(y-x)%n


def cross(e,f,n):
    return between(*e,f[0],n)!=between(*e,f[1],n)


def unordered(x,y):return min(x,y),max(x,y)


def fan(n):
    graphs=set();checks=0
    for code in words(n):
        i=0;j=sum(x for x,y in code)
        if not i<j<i+n:continue
        diam=[]; exits={};B=[]
        for x,y in code:
            if not i<j<i+n:break
            diam.append(unordered(i%n,j%n))
            if x: exits[i%n]=j%n
            if y: exits[j%n]=i%n
            if x*y:B.append((i%n,j%n))
            i+=x;j+=y
        else:
            graph=frozenset(diam)
            if graph in graphs:continue
            graphs.add(graph)
            assert len(exits)==n and len(graph)==len(code)
            U=[set() for _ in range(n)]
            for x,y in graph:U[x].add(y);U[y].add(x)
            for e,f in combinations(graph,2):
                assert set(e)&set(f) or cross(e,f,n)
            leaf={v for v,S in enumerate(U) if len(S)==1}
            L=sum(max(len(S & leaf)-1,0) for S in U)
            forb={x for x in leaf if (x+1)%n in leaf and U[x]==U[(x+1)%n]}
            assert len(forb)==L
            assert not (forb & {i for pair in B for i in pair})
            # Candidates by the disjoint length-pair diagonal rule alone.
            avail=set()
            for e in combinations(range(n),2):
                if e in graph:continue
                for f in graph:
                    if set(e)&set(f) or cross(e,f,n):continue
                    a,b,c,d=sorted(e+f)
                    if (a,c) not in graph or (b,d) not in graph:break
                else:avail.add(e)
            for flags in product((0,1),repeat=len(B)):
                blocked={x for pair,flag in zip(B,flags) if flag for x in pair}
                assert len(blocked)==2*sum(flags)
                filtered=[(x,y) for x,y in avail if all(
                    not flag or cross((2*i+1,2*j+1),(2*x,2*y),2*n)
                    for (i,j),flag in zip(B,flags))]
                allowed_rows={unordered(i,(v+1)%n) for i,v in exits.items()
                              if i not in blocked|forb}
                assert set(filtered)<=allowed_rows
                assert len(filtered)<=n-L-2*sum(flags)
                checks+=1
    return len(graphs),checks


def paths(a,b):
    if a==b==1:
        yield ((a,b),)
    else:
        for x,y in ((a-1,b),(a,b-1),(a-1,b-1)):
            if x>=1 and y>=1:
                for p in paths(x,y):yield p+((a,b),)


def cuts():
    count=seams=0
    for m,n in product(range(1,7),repeat=2):
        for path in paths(m,n):
            assert len(path)<=m+n-1
            # Distinct boundary sites, first seam, second seam, both seams.
            for left,right in product((0,1),repeat=2):
                a=list(range(m+2))
                b=list(range(m+2-left,m+n+4-left))
                if right:b[-1]=0
                N=m+n+4-left-right
                intervals=[(a[i],b[j]) for i,j in path]
                possible=set()
                for u,v in ((a,b),(b,a)):
                    for e in u[1:-1]:
                        for z in (v[0],v[-1]):
                            if all(e in f or cross(f,(e,z),N) for f in intervals):
                                possible.add(unordered(e,z))
                assert len(possible)<=4
                assert len(path)+len(possible)<=m+n+3
                count+=1
                seams+=int(bool(left or right))
    return count,seams


if __name__=='__main__':
    for n in range(3,12):
        print("active, distinct marked starts, blocked-exit tests:",n,*fan(n))
    print("cut-chain tests, with shared boundaries:",*cuts())
    print("leaf-group budget triples:",end=" ")
    c=0
    for k in range(1,101):
        for l in range(2*k+1):
            excess=min(2*k,2*l,k+l-1)-1
            assert 3*excess<=4*(k-1)+2*l-1
            c+=1
    print(c)
    print("PASS: finite combinatorial stress only")
