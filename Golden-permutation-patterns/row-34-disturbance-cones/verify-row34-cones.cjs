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

function blocks(cubes,h,ord,opts={}){let sums=Array(34).fill(0),N=33,B=Array.from({length:34},(_,a)=>Array.from({length:a+1},(_,b)=>bin(a,b)));
let max=0,calls=0,skip=0,vis=0;const pre=ord.slice(0,h),aft=ord.slice(h),mask=pre.reduce((s,v)=>s|bit(v),0n);for(let n=0;n<2**h;n++){if(opts.only!==undefined&&n!==opts.only)continue;let yes=0n,s=0;for(let i=0;i<h;i++)if((n>>i)&1){yes|=bit(pre[i]);s++}const no=mask^yes;let c=[];for(let [a,b] of cubes)if(!(a&no)&&!(b&yes)){let aa=a&~mask,bb=b&~mask;if(!aa&&!bb){c=null;break}c.push([aa,bb])}if(!c){skip++;continue}if(!c.length){for(let i=0;i<=N-h;i++)sums[s+i]+=B[N-h][i];continue}
 c.sort((u,v)=>pc(u[0]|u[1])-pc(v[0]|v[1]));c=c.filter(([a,b],i)=>!c.slice(0,i).some(([y,x])=>(y&a)===y&&(x&b)===x));
 let r=bdd(c,aft,opts.cap||200000);calls+=r.nodes;max=Math.max(max,r.nodes);vis+=r.visits;/* bdd() returns complement counts */
 for(let i=0;i<=N-h;i++)sums[s+i]+=r.tail[i];}
 return {max,calls,vis,skip,tail:sums}}

