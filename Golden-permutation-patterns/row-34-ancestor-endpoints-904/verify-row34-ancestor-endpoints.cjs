// Exact A371823 parent-cone and endpoint certificate. See manuscript for mode dependencies.
const logger=console.log;console.log=(...a)=>{if(process.argv.includes('--verbose')||['exact rotation','validated parent caps','endpoint upper','interior upper','certified totals'].includes(a[0]))logger(...a)};
'use strict';
const pp=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const Q32=[12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20];
const bin=(n,r)=>{if(r<0||r>n)return 0;let z=1;for(let i=1;i<=r;i++)z=z*(n+1-i)/i;return z};
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const assert=(ok,s)=>{if(!ok)throw Error(s)},PIN={"row-34-static-lowbreadth/one-swap-tails.txt":"ab9adecc126a875d65fa46eb9f15b828e1458d1d","row-34-static-complete/tails-g0.tsv":"3f05dd77eaae63f743f8a9c5ab3a47f6b24d919e","row-34-static-complete/tails-g1.tsv":"9fb613248dafb808365b84869a0122f9e4ccdfce","row-34-static-complete/tails-g2.tsv":"4edf3e8b22ce51f05387616c0e462395257bf6ad","row-34-three-seams/old-rotation-caps.tsv":"cf8706d0d5a6513c3a7263282ebbda8169215c9b","row-34-static-complete/all-1122-uppers.tsv":"5896bb88c483369bb504b0ca5b4e0ad02ac620e9","row-34-endpoint-overlap-bulk/verify.js":"3d8fd164ce14bbda306e92b4c41d93444fcb520a","row-34-triple-interior/pair-frontier.out":"a49a43d3aedb9d9c9b553385fcd88ddcbed06e5f","row-34-triple-interior/triple-frontier-22m.out":"5f4a7f49595a745ffdd78641317f595419c1aa08","row-34-shannon-781/shannon.out":"fe4b5e98c69bc3837cc75bc37efed7a12fd2bed3","row-34-shannon-781/shannon.layers":"4525bcc05916423aabfaf66b9e8b4dce5c7d5a4e","row-32-global/README.md":"78b39043f825dee8d1e9e7010e0cc220f1361b23","row-31-global/parent_caps_lib.py":"10be3a17a74fb859bfc9c9354487861072305741","row-32-global/parent-caps.txt":"b7309b46b9abd1ead1c4fd99dbbdfd38afa80940","row-33-paired-shadow/parent-caps.txt":"e1336414dea2a6eb9d1ecf8d3f66d91fe2d902df","row-32-global/tail-input.txt":"6b084cd4aa1a7f6350ea04f0ed1242f12abab736","row-33-seam-prefix/old-paired-tails.txt":"6056f175b69e8e563cb5c8397dd849a2e73fbc58","row-32-global/depth12-bounds.txt":"918e996a7569acbacffc0161f04b9c91bb6fca1b","row-33-finite-scope/survivor-tails.txt":"b54e35fabcb4b02a48e8ca9a6542a631e1dc7fbc","row-33-paired-shadow/tail-k15.txt":"e2f7f2c8ffdbafa9d0de1c1c3e5982500c5acec6","row-33-seam-prefix/prefix-input.txt":"1eb374dad9896dbe60af410d6558bd3fac9dfb71","row-33-seam-depth12/prefix-input.txt":"586f8c9c81f38a902f1978bb3f1d76c1547bf292","row-33-seam-depth13/prefix-input.txt":"d2e62c30709fdcef1b67d9e929f469cb477ad861","row-33-seam-prefix/depth11-bounds.txt":"db8501c6358ac8a1881739de4be40bd63ff51d3d","row-33-seam-depth12/depth12-bounds.txt":"25fdeb1521cadbc91ecc7c9cf0c2cd68d8390685"},G=process.argv[2];
if(!G)throw Error('use: node verify-row34-cones.cjs /path/to/Golden-permutation-patterns');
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
const bit=i=>1n<<BigInt(i-1),pc=x=>{let i=0;while(x){x&=x-1n;i++}return i},maxbit=bit(34),N=33;
function order(cubes,mode){let o=Array.from({length:33},(_,i)=>i+1);let selected=0n,rank=[];while(o.length){let score=o.map(x=>{let ans=0;for(let [a,b] of cubes){let mask=a|b;if(mask&bit(x)){let cnt=pc(mask),fill=pc(mask&selected);ans+=2**(-cnt*(mode===1?.7:1)+fill*(mode===1?.3:.6))}}return ans}),i=score.indexOf(Math.max(...score));rank.push(o[i]);selected|=bit(o[i]);o.splice(i,1)}return rank}

