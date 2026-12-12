"use strict";
const ok=(test,label)=>{if(!test)throw Error(label);};
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;}
function matrix(w,t){const n=(w.length+1)/2;return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(w[i+j])+t));}
function bareiss(a){
 const n=a.length;a=a.map(r=>r.slice());let old=1n,sign=1n;
 for(let j=0;j<n-1;j++){
  let k=j;while(k<n&&!a[k][j])k++;
  if(k===n)return 0n;
  if(k!==j){[a[k],a[j]]=[a[j],a[k]];sign=-sign;}
  const p=a[j][j];
  for(let i=j+1;i<n;i++){for(let h=j+1;h<n;h++){const x=p*a[i][h]-a[i][j]*a[j][h];ok(x%old===0n,"exact division");a[i][h]=x/old;}a[i][j]=0n;}
  old=p;
 }
 return sign*a[n-1][n-1];
}
function subsets(a){
 const n=a.length,all=(1<<n)-1,f=new Array(all+1).fill(0n);f[0]=1n;
 const pop=x=>{let n=0;while(x){x&=x-1;n++;}return n;};
 for(let m=0;m<all;m++){
  const i=pop(m);
  for(let j=0;j<n;j++)if(!(m>>j&1)){
   const z=f[m]*a[i][j];
   f[m|(1<<j)]+=pop(m>>(j+1))%2?-z:z;
  }
 }
 return f[all];
}
const cache=new Map();
function pencil(w){
 if(cache.has(w))return cache.get(w);
 const a=matrix(w,0n),b=matrix(w,1n),c=matrix(w,2n),B=bareiss(a),A=bareiss(b)-B;
 ok(subsets(a)===B&&subsets(b)===A+B&&subsets(c)===2n*A+B,"independent determinant");
 const data={A,B,bad:A===0n&&B===0n};cache.set(w,data);return data;
}
function ratio(A,B){
 if(!A)return null;
 const g=gcd(A,B);let p=-B/g,q=A/g;if(q<0n){p=-p;q=-q;}
 return p+"/"+q;
}
let states=[[""]],roots=new Map();
for(let l=1;l<=15;l++){
 const next=[];
 for(const pre of states[l-1])for(const letter of "01"){
  const x=pre+letter,suffixes=[];
  for(let k=1;k<=l;k+=2)suffixes.push(x.slice(-k));
  if(suffixes.some(y=>pencil(y).bad))continue;
  next.push(x);
  for(const y of suffixes){const {A,B}=pencil(y),r=ratio(A,B);if(r!==null){if(!roots.has(r))roots.set(r,new Set());roots.get(r).add(y);}}
 }
 states.push(next);
}
const counts=states.slice(1).map(s=>s.length);
ok(counts.join(",")==="2,4,6,10,14,20,20,22,24,30,24,24,16,8,0","branch counts");
for(let l=1;l<=15;l++){
 let tally=0;
 for(let t=0;t<2**l;t++){
  const v=t.toString(2).padStart(l,"0");let good=true;
  outer:for(let k=1;k<=l;k+=2)for(let j=0;j+k<=l;j++)if(pencil(v.slice(j,j+k)).bad){good=false;break outer;}
  if(good)tally++;
 }
 ok(tally===counts[l-1],"full enumeration");
}
const exceptions=[];
for(const [r,words] of roots){
 const matches=states.map(v=>v.filter(x=>![...words].some(y=>x.includes(y))));
 const l=matches.findLastIndex(v=>v.length),w=matches[l];
 exceptions.push({r,maxLength:l,extremizers:w.length,example:w[0]});
}
ok(exceptions.length===13&&exceptions.every(x=>Number(x.r.split("/")[0])<=0),"positive-offset statement");
console.log(JSON.stringify({counts,length14:states[14],checkedPencils:cache.size,exceptions}));
