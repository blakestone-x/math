#!/usr/bin/env python3
"""Extract exactly one authenticated (67,79) near-remainder bounds selector."""
from pathlib import Path
import json
import hashlib
import sys
META=[{"range":[0,24],"prefixes":24,"columns":1472,"slots":53100,"bytes":5153,"digest":"ff0e5406c37b9a1baae1f4d7f3d2f761054a4f08238e502b1ac322effc58e8af"},{"range":[24,32],"prefixes":8,"columns":958,"slots":51331,"bytes":1767,"digest":"b0d61e202800ed1993f9fa29ca0af7f87cf74a18eb5c23ff5b6f9cf0f4e45d9c"},{"range":[32,37],"prefixes":5,"columns":770,"slots":47578,"bytes":1114,"digest":"2631ff036ec652e0be8d682b0a51bfff549627a398fba502f174c00c4a8d791f"},{"range":[37,40],"prefixes":3,"columns":551,"slots":45162,"bytes":678,"digest":"4848be8bc5c94b03f3f1cef9888cadcd1aa8d264dba25fd994916f308bf7961f"},{"range":[40,42],"prefixes":2,"columns":308,"slots":39339,"bytes":448,"digest":"d03ef40a90e67dbf55594cfdcb9c515bb0f4a0f8f05ec3db021813df477a0ee5"},{"range":[42,44],"prefixes":2,"columns":319,"slots":42237,"bytes":448,"digest":"3075b3d5d664b6f800dc60ebfaa7f3c3f290846aa24afe362a701a0ab6245766"},{"range":[44,46],"prefixes":2,"columns":329,"slots":45008,"bytes":448,"digest":"8baffc2f0f1a5b9791ecc6bd8735dfe2fa5329899b6fdd933c4a92ec56d70d16"},{"range":[46,48],"prefixes":2,"columns":341,"slots":48310,"bytes":448,"digest":"28699e0317068c131c53e3e9df0a628f83e832ceecf1aa47c6dc694e13ad9c9f"},{"range":[48,50],"prefixes":2,"columns":327,"slots":45750,"bytes":448,"digest":"e63ed88ef603153522c8b923766748193b1b32f4cf847751f00e686105279f0d"},{"range":[50,53],"prefixes":3,"columns":415,"slots":53793,"bytes":672,"digest":"ecc2e830b0efcd3b404319d1b3b141284a32afc02bbff9af73ae3038a32e6184"},{"range":[53,56],"prefixes":3,"columns":355,"slots":43502,"bytes":672,"digest":"d473d94572b799de761afad293cf6ec6b4ed0245b938ea776cd3ccfe320531f0"},{"range":[56,60],"prefixes":4,"columns":410,"slots":48444,"bytes":891,"digest":"11cc9e84409dc9528e2b9d3fb8be289710369b075362b353176ce840f2890844"},{"range":[60,65],"prefixes":5,"columns":448,"slots":51885,"bytes":1093,"digest":"0ec527f0d0c1301d7ec4dcb767216143676cf36f1a358a4b258ac11ed2f235a0"},{"range":[65,71],"prefixes":6,"columns":472,"slots":54708,"bytes":1302,"digest":"55a8d321cbc5583be579e6a16302fa6435cfb5e63f503525c8a06186b6f69b98"},{"range":[71,105],"prefixes":33,"columns":950,"slots":51008,"bytes":6998,"digest":"e54682e28c385de0980a9a27f707526c99c8a80ca42e6b717e7dc4120ec69d5f"},{"range":[105,109],"prefixes":4,"columns":284,"slots":44180,"bytes":897,"digest":"fc23ac48010a436bd409c352d7d8eaf701ef3cd07f699d7732e17fc7d2d905b8"},{"range":[109,113],"prefixes":4,"columns":326,"slots":53746,"bytes":894,"digest":"66dcc39ec6e80b45592f8dcf9491bf9b5dd7bb22df013a8322e7ab8f58030661"},{"range":[113,116],"prefixes":3,"columns":276,"slots":47901,"bytes":671,"digest":"57424fd3917b71fd5ddb4150f49dbd2ffb935cc7a6e4f9005ceea0ab4fdbc7a6"},{"range":[116,120],"prefixes":4,"columns":298,"slots":50255,"bytes":894,"digest":"770d56954fec0cbb9cd085c32638e5df5a7771e1aafb452f0eb063a0b6f44d68"},{"range":[120,129],"prefixes":9,"columns":344,"slots":54298,"bytes":1990,"digest":"770f5ab85a8ed457f2204985fb477ecb981e0cde241ce5de1b211c4b95659a59"},{"range":[129,144],"prefixes":14,"columns":152,"slots":23356,"bytes":3037,"digest":"88677e0f3389d80122d96705c69496c8f182d8dac7d0e25b418fc3082fd575ba"}]
def sha(b):
    return hashlib.sha256(b).hexdigest()
def check(x,m):
    if not x: raise SystemExit(m)
def main():
    check(len(sys.argv)==4 and sys.argv[1] in [str(i) for i in range(1,22)],
        'usage: bounds.py 1..21 PREFLIGHT_ROWS_1 PREFLIGHT_ROWS_2')
    data=Path(sys.argv[2]).read_bytes()+Path(sys.argv[3]).read_bytes()
    check(sha(data)=='11b5cb93424a9e869656a59bcff89f98f4480d1829fc7d981a699650cffc7269','original affine prefix rows changed')
    meta=META[int(sys.argv[1])-1];lo,hi=meta['range']
    rows=[json.loads(x) for x in data.splitlines()]
    check(len(rows)==144 and [rows[87]['u'],rows[87]['e']]==[79,15] and [rows[143]['u'],rows[143]['e']]==[79,71],'original order and pilot locations')
    ret=[r for r in rows[lo:hi] if (r['u'],r['e']) not in [(79,15),(79,71)]]
    out=''.join(json.dumps(r,separators=(',',':'))+'\n' for r in ret).encode()
    check(len(ret)==meta['prefixes'] and len(out)==meta['bytes'] and sha(out)==meta['digest'],'immutable target selector')
    sys.stdout.buffer.write(out)
if __name__=='__main__':
    main()