function bdd(cubes,o,cap=1500000){
 const N=o.length,lev=[N,N],lo=[0,1],hi=[0,1],M=Array.from({length:N},()=>new Map),FACTOR=cap+5;let visits=0;function node(v,a,b){if(a===b)return a;const k=a*FACTOR+b;let n=M[v].get(k);if(n!==undefined)return n;n=lev.length;if(n>=cap)throw Error('bdd budget');M[v].set(k,n);lev.push(v);lo.push(a);hi.push(b);return n}
 let parts=cubes.map(([y,n])=>{let t=1;for(let i=N-1;i>=0;i--){let b=bit(o[i]);if(y&b)t=node(i,0,t);if(n&b)t=node(i,t,0)}return t});
 function merge(x,y){const cache=new Map;function rec(a,b){if(a===b||b===0||a===1)return a;if(a===0||b===1)return b;if(a>b){const h=a;a=b;b=h}const k=a*FACTOR+b;let v=cache.get(k);if(v!==undefined)return v;visits++;let l=Math.min(lev[a],lev[b]);v=node(l,rec(lev[a]===l?lo[a]:a,lev[b]===l?lo[b]:b),rec(lev[a]===l?hi[a]:a,lev[b]===l?hi[b]:b));cache.set(k,v);return v}return rec(x,y)}
 // Cluster cube terms by first relevant variable and lexicographic suffix so conjunctions share suffix nodes.
 parts.sort((a,b)=>lev[b]-lev[a]||a-b);
 while(parts.length>1){let next=[];for(let i=0;i<parts.length;i+=2)next.push(i+1<parts.length?merge(parts[i],parts[i+1]):parts[i]);parts=next}
 const top=parts[0];let memo=new Map,bc=Array.from({length:N+1},(_,i)=>Array.from({length:i+1},(_,j)=>bin(i,j)));function cnt(u,start){const v=lev[u];if(start<v){let z=cnt(u,v),r=Array(N-start+1).fill(0),b=bc[v-start];for(let i=0;i<b.length;i++)for(let j=0;j<z.length;j++)r[i+j]+=b[i]*z[j];return r}
 if(u<2)return [u];let z=memo.get(u);if(z)return z;let a=cnt(lo[u],v+1),b=cnt(hi[u],v+1);z=Array(N-v+1).fill(0);for(let j=0;j<a.length;j++)z[j]+=a[j];for(let j=0;j<b.length;j++)z[j+1]+=b[j];memo.set(u,z);return z}
 const rm=cnt(top,0);return {nodes:lev.length,reached:memo.size,visits,tail:rm.map((z,i)=>bc[N][i]-z)}}

function blocks(cubes,h,ord,opts={}){let sums=Array(ord.length+1).fill(0),N=ord.length,B=Array.from({length:34},(_,a)=>Array.from({length:a+1},(_,b)=>bin(a,b)));
let max=0,calls=0,skip=0,vis=0;const pre=ord.slice(0,h),aft=ord.slice(h),mask=pre.reduce((s,v)=>s|bit(v),0n);for(let n=0;n<2**h;n++){if(opts.only!==undefined&&n!==opts.only)continue;let yes=0n,s=0;for(let i=0;i<h;i++)if((n>>i)&1){yes|=bit(pre[i]);s++}const no=mask^yes;let c=[];for(let [a,b] of cubes)if(!(a&no)&&!(b&yes)){let aa=a&~mask,bb=b&~mask;if(!aa&&!bb){c=null;break}c.push([aa,bb])}if(!c){skip++;continue}if(!c.length){for(let i=0;i<=N-h;i++)sums[s+i]+=B[N-h][i];continue}
 c.sort((u,v)=>pc(u[0]|u[1])-pc(v[0]|v[1]));c=c.filter(([a,b],i)=>!c.slice(0,i).some(([y,x])=>(y&a)===y&&(x&b)===x));
 let r=bdd(c,aft,opts.cap||200000);calls+=r.nodes;max=Math.max(max,r.nodes);vis+=r.visits;/* bdd() returns complement counts */
 for(let i=0;i<=N-h;i++)sums[s+i]+=r.tail[i];}
 return {max,calls,vis,skip,tail:sums}}