function gen(c,g,cap=18,pcap=16,orient=0,depth=3,acap=21){let q=pp.slice(c).concat(pp.slice(0,c));q.splice(g,0,34);const pos=[0];q.forEach((v,i)=>pos[v]=i);const B=[],H=[];for(let v=1;v<=34;v++){B[v]=v<=32?1<<(v-1):0;H[v]=v>32?1<<(v-33):0}
const pop=x=>{x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24};
const big=(l,h)=>(BigInt(h)<<32n)|BigInt(l>>>0),num=(l,h)=>h*4294967296+(l>>>0);
const L=Array.from({length:35},()=>new Int32Array(35)),G=Array.from({length:35},()=>new Int32Array(35));for(let x=1;x<=34;x++)for(let y=1;y<x;y++){let v=0,h=0;for(let z=1;z<=34;z++)if((y<z&&z<x)||((pos[x]-pos[z])*(pos[y]-pos[z])<0)){v|=B[z];h|=H[z]}L[x][y]=L[y][x]=v;G[x][y]=G[y][x]=h}
const rank=q.map((v,i)=>v===34?2**33:orient===0?2**(v-1):orient===1?2**(33-v):2**(i-(pos[34]<i)));const w=Object.fromEntries(q.map((v,i)=>[v,rank[i]]));
let moves=[],cubes=new Map,nd=0,tr=0;function add(yl,yh,nl,nh,dl,dh,al,ah,delta){let b=big(yl,yh&1),v=big(nl,nh),key=(b<<33n)|v;let old=cubes.get(key);if(!old||old[3].delta>delta)cubes.set(key,[b,v,pop(yl|nl)+pop((yh|nh)&1),{yl,yh:yh|2,nl,nh,dl,dh,al,ah,delta}])}
function base(yl,yh,nl,nh,dl,dh,al,ah,delta){if(nh&2)return;add(yl,yh,nl,nh,dl,dh,al,ah,delta);nd++;if(pop(yl|nl)+pop((yh|nh)&1)<=pcap)moves.push({yl,yh:yh|2,nl,nh,dl,dh,al,ah,delta})}
for(let x=1;x<=33;x++)for(let z=x+1;z<=34;z++){let [s,t]=w[x]>w[z]?[x,z]:[z,x];base(B[s],H[s],B[t]|L[x][z],H[t]|G[x][z],B[s],H[s],B[t],H[t],w[t]-w[s])}
for(let r of [2,3]){let D=Array.from({length:r===2?2:8},()=>[]);for(let i=0;i<34;i++)for(let j=i+1;j<34;j++){let x=q[i],y=q[j];if(r===2){D[+(x>y)].push([x,y,0,w[x]+w[y],B[x]|B[y],H[x]|H[y]]);continue}
for(let k=j+1;k<34;k++){let z=q[k];D[(+(x>y))+(+(x>z))*2+(+(y>z))*4].push([x,y,z,w[x]+w[y]+w[z],B[x]|B[y]|B[z],H[x]|H[y]|H[z]])}}
for(let group of D)for(let i=0;i<group.length;i++){let a=group[i];for(let j=0;j<i;j++){let b=group[j];if(a[0]===b[0]||a[1]===b[1]||(r===3&&a[2]===b[2]))continue;
const [s,t]=a[3]>b[3]?[a,b]:[b,a];let nl=(t[4]|L[s[0]][t[0]]|L[s[1]][t[1]]|(r===3?L[s[2]][t[2]]:0))&~s[4],nh=(t[5]|G[s[0]][t[0]]|G[s[1]][t[1]]|(r===3?G[s[2]][t[2]]:0))&~s[5];if(nh&2||pop(nl|s[4])+pop((nh|s[5])&1)>cap)continue;base(s[4],s[5],nl,nh,s[4]&~t[4],s[5]&~t[5],t[4]&~s[4],t[5]&~s[5],t[3]-s[3])}}}
let ndist=cubes.size,waves=[];for(let round=0;;round++){let width=round===0?cap:acap;moves.sort((a,b)=>a.delta-b.delta);for(let i=0;i<moves.length;i++){const y=moves[i];if(y.dh&2)continue;for(let j=0;j<i;j++){const x=moves[j];if(x.delta===y.delta||(!(y.dl&x.yl)&&!(y.dh&x.yh)&&!(y.al&x.nl)&&!(y.ah&x.nh)))continue;
 if((x.yl&y.nl)||(y.yl&x.nl)||(x.yh&y.nh)||(y.yh&x.nh))continue;
 const y0=((y.yl|x.yl)&~y.dl)|y.al,y1=((y.yh|x.yh)&~y.dh)|y.ah,n0=((y.nl|x.nl)&~y.al)|y.dl,n1=((y.nh|x.nh)&~y.ah)|y.dh;
 if(pop(y0|n0)+pop((y1|n1)&1)>width)continue;let zl=(x.dl|x.al)^(y.dl|y.al),zh=(x.dh|x.ah)^(y.dh|y.ah);tr++;add(y0,y1,n0,n1,zl&y0,zh&y1,zl&n0,zh&n1,x.delta-y.delta)}}
let ret=[],kept=[],by=new Map,rows=[...cubes.values()].sort((a,b)=>a[2]-b[2]);for(let [y,n,wd,move] of rows){let omit=false;for(let b=y;;b=(b-1n)&y){let prev=by.get(b);if(prev&&prev.some(t=>(n&t)===t)){omit=true;break}if(!b)break}if(!omit){let ar=by.get(y);if(!ar){ar=[];by.set(y,ar)}ar.push(n);ret.push([y,n]);kept.push(move)}}
waves.push([moves.length,tr,rows.length,ret.length]);if(round+1>=depth)return {cubes:ret,stats:[nd,ndist,waves],kept};moves=kept;cubes=new Map;for(let move of moves)add(move.yl,move.yh,move.nl,move.nh,move.dl,move.dh,move.al,move.ah,move.delta)}}
function allAnchors(q,h,lim=4000000){const n=q.length,pos=[];q.forEach((v,i)=>pos[v]=i);const ed=[];let all=(1n<<BigInt(n))-1n,M=bit(n),seen=0,source=0,by=new Map,ar=Array(35).fill(0),calls=0;
for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){let a=q[i],b=q[j],A=bit(a),B=bit(b),D=0n;for(let z of q)if((pos[z]-i)*(pos[z]-j)<=0||(z-a)*(z-b)<=0)D|=bit(z);if(pc(D&~M)<=h)ed.push([i,j,a,b,A,B,D])}
function dfs(I,D,A,B,k){if(++calls>lim)throw Error('visit cap '+calls);for(let t=0;t<I.length;t++){let idx=I[t],e=ed[idx],d=D|e[6];if(pc(d&~M)>h)continue;let a=A|e[4],b=B|e[5];ar[k]++;if(a>b && (!(d&M)||a&M)){let y=a|M,no=d&~a,target=b|((d&M)?0n:M);let key=(y<<BigInt(n))|no;if(!by.has(key)||by.get(key)[2]>target)by.set(key,[y,no,target]);source++}
let J=[];for(let u=t+1;u<I.length;u++){let e2=ed[I[u]];if(e2[0]>e[0]&&e2[1]>e[1]&&(e[2]-e2[2])*(e[3]-e2[3])>0)J.push(I[u])}if(J.length)dfs(J,d,a,b,k+1)}}
dfs(ed.map((_,i)=>i),0n,0n,0n,1);let list=[...by.values()].map(([y,n,t])=>[y,n,t,pc(y|n)]).sort((x,y)=>x[3]-y[3]);let aMap=new Map,kept=[];for(let [y,n,t] of list){let yes=y^M,omit=false;for(let b=yes;;b=(b-1n)&yes){let prev=aMap.get(b);if(prev&&prev.some(w=>(n&w)===w)){omit=true;break}if(!b)break}if(!omit){let l=aMap.get(yes)||[];l.push(n);aMap.set(yes,l);kept.push([y,n,t])}}return {kept,stats:[ed.length,calls,source,by.size,kept.length,ar]}}
function multiple(Q,rev,logsp=0){let p=rev?Q.slice().reverse():Q.slice(),s=p.map((x,i)=>p.slice(0,i).filter(z=>z<x)),sources=s.filter((u,i)=>u.length&&!s.some((v,j)=>i!==j&&v.length>u.length&&u.every(z=>v.includes(z))));
let K=Math.max(...sources.map(z=>z.length)),bits=[],mask=[],total=0,z=Array(K+1).fill(0);for(let k=0;k<=K;k++){let max=sources.reduce((s,a)=>s+(a.length<k?0:bin(a.length,k)),0),l=Math.min(27,Math.max(6,Math.ceil(Math.log2(Math.min(1e9,max)*8))));bits[k]=new Uint32Array(2**(l-5));mask[k]=2**l-1;total+=bits[k].byteLength}
const pop=x=>{x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24};for(let w of sources){const vals=w.map(v=>1<<(v-1));function dfs(i,k,S,R){let v=Math.imul(R^0x9e3779b9,0x85ebca6b);v=Math.imul(v^(v>>>16),0x7feb352d);v^=v>>>15;let b=1<<(v&31),q=(v&mask[k])>>>5;if(!(bits[k][q]&b)){bits[k][q]|=b;z[k]++}
for(let j=i;j<vals.length;j++){let b=vals[j];dfs(j+1,k+1,S|b,(Math.imul(R,k+1)+pop(S&(b-1)))|0)}}dfs(0,0,0,0)}
return {sources:sources.map(a=>a.length).sort((a,b)=>b-a),ram:total,count:z.reduce((a,b)=>a+b,0),z}}

