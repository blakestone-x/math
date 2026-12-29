"""Exact replay of literal IEEE Access 2025 ApproxCert Algorithm 3.
Not the authors' software. Recomputes local variables exactly instead of
incremental updates; deterministic first-index maximizer and scan order.
"""
V=['v','y','z','w']; edges=[('v','y'),('y','z'),('z','w')]
sp=[]
for a in ('v','w'):
    for i in range(5):
        u=f'{a}{i}';sp.append(u);edges.append((a,u))
V+=sp
for u in sp:
    p=[f'{u}p{i}' for i in range(4)];V+=p
    edges += [(u,x) for x in p]+[(p[0],p[1]),(p[2],p[3])]
N={v:set() for v in V}
for a,b in edges:N[a].add(b);N[b].add(a)
assert len(V)==54 and min(map(len,N.values()))==2
D=set()
def metrics():
    dom={v:len((N[v]|{v})&D) for v in V}
    out={v:len(N[v]-D) for v in V}
    pow={v:sum(dom[y]==0 for y in N[v]|{v})-
           sum(y in D and out[y]==2 for y in N[v]|{v})-
           int(out[v]==1) for v in V}
    return dom,out,pow
print('n',len(V),'m',len(edges))
while True:
    dom,out,pow=metrics()
    if min(dom.values())>0:break
    x=max(V,key=pow.__getitem__)
    assert x not in D
    print('add',x,'pow',pow[x])
    D.add(x)
assert D=={'v','w',*sp}
for v in V:
    dom,out,pow=metrics()
    if v in D and dom[v]>1 and all(y in D or dom[y]>1 for y in N[v]):
        D.remove(v);print('prune',v)
assert D=={'v','w',*sp}
for v in V:
    dom,out,pow=metrics()
    if v in D and out[v]==1:
        y=next(iter(N[v]-D))
        D.add(y);D.remove(v);print('swap',v,y)
# No support vertices, final source loop has no effect.
dom,out,pow=metrics()
bad=[v for v in V if v in D and out[v]==1]
print('domination_valid',min(dom.values())>0)
print('certification_violations',bad)
assert bad==['y','z']
print('PASS: literal Algorithm 3 returns a non-certified dominating set')
