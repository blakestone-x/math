from translation import N,perm,parent_score_table,tails
from candidates import breadth
p=parent_score_table()
for c in range(N):
    for g in range(N+1):
        q=perm(c,g)
        if breadth(q,True)<4 and breadth(q)>=4:
            h,*_=tails(q,19)
            print(c,g,p[c],*h)
