"use strict";
const requireTrue=(b,s)=>{if(!b)throw Error(s);};
function choose(n,k){if(k<0||k>n)return 0n;let ans=1n;for(let j=1;j<=k;j++)ans=ans*BigInt(n+1-j)/BigInt(j);return ans;}
function subsets(a,k,f,start=0,t=[]){
 if(!k){f(t);return;}
 for(let i=start;i<=a.length-k;i++){t.push(a[i]);subsets(a,k-1,f,i+1,t);t.pop();}
}
const rotate=(a,c)=>a.slice(c).concat(a.slice(0,c));
const add=(map,key,w)=>map.set(key,(map.get(key)||0)+w);
function literal(a,k){
 const pat=new Set(),n=a.length;
 subsets(a,k,t=>{
  const rem=new Set(t);const ranks=[];let j=0;
  for(let v=1;v<=n;v++)if(!rem.has(v))ranks[v]=++j;
  pat.add(String.fromCharCode(...a.filter(v=>!rem.has(v)).map(v=>ranks[v])));
 });
 return choose(n,k)-BigInt(pat.size);
}
function compressed(a,m,k){
 const n=a.length,r=n-m,U=new Set(),tops=[];
 for(let v=m-k+1;v<=n;v++){if(v<=m)U.add(v);tops.push(a.indexOf(v));}
 for(const at of tops)for(const d of [-1,1]){
  let ct=0;for(let j=1;j<n&&ct<k+1;j++){
    let v=a[(at+d*j+n)%n];if(v<=m){U.add(v);ct++;}
  }
 }
 const kept=a.map((v,i)=>v>m||U.has(v)?i:-1).filter(i=>i>=0);
 const uu=[...U],out=new Map(),loss=new Map();
 for(let c=0;c<kept.length;c++){
  const ii=kept[c],prev=kept[(c+kept.length-1)%kept.length],distance=(ii-prev+n)%n;
  const compressed=rotate(kept,c).map(i=>a[i]);let deficit=0n;
  for(let b=0;b<=k;b++){
   const weight=choose(m-U.size,k-b);if(!weight)continue;
   subsets(uu,b,B=>{
    const gone=new Set(B);let i=0;
    while(i<k&&gone.has(m-i))i++;
    if(!i)return;
    let seen=0,sl=new Map(),pos=new Map();
    for(const [j,v] of compressed.entries()){
     if(v>m-i){sl.set(v,seen);pos.set(v,j);}
     else if(!gone.has(v))seen++;
    }
    const possible=Array.from({length:r+i},(_,j)=>m-i+j+1),distinct=new Set();
    subsets(possible,r,S=>{
     const slots=S.map(v=>sl.get(v));
     const byPos=S.map((v,p)=>[pos.get(v),p]).sort((a,b)=>a[0]-b[0]).map(x=>x[1]);
     distinct.add(slots.join(",")+";"+byPos.join(","));
    });
    deficit+=weight*(choose(r+i,r)-BigInt(distinct.size));
   });
  }
  add(out,deficit,distance);
  for(let j=0;j<distance;j++)loss.set((ii-j+n)%n,deficit);
 }
 return {out,loss,U,groups:kept.length};
}
function breadth(a){let ans=Infinity;for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)ans=Math.min(ans,Math.min(j-i,a.length-j+i)+Math.abs(a[j]-a[i]));return ans;}
function compare(a,m,k){const s=compressed(a,m,k);for(let i=0;i<a.length;i++)requireTrue(s.loss.get(i)===literal(rotate(a,i),k),"literal mismatch "+[a,m,k,i]);return s;}
const gcd=(a,b)=>b?gcd(b,a%b):a;
let layouts=0,cuts=0,shrank=0,groups=0;
let state=48271;
const rnd=m=>{state=(state*48271)%2147483647;return state%m;};
for(let m=6;m<=20;m+=2)for(let stride=2;stride<=Math.min(m-1,9);stride++){
 if(gcd(m,stride)!==1)continue;
 const parent=Array.from({length:m},(_,i)=>1+i*stride%m);
 for(let k=1;k<=3;k++)if(breadth(parent)>=k+2)for(let r=1;r<=4;r++)for(let t=0;t<3;t++){
   const a=parent.slice();
   for(let v=m+1;v<=m+r;v++)a.splice(1+rnd(a.length),0,v);
   const rep=compare(a,m,k);layouts++;cuts+=a.length;shrank+=rep.U.size<m;groups+=rep.groups;
 }
}
console.log(JSON.stringify({layouts,cuts,shrank,groups}));
const m=41,fixture=Array.from({length:m},(_,i)=>1+i*7%m);
fixture.splice(fixture.indexOf(41)+1,0,42,43);
const s=compare(fixture,41,2), hist=[...s.out].sort(([a],[b])=>Number(a-b)).map(([a,b])=>[String(a),b]);
requireTrue(JSON.stringify(hist)==='[["41",2],["82",41]]'&&s.U.size===13&&s.groups===15,"fixture");
console.log(JSON.stringify({fixture:{old:m,retained:s.U.size,groups:s.groups,hist}}));

// Independent full-placement mean audit: different old cuts and labelled
// new positions give a bijection onto the indexed children.
let pairs=0,children=0;
for(let m=7;m<=13;m++)for(let stride=2;stride<m/2;stride++){
 if(gcd(m,stride)>1)continue;
 const parent=Array.from({length:m},(_,i)=>1+i*stride%m);if(breadth(parent)<4)continue;
 const n=m+2;let total=0n;
 for(let c=0;c<m;c++){
  const old=rotate(parent,c);
  for(let x=0;x<n;x++)for(let y=0;y<n;y++)if(x!==y){
   let p=0;const a=Array.from({length:n},(_,i)=>i===x?m+1:i===y?m+2:old[p++]);
   total+=literal(a,2);children++;
  }
 }
 requireTrue(total===4n*BigInt(m)**2n*BigInt(m+3),"all placements "+[m,stride,total]);
 pairs++;
}
console.log(JSON.stringify({mean:{parents:pairs,children}}));
