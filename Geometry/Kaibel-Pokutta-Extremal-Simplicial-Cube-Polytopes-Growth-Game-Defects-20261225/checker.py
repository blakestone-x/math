"""Exact independent certificates for two antipodal-defect seeds.
All arithmetic uses Python integers, no floating hull or solver is needed.
Facet index sets were proposed by a floating hull, but this program verifies
strict supporting hyperplanes and closes every ridge, proving completeness.
"""
from itertools import combinations
from collections import Counter

SEEDS = {
4:"10011001 10001010 11100011 00000111 11100100 01101101 01011000 10100110 11111000 00101001 01110101 00010010 00011011 11010111 01100110 10011100",
3:"11011011 10111110 01110111 11000000 01101010 11101001 01011100 10100010 10010101 00111000 00000001 00010010 00111111 11000111 01100100 10001101",
}
FACET_MASKS = {
4:"027f,02bf,0377,03b7,067d,06bd,0775,07b5,0a5f,0a9f,0b57,0b97,0e5d,0e9d,0f55,0f95,126f,12af,1367,13a7,166d,1765,17a5,1a4f,1a8f,1b47,1b87,1e4d,1e8d,1f45,1f85,207f,20bf,2177,247d,24bd,2575,25b5,26ad,285f,289f,2957,2997,2c5d,2c9d,2d55,2d95,306f,30af,3167,31a7,32ad,346d,3565,35a5,362d,368d,36a5,36a9,36ac,384f,388f,3947,3987,3c4d,3c8d,3d45,3d85,427e,42be,4376,43b6,467c,46bc,4774,47b4,4a5e,4a9e,4b56,4b96,4bd2,4e5c,4e9c,4f54,4f94,526e,52ae,5366,53a6,566c,56ac,5764,57a4,5a4e,5a8e,5b46,5b86,5e4c,5e68,5e8c,5f44,5f84,607e,60be,6176,61b6,647c,64bc,6574,65b4,685e,689e,6956,6996,6c5c,6c9c,6d54,6d94,706e,70ae,7166,71a6,746c,74ac,7564,75a4,784e,788e,7946,7986,7c4c,7c8c,7d44,7d84,81b7,827b,82bb,8373,83b3,8679,86b9,8771,87b1,8a5b,8a9b,8b53,8b93,8bd2,8e59,8e99,8f51,8f91,926b,92ab,9363,93a3,9669,96a9,9761,97a1,9a4b,9a8b,9b43,9b83,9e49,9e68,9e89,9f41,9f81,a07b,a0b7,a0bb,a137,a173,a197,a1a7,a1b5,a1b6,a479,a4b9,a571,a5b1,a85b,a89b,a953,a993,ac59,ac99,ad51,ad91,b06b,b0ab,b163,b1a3,b469,b4a9,b561,b5a1,b84b,b88b,b943,b983,bc49,bc89,bd41,bd81,c27a,c2ba,c372,c3b2,c3d2,c678,c6b8,c770,c7b0,c9d2,ca5a,ca9a,cad2,cbc2,cbd0,ce58,ce68,ce98,cf50,cf90,d26a,d2aa,d362,d3a2,d6a8,d760,d7a0,da4a,da68,da8a,db42,db82,dc68,de28,de60,de88,df40,df80,e07a,e0ba,e172,e1b2,e478,e4b8,e570,e5b0,e85a,e89a,e952,e992,ec58,ec98,ed50,ed90,f06a,f0aa,f162,f1a2,f468,f4a8,f560,f5a0,f84a,f88a,f942,f982,fc48,fc88,fd40,fd80",
3:"027f,02bf,036f,03af,067d,076d,0a5f,0a9f,0abd,0b4f,0b8f,0bad,0cbd,0dad,0e3d,0e5d,0eb5,0eb9,0ebc,0f2d,0f4d,0fa5,0fa9,0fac,1277,12b7,1367,13a7,1675,16b5,1765,17a5,1a57,1a97,1b47,1b87,1e55,1e95,1f45,1f85,20bf,216f,21af,247d,24bd,256d,25ad,285f,289f,294f,298f,2c5d,2c9d,2d4d,2d8d,3077,30b7,31a7,3475,34b5,35a5,3857,3897,3947,3987,3c55,3c95,3d45,3d85,407f,427e,42be,436e,43ae,467c,46bc,476c,47ac,4a5e,4a9e,4ada,4b4e,4b8e,4e5c,4e9c,4f4c,4f8c,5276,52b6,5366,53a6,5674,56b4,5764,57a4,5a56,5a96,5b46,5b86,5e54,5e94,5f44,5f82,5f84,603f,605f,606f,6077,607b,607d,60be,616e,61ae,647c,64bc,656c,65ac,685e,689e,68da,694e,698e,6c5c,6c9c,6d4c,6d8c,7076,70b6,74b4,7856,7896,7946,7986,7c54,7c94,7d44,7d84,827b,82bb,836b,83ab,8679,86b9,8769,87a9,8a5b,8a9b,8ada,8b4b,8b8b,8e59,8e99,8f49,8f89,9167,9273,92b3,9363,93a3,9565,9671,96b1,9761,97a1,9a53,9a93,9b43,9b83,9e51,9e91,9f41,9f81,9f82,a07b,a0bb,a167,a16b,a1ab,a479,a4b9,a565,a569,a5a9,a85b,a89b,a8da,a94b,a98b,ac59,ac99,ad49,ad89,b067,b073,b0b3,b127,b147,b1a3,b1a6,b465,b471,b474,b4b1,b525,b545,b5a1,b5a4,b853,b893,b943,b983,bc51,bc91,bd41,bd81,c27a,c2ba,c2da,c36a,c3aa,c678,c6b8,c768,c7a8,caca,cad2,cad8,cb4a,cb8a,ce58,ce98,cf48,cf82,cf88,d166,d1a6,d272,d2b2,d362,d3a2,d474,d564,d5a4,d670,d6b0,d760,d782,d7a0,da52,da92,db42,dd82,de50,de82,de90,df02,df40,e07a,e0ba,e0da,e166,e16a,e1a6,e1aa,e474,e478,e4b8,e564,e568,e5a4,e5a8,e8ca,e8d2,e8d8,e94a,e98a,ec58,ec98,ed48,ed88,f066,f072,f074,f0a6,f0b2,f146,f186,f434,f454,f4a4,f4b0,f544,f584,f852,f892,f942,f982,fc50,fc90,fd40,fd80",
}

