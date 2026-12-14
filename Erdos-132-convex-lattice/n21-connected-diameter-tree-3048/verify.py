# Finite roster coverage only; the cited antecedents are not executable claims.
rosters={(7,1,0),(7,1,1),(7,2,0),(8,2,1),(10,1,2)}
n=21
for r,u,i in sorted(rosters):
    covers=[]
    if r==7: covers.append(2957)  # original no-cut condition comes from 2941
    if r>=8 and 21<=n<=r+15 and i<=1: covers.append(3032)
    if r>=9 and 21<=n<=r+13 and i==2: covers.append(3036)
    assert len(covers)==1
    print((r,u,i),"->",covers[0])
print("all five original connected rosters covered")
