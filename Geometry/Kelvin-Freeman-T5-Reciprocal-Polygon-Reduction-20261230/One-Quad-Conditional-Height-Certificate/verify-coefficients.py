from fractions import Fraction as F
import json,re
s=open(__import__('sys').argv[1]).read()
rows=json.loads(re.search(r'const ROWS=(\[.*?\]),SS=',s).group(1))
faces=[(5,4,0,1),(5,1,2),(5,2,3),(5,3,4),(6,0,1),(6,1,2),(6,2,3),(6,3,4),(6,4,0)]
reprs=[(0,1),(0,6),(1,2),(1,5),(1,6),(2,3),(2,5),(2,6)]
ends=[(0,4),(4,8),(1,5),(0,1),(4,5),(2,6),(1,2),(5,6)]
vperm=[0,4,3,2,1,5,6]
fperm=[0,3,2,1,8,7,6,5,4]
vertex=[5765858,6935256,6903560,6903560,6935256,7368254,7341022]
actual_edges={}
for fi,f in enumerate(faces):
    for a,b in zip(f,f[1:]+f[:1]):
        actual_edges.setdefault(tuple(sorted([a,b])),[]).append(fi)
face_data={i:[] for i in range(len(faces))}
seen=set()
for i,(e,ef,row) in enumerate(zip(reprs,ends,rows)):
    for refl in range(row['cnt']):
        ee=tuple(sorted(vperm[v] if refl else v for v in e)); ff=tuple(fperm[v] if refl else v for v in ef)
        assert ee not in seen and sorted(ff)==sorted(actual_edges[ee]);seen.add(ee)
        assert F(row['alpha'],row['cnt'])==vertex[ee[0]]+vertex[ee[1]]
        for fi,end in zip(ff,row['end']):
            assert end['deg']==len(faces[fi])
            face_data[fi].append((F(end['beta'],row['cnt']),tuple(F(x,row['cnt']) for x in end['ga']),tuple(F(x,row['cnt']) for x in end['eta'])))
assert seen==set(actual_edges)
budget=sum(vertex)
for fi,values in face_data.items():
    assert len(values)==len(faces[fi])
    assert all(x[0]==values[0][0] and x[1]==values[0][1] for x in values)
    assert all(sum(x[2][j] for x in values)==0 for j in range(3))
    budget+=values[0][0]*F(len(faces[fi])-2,2)
assert budget==23109697
def atan_bounds(x,m):
    a=sum(((-1)**i*x**(2*i+1)/F(2*i+1) for i in range(m)),F(0))
    b=a+(-1)**m*x**(2*m+1)/F(2*m+1)
    return min(a,b),max(a,b)
l,h=atan_bounds(F(1,5),20);l2,h2=atan_bounds(F(1,239),10)
piL=16*l-4*h2;piU=16*h-4*l2
assert F(3141592653589,10**12)<piL<piU<F(3141592653590,10**12)
pi=F(3141592653590,10**12)
cap=F(149841,10**6)
final=F(23109697,2*10**7)*pi+cap
target=F(75605,20000)
assert final<target
print('edges',len(seen),'faces',len(faces),'endpoint records',sum(map(len,face_data.values())),'eta components',3*len(faces),'B1 numerator',budget,'cap sum',cap,'full half bound',final,'margin',target-final)
for a,delta,mx in [(F(998,1000),F(64,1000),F(581,100)),(F(994,1000),F(110,1000),F(4619,1000))]:
    assert 2*(1-a)<delta**2
    inc=mx+8*F(22,7)*delta+4*F(22,7)*delta**2
    assert inc<F(75605,10000)
    print('face height',a,'upper surface area bound',inc,float(inc))
assert F(581,100)**2>F(135,4)
assert F(4619,1000)**2>F(64,3)
print('exact source maxima, Machin pi bracket, cluster cuts and all coefficients PASS')
