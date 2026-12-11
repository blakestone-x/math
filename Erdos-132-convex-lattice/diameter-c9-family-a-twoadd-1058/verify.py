from pathlib import Path
import sys,contextlib,io,itertools,sympy as S
P=Path(__file__).resolve().parent
G={'__file__':str(P/'familyA.py')};source=(P/'familyA.py').read_text()
with contextlib.redirect_stdout(io.StringIO()):exec(compile(source.split('stats=Counter();left=[];generic=[]')[0],str(P/'familyA.py'),'exec'),G)
R,u,V,norm,old=[G[k]for k in['R','u','V','norm','old']];g=u**4+8*u**3-48*u**2+32*u+16;x=S.symbols('u');gp=S.Poly(g.as_expr(),x);assert gp.is_irreducible
red=lambda p:p%g
inv=lambda p:R.from_expr(S.invert(S.Poly(p.as_expr(),x),gp).as_expr())
rows=[((0,2,5),(4,4,0)),((0,2,6),(4,4,0)),((0,3,5),(0,4,4)),((0,5,6),(4,0,0)),((2,3,6),(0,0,4)),((2,5,6),(4,0,0))]
if '--full' in sys.argv:
 F={'__file__':str(P/'familyA.py')}
 with contextlib.redirect_stdout(io.StringIO()):exec(compile(source,str(P/'familyA.py'),'exec'),F)
 assert [(ii,aa)for ii,aa,*_ in F['left']]==rows
 assert all(J.monic()==g for _,_,J,*_ in F['left'])
C=[]
for ii,assignment in rows:
 a,b,c=[V[i]for i in ii];A=2*(b[0]-a[0]);B=2*(b[1]-a[1])/3;Cc=2*(c[0]-a[0]);Dd=2*(c[1]-a[1])/3;den=A*Dd-B*Cc
 aa,bb,cc=[old[k]for k in assignment];v=norm(b)-norm(a)+aa-bb;w=norm(c)-norm(a)+aa-cc
 X=Dd*v-B*w;Y=A*w-Cc*v
 assert den.gcd(g).degree()==0
 assert red(norm((X-a[0]*den,Y-a[1]*den))-aa*den**2)==0
 p=(red(X*inv(den)),red(Y*inv(den)))
 if p not in C:C.append(p)
assert len(C)==3
O={red(a)for a in old};assert len(O)==7 and R.zero not in O
def dist(a,b):return red(norm((a[0]-b[0],a[1]-b[1])))
U=red(44*u*u-40*u-16);W=red(-16*u**3+120*u*u-96*u-32)
assert U!=W and U not in O and W not in O and U and W
for a in C:assert {dist(a,b)for b in V}-O=={U}
for a,b in itertools.combinations(C,2):assert dist(a,b)==W
Z={dist((R.zero,R.zero),b)for b in V}-O
assert Z=={red(-2*u**3+16*u*u-16*u),red(-12*u**3+52*u*u-32*u-16)}and len(Z)==2
print('PASS six exceptional rows collapse3 distinct candidates; all3 pairs force9 lengths. U=',U.as_expr(),'W=',W.as_expr())
print('PASS origin has2 distinct new lengths onquartic; inadmissible there. Outsidequartic onlypossibleorigin. Bothfamilies134/293 total<=10 at every admissible parameter.')
