const P=[];function perm(a=[]){if(a.length===4){P.push(a);return}for(let i=0;i<4;i++)if(!a.includes(i))perm([...a,i])}perm();const I=[1,2,4,8],R=Array.from({length:15},(_,i)=>i+1);
function rank(a){let b=[0,0,0,0],r=0;for(let x of a)for(let j=3;j>=0;j--)if(x>>j&1){if(b[j])x^=b[j];else{b[j]=x;r++;break}}return r}
function span(a){let v=[0];for(let x of a)v.push(...v.map(y=>x^y));return v.reduce((m,x)=>m|1<<x,0)}
const parity=x=>{x^=x>>2;x^=x>>1;return x&1},bs=[];
for(let a=1;a<16;a++)for(let b=a+1;b<16;b++)for(let c=b+1;c<16;c++)for(let d=c+1;d<16;d++)if(rank([a,b,c,d])===4)bs.push([a,b,c,d]);
let B=bs.map(a=>({a,mask:a.reduce((m,x)=>m|1<<x,0),p:P.map(p=>p.map(i=>a[i]))}));
const N=Array.from({length:16},()=>Array.from({length:16},()=>Array(16).fill(0)));
for(let a of R)for(let b of R)for(let c of R)if(rank([a,b,c])===3)N[a][b][c]=R.find(x=>!(parity(x&a)|parity(x&b)|parity(x&c)));
let nmask=Array.from({length:16},(_,h)=>R.reduce((m,x)=>m|(!parity(h&x)?1<<x:0),0)|1);
const memo=new Map(),trans=new Map();
function maskmap(mask,f){let s=0;for(let v=0;v<16;v++)if(mask>>v&1)s|=1<<f[v];return s}
function canonKey(s,h3,h4,E){s=s.slice().sort((a,b)=>a-b);let ms=[...s,nmask[h3],nmask[h4]],b=[],cur=1;
while(b.length<4){let m=ms.find(m=>m&~cur),v=31-Math.clz32((m&~cur)&-(m&~cur));b.push(v);let add=0;for(let x=0;x<16;x++)if(cur>>x&1)add|=1<<(x^v);cur|=add}
let bk=b.join(","),f=trans.get(bk);if(!f){f=Array(16);for(let m=0;m<16;m++){let x=0;for(let j=0;j<4;j++)if(m>>j&1)x^=b[j];f[x]=m}trans.set(bk,f)}
let u=ms.map(m=>maskmap(m,f));return [...u.slice(0,3).sort((a,b)=>a-b),...u.slice(3),maskmap(E,f)].join(",")}
let calls=0,checks=0,hits=0,fails=0,good=0;
const pat=new Uint8Array(65536*16),peel=new Uint16Array(65536*16),valid=new Uint8Array(65536);
for(let a=1;a<16;a++)for(let b=1;b<16;b++)for(let c=1;c<16;c++)for(let d=1;d<16;d++){if(rank([a,b,c,d])!==4)continue;let code=a|b<<4|c<<8|d<<12;valid[code]=1;for(let v=1;v<16;v++){let p=parity(a&v)|(parity(b&v)<<1)|(parity(c&v)<<2)|(parity(d&v)<<3);pat[code*16+v]=p;for(let r=1;r<16;r++){let s=p&r;if(s&&!(s&(s-1)))peel[code*16+r]|=1<<v}}}
function witness(code,mask){let rem=15,off=code*16;while(rem){let x=peel[off+rem]&mask;if(!x)return false;let v=31-Math.clz32(x&-x);rem^=pat[off+v]&rem}return true}
function robust(c,E){let h3=N[c[3][0]][c[3][1]][c[3][2]], h4=N[c[4][0]][c[4][1]][c[4][2]];
if(!h3||!h4||c.slice(0,3).some(a=>rank(a)!==2))return false;
let s=c.slice(0,3).map(a=>span(a)),key=canonKey(s,h3,h4,E);
if(memo.has(key)){hits++;return memo.get(key)}
calls++;
let normals=c.slice(0,3).map(a=>N[a[0]][a[1]]);
// test every possible fourth basis; prioritize hard coordinate bases
for(let bb of B){let mask=E|bb.mask,ok=false;for(let p of bb.p){checks++;if(nmask[h4]>>p[3]&1)continue;
let a=normals[0][p[0]],b=normals[1][p[1]],d=normals[2][p[2]];if(!a||!b||!d)continue;let code=a|b<<4|d<<8|h3<<12;if(!valid[code])continue;if(witness(code,mask)){ok=true;break}}
if(!ok){memo.set(key,false);fails++;return false}}
memo.set(key,true);good++;return true;}
let I_mask=I.reduce((m,x)=>m|1<<x,0);function search(b2){let attempt=0;
for(let p of b2.p){if([2,3,4].some(i=>I[i-1]===p[i-1]))continue;let successes=0;
for(let b3 of B){let ok=false;for(let q of b3.p){let c=[[p[0],q[0]],[I[0],q[1]],[I[1],p[1]],[I[2],p[2],q[2]],[I[3],p[3],q[3]]];
if(robust(c,I_mask|b2.mask|b3.mask)){ok=true;break}}
if(!ok)break;successes++;}
attempt++;if(successes===840)return {b2:b2.a,p,attempt,calls,checks,hits,fails,good}}
return {b2:b2.a,attempt,failed:true,calls,checks,hits,fails,good};}
function map(v,p){let x=0;for(let i=0;i<4;i++)if(v>>i&1)x|=1<<p[i];return x}let reps=B.filter(b=>P.every(p=>b.a.reduce((m,x)=>m|1<<map(x,p),0)>=b.mask));if(reps.length!==51)throw Error("orbit");for(let b of reps){let r=search(b);if(r.failed)throw Error("failed "+JSON.stringify(r));console.log(r)}
