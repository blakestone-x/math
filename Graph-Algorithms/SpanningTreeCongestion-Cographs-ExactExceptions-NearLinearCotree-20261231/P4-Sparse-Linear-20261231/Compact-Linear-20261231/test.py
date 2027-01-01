from marked import *
from census import shapes,graph
from verify import loads



def labels(tree,d,g,D):
    ty=tree[0]
    if ty=='leaf' or ty=='spider':
        for x in tree[1].vertices():D[x]=d[x-tree[1].lo]
    elif ty=='fork':
        _,_,a,b,u,v=tree
        labels(a,u,g,D);labels(b,v,g,D)
    else:
        _,seq,t,w=tree
        for _,b,c in seq:
            for x in b.vertices():D[x]=c
        labels(t,w,g,D)

def oracle(G,D,r,cap):
    from solve import cover
    a={v:[w for w in G[r]&G[v] if D[v]+D[w]<=cap] for v in set(range(len(G)))-G[r]-{r}}
    return cover(a,len(G)) is not None

writer=None
def check(t,deep=True):
    G=graph(t);u,d=prepare(t)
    k,T=solve(t)
    if writer:print(len(G),k,*(sum(1<<y for y in a) for a in G),file=writer)
    assert k==optimum(t,'dense')[0]==max(loads(G,T),default=0),(t,k,T)
    count=0
    if deep:
        for g in [1,2,4,8,16]:
            tree,d0=plan(u,d,g)
            D=[None]*len(d)
            labels(tree,d0,g,D)
            assert all(-2*(g-1)<=g*b-a<=g-1 for a,b in zip(d,D))
            tr=trial(t,g)
            for h in range(2*max(D)+1):
                z=tr(h)
                if z is None:
                    assert not any(oracle(G,D,i,h) for i in range(len(G))),(t,g,h,D)
                else:assert oracle(G,D,z,h),(t,g,h,D,z)
                count+=1
            if g>=len(d):break
    return count

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    total=checks=0
    if len(sys.argv)>2:writer=open(sys.argv[2],"w")
    for n,row in enumerate(shapes(N)):
        cnt=sum(check(t,n<=10) for t in row)
        print(n,len(row),cnt,flush=True)
        total+=len(row);checks+=cnt
    if writer:writer.close()
    print('optima and witnesses',total,'threshold tests',checks)