function allAnchors(q,h,lim=4000000){const n=q.length,pos=[];q.forEach((v,i)=>pos[v]=i);const ed=[];let all=(1n<<BigInt(n))-1n,M=bit(n),seen=0,source=0,by=new Map,ar=Array(35).fill(0),calls=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){let a=q[i],b=q[j],A=bit(a),B=bit(b),D=0n;for(let z of q)if((pos[z]-i)*(pos[z]-j)<=0||(z-a)*(z-b)<=0)D|=bit(z);if(pc(D&~M)<=h)ed.push([i,j,a,b,A,B,D])}
function dfs(I,D,A,B,k){if(++calls>lim)throw Error('visit cap '+calls);for(let t=0;t<I.length;t++){let idx=I[t],e=ed[idx],d=D|e[6];if(pc(d&~M)>h)continue;let a=A|e[4],b=B|e[5];ar[k]++;if(a>b && (!(d&M)||a&M)){let y=a|M,no=d&~a,target=b|((d&M)?0n:M);let key=(y<<BigInt(n))|no;if(!by.has(key)||by.get(key)[2]>target)by.set(key,[y,no,target]);source++}
let J=[];for(let u=t+1;u<I.length;u++){let e2=ed[I[u]];if(e2[0]>e[0]&&e2[1]>e[1]&&(e[2]-e2[2])*(e[3]-e2[3])>0)J.push(I[u])}if(J.length)dfs(J,d,a,b,k+1)}}
dfs(ed.map((_,i)=>i),0n,0n,0n,1);let list=[...by.values()].map(([y,n,t])=>[y,n,t,pc(y|n)]).sort((x,y)=>x[3]-y[3]);let aMap=new Map,kept=[];for(let [y,n,t] of list){let yes=y^M,omit=false;for(let b=yes;;b=(b-1n)&yes){let prev=aMap.get(b);if(prev&&prev.some(w=>(n&w)===w)){omit=true;break}if(!b)break}if(!omit){let l=aMap.get(yes)||[];l.push(n);aMap.set(yes,l);kept.push([y,n,t])}}return {kept,stats:[ed.length,calls,source,by.size,kept.length,ar]}}
function extraRot(n,c,overlap=0){let m=n-1,w=rot(Q[n],c),g=w.indexOf(n),z=w.filter(x=>x!==n),r=Q[m].indexOf(z[0]);assert(String(rot(Q[m],r))===String(z),'ancestor word');
 if(g===0||g===m){P[n][c]=Math.min(P[n][c],2*P[m][r]+1-overlap);return}
 let v=Array(m+1),f=1;for(let j=0;j<=m;j++){if(j)f=Math.min(2**m,j*f);v[j]=Math.min(bin(m,j),(Math.min(j,g)-Math.max(0,j-m+g)+1)*f)}
 for(let file of L[n]){let row=lookup(file,r,g);if(row)for(let j=0;j<=m;j++)v[j]=Math.min(v[j],row[3+j])}
 const sum=a=>a.reduce((s,x)=>s+x,0);let h=sum(v);for(let file of D[n]){let row=lookup(file,r,g);if(row){let [,,d,,done,t]=row;h=Math.min(h,done+Math.min(t,sum(v.slice(d+1))))}}P[n][c]=Math.min(P[n][c],P[m][r]+h)}

