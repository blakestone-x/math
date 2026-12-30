import gzip, glob, re, ast
from fractions import Fraction as F
from pathlib import Path
import sys
data = Path(sys.argv[1])
rows = [
 ('A8.2',20160,40320,1233), ('A9.2',181440,362880,5769),
 ('A10.2',1814400,3628800,31041), ('M11',7920,7920,441),
 ('M12.2',95040,190080,4401), ('M22.2',443520,887040,12321),
 ('J1',175560,175560,5853), ('J2.2',604800,1209600,17361),
 ('L3(4).D12',20160,241920,4833), ('L3(5).2',372000,744000,15501),
 ('L3(7).S3',1876896,11261376,123579), ('U3(4).4',62400,249600,4161),
 ('U3(5).3.2',126000,756000,16551), ('U4(2).2',25920,51840,801),
 ('S4(4).4',979200,3916800,10881), ('S6(2)',1451520,1451520,16353),
 ('Sz(8).3',29120,87360,2913), ('L3(4)',20160,20160,2241),
]
contents = [gzip.open(p,'rt',encoding='latin1').read() for p in sorted(data.glob('cto*.tbl.gz'))]
for name,s,n,cube in rows:
    pat = r'MOT\("'+re.escape(name)+r'",\s*\[.*?\],\s*(\[[\d,\s]+\]),\s*\[\s*,\s*(\[[\d,\s]+\])\s*,\s*(\[[\d,\s]+\])'
    matches = [m for t in contents for m in re.finditer(pat,t,re.S)]
    assert len(matches)==1, name
    central,p2,p3 = map(ast.literal_eval,matches[0].groups())
    assert central[0]==n and len(central)==len(p2)==len(p3)
    assert all(n%c==0 for c in central)
    assert sum(n//c for c in central)==n
    assert p2[0]==p3[0]==1 and all(1<=x<=len(central) for x in p2+p3)
    count=sum(n//c for c,v in zip(central,p3) if v==1)
    assert count==cube
    assert 7*cube < (3*s if name=='L3(4).D12' else s)
    print(name,s,n,count)
target=F(499,1764)
assert 2**39*10**200>11**200
assert F(67,240)+F(10,4*64*11)+F(5,12*2**21)<target
assert 7800**59*9**200>125**200
assert F(1,4)+F(9,500)+F(1,84)+F(5,12*7800)<target
assert 3600**59*9**200>100**200
assert F(1,4)+F(9,400)+F(49,4800)+F(5,12*3600)<target
assert F(337,1200)<target and F(1961,7200)<target
print('PASS: all 18 primary entries and arithmetic')
