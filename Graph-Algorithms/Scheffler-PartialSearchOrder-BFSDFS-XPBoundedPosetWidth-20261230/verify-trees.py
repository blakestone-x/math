"""Exact finite comparison of BFS last-in tree recognition to full BFS orders."""
import itertools
from verify import bits, neighborhoods, components, adj_for, close_order, ideals

def root_tree(T,s):
    n=len(T); par=[-1]*n; seen=1<<s; todo=[s]
    for u in todo:
        for v in bits(T[u]&~seen):
            seen|=1<<v; par[v]=u; todo.append(v)
    return tuple(par)

def brute_last_trees(adj,s):
    n=len(adj); full=(1<<n)-1; out=set()
    def go(order,X,par):
        if X==full:
            out.add(tuple(par)); return
        frontier=neighborhoods(adj,X)&~X
        early={}
        for v in bits(frontier):
            near=[i for i,u in enumerate(order) if adj[v]>>u&1]
            early[v]=(near[0],near[-1])
        best=min(t[0] for t in early.values())
        for v,(f,l) in early.items():
            if f!=best: continue
            par[v]=order[l]
            go(order+(v,),X|1<<v,par)
            par[v]=-1
    go((s,),1<<s,[-1]*n)
    return out

def guarded_dp(adj,s,p):
    n=len(adj); full=(1<<n)-1
    layers=[1<<s]; seen=layers[0]
    while seen!=full:
        L=neighborhoods(adj,layers[-1])&~seen
        layers.append(L); seen|=L
    rank={v:i for i,L in enumerate(layers) for v in bits(L)}
    arcs=[]; guards=[[] for _ in range(n)]
    for v in range(n):
        if v==s: continue
        u=p[v]; i=rank[v]; j=rank[u]
        if j not in (i-1,i): return False
        arcs.append((u,v))
        if j==i-1:
            for w in bits(adj[v]):
                if w!=u and rank[w]==j: arcs.append((w,u))
                if rank[w]==i: arcs.append((v,w))
        else:
            for w in bits(adj[v]):
                if w!=u and rank[w]==i: guards[w].append((u,v))
    arcs.extend((u,v) for u in range(n) for v in range(n) if rank[u]<rank[v])
    pred=close_order(n,arcs)
    if any(pred[v]>>v&1 for v in range(n)): return False
    R=None
    for i in range(len(layers)-1,-1,-1):
        L=layers[i]; Is=ideals(pred,L)
        transitions={}
        for X in Is:
            successors=[]
            for w in bits(L&~X):
                Y=X|1<<w
                if Y not in Is: continue
                if any((X>>u&1) and not(X>>v&1) for u,v in guards[w]): continue
                if R is not None:
                    A=neighborhoods(adj,X)&layers[i+1]
                    B=neighborhoods(adj,Y)&layers[i+1]
                    if A not in R or B not in R[A]: continue
                successors.append(Y)
            transitions[X]=successors
        # Reflexive reachability by reverse cardinality.
        reach={}
        for X in sorted(Is,key=int.bit_count,reverse=True):
            reach[X]={X}
            for Y in transitions[X]: reach[X].update(reach[Y])
        R=reach
    return layers[0] in R[0]

def run():
    graphs=trees=tests=yes=0
    for n in range(1,6):
        all_edges=list(itertools.combinations(range(n),2)); full=(1<<n)-1
        for emask in range(1<<len(all_edges)):
            ed=[all_edges[i] for i in bits(emask)]
            if len(ed)<n-1:continue
            adj=adj_for(n,ed)
            if len(components(adj,full))!=1:continue
            graphs+=1
            brute=[brute_last_trees(adj,s) for s in range(n)]
            for es in itertools.combinations(ed,n-1):
                T=adj_for(n,es)
                if len(components(T,full))!=1:continue
                trees+=1
                for s in range(n):
                    p=root_tree(T,s)
                    expected=p in brute[s]; got=guarded_dp(adj,s,p)
                    assert expected==got,(n,ed,es,s,p,expected,got)
                    tests+=1; yes+=got
        print(f"Through n={n}: {graphs} graphs, {trees} spanning trees, {tests} rooted cases, {yes} accepted",flush=True)
    print("All exact checks passed.")

if __name__=="__main__":run()
