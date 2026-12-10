'use strict';
const pp=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const Q32=[12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20];
const bin=(n,r)=>{if(r<0||r>n)return 0;let z=1;for(let i=1;i<=r;i++)z=z*(n+1-i)/i;return z};
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const assert=(ok,s)=>{if(!ok)throw Error(s)},PIN={"row-34-static-lowbreadth/one-swap-tails.txt":"ab9adecc126a875d65fa46eb9f15b828e1458d1d","row-34-static-complete/tails-g0.tsv":"3f05dd77eaae63f743f8a9c5ab3a47f6b24d919e","row-34-static-complete/tails-g1.tsv":"9fb613248dafb808365b84869a0122f9e4ccdfce","row-34-static-complete/tails-g2.tsv":"4edf3e8b22ce51f05387616c0e462395257bf6ad","row-34-three-seams/old-rotation-caps.tsv":"cf8706d0d5a6513c3a7263282ebbda8169215c9b","row-34-static-complete/all-1122-uppers.tsv":"5896bb88c483369bb504b0ca5b4e0ad02ac620e9","row-34-endpoint-overlap-bulk/verify.js":"3d8fd164ce14bbda306e92b4c41d93444fcb520a","row-34-triple-interior/pair-frontier.out":"a49a43d3aedb9d9c9b553385fcd88ddcbed06e5f","row-34-triple-interior/triple-frontier-22m.out":"5f4a7f49595a745ffdd78641317f595419c1aa08","row-34-shannon-781/shannon.out":"fe4b5e98c69bc3837cc75bc37efed7a12fd2bed3","row-34-shannon-781/shannon.layers":"4525bcc05916423aabfaf66b9e8b4dce5c7d5a4e","row-32-global/README.md":"78b39043f825dee8d1e9e7010e0cc220f1361b23","row-31-global/parent_caps_lib.py":"10be3a17a74fb859bfc9c9354487861072305741","row-32-global/parent-caps.txt":"b7309b46b9abd1ead1c4fd99dbbdfd38afa80940","row-33-paired-shadow/parent-caps.txt":"e1336414dea2a6eb9d1ecf8d3f66d91fe2d902df","row-32-global/tail-input.txt":"6b084cd4aa1a7f6350ea04f0ed1242f12abab736","row-33-seam-prefix/old-paired-tails.txt":"6056f175b69e8e563cb5c8397dd849a2e73fbc58","row-32-global/depth12-bounds.txt":"918e996a7569acbacffc0161f04b9c91bb6fca1b","row-33-finite-scope/survivor-tails.txt":"b54e35fabcb4b02a48e8ca9a6542a631e1dc7fbc","row-33-paired-shadow/tail-k15.txt":"e2f7f2c8ffdbafa9d0de1c1c3e5982500c5acec6","row-33-seam-prefix/prefix-input.txt":"1eb374dad9896dbe60af410d6558bd3fac9dfb71","row-33-seam-depth12/prefix-input.txt":"586f8c9c81f38a902f1978bb3f1d76c1547bf292","row-33-seam-depth13/prefix-input.txt":"d2e62c30709fdcef1b67d9e929f469cb477ad861","row-33-seam-prefix/depth11-bounds.txt":"db8501c6358ac8a1881739de4be40bd63ff51d3d","row-33-seam-depth12/depth12-bounds.txt":"25fdeb1521cadbc91ecc7c9cf0c2cd68d8390685"},G=process.argv[2];
if(!G)throw Error('use: node verify-row34-spine.cjs /path/to/Golden-permutation-patterns');
const files=Object.keys(PIN).map(k=>{const buf=fs.readFileSync(path.join(G,k));assert(crypto.createHash('sha1').update('blob '+buf.length+'\0').update(buf).digest('hex')===PIN[k],'pin '+k);return buf.toString()});
const records=s=>s.trim().split('\n').filter(k=>/^\d/.test(k)).map(k=>k.trim().split(/\s+/).map(Number));const T=13184901083,key=(c,g)=>34*c+g,W=Array(1122),caps=Array(1122),old=records(files[4]).map(r=>r[3]);const cand=(c,g,v,O)=>{let f=1,s=O;for(let j=0;j<=33;j++){if(j)f=Math.min(2**33,f*j);s+=Math.min(v[j],(Math.min(j,g)-Math.max(0,j-33+g)+1)*f)}return s};
for(let [c,g,e,u] of records(files[5])){assert(e===(c+g)%33,'circle');W[key(c,g)]=u}
for(let f of files.slice(0,4))for(let [c,g,o,...v] of records(f)){let k=key(c,g);assert(!caps[k]&&v.length===34&&cand(c,g,v,old[c])===W[k],'static lookup');caps[k]=v}
const upd=(c,g,x)=>{let k=key(c,g);W[k]=Math.min(W[k],x)};for(let r of [[13,3,13153148869],[13,0,13014986611],[12,33,13014986611],[0,33,13184577937]])upd(...r);for(let r of JSON.parse(files[6].split('const rows=')[1].split(';\n')[0]))upd(r.c,r.s,r.upper);
for(let f of files.slice(7,10))for(let [c,g,e,o,u] of records(f)){assert(e===(c+g)%33,'record circle');upd(c,g,u)}
for(let [c,g,o,...v] of records(files[10])){let k=key(c,g);assert(o===old[c]&&v.length===34,'Shannon row');caps[k]=caps[k].map((z,i)=>Math.min(z,v[i]))}
const cnt=()=>W.filter(x=>x<T).length,empty=()=>[...Array(33).keys()].filter(e=>!W.some((v,k)=>((Math.floor(k/34)+k%34)%33)===e&&v>=T)),base=W.slice();
assert(cnt()===819&&String(empty())==='10,12,13,16,17','781 baseline');console.log('prior exclusions',cnt(),'empty circles',empty().join(' '));

