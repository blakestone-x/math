import sys
from p4 import optimum,prepare,centers
from verify import loads,quasi
from solve import matching
from itertools import combinations

def shapes(n):
    connected=[[],[()]]
    co=[[],[()]]
    allg=[[None],[()]]
    def parts(L,left,a=1,b=0):
        if not left:
            yield ()
            return
        for i in range(a,min(len(L)-1,left)+1):
            for j in range(b if i==a else 0,len(L[i])):
                for rest in parts(L,left-i,i,j):
                    yield (L[i][j],)+rest
    for m in range(2,n+1):
        sp=[(kind,k,h) for k in range(2,m//2+1) for h in allg[m-2*k]
            for kind in (['T'] if k==2 else ['T','F'])]
        joins=[('J',)+z for z in parts(co,m)]
        unions=[('U',)+z for z in parts(connected,m)]
        connected.append(joins+sp)
        co.append(unions+sp)
        allg.append(joins+unions+sp)
    return connected

def graph(t):
    g=[]
    def add(x,y): g[x].add(y); g[y].add(x)
    def visit(s):
        start=len(g)
        if not s: g.append(set()); return
        if s[0] in ('U','J'):
            for child in s[1:]:
                sep=len(g)
                visit(child)
                if s[0]=='J':
                    for x in range(start,sep):
                        for y in range(sep,len(g)): add(x,y)
        else:
            kind,k,h=s
            g.extend(set() for _ in range(2*k))
            if h is not None: visit(h)
            for i in range(k):
                x=start+i
                for j in range(i): add(x,start+j)
                for j in range(k):
                    if (i==j)==(kind=='T'): add(x,start+k+j)
                for j in range(start+2*k,len(g)): add(x,j)
    visit(t)
    return g

def sparse_check(g):
    paths=set()
    for a in combinations(range(len(g)),4):
        if sorted(len(g[x].intersection(a)) for x in a)==[1,1,2,2]:
            for z in set(range(len(g)))-set(a):
                w=tuple(sorted((*a,z)))
                assert w not in paths
                paths.add(w)

def check(t,n):
    g=graph(t)
    if n<=9: sparse_check(g)
    root,d=prepare(t)
    assert d==list(map(len,g))
    k,T=optimum(t,'sparse')
    k2,T2=optimum(t,'dense')
    assert k==k2 and max(loads(g,T),default=0)==max(loads(g,T2),default=0)==k
    if n<=10:
        for m in (sorted({max(d),max(max(d),k-1),max(max(d),k)}) if n>8 else range(max(d),2*n+1)):
            cs=centers(root,d,m)
            possible=[r for r in range(n) if matching(g,r,m) is not None]
            assert bool(cs)==bool(possible) and set(cs)<=set(possible),(m,t,cs,possible)
    print(n,k,*(sum(1<<y for y in a) for a in g))

if __name__=='__main__':
    for n,row in enumerate(shapes(int(sys.argv[1]))):
        for t in row:
            try: check(t,n)
            except Exception:
                print('FAILED',t,file=sys.stderr)
                raise
        print(n,len(row),sum(('T' in str(t) or 'F' in str(t)) for t in row),file=sys.stderr)
