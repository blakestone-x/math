from itertools import product
tab = [[0,1,2,3],[1,0,2,3],[2,2,3,3],[3,3,3,3]]
def mul(a,b):
    if a==18 or b==18: return 18
    i,x = divmod(a,9); j,y = divmod(b,9)
    if i+j>=2: return 18
    x1,x2=divmod(x,3); y1,y2=divmod(y,3)
    if i: y1,y2=y2,y1
    p,q=tab[x1][y1],tab[x2][y2]
    return 18 if p==3 or q==3 else 9*(i+j)+3*p+q
assert all(mul(mul(a,b),c)==mul(a,mul(b,c))
           for a,b,c in product(range(19),repeat=3))
assert [a for a in range(19) if mul(a,a)==a]==[0,18]
G={0,1,3,4}; N=set(range(19))-G
assert {mul(a,b) for a in N for b in N}=={2*3+2,9+2,9+5,9+6,9+7,9+8,18}
def stab(a): return {g for g in G if mul(g,a)==a}
assert stab(6)=={0,3} and mul(9,6)==11 and stab(11)=={0,1}
print("PASS: exact witness associativity, stabilizers and nilpotent products")
