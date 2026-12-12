#!/usr/bin/env python3
"""Read frozen p71 metadata; emit exactly one authenticated terminal input."""
import hashlib
import json
from pathlib import Path
import sys
BLOCK_SHA = ["cb349ebdf0f70a880e6951d1761c0df2a42ba9cc585f484ac7394eaf0b068e4d","e42f7ea4ae98bd4415da0a6097bb18cc45e12d7c60c7867b2fb0d57247d22943","ef20bfc778c1fb0977317cc27315b28d14506e21a40fe1a4285450c664d810f7","ed0b843688646f02a3fa01b4fe637d5dec8c75f7ee9bae242cf7cdc398748227","845c36e3dcccf71e1cbf3ce86e172f39fc1913234eeedc31c9071a0f6ccb30fa","30e40847d5c603190f0f86e9038bf825024d2dd19185191d003789cc6411b9c2","2ce18262a802a42f89be51b8574b7844e54da9e469d48c11cd26efdf7a15d71a","eaa41e254097f114ff4ce24ddbd4fec94de0b2c9d05078ce5677c702657bff65","7b88eb79bbf5a91782dcf330d497c6f967cbbd2e401efdcabbdf4938c6a610cf"]
META = [[0,80,80,17955,18141,"bc376f017313015555a15dec69c46327516aefc5873150da6c02e53d0910cc2f"],[80,131,51,54168,11934,"2485c0844c2b871dbf244c287a621bb786eb441eb0f7b5bdaa79ffd91c6afa67"],[131,153,22,52569,5265,"e1f0a969caf7c9fd52505630b9b0a320c81df30d0a8713d3412a71341d0f731d"],[153,168,15,52734,3588,"3e23f96f9f0d5107edcfde0bb3acd0a51a08fc9e71b966878f698bf62fcc1bf5"],[168,180,12,52851,2868,"7381182212ffa7f88717fb4516bc575aaea31005e064cdd271bc560764954266"],[180,192,12,53693,2862,"49b9cc6c4383c187feaa5111b9b0dc019ccd427c998ea9b8934aebc485792f36"],[192,206,14,54156,3321,"1a50d367ff21abeb6e0f9f1e2c67a41027152ee2222481557465ed4f492290e8"],[206,220,14,52443,3318,"1e0dc9ab70b08a43e909779db4c3be34ed54a810b802d4804d101aafd0c1a137"],[220,238,18,54619,4276,"e7c5a0aa63477b3c5cbaaaf719297020e69159f3680de3a259f792d1e5b4a4df"],[238,318,79,19611,18239,"d0f55ce05aad623fa91574f83c6ec43ddd292b195cae6ed2d7b6b0a4216d0c99"],[318,383,65,52952,15024,"cd2ff0cb11c8c81d3cf34ec1ac61b31efb0415065a2da8ad825078eb38058ea4"],[383,397,14,51009,3318,"1f6317a49a11e9260878796f216e6634b0c8a4cb823180cbb9a420715655d80f"],[397,452,55,54948,12683,"d7802727789db2e519570ab16e860311200acbc2cfb5f512641af8f185c78e4d"],[452,490,38,54806,8803,"a6f4bfe8a052099f6b8923475215366a4b7f52c4519cf3f828893eb19587530e"],[490,543,53,54619,12203,"a2f6d49e2d09950c693f25d4b973d0a53da1e2898c450a503ab67399c0aca32b"],[543,609,66,51798,15192,"a551ec4eef7d453fe2d0b74b25c3cd03382bea784035f59dbcd5aeddefb3bb34"],[609,662,53,51643,12290,"5681f7bca62e436db7baa131236c107851749da5e4b6f0fc5ad65af7e2efebd6"],[662,705,43,51848,10024,"8b10352ae96313d7a7fb8171104a4c706d77085c18e6d7305bf74d0e9eb7d6da"],[705,720,15,22676,3500,"731dd05e151f05349b657b624ae8ad6866a53b52d91810e6496ac5378154c8f3"]]
def need(ok, message):
    if not ok:
        raise SystemExit(message)
def sha(value):
    return hashlib.sha256(value).hexdigest()
def main():
    need(len(sys.argv) == 3 and sys.argv[1] in [str(j) for j in range(1,20)],
         'usage: bounds.py 1..19 DIRECTORY_OF_FROZEN_BLOCK71_FILES')
    j = int(sys.argv[1])
    folder = Path(sys.argv[2])
    lo,hi,count,slots,size,expected = META[j-1]
    rr=[]
    for i in range(lo//80+1,(hi-1)//80+2):
        data=(folder/f'block71-{i}.ndjson').read_bytes()
        need(sha(data)==BLOCK_SHA[i-1], 'original preflight block hash mismatch')
        a=json.loads(data)
        need(a['selector']=='71' and a['block']==i and a['item']['lo']==80*(i-1), 'original block label')
        for ordinal,row in enumerate(a['rows'],a['item']['lo']):
            if ordinal==258:
                need(row['V']==[71,79,1823], 'omitted pilot identity')
                continue
            if lo<=ordinal<hi:
                rr.append(row)
    need(len(rr)==count and sum(r['slots'] for r in rr)==slots, 'fixed selector quota mismatch')
    out=''.join(json.dumps(r,separators=(',',':'))+'\n' for r in rr).encode()
    need(len(out)==size and sha(out)==expected, 'exact selector input hash mismatch')
    sys.stdout.buffer.write(out)
if __name__=='__main__':
    main()
