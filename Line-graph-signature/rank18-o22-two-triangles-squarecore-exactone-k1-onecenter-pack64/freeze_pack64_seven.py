#!/usr/bin/env python3
"""Freeze the exact seven new witness inputs and budgets, without running any witness."""
import hashlib
import sys
from pathlib import Path

# logical id, active, postpent, old, pure, direct, direct-active, maximum direct per row,
# max postpent per row, exact core records, active clean-hex types, clean-hex incidences,
# pre fold, manifest fold, verdict fold, SHA rows/cores/projected receipt.
SPECS = {
512:(104,129509,110060,8669,10780,96,1915,11011,5,93,168,
     "b3de6f624159d1d7","ecff419bb9146fd4","828b1c22ad6f9a02",
     "d571b6317510b4a3e14631c41b9564287838bbb2913a2a5c8e146ba8f1c20344",
     "bfa0c0ae60eb4b53d087b85f15532510a4cf95afe90368ad42fb697db35e4531",
     "fff146eb52268719d378ee9896f15782a8e3b0b0e0eab67f5c3aed1b46df9103"),
513:(113,347018,326217,6428,14373,104,1953,11011,5,104,289,
     "4e4359223f99a9bb","e31efe67319ac6e0","30dc0e6293ea9837",
     "f00ec9fe2c2dced37d677223157f75b9eed279f1ed7d665f9eeab44057bee085",
     "af540d33d0ac465e8d224656d36ebfa0ff1e3c090cdbe74fc870ed25f437c4be",
     "603235ac0c1655acdf7da1829644bcfe3a474788300330aece23663f81f09b33"),
514:(108,222575,207586,4520,10469,97,973,11011,8,103,234,
     "ddd3e3b21a17350f","2e6b15043ad1c438","dd52518209a781e3",
     "ecefc4ccf6757032e51a65773718c4ac83cf9c042a709c5cd79ee844387bbfa4",
     "0bfdce58e767a98831a2c08b1c74e07fd432d0d271c5c4f530c21aabf9aed6f9",
     "0b865f07dec4ca0e3efacbcb524c1fa31ce9a0a0cd9662613fc69979b7454b8f"),
515:(110,190106,177801,3174,9131,104,1680,11011,6,106,243,
     "b2bf2c392ef2496e","285fca55286ab630","2badffbc37a00a05",
     "8c3642c55c769e921d6fc67571fcb1c7b868b0f9393870a5870d116aa4491351",
     "72175d6a2f4f88e4c93ef5ed3c5adc401ba3230ed10f13a6f583c9a04e0735fc",
     "6b143e6797e048f76ede840c3c1dec8f2da6729e449f2cb9cc7987e84a4d36ec"),
516:(109,142952,132269,3215,7468,98,1680,11011,4,101,231,
     "154c25f870bd168e","d10a01a65f67df00","e1ff1d9417e2a38b",
     "c400f25b871a26b7e998456150d3ccd4c03cf3339fc571f4d65ecf08dd642a2e",
     "fa3b2e52f2c84ef8def344e7b79bde1893b9915a991dd9928426305edb12d6a1",
     "498f94eb071132b37b743f114b8c536df76b6b550b2cb3dc707aa8b1e5380f41"),
517:(106,143522,130718,4120,8684,100,1915,11011,5,89,160,
     "a3e9fa714bd4b456","d8e0a11401a5a590","7246ec91d901d81f",
     "b69487e95911b3d981ef74cdacab055fb0225a4461b8955fe9ab2611a9ba5612",
     "ce79e3960db4de47b3f8ab9fb162cb60243c5ab2df1cd4e944ff9a6330ad2351",
     "49d0eaa53117efdf66223256368d68b799b4b0a9a5ad46f8d07341e59f9483ae"),
519:(111,186953,178821,2149,5983,97,1129,11011,7,108,274,
     "3e67bb24a5fce533","a25d007bd7f371c0","4a774acb88ae7974",
     "c097d2b02d2e25f74e55270f8da9e0630137f420dc6f0c32141812ee131e40c3",
     "e0fc6ef147d63cbd8e08c1013f0ee0f31e705d2afd0f076bb26cb0ad8c868b10",
     "b1276d30695d0ddada0c7ef7a11f7120920ca540403a49ff5126c11b986b4cb5"),
}

