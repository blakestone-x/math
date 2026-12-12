"""Certified conservative scores for the 30 old rotations."""
PARENT=(12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20)
N=len(PARENT)
SCORE=781_538_861
from pathlib import Path
HERE=Path(__file__).resolve().parent

def word(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(N+1,)+p[g:]

def parents():
    values={}
    for line in (HERE/"parent-edge0-shadowed.txt").read_text().splitlines():
        c,v,k,s,tail,upper,loss,reduced,events=map(int,line.split())
        assert k==18 and s+tail==upper and upper-loss==reduced and v not in values
        values[v]=min(SCORE,reduced)
    assert values.keys()==set(PARENT)
    # Exact full scores of the first and second rotations of the old winning circle.
    values[12]=SCORE
    values[10]=781_190_123
    return [values[v] for v in PARENT]