// The preceding arithmetic reconstructs the 835-address ledger. These are the
// eighteen independently checked additional exclusions in the batch-880 transcript.
const historical=[[3,33,13182912218],[28,0,13176781127],[26,26,13151485449],[26,28,13150164319],[25,6,13165545462],[26,4,13166830302],[25,27,13166466790],[16,14,13181666251],[22,32,13179503387],[23,29,13182276059],[25,32,13177900403],[5,1,13183508306],[24,32,13184643311],[29,23,13175137099],[4,15,13179200682],[5,14,13178304926],[4,27,13180996977],[5,2,13182478749]];
for(let [c,g,u] of historical){assert(W[key(c,g)]>=T&&u<T,'previous strict drop');upd(c,g,u)}
assert(cnt()===853&&String(empty())==='4,5,6,9,10,11,12,13,14,15,16,17,24,25,26','previous 853');
const oldW=W.slice(),baseline=empty();
const alt=process.argv.includes('--alt');const binom=bin;
function pop(x){x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24;}
function layer(k,sources,sourceBitwords){
  const cap0=sourceBitwords.reduce((s,w)=>s+binom(w.length,k),0);
  let cap=2;while(cap<cap0*1.25)cap*=2;
  const lo=new Uint32Array(cap),mi=new Uint32Array(cap),hi=new Uint32Array(cap),cm=cap-1;
  let count=0,visits=0,prior=[],bits;
  function add(l,m,h){
    let hl=Math.imul(l^0x9e3779b9,0x85ebca6b)^Math.imul(m^0x9e3779b9,0xc2b2ae35)^Math.imul(h^0x9e3779b9,0x27d4eb2f);
    hl=Math.imul(hl^(hl>>>16),0x7feb352d);hl=Math.imul(hl^(hl>>>15),0x846ca68b);hl^=hl>>>16;
    let j=hl&cm;++l;
    while(lo[j]!==0){
      if(lo[j]===l && mi[j]===m && hi[j]===h)return;
      j=(j+1)&cm;
    }
    lo[j]=l;mi[j]=m;hi[j]=h;count++;
  }
  const B=2**30, MASK=B-1;
  function dfs(i,d,mask,l,m,h){
    if(d===k){
      for(let j=0;j<prior.length;j++)if((mask&prior[j])===mask)return;
      visits++;add(l,m,h);return;
    }
    const f=d+1, end=bits.length-k+d;
    for(;i<=end;i++){
      let b=bits[i],r=pop(mask&(b-1));
      if(alt)r=pop(mask)-r;
      let L=l*f+r, M=m*f+Math.floor(L/B), H=h*f+Math.floor(M/B);
      dfs(i+1,f,mask|b,L&MASK,M&MASK,H);
    }
  }
  for(let i=0;i<sources.length;i++){bits=sourceBitwords[i];dfs(0,0,0,0,0,0);prior.push(sources[i]);}
  return [count,visits];
}



// The mixed-radix key is injective at fixed cardinality. Hashes only locate
// bins; three exact limbs are compared. Converting values <=32 to bit words
// works also for value 32 because all mask arithmetic is bitwise.
function epover(n,c,Qn,reverse,expect){
 const q=reverse?Qn.slice().reverse():Qn.slice(),w=q.map((v,j)=>q.slice(0,j).filter(x=>x<v));
 assert(q.length===n-1 && w.every(a=>a.every(x=>x<=32)),'old word');
 const masks=w.map(s=>s.reduce((a,x)=>a|1<<(x-1),0));
 const ix=masks.map((x,i)=>i).filter(i=>!masks.some((y,j)=>i!==j&&(masks[i]&~y)===0&&(masks[i]!==y||j<i)));
 if(alt)ix.reverse();const ss=ix.map(i=>masks[i]),bs=ix.map(i=>w[i].map(x=>1<<(x-1))),m=Math.max(...bs.map(x=>x.length));
 assert(m<=26 && bs.length<20,'rank/size limit');let t=0,tab=[];
 for(let k=0;k<=m;k++){let [z]=layer(k,ss,bs);t+=z;tab.push(z)}
 assert(t===expect,'endpoint overlap '+n+','+c);console.log('overlap',n,c,reverse?'prepend':'append',t,tab.join(' '));return t}
