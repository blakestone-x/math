def adjacent(u,v):
    return u != v and max(abs(u//3-v//3),abs(u%3-v%3)) <= 1

def valid(a):
    for i,v in enumerate(a):
        for indices in (range(i-1,-1,-1),range(i+1,len(a))):
            phase=0
            for j in indices:
                if adjacent(v,a[j]):
                    if phase==2:
                        return False
                    phase=1
                elif phase==1:
                    phase=2
    return True

front=[()]
counts=[len(front)]
for d in range(9):
    front=[seq+(v,) for seq in front for v in range(9)
           if v not in seq and valid(seq+(v,))]
    counts.append(len(front))
    if d==7:
        print("length-eight prefixes:",front)
assert counts == [1,9,72,504,2336,5208,3976,536,16,0]
assert not front
print("counts:",counts)
