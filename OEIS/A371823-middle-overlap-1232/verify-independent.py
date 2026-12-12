"""Independent all-pairs order checker for the four central-layer witnesses."""
P=(13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21)
data=[
 (19,True,(0,5,7,10,11,12,15,17,19,20,24,25,26,27,31,33)),
 (19,False,(4,5,6,10,14,16,17,19,20,21,24,26,27,28,29,32)),
 (20,True,(0,6,7,14,16,17,18,19,20,21,25,26,28,29,31,32)),
 (20,False,(1,5,7,9,10,11,12,13,20,21,24,25,26,28,31,32))]
def contains(host,pattern):
    def scan(start,out):
        j=len(out)
        if j==len(pattern): return True
        for i in range(start,len(host)-len(pattern)+j+1):
            if all((v<host[i])==(pattern[k]<pattern[j]) for k,v in enumerate(out)):
                if scan(i+1,out+(host[i],)): return True
        return False
    return scan(0,())
def full(g): return P[:g]+(34,)+P[g:]
for g,left,idx in data:
    common=full(g)[:g+1]+full(g)[g+2:]
    assert common==full(g+1)[:g]+full(g+1)[g+1:]
    val=[]
    for t in (g,g+1):
        w=tuple(full(t)[i] for i in idx)
        val.append(contains(P,w) or contains(common,w))
    assert val==[left,not left]
print("Independent all-pairs order checks passed on four length-16 witnesses.")
