"""Exact exclusion of the AP orbit subtype in the four-factor unit matching."""

from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from itertools import permutations,combinations_with_replacement
from collections import Counter
from functools import lru_cache
R,v=ring("v",QQ)
T=[R.one,v]
for _ in range(3):T.append(2*v*T[-1]-T[-2])
U=[R.one,2*v]
for _ in range(2):U.append(2*v*U[-1]-U[-2])
A=[2-2*t for t in T[1:]]
@lru_cache(maxsize=None)
def factors(f):
 return [p for p,k in f.factor_list()[1]]
def angular(g):
 J=[t*t%g for t in T[1:]]
 return all(t!=R.one for t in J) and len(set(J))==4

def one():
    cnt=Counter()
    for a,b in permutations(range(4),2):
        na,nb=A[a],A[b]
        lev={w*j for w in A for j in (na,nb)}
        assert len(lev)==7
        for c,d in combinations_with_replacement(sorted(lev,key=str),2):
            cnt['charts']+=1
            ru,su=c+d-2*(na+nb),c-d
            F=ru*ru*(1-v*v)+su*su*v*v-16*v*v*(1-v*v)*na*nb
            assert F
            D=2*v*(na+nb)+ru
            vals=[2*v*w for w in lev]+[2*v*(na+nb)+ru*T[j+1]+eps*v*su*U[j] for j in range(4) for eps in (1,-1)]
            for g in factors(F.monic()):
                cnt['factor']+=1
                if not ((v*nb)%g):cnt['singular']+=1;continue
                if not angular(g):cnt['angular']+=1;continue
                W={z%g for z in vals}
                if D%g in W or R.zero in W or len(W)>7:
                    cnt['palette']+=1;continue
                raise AssertionError((a,b,c,d,g,W))
    assert cnt=={'factor':1296,'singular':548,'angular':420,'charts':336,'palette':328},cnt
    print("one-overlap census:",sorted(cnt.items()))

def multiple():
    import sympy as S
    from itertools import product,combinations
    cnt=Counter()
    for a,b in permutations(range(4),2):
        na,nb=A[a],A[b]
        charts=set()
        for c,d in permutations(range(4),2):
          if (a,b)==(c,d):continue
          F=na*A[d]-A[c]*nb
          assert F
          charts.update(factors(F.monic()))
        for g in charts:
          cnt['factor overlap']+=1
          if not ((v*nb)%g):cnt['singular']+=1;continue
          if not angular(g):cnt['angular']+=1;continue
          c=((1-v*v)%g)
          na0,nb0=na%g,nb%g;d0=na0+nb0
          Lev={w*zz%g for w in A for zz in (na0,nb0)}
          assert len(Lev)<=6
          for j,k in combinations(range(4),2):
            a1,a2=T[j+1]%g,T[k+1]%g
            for eps,eta in product((1,-1),repeat=2):
              b1,b2=eps*U[j]%g,eta*U[k]%g
              dd=(a1*b2-a2*b1)%g
              assert dd,(j,k,eps,eta,g)
              di=R.from_expr(S.invert(dd.as_expr(),g.as_expr()))
              for c1,c2 in product(Lev,repeat=2):
                cnt['two cross equality charts']+=1
                p,q=c1-d0,c2-d0
                rr=((p*b2-q*b1)*di)%g;bb=((q*a1-p*a2)*di)%g
                if (rr*rr*c+bb*bb-4*na0*nb0*c)%g:
                    cnt['norm reject']+=1;continue
                D=(d0+rr)%g
                W=Lev|{(d0+rr*T[i+1]+ee*bb*U[i])%g for i in range(4) for ee in (1,-1)}
                if D in W or R.zero in W or len(W)>7:
                    cnt['palette']+=1;continue
                raise AssertionError((a,b,g,rr,bb,W))
    assert cnt=={'two cross equality charts':72576,'norm reject':72576,'factor overlap':164,'angular':47,'singular':33},cnt
    print("multiple-overlap census:",sorted(cnt.items()))
    print("admissible AP endpoint charts:",0)

one()
multiple()
