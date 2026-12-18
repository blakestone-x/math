from itertools import permutations, product, combinations_with_replacement

def count(n, template):
    A=P=N=0
    cuts=[(0,)+c+(n,) for c in combinations_with_replacement(range(n+1),len(template)-1)]
    for p in permutations(range(1,n+1)):
        seen=0
        for c in cuts:
            H=[]
            for h in range(n+1):
                for j,mask in enumerate(template):
                    bot=0
                    top=n+1
                    for x in p[c[j]:c[j+1]]:
                        if x<=h:
                            if not mask&1 or x<bot: break
                            bot=x
                        else:
                            if not mask&2 or x>top: break
                            top=x
                    else:
                        continue
                    break
                else:
                    H.append(h)
            if H:
                assert H==list(range(H[0],H[-1]+1))
                A+=len(H)
                seen+=1
        P+=seen
        N+=bool(seen)
    return A,P,N

first,second=(3,3,1),(3,1,3)
for k in (1,2,3):
    for template in product((1,2,3),repeat=k):
        s=template.count(3)
        if not s: continue
        last=0
        for n in range(8):
            A,P,N=count(n,template)
            assert P==A-s*last and N<=P
            last=A
        if template==first: assert (A,P,N)==(23865,12391,3582)
        if template==second: assert (A,P,N)==(23865,12391,3539)
print('Verified height intervals and ledger for 200 size-template pairs.')
