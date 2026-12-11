"""Reconcile the broad f1 census with the batch966/967 geometric lens types."""
import runpy
E=runpy.run_path('input.py')
def canonical(U):
 return min(tuple(sorted(tuple(sorted(((a+s*x)%10,(a+s*y)%10))) for x,y in U)) for s in (1,-1) for a in range(10))
f1=[U for U in E['solve'](7) if len({x for e in U for x in e})==8]
opp=[];cross=[]
for U in f1:
 a,b=sorted(set(range(10))-{x for e in U for x in e})
 if b-a!=5:continue
 opp.append(U)
 if all((a<x<b)!=(a<y<b) for x,y in U):cross.append(U)
lens=[[(1,6),(1,7),(2,7),(2,8),(3,8),(3,9),(4,9)],[(1,6),(1,7),(2,7),(2,8),(3,8),(4,8),(4,9)],[(1,6),(1,7),(2,7),(3,7),(3,8),(3,9),(4,9)]]
assert (len(f1),len(opp),len(cross))==(78,10,3)
assert set(map(canonical,cross))==set(map(canonical,lens))
print('78 generic f1 types ->10 opposite-inactive ->3 cross-chord types = batch967 types7,8,9.')
