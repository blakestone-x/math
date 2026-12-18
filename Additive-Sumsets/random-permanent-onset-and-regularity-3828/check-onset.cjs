"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a;
let nSets=0,nLevels=0,nCells=0,nThree=0,nDiff=0,nGlobal=0,nNonCM=0;
function verify(p,b) {
 if(p.reduce(gcd,b)!==1)return;
 const m=p.length, pm=b+1, U=b*pm;
 const all=Array.from({length:b},()=>[]);
 function visit(i,k,l,u){
 if(i===m){all[l%b].push([l,u]);return;}
 for(let n=0;n<=k;n++)visit(i+1,k-n,l+n*p[i],u+n*(b-p[i]));
 }
 // Every undominated residue path has length ≤ b−1: if longer,
 // two partial residues repeat; deleting the nonempty loop reduces both costs.
 visit(0,b-1,0,0);
 let H=1,tau=0,top=0,z0=0,z1=0;
 for(const paths of all){
  paths.sort((a,z)=>a[0]-z[0]||a[1]-z[1]);
  const rec=[];
  for(const v of paths)if(!rec.length||v[1]<rec.at(-1)[1])rec.push(v);
  if(!rec.length)throw Error("unreachable");
  z0=Math.max(z0,rec[0][0]); z1=Math.max(z1,rec.at(-1)[1]);
  for(const [u,v] of rec) top=Math.max(top,(u+v)/b);
  if(rec.length===1){H=Math.max(H,(rec[0][0]+rec[0][1])/b-1);continue;}
  for(let j=0;j+1<rec.length;j++){
   const q=(rec[j+1][0]+rec[j][1])/b-1;
   H=Math.max(H,q); tau=Math.max(tau,q);
  }
 }
 const sigma=Math.max(tau,Math.ceil((z0+z1-2*b+2)/b));
 if(top>=tau&&top-H>1)throw Error("reg gap");
 const f=(cost)=>{
  const d=new Uint8Array(U+1);d[0]=1;
  for(let j=1;j<=U;j++) for(const a of cost) if(j>=a&&d[j-a]){d[j]=1;break;}
  return d;
 };
 const a=f([...p,b]),z=f([...p.map(x=>b-x),b]);
 // Gap bound ≤ (b−1)^2−b by simple residue paths; U exceeds this.
 let l=U,r=U;
 while(a[l])l--;
 while(z[r])r--;
 let hLast=0,tLast=-1;
 const dp=new Int16Array(U+1).fill(U+1);dp[0]=0;
 for(let j=1;j<=U;j++)
  for(const x of [...p,b]) if(j>=x)dp[j]=Math.min(dp[j],1+dp[j-x]);
 for(let h=0;h<=pm;h++){
  let fail=false, overlap=false;
  for(let j=0;j<=h*b;j++){
   if((dp[j]<=h)!==Boolean(a[j]&&z[h*b-j]))fail=true;
   if(!a[j]&&!z[h*b-j])overlap=true;
  }
  if(fail)tLast=h;
  if(h&&(fail||overlap||l>h*b||r>h*b))hLast=h;
  nLevels++;nCells+=h*b+1;
 }
 if(tau!==tLast+1||H!==hLast+1||sigma!==Math.max(tLast+1,Math.ceil((l+r+2)/b)))
  throw Error(JSON.stringify({p,b,H,tau,sigma,hLast,tLast,l,r}));
 if(m===1){if(H!==Math.max(1,b-2)||tau!==0)throw Error("3-point formula");nThree++;}
 nSets++; if(H!==sigma)nDiff++; if(sigma>H)nGlobal++; if(tau)nNonCM++;
}
function select(left,b,p=[]){
 if(!left){verify(p,b);return;}
 for(let a=(p.at(-1)||0)+1;a<=b-left;a++)select(left-1,b,[...p,a]);
}
for(let b=2;b<=24;b++)select(1,b);
for(let b=3;b<=22;b++)select(2,b);
for(let b=4;b<=17;b++)select(3,b);
for(let b=5;b<=12;b++)select(4,b);
function results(){return {nSets,nLevels,nCells,nThree,nDiff,nGlobal,nNonCM};}
console.log(results());
