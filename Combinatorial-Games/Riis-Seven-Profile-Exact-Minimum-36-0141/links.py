"""Conservative pruning on triangles sharing a pair. Time is retained as integer endpoints."""
from collections import defaultdict

def components(rows,cut=6):
    # Nodes are intervals, including parallel intervals for a single triple.
    # Connect if they have a common pair and intersect in positive length.
    m=len(rows)
    parents=[-1]*m
    def root(i):
        while parents[i]>=0:
            j=parents[i]
            if parents[j]>=0:parents[i]=parents[j]
            i=j
        return i
    active={}
    for i in sorted(range(m), key=lambda i:rows[i][3]):
        a,b,c,l,h=rows[i]
        assert a<b<c and l<h
        for e in ((a,b),(b,c),(a,c)):
            v=active.get(e)
            if v is not None and v[0]>l:
                u,j=root(i),root(v[1])
                if u!=j:
                    if parents[u]>parents[j]:u,j=j,u
                    parents[u]+=parents[j];parents[j]=u
                if h<=v[0]:continue
            active[e]=(h,i)
    del active
    # 4 triangles are necessary to span 6 profiles.
    parts=defaultdict(list)
    for j,t in enumerate(rows):
        r=root(j)
        if -parents[r]>=cut-2:parts[r].append(t)
    for part in parts.values():
        vertices={v for t in part for v in t[:3]}
        if len(vertices)>=cut:yield part

def keep(rows,cut=6):
    return [t for group in components(rows,cut) for t in group]


