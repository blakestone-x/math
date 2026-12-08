from candidates import N, breadth, perm
from shadow import inclusion_tails, tails, parent_score_table
parent_scores=parent_score_table()
for c,s in enumerate(parent_scores):
    for g in range(N+1):
        q=perm(c,g)
        if breadth(q)>=4:
            continue
        h,event_count=inclusion_tails(q,5)
        assert event_count in (2,3) and h==tails(q,5)[0]
        print(c,g,s,*h)
