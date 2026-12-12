from generate import solve,edge,n
import collections
U=solve(3);assert len(U)==182
family=[u for u in U if sorted(collections.Counter(a for e in u for a in e).values())==[1,1,1,1,2]];assert len(family)==87
counts=collections.Counter()
for u in family:
 C=collections.Counter(a for e in u for a in e);a=next(a for a in C if C[a]==2);leaves={x+y-a for x,y in u if a in (x,y)}
 adj={edge(v,v+1)for v in C if (v+1)%n in C}
 if not adj:counts['separated']+=1
 elif adj=={tuple(sorted(leaves))}:counts[min(min((a-b)%n,(b-a)%n)for a,b in u)]+=1
assert counts=={'separated':19,5:12,6:8}
print('PASS independent index census:182total;87P3-plus-edge;39off-six sector=19fullyseparated+12siblingstep5+8siblingstep6.')
