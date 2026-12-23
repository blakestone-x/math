# Exact finite mesh fence verification: lattice basis length1 angle60.
FENCES={14:13,20:1,22:7,23:5,24:1,32:7,33:1,34:5,42:1,55:11,85:3}
DEN=10000
for k,t in FENCES.items():
    offset=125*t # t/80 in DEN units
    limit=k*(DEN*DEN//4)+DEN*DEN//1000
    points=[(i*DEN,j*DEN) for i in range(-8,9) for j in range(-8,9)]
    maxcount=0
    for a in range(offset,offset+DEN+1):
        n=0
        for x,y in points:
            u,v=a-x,offset-y
            if u*u+u*v+v*v<=limit:n+=1
        maxcount=max(maxcount,n)
    print(k,t,maxcount,flush=True)
    assert maxcount<k
print("All 110011 grid centers pass exact integer check")
