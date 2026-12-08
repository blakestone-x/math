from translation import tails,N,perm,parent_score_table
import argparse
a=argparse.ArgumentParser()
a.add_argument("--cuts",type=int,nargs="*",default=range(N))
a.add_argument("--gaps",type=int,nargs="*",default=range(N+1))
args=a.parse_args()
p=parent_score_table()
for c in args.cuts:
    for g in args.gaps:
        h,*_=tails(perm(c,g),19)
        print(c,g,p[c],*h)
