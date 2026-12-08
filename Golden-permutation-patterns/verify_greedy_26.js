"use strict";
// Exact layerwise simultaneous insertion scorer. Node 18+, m<=28.
const pc16=new Uint8Array(65536);for(let i=1;i<65536;i++)pc16[i]=1+pc16[i&(i-1)];
const pop=x=>pc16[x&65535]+pc16[x>>>16];
function score(p) {
 const m=p.length,N=2**m,all=2**(m+1)-1,id=new Uint32Array(N),slot=new Int32Array(m),left=new Int32Array(m);
 p.forEach((v,j)=>{slot[v-1]=j;left[v-1]=p.slice(0,j).reduce((h,w)=>h|1<<(w-1),0)});
 const b=m>>1,L=new Int32Array(1<<b),H=new Int32Array(1<<(m-b));
 for(let i=1;i<L.length;i++)L[i]=L[i&(i-1)]|1<<slot[31-Math.clz32(i&-i)];
 for(let i=1;i<H.length;i++)H[i]=H[i&(i-1)]|1<<slot[b+31-Math.clz32(i&-i)];
 const out=Array.from({length:m+1},()=>new Array(m+1));
 let nc=1;
 function next(s) {let lo=s&-s,u=s+lo;return u|(((u^s)>>>2)/lo);}
 for(let k=0;k<=m;k++){
   const w=k+1,tr=new Uint32Array(nc*w),stop=2**(k+1)-1;let children=0;
   for(let s=stop;s<N;s=next(s)){const v=31-Math.clz32(s),old=s^(1<<v),t=id[old]*w+pop(old&left[v]);let hit=tr[t];if(!hit)tr[t]=hit=++children;id[s]=hit-1;}
   // Convert previously occurring patterns to an unambiguous occupied flag.
   const OCC=0x80000000;
   for(let t=0;t<tr.length;t++)if(tr[t])tr[t]=OCC;
   for(let s=2**k-1;s<N;s=k?next(s):N){
     let h=L[s&(L.length-1)]|H[s>>>b],j0=0,a=id[s]*w;
     while(h){const bit=h&-h,j=31-Math.clz32(bit),t=a++;
       if(tr[t]!==OCC)tr[t]|=(2**(j+1)-2**j0);
       j0=j+1;h^=bit;
     }
     if(tr[a]!==OCC)tr[a]|=all^(2**j0-1);
   }
   const planes=new Int32Array(32);
   for(let t=0;t<tr.length;t++){
      let mask=tr[t];if(!mask||mask===OCC)continue;
      let i=0;while(mask){const h=planes[i];planes[i++]=h^mask;mask=h&mask;}
   }
   for(let g=0;g<=m;g++){let hits=0;for(let i=0;i<32;i++)if(planes[i]&(1<<g))hits+=2**i;out[g][k]=children+hits;}
   nc=children;
 }
 return out;
}
function breadth(q,cyc=false){let b=Infinity,n=q.length;for(let j=1;j<n;j++)for(let i=0;i<j;i++)b=Math.min(b,Math.abs(q[j]-q[i])+(cyc?Math.min(j-i,n-j+i):j-i));return b;}
function literal(p){const a=Array.from({length:p.length},()=>new Set());for(let s=1;s<2**p.length;s++){let w=p.filter((x,j)=>s&(1<<j)),o=w.slice().sort((x,y)=>x-y);a[w.length-1].add(w.map(x=>o.indexOf(x)).join());}return a.map(v=>v.size);}
function audit(){let checks=0;function perm(p,rem){if(rem.length){for(const v of rem)perm([...p,v],rem.filter(x=>x!==v));return;}let a=score(p);for(let j=0;j<=p.length;j++){let q=[...p.slice(0,j),p.length+1,...p.slice(j)],v=literal(q);if(String(a[j])!==String(v))throw Error("test "+q);checks++;}}for(let m=1;m<=5;m++)perm([],Array.from({length:m},(_,i)=>i+1));console.log('literal profiles',checks);}
const p=[5,18,10,23,2,15,7,20,12,25,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13];
function one(p,c){const u=p.slice(c).concat(p.slice(0,c)),res=score(u);return res.map((h,g)=>{const q=u.slice(0,g).concat(p.length+1,u.slice(g));return {c,g,s:h.reduce((a,b)=>a+b,0),h,q,b:breadth(q),bc:breadth(q,true)}})}
// Independent single-row profile: extend by rightmost position, not by largest value.
// Enumerate each key seen, then rank its position in a packed bitset.
function direct(q){
 const n=q.length,N=2**n,ids=new Uint32Array(N),lt=q.map((v,i)=>q.slice(0,i).reduce((s,x,j)=>s|(x<v?1<<j:0),0)),profile=[];
 let prior=1;
 function next(s){let bit=s&-s,y=s+bit;return y|(((y^s)>>>2)/bit);}
 for(let k=1;k<=n;k++){
  const nkeys=k*prior,words=new Uint32Array(Math.ceil(nkeys/32)),prefix=new Uint32Array(words.length),first=2**k-1;
  for(let s=first;s<N;s=next(s)){
   const j=31-Math.clz32(s),a=s^(1<<j),t=k*ids[a]+pop(a&lt[j]);
   words[t>>>5]|=1<<(t&31);
  }
  let count=0;for(let j=0;j<words.length;j++){prefix[j]=count;count+=pop(words[j]);}
  for(let s=first;s<N;s=next(s)){
   const j=31-Math.clz32(s),a=s^(1<<j),t=k*ids[a]+pop(a&lt[j]),w=t>>>5;
   ids[s]=prefix[w]+pop(words[w]&(2**(t&31)-1));
  }
  profile.push(count);prior=count;
 }
 return profile;
}
function local(p,c){let list=one(p,c),n=list.length,bad=0,best=Infinity,witness;for(let j=0;j<n;j++)if(list[j].b<4){bad++;const d=Math.max(list[(j+n-1)%n].s,list[(j+1)%n].s)-list[j].s;if(d<best){best=d;witness=j;}}return {n,c,bad,margin:best,gap:witness};}

