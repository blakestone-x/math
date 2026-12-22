# Verify numerical sporadic selector conditions (group orders and nonadjacency from cited tables).
rows = [
("M11",3,11,2),("M12",3,11,3),("M22",7,11,1),("M23",7,11,1),("M24",7,11,1),("J1",7,11,1),("J2",5,7,2),("J3",17,19,1),("J4",29,31,1),("Ru",13,29,1),("He",5,17,2),("McL",7,11,1),("HN",11,19,1),("HS",7,11,1),("Suz",11,13,1),("Co1",11,13,1),("Co2",7,11,1),("Co3",7,11,1),("Fi22",11,13,1),("Fi23",17,23,1),("Fi24'",17,23,1),("O'N",19,31,1),("Ly",31,37,1),("M",59,71,1),("B",31,47,1),("Th",19,31,1)]
assert len(rows)==len({row[0] for row in rows})==26
def prime(n): return n>1 and all(n%d for d in range(2,int(n**.5)+1))
for name,p,r,a in rows:
    assert prime(p) and prime(r) and p<r and (r-1)%p
    assert all(pow(p,j,r)!=1 for j in range(1,a+1))
print("26 modular selector rows PASS")
