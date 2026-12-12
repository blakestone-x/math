"""Conditional uniqueness of the hard nine-point hull; run with SymPy."""
from itertools import combinations
from collections import Counter
import sympy as s
U,V=s.symbols('U V')
P=(4,0,5,1,6,2,7,3,8)
W='257887652578876267887567881234123121'
R=dict(zip(combinations(range(9),2),map(int,W)))
def rank(i,j): return R[tuple(sorted((P[i],P[j])))]
assert [rank(i,i+2) for i in range(7)]==[1,2,1,2,1,2,1]
def lens(word):
    # partial edge product exponents, including initial edge 1
    t=[(0,0)]
    for x in word:
        a,b=t[-1];t.append((a+(x=='u'),b+(x=='v')))
    L=Counter()
    for j,(a,b) in enumerate(t):
        for k,(c,d) in enumerate(t): L[a-c,b-d]+=(-1)**(j+k)
    return L
def equation(w,z):
    # Every listed equality must be present in the actual hull label word.
    gaps='uvuvuvu'
    def chords(g):
        return {rank(i,i+len(g)+1) for i in range(8-len(g))
                if gaps[i:i+len(g)] in (g,g[::-1])}
    assert chords(w)&chords(z)
    L=lens(w);L.subtract(lens(z));L={k:v for k,v in L.items() if v}
    a=min(i for i,j in L);b=min(j for i,j in L)
    return sum(v*U**(i-a)*V**(j-b) for (i,j),v in L.items())
eq1=equation('vuvuv','uv')
eq2=equation('uvu','v')
eq3=equation('uvuvuv','vuv')
# 0 < 2 alpha + beta < pi, so U^2 V cannot equal 1.
eq2=s.exquo(eq2,U**2*V-1)
G=s.groebner([eq1,eq2,eq3],U,V,domain=s.QQ,order='lex')
H=13*V**4-42*V**3+59*V**2-42*V+13
C=V**2-V+1
F=(-78*V**3+213*V**2-189*V+79)/26
assert G.reduce(C*H)[1]==0
assert G.reduce(s.expand(26*C*(U-F)))[1]==0
assert s.rem((V*F)**4-(V*F)**2+1,H,V)==0
print("Three chord equalities imply C(V)*H(V)=0, C(V)*(U-F(V))=0; Phi12(V*F(V))=0 modulo H.")
