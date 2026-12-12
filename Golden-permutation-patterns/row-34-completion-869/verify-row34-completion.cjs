'use strict';
const pp=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const bit=i=>1n<<BigInt(i-1),pc=x=>{let i=0;while(x){x&=x-1n;i++}return i},maxbit=bit(34),N=33;
const bin=(n,r)=>{if(r<0||r>n)return 0;let z=1;for(let i=1;i<=r;i++)z=z*(n+1-i)/i;return z};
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
const Q32=[12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20];
function lower(Q,rev,ls=[11,12,13,14,15],log=24){let p=rev?Q.slice().reverse():Q.slice(),max=[];for(let i=0;i<p.length;i++){let s=p.slice(0,i).filter(z=>z<p[i]);if(s.length>max.length)max=s}let out=[];const pop=x=>{x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24};
for(let k of ls){const bits=new Uint32Array(2**(log-5)),mask=2**log-1;let seen=0;function dfs(i,j,S,rank){if(j===k){const low=rank>>>0,hi=Math.floor(rank/4294967296);let v=Math.imul(low^0x9e3779b9,0x85ebca6b)^Math.imul(hi^0x99b231,0xa2b1ee35);v=Math.imul(v^(v>>>16),0x7feb352d);v^=v>>>15;let b=1<<(v&31),q=(v&mask)>>>5;if(!(b&bits[q])){bits[q]|=b;seen++}return}
for(let s=i;s<=max.length-(k-j);s++){let v=max[s],b=1<<(v-1);dfs(s+1,j+1,S|b,rank*(j+1)+pop(S&(b-1)))}}dfs(0,0,0,0);out.push(seen)}return {max,ls,out,sum:out.reduce((a,b)=>a+b,0)}}
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const assert=(ok,s)=>{if(!ok)throw Error(s)},PIN={"row-34-static-lowbreadth/one-swap-tails.txt":"ab9adecc126a875d65fa46eb9f15b828e1458d1d","row-34-static-complete/tails-g0.tsv":"3f05dd77eaae63f743f8a9c5ab3a47f6b24d919e","row-34-static-complete/tails-g1.tsv":"9fb613248dafb808365b84869a0122f9e4ccdfce","row-34-static-complete/tails-g2.tsv":"4edf3e8b22ce51f05387616c0e462395257bf6ad","row-34-three-seams/old-rotation-caps.tsv":"cf8706d0d5a6513c3a7263282ebbda8169215c9b","row-34-static-complete/all-1122-uppers.tsv":"5896bb88c483369bb504b0ca5b4e0ad02ac620e9","row-34-endpoint-overlap-bulk/verify.js":"3d8fd164ce14bbda306e92b4c41d93444fcb520a","row-34-triple-interior/pair-frontier.out":"a49a43d3aedb9d9c9b553385fcd88ddcbed06e5f","row-34-triple-interior/triple-frontier-22m.out":"5f4a7f49595a745ffdd78641317f595419c1aa08","row-34-shannon-781/shannon.out":"fe4b5e98c69bc3837cc75bc37efed7a12fd2bed3","row-34-shannon-781/shannon.layers":"4525bcc05916423aabfaf66b9e8b4dce5c7d5a4e","row-32-global/README.md":"78b39043f825dee8d1e9e7010e0cc220f1361b23"},G=process.argv[2];
if(!G)throw Error('use: node verify-row34-completion.cjs /path/to/Golden-permutation-patterns');
const files=Object.keys(PIN).map(k=>{const buf=fs.readFileSync(path.join(G,k));assert(crypto.createHash('sha1').update('blob '+buf.length+'\0').update(buf).digest('hex')===PIN[k],'pin '+k);return buf.toString()});
const records=s=>s.trim().split('\n').filter(k=>/^\d/.test(k)).map(k=>k.trim().split(/\s+/).map(Number));const T=13184901083,key=(c,g)=>34*c+g,W=Array(1122),caps=Array(1122),old=records(files[4]).map(r=>r[3]);const cand=(c,g,v,O)=>{let f=1,s=O;for(let j=0;j<=33;j++){if(j)f=Math.min(2**33,f*j);s+=Math.min(v[j],(Math.min(j,g)-Math.max(0,j-33+g)+1)*f)}return s};
for(let [c,g,e,u] of records(files[5])){assert(e===(c+g)%33,'circle');W[key(c,g)]=u}
for(let f of files.slice(0,4))for(let [c,g,o,...v] of records(f)){let k=key(c,g);assert(!caps[k]&&v.length===34&&cand(c,g,v,old[c])===W[k],'static lookup');caps[k]=v}
const upd=(c,g,x)=>{let k=key(c,g);W[k]=Math.min(W[k],x)};for(let r of [[13,3,13153148869],[13,0,13014986611],[12,33,13014986611],[0,33,13184577937]])upd(...r);for(let r of JSON.parse(files[6].split('const rows=')[1].split(';\n')[0]))upd(r.c,r.s,r.upper);
for(let f of files.slice(7,10))for(let [c,g,e,o,u] of records(f)){assert(e===(c+g)%33,'record circle');upd(c,g,u)}
for(let [c,g,o,...v] of records(files[10])){let k=key(c,g);assert(o===old[c]&&v.length===34,'Shannon row');caps[k]=caps[k].map((z,i)=>Math.min(z,v[i]))}
const cnt=()=>W.filter(x=>x<T).length,empty=()=>[...Array(33).keys()].filter(e=>!W.some((v,k)=>((Math.floor(k/34)+k%34)%33)===e&&v>=T)),base=W.slice();
assert(cnt()===819&&String(empty())==='10,12,13,16,17','781 baseline');console.log('prior exclusions',cnt(),'empty circles',empty().join(' '));
const rotate=(q,c)=>q.slice(c).concat(q.slice(0,c));assert(files[11].includes(Q32.join(' '))&&files[11].includes('3,253,746,652'),'row-32 proof');
assert(String(rotate(pp,12))===String([33,...Q32])&&String(rotate(pp,13))===String([...Q32,33]),'literal rotations 12,13');
function drop(c,g,u){let k=key(c,g),b=W[k];upd(c,g,u);if(b>=T&&W[k]<T)console.log('drop',c,g,(c+g)%33,base[k],W[k])}
for(let c of [12,13]){let r=lower(Q32,c===12),o=2*3253746652+1-r.sum;console.log('rotation',c,'overlaps',r.out.join(' '),'old upper',o);for(let g=0;g<=33;g++)drop(c,g,cand(c,g,caps[key(c,g)],o))}
assert(cnt()===827,'inherited frontier');
const rr=fs.readFileSync(path.join(__dirname,'row34-completion.rules'),'utf8').trim().split('\n'),sets=new Map;
for(let line of rr){let raw=line.split(' '),c=Number(raw[0]),g=Number(raw[1]),[y,no,target]=raw.slice(2).map(s=>BigInt('0x'+s));assert((c===9&&g===32)||(c===32&&g===8),'rule address');let q=rotate(pp,c);q.splice(g,0,34);let pos=[];q.forEach((v,i)=>pos[v]=i);const all=(1n<<34n)-1n;
assert((y&maxbit)&&!(y&no)&&!(y&~all)&&!(no&~all)&&!(target&~(y|no))&&target<y,'cube anchors/order');
const A=q.filter(x=>y&bit(x)),B=q.filter(x=>target&bit(x)),F=q.filter(x=>!((y|no)&bit(x)));assert(A.length===B.length,'anchor sizes');
for(let i=0;i<A.length;i++){for(let j=0;j<i;j++)assert((A[i]<A[j])===(B[i]<B[j]),'anchor order');for(let x of F)assert((x<A[i])===(x<B[i])&&(pos[x]<pos[A[i]])===(pos[x]<pos[B[i]]),'free-point order')}
let k=key(c,g);if(!sets.has(k))sets.set(k,[]);sets.get(k).push([y^maxbit,no])}
for(let [c,g] of [[9,32],[32,8]]){let k=key(c,g),v=sets.get(k);assert(v.length===(c===9?1281:1627),'rule count');let ord=order(v,0),r=blocks(v,8,ord,{cap:250000}),tail=r.tail.map((z,j)=>Math.min(z,caps[k][j]));console.log('rules',c,g,v.length,'max BDD nodes',r.max,'total BDD nodes',r.calls,'union apply visits',r.vis);drop(c,g,cand(c,g,tail,old[c]))}
console.log('final exclusions',cnt(),'remaining',1122-cnt(),'empty circles',empty().join(' '));assert(cnt()===829&&String(empty())==='9,10,11,12,13,14,15,16,17','final scope');
