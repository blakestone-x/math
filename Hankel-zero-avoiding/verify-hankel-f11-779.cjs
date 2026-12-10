"use strict";
function solve(p,S,cap=2e7,D=160){
 const M=Array.from({length:p},(_,a)=>Array.from({length:p},(_,b)=>a*b%p)),I=M.map(r=>r.indexOf(1)),C=Array.from({length:D+1},()=>new Uint8Array((D>>1)+2)),w=new Uint8Array(D),ct=new Float64Array(D+1);
 C.forEach(r=>r[0]=1);let tries=0,max=0,win="",stop=false;
 const visit=t=>{
  ct[t]++;
  if(t>max){max=t;win=w.slice(0,t).join("");}
  if(t===D){stop=true;return;}
  if(++tries>cap){stop=true;return;}
  const row=C[t],u=C[t-2],v=C[t-1],k=(t+2)>>1;
  for(let a=0;a<3&&!stop;a++){
   w[t]=a;row[1]=S[a];let j=2;
   for(;j<=k;j++){
    let z=M[u[j-1]][row[j-1]]-M[v[j-1]][v[j-1]];
    if(z===0)break;if(z<0)z+=p;
    row[j]=M[z][I[u[j-2]]];
   }
   if(j>k)visit(t+1);
  }
 };
 visit(0);return {S,stop,tries,max,longest:ct[max],win,ct:Array.from(ct.slice(0,max+1))};
}
function classes(p){
 const seen=new Set(),out=[];
 for(let a=1;a<p;a++)for(let b=a+1;b<p;b++)for(let c=b+1;c<p;c++){
  const S=[a,b,c];if(seen.has(S.join(",")))continue;
  const cl=new Set();for(let u=1;u<p;u++)cl.add(S.map(x=>x*u%p).sort((a,b)=>a-b).join(","));
  for(const k of cl)seen.add(k);
  out.push({S,orbit:cl.size});
 }
 return out;
}
function affine(p,S,cap=2e7,D=160){
 const mul=Array.from({length:p},(_,a)=>Array.from({length:p},(_,b)=>a*b%p)), inv=mul.map(r=>r.indexOf(1)),
 A=new Uint8Array(D+1),R=new Uint8Array(D+1),word=new Uint8Array(D),
 tab=Array.from({length:D},()=>new Uint8Array(D)), counts=new Float64Array(D+1),
 codes=new Uint8Array(p);
 for(const t of tab)t[0]=1;
 S.forEach((x,c)=>codes[x]=1<<c);
 let visited=0,max=0,first="",longest=0,stop=false;
 function rec(L){
  counts[L]++;
  if(L>max){max=L;first=Array.from(word.slice(0,L)).join("");}
  if(L===D||++visited>cap){stop=true;return;}
  const k=(L+2)>>1, dest=tab[L];
  let usable=7;
  A[1]=1;R[1]=0;
  const left=tab[L-2],middle=tab[L-1];
  for(let j=2;j<=k;j++){
    const u=mul[left[j-1]][A[j-1]];
    A[j]=mul[u][inv[left[j-2]]];
    R[j]=(R[j-1]+mul[mul[middle[j-1]][middle[j-1]]][inv[u]])%p;
    usable&=~codes[R[j]];
    if(!usable)return;
  }
  // Re-entering rec changes A and R. Keep the at most three resulting rows here.
  const possible=[];
  for(let a=0;a<3;a++)if((usable>>a)&1){
    const v=new Uint8Array(k+1);
    for(let j=1;j<=k;j++)v[j]=mul[A[j]][(S[a]+p-R[j])%p];
    possible.push([a,v]);
  }
  for(const [a,v] of possible){word[L]=a;dest.set(v.subarray(1),1);rec(L+1);if(stop)break;}
 }
 rec(0);
 return {S,stop,tries:visited,max,longest:counts[max],win:first,ct:Array.from(counts.slice(0,max+1))};
}
function gaussian(p,S,w){
 const inv=Array(p).fill(0);for(let j=1;j<p;j++)for(let k=1;k<p;k++)if(j*k%p===1)inv[j]=k;
 let c=0;
 for(let s=0;s<w.length;s++)for(let n=1;s+2*n-2<w.length;n++){
  const h=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>S[+w[s+i+j]]));
  for(let i=0;i<n;i++){
   let t=i;while(t<n&&!h[t][i])t++;
   if(t===n)throw Error("singular claimed witness");
   if(i!==t)[h[i],h[t]]=[h[t],h[i]];
   for(let t=i+1;t<n;t++)if(h[t][i]){
    const r=h[t][i]*inv[h[i][i]]%p;
    for(let j=i+1;j<n;j++)h[t][j]=(h[t][j]-r*h[i][j]%p+p)%p;
   }
  }
  c++;
 }
 return c;
}
const expected=[[[1,2,3],2666040,41,4,"00201021221202002012002102002021220021102"],[[1,2,4],645065,40,2,"1010021202010020220110220200102021200101"],[[1,2,5],2032010,42,1,"102101220011011212012210212110110022101201"],[[1,2,7],3325676,44,1,"02010221100101221020011002012210100112201020"],[[1,2,8],3753207,43,2,"1002200110212201011202101101202121020011201"],[[1,2,9],499218,38,12,"01011020010220011220221101201220220012"],[[1,2,10],301207,37,2,"0121022100212201121021001201211022012"],[[1,3,4],230251,42,1,"011010010120010110120021011010021010010110"],[[1,3,5],371221,42,1,"200100200220110022012210220011022002001002"],[[1,3,8],972726,44,5,"01012012210202211012011021011220201221021010"],[[1,3,10],297387,37,4,"1102210212100221122001211001212211211"],[[1,5,7],201290,38,4,"01011221220121220220121100101211221210"]];
function check(b,m){if(!b)throw Error(m);}
const reps=classes(11);
check(reps.length===12&&reps.every(x=>x.orbit===10),"scaling coverage");
let total=0, matrices=0;
for(let j=0;j<reps.length;j++){
 const {S}=reps[j];
 const a=solve(11,S),b=affine(11,S);
 check(!a.stop&&!b.stop,"resource guard reached, no exhaustion");
 check(JSON.stringify(a)===JSON.stringify(b),"full search profile disagreement");
 check(JSON.stringify([S,a.tries,a.max,a.longest,a.win])===JSON.stringify(expected[j]),"expected output disagreement");
 matrices+=gaussian(11,S,a.win);total+=a.tries;
 console.log([S.join(","),a.max,a.longest,a.tries,a.win].join(" "));
}
check(total===15295298&&matrices===5225,"total replay counts");
console.log("Total visits per search: "+total+"; Gaussian witness matrix checks: "+matrices+".");
