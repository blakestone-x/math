"""Exact six analytic exclusions from the 26-row N17 C7 ledger."""
from collections import Counter
from hashlib import sha256
from json import dumps
RES=[["0012343","5:HX4432"],["0101432","3:H3XX0"],["0101432","3:H4XX0"],["0111342","2:H443X1"],["0120343","4:H4XX2"],["0120343","5:HX442"],["0121234","3:H33X1"],["0121234","3:H43X1"],["0121243","3:H34X0"],["0121243","3:H34X1"],["0121243","3:H44X1"],["0121343","4:H44X2"],["0122343","5:HXX432"],["0123431","4:H4X32"],["0123443","5:HXX432"],["0132234","5:HXX432"],["0132234","5:HXXX32"],["0132344","5:HXX432"],["0134202","3:H43X0"],["0134202","3:H43X1"],["0141023","4:H4X32"],["0141023","4:H4X33"],["0141023","5:HX432"],["0141023","5:HX433"],["0143202","3:H3XX0"],["0143202","3:H4XX0"]]
assert sha256(dumps(RES,separators=(",",":")).encode()).hexdigest()=="ccf06315245d53fed178d6f522b407b263a109d180ed1ef8103220387273805a"

def relation(w,s):
    seen=sorted({''.join(sorted((w[i],w[(i+1)%7]))) for i in range(7)})
    return dict(zip(seen,s.split(':')[1]))
w0,s0="0111342","2:H443X1"
assert (w0,s0) in map(tuple,RES)
r0=relation(w0,s0)
assert r0['11']=='4' and r0['13']=='3'
excluded={(w0,s0)}
for w,x,y,z in [("0122343","2","3","4"),("0123443","4","3","2"),
                 ("0132234","2","3","4"),("0132344","4","3","2")]:
    s="5:HXX432"
    assert (w,s) in map(tuple,RES)
    r=relation(w,s)
    assert r[x+x]==z and r[''.join(sorted((x,y)))]==y
    assert Counter(w)==Counter("01"+x+x+y+y+z)
    excluded.add((w,s))
w1,s1="0132234","5:HXXX32"
assert (w1,s1) in map(tuple,RES)
v=w1+w1
assert any(v[j:j+4]=="3223" for j in range(7))
assert relation(w1,s1)["23"]=="3"
excluded.add((w1,s1))
keep=[key for key in RES if tuple(key) not in excluded]
assert len(keep)==20 and len({w for w,s in keep})==10
gaps=sorted(Counter(s.split(":")[0] for w,s in keep).items())
assert gaps==[('3',11),('4',5),('5',4)]
raw=dumps(keep,separators=(",",":")).encode()
print("input / analytic exclusions / remaining:",len(RES),len(excluded),len(keep))
print("remaining words:",len({w for w,s in keep}))
print("remaining by optional gap:",gaps)
print("remaining profile digest:",sha256(raw).hexdigest())
if "--profiles" in __import__("sys").argv:print(raw.decode())
