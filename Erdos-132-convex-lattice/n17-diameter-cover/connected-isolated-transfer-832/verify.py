N=15
def edge(a,b): return frozenset((a,b))
def larger(a,b):
    if (b-a)%N<8: a,b=b,a
    return [(a+i)%N for i in range((b-a)%N+1)]
def near(C):return {edge(C[0],C[-2]),edge(C[1],C[-1])}
for t in range(N):
    a=(7*t)%N;b=(7*(t+3))%N
    c=(7*(t+1))%N;d=(7*(t+2))%N
    C=larger(a,b);assert len(C)==10 and near(C)=={edge(a,c),edge(d,b)}
    b=c
    C=larger(a,b);assert len(C)==9
    assert near(C)=={edge(a,(a-7)%N),edge(b,(b+7)%N)}
    assert edge(C[1],C[-2])==edge((a-7)%N,(b+7)%N)
    for m in range(2,12): # cardinality of active hull block
        active={(7*(t+i))%N for i in range(m)}
        I=[(7*(t+i))%N for i in range(m,N)]
        assert len(I)>=4
        for start in range(len(I)-3):
            middle=I[start:start+4];P=[(middle[0]-7)%N,*middle,(middle[-1]+7)%N]
            assert all(edge(*larger(P[j],P[j+1])[1:-1:6])==edge(P[j-1],P[j+2]) for j in (1,2,3))
            for a in (P[0],P[-1]):
                neighbor_pool={(a+7*j)%N for j in (-3,-1,1,3)}
                assert len(neighbor_pool&active)<=2
print('15 rotations of step-six and step-seven cap rules verified')
print('10 active-block sizes, all four-site inactive subruns and flanks verified')