const seeds={31:[23,781190123],32:[12,1592061157],33:[0,3253746652]};
function oldends(){
for(const [n,c,overlap] of [[31,23,5978165],[31,24,6906278],[32,12,12235933],[32,13,11994306],[33,12,24956493],[33,13,24959992]]){
 let y=rot(Q[n],c),g=y.indexOf(n),z=y.filter(v=>v!==n),[r,S]=seeds[n];assert((g===0||g===n-1)&&String(z)===String(rot(Q[n-1],r)),'pinned endpoint');
 if(n===32){const wo=z.filter(v=>v!==31);assert(String(wo)===String(rot(Q[30],12))&&z.indexOf(31)===11,'exact other row-31 score address')}
 const V=2*S+1-epover(n,c,z,g===0,overlap);assert(V<=P[n][c],'old cap');P[n][c]=V;console.log('exact rotation',n,c,V)
}
}

function tighten(n,c,h){
 const q=rot(Q[n],c),m=n-1,g=q.indexOf(n),w=q.filter(x=>x!==n),r=Q[m].indexOf(w[0]);assert(String(w)===String(rot(Q[m],r)),'address');
 const M=bit(n),ar=allAnchors(q,h,3000000),cub=ar.kept.map(([y,no])=>[y^M,no]),cw=cub.map(([a,b])=>[a|b,2**(-pc(a|b))]),o=Array.from({length:m},(_,i)=>i+1);o.sort((a,b)=>cw.reduce((s,[mask,c])=>s+c*(Number(Boolean(mask&bit(b)))-Number(Boolean(mask&bit(a)))),0));
 const pos=[];q.forEach((v,i)=>pos[v]=i);
 for(let [y,no,t] of ar.kept){assert((y&M)&&!(y&no)&&!(t&~(y|no))&&t<y,'lit');let a=q.filter(x=>y&bit(x)),b=q.filter(x=>t&bit(x)),f=q.filter(x=>!((y|no)&bit(x)));assert(a.length===b.length,'size');for(let i=0;i<a.length;i++){for(let j=0;j<i;j++)assert((a[i]<a[j])===(b[i]<b[j]),'rank');for(let x of f)assert((x<a[i])===(x<b[i])&&(pos[x]<pos[a[i]])===(pos[x]<pos[b[i]]),'free')}}
 const z=blocks(cub,8,o,{cap:310000});let v=z.tail.slice(),fac=1;for(let j=0;j<=m;j++){if(j)fac=Math.min(2**m,fac*j);v[j]=Math.min(v[j],(Math.min(j,g)-Math.max(0,j-m+g)+1)*fac)}
 for(let file of L[n]){let row=lookup(file,r,g);if(row)for(let j=0;j<=m;j++)v[j]=Math.min(v[j],row[j+3])}
 const sum=a=>a.reduce((s,x)=>s+x,0);let best=sum(v);for(let file of D[n]){let row=lookup(file,r,g);if(row){let [,,d,,done,t]=row;best=Math.min(best,done+Math.min(t,sum(v.slice(d+1))))}}
 const old=P[n][c];P[n][c]=Math.min(old,best+P[m][r]);console.log('TIGHT',n,c,r,g,h,'old',old,'new',P[n][c],'gain',old-P[n][c],'rules',ar.kept.length,'maxbdd',z.max);
}

function direct(c,g,h){const n=34,m=33,q=rot(pp,c);q.splice(g,0,34); const M=bit(n),ar=allAnchors(q,h,3000000),cub=ar.kept.map(([y,no])=>[y^M,no]),cw=cub.map(([a,b])=>[a|b,2**(-pc(a|b))]),o=Array.from({length:m},(_,i)=>i+1);o.sort((a,b)=>cw.reduce((s,[mask,c])=>s+c*(Number(Boolean(mask&bit(b)))-Number(Boolean(mask&bit(a)))),0));
 const pos=[];q.forEach((v,i)=>pos[v]=i);
 for(let [y,no,t] of ar.kept){assert((y&M)&&!(y&no)&&!(t&~(y|no))&&t<y,'lit');let a=q.filter(x=>y&bit(x)),b=q.filter(x=>t&bit(x)),f=q.filter(x=>!((y|no)&bit(x)));assert(a.length===b.length,'size');for(let i=0;i<a.length;i++){for(let j=0;j<i;j++)assert((a[i]<a[j])===(b[i]<b[j]),'rank');for(let x of f)assert((x<a[i])===(x<b[i])&&(pos[x]<pos[a[i]])===(pos[x]<pos[b[i]]),'free')}}
 const z=blocks(cub,8,o,{cap:310000});const k=key(c,g),v=z.tail.map((x,j)=>Math.min(x,caps[k][j])),u=cand(c,g,v,P[33][c]);return [u,ar.kept.length,z.max]}