def det(a):
    """Integer Bareiss determinant with nonzero-pivot row swaps."""
    a=[list(row) for row in a]
    n=len(a)
    sign=1
    prev=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:
                return 0
            a[k],a[j]=a[j],a[k]
            sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                numerator=a[i][j]*pivot-a[i][k]*a[k][j]
                assert numerator%prev==0
                a[i][j]=numerator//prev
            a[i][k]=0
        prev=pivot
    return sign*a[-1][-1]

def verify(k):
    V=[tuple(map(int,v)) for v in SEEDS[k].split()]
    d=len(V[0])
    n=len(V)
    assert len(set(V))==2*d
    assert all(len(v)==d and set(v)<= {0,1} for v in V)
    assert all(sum(v[j] for v in V)==d for j in range(d))
    masks=[int(s,16) for s in FACET_MASKS[k].split(",")]
    assert len(set(masks))==len(masks)
    assert all(0<m<(1<<n) and m.bit_count()==d for m in masks)
    facets=[tuple(i for i in range(n) if m>>i&1) for m in masks]
    ridges=Counter()
    edges=set()
    for f in facets:
        mat=[(1,)+V[i] for i in f]
        normal=[(-1)**j*det([row[:j]+row[j+1:] for row in mat])
                for j in range(d+1)]
        assert any(normal)
        values=[sum(x*y for x,y in zip(normal,(1,)+v)) for v in V]
        assert all(values[i]==0 for i in f)
        outside=[values[i] for i in range(n) if i not in f]
        assert min(outside)>0 or max(outside)<0
        # Rank d of facet's homogeneous row matrix + any nonzero evaluation
        # proves full affine rank d+1 of total homogeneous point matrix.
        ridges.update(combinations(f,d-1))
        edges.update(combinations(f,2))
    # Every certified facet is a true simplex facet of the full-dimensional
    # hull. Each ridge has exactly two true containing facets. Closure under
    # ridge adjacency, plus connectedness of the dual facet graph, proves
    # this list complete. No numerical hull assumption is used.
    assert set(ridges.values())=={2}
    opposite=sum(tuple(1-x for x in v) in V for v in V)//2
    assert opposite==k
    assert n*(n-1)//2-len(edges)==k
    print("PASS",d,k,len(facets),len(ridges),k)

if __name__=="__main__":
    for k in sorted(SEEDS):
        verify(k)
