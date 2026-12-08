"""Map the twenty old rotations to their exact predecessor addresses."""
from inputs import CUTS
P=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
PP=tuple(x for x in P if x!=32)
def addresses():
    out=[]
    for c in CUTS:
        w=P[c:]+P[:c]
        g=w.index(32)
        v=w[:g]+w[g+1:]
        u=PP.index(v[0])
        k=PP[u:]+PP[:u]
        assert k==v and k[:g]+(32,)+k[g:]==w
        out.append((c,u,g))
    assert len({(u,g) for c,u,g in out})==len(out)==20
    return out
if __name__=='__main__':
    for row in addresses():print(*row)
