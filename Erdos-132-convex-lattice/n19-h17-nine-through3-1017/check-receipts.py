from pathlib import Path
import re,json
P=Path(__file__).resolve().parent
expected={1:(1,1,10),2:(8,281383,3032),3:(25,2587343,5054)}
for m,(types,masks,visits) in expected.items():
 s=(P/f'gen{m}.out').read_text();a,b,c,_=s.split(' ',3)
 assert (int(a),int(b),int(c))==(m,types,masks)
 rows=(P/f'rank{m}.out').read_text().splitlines();assert len(rows)==types
 values=[]
 for row in rows:
  z=re.fullmatch(r'm'+str(m)+r'-u\d+\.json(?:\.gz)? (\d+) chambers 10 group visits (\d+) unresolved 0',row);assert z,row
  values.append(tuple(map(int,z.groups())))
 assert sum(z[0]for z in values)==masks and sum(z[1]for z in values)==visits
print('PASS fixed mD1..3 receipts:34 types,2868727 masks,8096 grouped visits;all340 chamber runs close')