const rd=k=>files[Object.keys(PIN).indexOf(k)],rot=(v,c)=>v.slice(c).concat(v.slice(0,c));
const oldDrops=[[12,23,2,13260589474,13182807923],[12,30,9,13202592220,13124810669],[12,32,11,13188006249,13110224698],[13,1,14,13190810324,13113389698],[13,2,15,13195816281,13118395655],[13,6,19,13244186919,13166766293],[13,8,21,13241516806,13164096180],[13,22,2,13258197109,13180776483],[9,32,8,13186499546,13183869682],[32,8,7,13188927413,13183473631]];
for(let [c,g,e,a,b] of oldDrops){assert(W[key(c,g)]===a && b<T && (c+g)%33===e,'829 record');upd(c,g,b)}
assert(cnt()===829 && String(empty())==='9,10,11,12,13,14,15,16,17','829');console.log('completion exclusions',cnt(),'empty circles',empty().join(' '));
const Q={30:Q32.filter(v=>v<=30),31:Q32.filter(v=>v<=31),32:Q32,33:pp};
let P={30:[],31:records(rd('row-32-global/parent-caps.txt'))[0],32:records(rd('row-33-paired-shadow/parent-caps.txt'))[0],33:old.slice()};
assert(rd('row-31-global/parent_caps_lib.py').includes('PARENT=('+Q[30].join(',')+')')&&rd('row-31-global/parent_caps_lib.py').includes('values[10]=781_190_123')&&Q[30][23]===10,'row 30 exact seed');P[30][23]=781190123;
const L={32:['row-32-global/tail-input.txt','row-33-seam-prefix/old-paired-tails.txt'],33:['row-33-finite-scope/survivor-tails.txt','row-33-paired-shadow/tail-k15.txt','row-33-seam-prefix/prefix-input.txt','row-33-seam-depth12/prefix-input.txt','row-33-seam-depth13/prefix-input.txt']};
const D={32:['row-32-global/depth12-bounds.txt'],33:['row-33-seam-prefix/depth11-bounds.txt','row-33-seam-depth12/depth12-bounds.txt']}, A={31:[23,24],32:[12,13,15,24,25],33:[4,5,25,26,28]};
const lookup=(f,r,g)=>records(rd(f)).find(x=>x[0]===r&&x[1]===g);
for(let n=31;n<=33;n++) for(let c of A[n]){
  let m=n-1,word=rot(Q[n],c),g=word.indexOf(n),z=word.filter(x=>x!==n),r=Q[m].indexOf(z[0]);assert(String(rot(Q[m],r))===String(z),'literal old rotation');
  let src='endpoint',U;
  if(g===0||g===m){U=2*P[m][r]+1}
  else{let v=Array(m+1),f=1;for(let j=0;j<=m;j++){if(j)f=Math.min(2**m,f*j);v[j]=Math.min(bin(m,j),(Math.min(j,g)-Math.max(0,j-m+g)+1)*f)}
    for(let file of L[n]){let row=lookup(file,r,g);if(row){assert(row.length===m+4,'layer width');for(let j=0;j<=m;j++)v[j]=Math.min(v[j],row[3+j])}}
    let sum=a=>a.reduce((s,x)=>s+x,0),h=sum(v);src='layers';for(let file of D[n]){let row=lookup(file,r,g);if(!row)continue;let [,,d,,done,t]=row,y=done+Math.min(t,sum(v.slice(d+1)));if(y<h){h=y;src=file+'@'+d}}
    U=P[m][r]+h;
  }
  assert(Number.isSafeInteger(U)&&U<P[n][c],'rotation improvement'); console.log('rotation',n,c,r,g,P[n][c],U,src);P[n][c]=U;
}
for(let c of A[33])for(let g=0;g<=33;g++){let k=key(c,g),a=W[k],b=cand(c,g,caps[k],P[33][c]);if(g===0||g===33)b=Math.min(b,2*P[33][c]+1);upd(c,g,b);if(a>=T&&W[k]<T)console.log('drop',c,g,(c+g)%33,a,W[k])}
assert(cnt()===835&&String(empty())==='4,5,9,10,11,12,13,14,15,16,17,25,26','conclusion');console.log('strictly excluded',cnt(),'remaining',1122-cnt(),'empty circles',empty().join(' '));