const win={"c":8,"g":17,"s":45222943,"h":[1,2,6,24,120,720,5038,39271,275509,1252800,3387121,6047199,7987393,8353307,7160335,5117970,3073513,1552348,656467,230121,65776,14950,2600,325,26,1],"q":[12,25,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,7,20],"b":6,"bc":6};
if(require.main===module){
 audit();
 const h=direct(win.q);
 if(String(h)!==String(win.h))throw Error("independent profile mismatch");
 console.log('independent row-26 winner profile',h.join(','));
 const arg=process.argv[2];
 if(arg==='landscape'){
  const last=Number(process.argv[3]||23);
  if(last<11||last>26)throw Error('choose last row 11..26');
  for(let n=11;n<=last;n++){const old=p.filter(x=>x<n);let best=Infinity,bad=0;
   for(let c=0;c<old.length;c++){const a=local(old,c);best=Math.min(best,a.margin);bad+=a.bad;}
   console.log({n,bad,minimumEscape:best});}
 }else if(arg==='full'||arg==='cut'){
  const all=[];let bad=-Infinity,cbad=-Infinity;
  const cuts=arg==='cut'?[Number(process.argv[3])]:p.map((_,i)=>i);
  for(const c of cuts){if(!(c>=0&&c<p.length))throw Error('invalid cut');const w=one(p,c);all.push(...w);for(const x of w){if(x.b<4)bad=Math.max(bad,x.s);if(x.bc<4)cbad=Math.max(cbad,x.s);}}
  all.sort((a,b)=>b.s-a.s);
  console.log({candidates:all.length,first:all[0],second:all[1],linearBad:bad,circularBad:cbad});
  if(arg==='full'&&(all.length!==650||all[0].s!==45222943||String(all[0].q)!==String(win.q)||all[1].s!==45212056||bad!==40457847||cbad!==43589416))throw Error('row 26 mismatch');
 }
}
