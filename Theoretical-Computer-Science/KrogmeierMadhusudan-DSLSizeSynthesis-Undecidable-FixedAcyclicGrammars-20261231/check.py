"""Exact small arithmetic diagnostic; the reduction itself is universal."""
from itertools import product

def nt(*children): return ('N',children)
def terminal(*children): return ('T',children)
def rhs_list(children):
    out=terminal()
    for child in reversed(children):out=terminal(child,out)
    return nt(out)
def unit():return nt(terminal())
def A(x):return rhs_list([unit() for _ in range(x)])
def M(m,y,mode):
    def child():return nt(terminal(A(y))) if mode else unit()
    return rhs_list([child() for _ in range(m)])
def S(children):return nt(terminal(*children))
def cost(node,alpha,beta):
    label,children=node
    return (alpha if label=='N' else beta)+sum(cost(ch,alpha,beta) for ch in children)

for alpha,beta in [(1,0),(0,1),(1,1)]:
    c,d=alpha+beta,alpha+2*beta
    for x,y,z,m in product(range(1,7),repeat=4):
        C=lambda tree:cost(tree,alpha,beta)
        assert C(A(x))==c+d*x
        assert C(M(m,y,False))==c+d*m
        assert C(M(m,y,True))==c+(d+c)*m+d*m*y
        eq1=C(S([A(x)]))==C(S([A(y)]))
        eq2=C(S([A(x),A(y)]))==C(S([A(z),unit()]))
        eq3=C(S([M(m,y,False)]))==C(S([A(x)]))
        eq4=C(S([M(m,y,True) for _ in range(d)]+[unit() for _ in range(d+c)]))==C(S([A(x) for _ in range(d+c)]+[A(z) for _ in range(d)]))
        assert eq1==(x==y) and eq2==(x+y==z) and (eq3 and eq4)==(m==x and x*y==z)
    print(f"alpha={alpha}, beta={beta}: 1296 explicit parse-tree tuples passed")