const ancestorCaps={"3":6591576467,"5":6567756838,"9":6589288897,"10":6592632813,"11":6570435671,"12":6482536812,"14":6573394497,"16":6599323731,"17":6596782203,"18":6591472671,"19":6591008549,"20":6598967723,"21":6562503599,"22":6592162823,"24":6567315815,"26":6554876009,"27":6598727449,"29":6580048025,"30":6589568356,"31":6591407750},ends=[[18,0,12441124,13170504219],[22,33,24930561,13159395086],[27,0,25369566,13172085333],[31,0,11974536,13170840965]],interior=[[21,14,18,13161503285],[11,8,18,13152592841],[12,29,18,13130622341],[29,25,18,13160070463],[24,11,18,13169707185],[24,30,18,13155527620],[20,1,18,13164977140],[30,25,18,13169573579],[5,26,18,13175371688],[11,20,18,13172832767],[3,27,18,13170574672],[14,17,18,13177733160],[17,5,18,13165929554],[11,10,18,13165913313],[26,5,18,13182258256],[10,31,18,13170310988],[3,19,18,13176116079],[19,11,18,13175222165],[17,13,18,13175608975],[9,10,18,13174256345],[16,3,18,13177892128]];
const mode=(process.argv.find(x=>x.startsWith('--mode='))||'--mode=all').slice(7);
assert(['all','ancestors','endpoints','direct','coverage'].includes(mode),'mode');
if(mode==='all'||mode==='ancestors'){
 oldends();for(let n=32;n<=33;n++)for(let c=0;c<n;c++)extraRot(n,c);
 const cuts=Object.keys(ancestorCaps).map(Number), parents=new Set;
 for(const c of cuts){const z=rot(Q[33],c).filter(x=>x!==33);parents.add(Q[32].indexOf(z[0]))}
 for(const c of [...parents].sort((a,b)=>a-b))if(![0,12,13].includes(c))tighten(32,c,16);
 for(const c of cuts)if(![0,12,13].includes(c))tighten(33,c,16);
 for(let c of cuts){const U=ancestorCaps[c];assert(P[33][c]<=U,'certified row-33 ancestor cap '+c+' '+P[33][c]+' exceeds '+U)}
 console.log('validated parent caps',cuts.length,'cuts:',cuts.join(' '));
}
for(const [c,u] of Object.entries(ancestorCaps))P[33][Number(c)]=u;
if(mode==='all'||mode==='endpoints'){
 for(let [c,g,a,target] of ends){const u=2*P[33][c]+1-epover(34,c,rot(pp,c),g===0,a);assert(u===target,'endpoint upper');console.log('endpoint upper',c,g,u)}
}
if(mode==='all'||mode==='direct'){
 const arg=process.argv.find(x=>x.startsWith('--range='));
 const range=arg?arg.slice(8).split(':').map(Number):[0,interior.length];
 assert(range.length===2&&range.every(Number.isInteger)&&0<=range[0]&&range[0]<=range[1]&&range[1]<=interior.length,'range');
 for(const [c,g,h,target] of interior.slice(...range)){const [u,n,m]=direct(c,g,h);assert(u===target&&u<T,'strict interior bound '+c+','+g);console.log('interior upper',c,g,u,n,m)}
}
if(mode==='all'||mode==='coverage'){
 for(let [c,g,,u] of [...ends,...interior]){assert(W[key(c,g)]>=T&&u<T,'strict new at '+c+','+g);upd(c,g,u)}
 const drops=[];for(let c=0;c<33;c++)for(let g=0;g<=33;g++){let k=key(c,g);if(oldW[k]>=T&&W[k]<T){drops.push(k);console.log('new exclusion',c,g,(c+g)%33,W[k])}}
console.log('certified totals',cnt(),1122-cnt(),'new empty circles',empty().filter(c=>!baseline.includes(c)).join(' '),'all empty',empty().join(' '));

 assert(cnt()===878&&String(empty().filter(c=>!baseline.includes(c)))==='18','scope');
}

