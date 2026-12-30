"""Exact four-template seed for recursive tripling; stdlib Python 3 only."""
P=(3,4,5,6,7)
a=(0,0,0,4,0)
b=(1,0,2,0,0)
W={
 (a,a): "345367345364375346357346534735436.",
 (a,b): "3453673453643753463573463543763453.",
 (b,a): "43563743563475346357346534735436.",
 (b,b): "435637435634753463573463543763453.",
}
def phi(s):
    return int(s==b)
def step(s,symbol):
    i=None if symbol=="." else P.index(int(symbol))
    if i is not None:
        assert s[i]==0
    return tuple(P[j]-1 if j==i else max(0,v-1)
                 for j,v in enumerate(s))
for (s,t),w in W.items():
    assert w.endswith(".") and "." not in w[:-1]
    assert len(w)==34+phi(t)-phi(s)
    st=s
    for symbol in w:
        st=step(st,symbol)
    assert st==t
    print("transition",phi(s),phi(t),"length",len(w),"PASS")

# Optional direct finite witness expansion for m=1,2,3.
# Words are tuples of actual periods; None denotes a surviving hole.
cur={k:tuple(None if c=="." else int(c) for c in w) for k,w in W.items()}
L=34
periods=list(P)
for m in range(1,4):
    p=L+1
    nxt={}
    for s,t in cur:
        x,y,z=cur[s,a],cur[a,b],cur[b,t]
        assert x[-1] is y[-1] is z[-1] is None
        nxt[s,t]=x[:-1]+(p,)+y[:-1]+(p,)+z
    periods.append(p)
    L*=3
    for s,t in nxt:
        x=nxt[s,t]
        assert len(x)==L+phi(t)-phi(s)
        assert x[-1] is None and None not in x[:-1]
        assert set(x[:-1]) <= set(periods)
        # Test arbitrary pair joins, including both sides of the shared state.
        for u in (a,b):
            y=x+nxt[t,u]
            pos={}
            for j,pv in enumerate(y):
                if pv is not None:
                    if pv in pos:
                        assert j-pos[pv]>=pv
                    pos[pv]=j
    cur=nxt
    print("m",m,"periods",periods,"target lifetime",L,"all pair joins PASS")
print("PASS: four exact seed transitions and three expansions")