function obtain(c,g,h){
 let q=rot(pp,c);q.splice(g,0,34);let {kept,cubes}=h>=0?gen(c,g,18,16,0,3,21):{kept:[],cubes:[]};h=Math.abs(h);
 let rows=kept.map((m,i)=>{const y=cubes[i][0]|maxbit,n=cubes[i][1],t=(y&~((BigInt(m.dh)<<32n)|BigInt(m.dl>>>0)))|((BigInt(m.ah)<<32n)|BigInt(m.al>>>0));return [y,n,t]});
 if(h){const r=allAnchors(q,h,650000);let m=new Map;for(let [y,n,t] of rows.concat(r.kept.map(a=>a.slice(0,3))))m.set(((y^maxbit)<<34n)|n,[y^maxbit,n,t]);let v=[...m.values()].map(([y,n,t])=>[y,n,t,pc(y|n)]).sort((a,b)=>a[3]-b[3]),sets=new Map;rows=[];for(let [y,n,t] of v){let omit=false;for(let b=y;;b=(b-1n)&y){if((sets.get(b)||[]).some(z=>(n&z)===z)){omit=true;break}if(!b)break}if(!omit){(sets.get(y)||sets.set(y,[]).get(y)).push(n);rows.push([y^maxbit,n,t])}}}
 return rows;
}
function test(c,g,rows,ord,h){
 let q=rot(pp,c);q.splice(g,0,34);let pos=[];q.forEach((v,i)=>pos[v]=i);const all=(1n<<34n)-1n;
 for(let [y,no,target] of rows){assert((y&maxbit)&&!(y&no)&&!(y&~all)&&!(no&~all)&&!(target&~(y|no))&&target<y,'cube anchors/order');const A=q.filter(x=>y&bit(x)),B=q.filter(x=>target&bit(x)),F=q.filter(x=>!((y|no)&bit(x)));assert(A.length===B.length,'anchor sizes');for(let i=0;i<A.length;i++){for(let j=0;j<i;j++)assert((A[i]<A[j])===(B[i]<B[j]),'anchor order');for(let x of F)assert((x<A[i])===(x<B[i])&&(pos[x]<pos[A[i]])===(pos[x]<pos[B[i]]),'free-point order')}}
 const cubes=rows.map(([y,no])=>[y^maxbit,no]);assert(String(ord.slice().sort((a,b)=>a-b))===String([...Array(33)].map((_,i)=>i+1)),'variable order');const res=blocks(cubes,h?9:8,ord,{cap:210000});return {res};
}
function extraRot(n,c,overlap=0){let m=n-1,w=rot(Q[n],c),g=w.indexOf(n),z=w.filter(x=>x!==n),r=Q[m].indexOf(z[0]);assert(String(rot(Q[m],r))===String(z),'ancestor word');
 if(g===0||g===m){P[n][c]=Math.min(P[n][c],2*P[m][r]+1-overlap);return}
 let v=Array(m+1),f=1;for(let j=0;j<=m;j++){if(j)f=Math.min(2**m,j*f);v[j]=Math.min(bin(m,j),(Math.min(j,g)-Math.max(0,j-m+g)+1)*f)}
 for(let file of L[n]){let row=lookup(file,r,g);if(row)for(let j=0;j<=m;j++)v[j]=Math.min(v[j],row[3+j])}
 const sum=a=>a.reduce((s,x)=>s+x,0);let h=sum(v);for(let file of D[n]){let row=lookup(file,r,g);if(row){let [,,d,,done,t]=row;h=Math.min(h,done+Math.min(t,sum(v.slice(d+1))))}}P[n][c]=Math.min(P[n][c],P[m][r]+h)}

