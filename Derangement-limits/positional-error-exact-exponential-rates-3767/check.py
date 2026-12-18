from itertools import permutations, combinations_with_replacement

def counts(n,cells):
    A=P=N=W=0
    cuts=[(0,)+v+(n,) for v in combinations_with_replacement(range(n+1),len(cells)-1)]
    for p in permutations(range(1,n+1)):
        T=Q=within=0
        for c in cuts:
            marks=0
            for h in range(n+1):
                for j,m in enumerate(cells):
                    low,high=0,n+1
                    for x in p[c[j]:c[j+1]]:
                        if x<=h:
                            if not m&1 or x<low: break
                            low=x
                        else:
                            if not m&2 or x>high: break
                            high=x
                    else:
                        continue
                    break
                else:
                    marks+=1
            T+=marks
            within+=marks*marks
            Q+=bool(marks)
        A+=T; P+=Q; N+=bool(Q); W+=T*T-within
    return A,P,N,W

cases={(3,3):(2092,924,470,10064),(3,3,1):(5737,2947,656,78884),
       (3,1,3):(5737,2947,652,73502),(1,3,3):(5737,2947,658,84058),
       (3,3,3):(16536,6492,720,521700)}
for cells,expected in cases.items():
    prev=0
    for n in range(7):
        A,P,N,W=counts(n,cells)
        delta=P-N
        assert P==A-cells.count(3)*prev
        assert delta<=W<=(n+1)**(2*len(cells))*delta
        if cells==(3,3) and n:
            assert delta==2*3**(n-1)-2**(n-1)
        prev=A
    assert (A,P,N,W)==expected
print('Witness sandwich, exact ledger and two-column control verified.')