def interval(j):
    return (j*116216//1024,(j+1)*116216//1024)

def sha(b):
    return hashlib.sha256(b).hexdigest()

def projected():
    assert list(SPECS) == [512,513,514,515,516,517,519]
    return SPECS.items()

def main(src, out):
    expected = {
      "pack-64-rows.txt": "ff9121928c2579141575a958311b3101a6345f6acc52d6243b1155749fed7ce1",
      "pack-64-cores.txt": "3d1aba37e66d23ae5c55f50448693097dfc3d4d1cd94b0772292cb2796325a08",
      "pack-64-hex-final.txt": "fbf70b9dd47423ad09efdf3b422d260719c7ea701c93867a24b80ec81596d25f",
    }
    data={f:(src/f).read_bytes() for f in expected}
    assert {f:sha(b) for f,b in data.items()} == expected
    p=data["pack-64-hex-final.txt"].splitlines(keepends=True)
    r=data["pack-64-rows.txt"].splitlines(keepends=True)
    c=data["pack-64-cores.txt"].splitlines(keepends=True)
    assert len(r)==907 and len(c)==42
    assert r==sorted(r,key=lambda q:int(q.split()[1])) and len(set(r))==len(r)
    assert p[-1].strip()==b"pack 64 rows 907 active 862 square 9986977 post 1424788 old 1322043 pure 33509 direct 69236 direct-active 773 core-decodes 42 dp 39252 expansions 0 witnesses 0"
    start,_=interval(512)
    out.mkdir(exist_ok=False)
    redacted=[]
    for j,spec in projected():
        active,n,old,pure,direct,ad,md,mp,nc,clean,ci,fdpre,fdman,fdver,hr,hc,hv=spec
        a,b=interval(j)
        size=b-a
        d=a-start
        folded=p[d+2*(j-512):d+2*(j-512)+size+2]
        assert sha(b"".join(folded))==hv
        assert folded[-2] == f"logical {j} rows {size} active {active} square {11011*size} post {n} old {old} pure {pure} direct {direct} direct-active {ad} max-direct {md}\n".encode()
        f=folded[-1].decode().split()
        assert f[:5]==["folds",str(j),fdpre,fdman,fdver] and f[-4:]==["clean-types",str(clean),"clean-incidences",str(ci)]
        before=r[d:d+size]
        assert len(before)==size
        rt=[row.split() for row in before]
        vt=[row.split() for row in folded[:-2]]
        assert all(len(q)==11 and len(z)==9 and q[0]==b"row" and z==q[:5]+[b"1",b"1"]+q[5:7] for z,q in zip(rt,vt,strict=True))
        assert all(int(t[6])==sum(int(x) for x in t[7:10]) for t in vt)
        assert max(int(t[6]) for t in vt)==mp and max(int(t[9]) for t in vt)==md
        coreids={int(t[3]) for t in rt}
        core=[u for u in c if int(u.split()[2]) in coreids]
        assert len(core)==len(coreids)==nc
        assert {int(u.split()[2]) for u in core}==coreids
        for label,lines,h in (
            ("rows",before,hr),("cores",core,hc),("projected-receipt",folded,hv)
        ):
            fn=f"block{j}-{label}.txt"
            buf=b"".join(lines)
            assert sha(buf)==h
            (out/fn).write_bytes(buf)
            print(h,fn)
        redacted.append((size,active,n,old,pure,direct,ad))
        print(f"budget {j} ordinals [{a},{b}) {size} rows {active} active {n} projected {direct} direct {md}/type {nc} cores")
    assert tuple(map(sum,zip(*redacted)))==(793,761,1362635,1263472,32275,66888,696)

if __name__=="__main__":
    if len(sys.argv)!=3:
        sys.exit("usage: freeze_pack64_seven.py prior-packed-checked-output new-output-dir")
    main(*map(Path,sys.argv[1:]))