const old835=W.slice();
extraRot(32,23);extraRot(33,3);
for(let c of [23,24]){let w=rot(Q[31],c),g=w.indexOf(31),q=w.filter(x=>x!==31);assert(String(q)===String(rot(Q[30],23))&&(g===0||g===30),'endpoint ancestor');let r=multiple(q,g===0);extraRot(31,c,r.count);console.log('row31 endpoint',c,'overlap',r.count,'upper',P[31][c])}
for(let [n,c] of [[32,24],[32,25],[33,4],[33,5]])extraRot(n,c);
console.log('old rotation uppers for 3,4,5,28',...[3,4,5,28].map(c=>P[33][c]));
for(let [c,g] of [[3,33],[28,0]]){let p=rot(pp,c),o=multiple(p,g===0);let u=2*P[33][c]+1-o.count;assert(old835[key(c,g)]>=T&&u<T,'endpoint drop');upd(c,g,u);console.log('endpoint',c,g,(c+g)%33,'overlap',o.count,'upper',u)}
const CASES=[[26,26,0,[13,21,26,5,8,18,31,10,23,29,15,28,2,7,20,12,33,25,4,17,30,9,16,3,24,11,14,19,6,22,27,32,1],4781],[26,28,0,[13,21,26,5,8,18,10,31,23,29,15,28,2,7,20,12,33,25,4,17,30,9,22,14,16,24,11,3,19,6,27,32,1],5382],[25,6,0,[30,31,33,29,32,28,20,7,12,25,4,17,15,23,10,2,18,5,26,13,21,22,9,8,14,11,16,24,19,27,6,1,3],3811],[26,4,0,[30,31,29,33,32,28,20,7,12,25,4,17,15,23,2,10,18,5,26,13,21,8,9,22,14,27,6,19,11,16,24,1,3],4142],[25,27,0,[13,21,26,5,8,18,31,10,23,29,15,28,2,7,20,12,33,25,4,17,30,9,16,3,24,11,14,19,22,6,27,32,1],5143],[16,14,0,[32,11,24,16,19,33,3,18,17,15,14,13,12,20,21,22,23,10,26,31,5,2,28,7,25,27,6,8,9,29,30,1,4],3542],[22,32,0,[13,21,26,8,5,18,29,31,10,23,15,16,3,24,11,9,12,14,22,17,30,25,4,20,7,28,33,2,19,32,6,27,1],7055],[23,29,0,[13,21,26,8,5,18,29,31,10,23,15,28,2,7,20,16,3,24,11,12,25,33,17,4,9,30,19,14,32,22,6,27,1],5662],[25,32,19,[13,21,26,8,5,18,29,31,10,23,15,28,2,7,20,16,3,24,22,25,12,17,14,9,11,4,30,33,27,6,19,32,1],6771],[5,1,19,[21,13,8,26,29,16,3,24,11,19,32,6,27,25,14,22,12,9,1,17,30,4,20,15,7,28,23,33,18,5,2,10,31],6844],[24,32,19,[13,21,26,8,5,18,29,31,10,23,15,28,2,7,20,16,3,24,11,12,14,17,9,22,25,4,30,33,19,27,32,6,1],7100],[29,23,19,[31,33,30,9,32,12,25,17,4,20,7,28,15,10,23,2,18,5,26,13,21,8,19,11,6,14,16,24,22,27,29,1,3],5609],[4,15,0,[21,13,8,26,29,16,3,24,11,32,19,6,27,25,14,12,20,22,1,33,23,15,28,7,17,4,18,5,9,30,10,2,31],3881],[5,14,0,[21,13,8,26,29,5,3,16,24,11,19,32,6,27,25,14,12,20,22,1,33,15,7,28,23,17,18,4,30,9,10,31,2],3926],[4,27,19,[30,32,33,29,31,28,25,27,24,26,11,19,6,16,17,22,14,9,1,4,12,20,15,7,23,13,21,18,10,2,3,8,5],4686],[5,2,-19,[13,21,8,26,29,16,3,24,11,5,19,32,6,27,25,14,22,20,17,18,12,15,4,9,30,7,28,33,1,10,23,2,31],3095]];
for(let [c,g,h,ord,num] of CASES){let rows=obtain(c,g,h);assert(rows.length===num,'row count at '+c+','+g);let {res}=test(c,g,rows,ord,h);let k=key(c,g),v=res.tail.map((z,j)=>Math.min(z,caps[k][j])),u=cand(c,g,v,P[33][c]);assert(W[k]>=T&&u<T,'strict new drop at '+c+','+g);upd(c,g,u);console.log('cone',c,g,(c+g)%33,'rules',num,'max block nodes',res.max,'upper',u)}
console.log('final exclusions',cnt(),'remaining',1122-cnt(),'empty circles',empty().join(' '));
assert(cnt()===853 && String(empty())==='4,5,6,9,10,11,12,13,14,15,16,17,24,25,26','final scope');
