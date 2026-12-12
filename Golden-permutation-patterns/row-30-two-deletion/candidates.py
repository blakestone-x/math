from itertools import combinations

PARENT = (9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17)
N = len(PARENT)
def perm(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(N+1,)+p[g:]
def breadth(q,circ=False):
    n=len(q)
    return min(abs(q[i]-q[j])+(min(j-i,n-j+i) if circ else j-i) for i in range(n) for j in range(i+1,n))
def pat(q, deleted):
    z=tuple(x-sum(d<x for d in deleted) for x in q if x not in deleted)
    i=z.index(1)
    return z[i:]+z[:i]
def collisions(q):
    first={}
    result=[]
    for d in combinations(range(1,len(q)+1),3):
        w=pat(q,d)
        if w in first:
            result.append((first[w],d))
        else:
            first[w]=d
    return tuple(result)
if __name__=='__main__':
    for e in range(N):
        q=perm(0,e)
        print(e, (PARENT[e-1],PARENT[e]), breadth(q,True),collisions(q))
