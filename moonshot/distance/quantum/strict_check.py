"""Independent direct binary check of the first seven-sheet example.
No polynomial transforms or finite-field packages needed.
"""
from collections import defaultdict
def add_to_basis(basis,v,extend=True):
    while v:
        j=v.bit_length()-1
        if j not in basis:
            if extend:
                basis[j]=v
            return True
        v^=basis[j]
    return False

def direct(L,M,s,cutoff):
    size=L*M
    def at(i,j):
        return (i%L)*M+(j%M)
    a,b=[(0,0),(1,0),(0,1)],[(0,0),(1+s,0),(2*s,1)]
    A,B=[[sum(1<<at(i+u,j+v) for u,v in h) for i in range(L) for j in range(M)] for h in [a,b]]
    assert all(v.bit_count()==3 for v in A+B)
    S=A+B
    chk=defaultdict(list)
    for i,r in enumerate(S):
        while r:
            x=r&-r
            chk[x].append(i)
            r^=x
    assert len(chk)==size and all(len(t)==6 for t in chk.values())
    def syndrome(word):
        v=0
        while word:
            x=word&-word
            v^=S[x.bit_length()-1]
            word^=x
        return v
    G,H={},{}
    for i,j in zip(A,B):
        gen=(i<<size)|j
        assert syndrome(gen)==0
        add_to_basis(G,gen)
        add_to_basis(H,i)
        add_to_basis(H,j)
    assert len(G)==len(H)
    print("Dimensions",2*size,2*(size-len(G)),flush=True)
    def logical(word):
        return add_to_basis(G,word,False)
    # A smallest nonboundary can be translated to include site 0 in one block.
    # An open syndrome at row x must be closed by a previously absent column.
    # At a zero syndrome, stop. A minimum nonboundary cannot have any
    # proper nonempty zero-syndrome subset as it or its complement would work.
    checked,zeros=set(),set()
    def explore(v,sy):
        if v in checked:
            return
        checked.add(v)
        if sy==0:
            zeros.add(v)
            assert not logical(v)
            return
        if sy.bit_count()>3*(cutoff-v.bit_count()):
            return
        for k in chk[sy&-sy]:
            if v>>k&1: continue
            explore(v|(1<<k),sy^S[k])
    for i in [0,size]:
        explore(1<<i,S[i])
    print("Through weight",cutoff,"examined",len(checked),"partial sets and",len(zeros),"zero-syndrome sets")
    if L==12:
        # y fixed to 0. At x=ωX, z=ω, choose v=X^i and u=ω²X^i.
        u=sum(1<<at(i+4*((2-i)%3),0) for i in range(4))
        v=sum(1<<at(i+4*((0-i)%3),0) for i in range(4))
    else:
        u=v=sum(1<<at(i*s,0) for i in range(3))
    w=u|(v<<size)
    assert syndrome(w)==0 and logical(w) and w.bit_count()==cutoff+2
    print("Confirmed exact distance",w.bit_count(),"by binary arithmetic and parity")
if __name__=='__main__':
    direct(12,21,28,6)
    direct(84,21,28,4)
