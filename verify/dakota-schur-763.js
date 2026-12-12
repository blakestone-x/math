"use strict";
const sub={1:"13",2:"23",3:"14",4:"24"},code={1:[0,1],2:[1,-1],3:[0,-1],4:[1,0]};
const pairs=new Set(["13"]);
for(;;){
 const m=pairs.size;
 for(const p of [...pairs]){const w=[...p].map(x=>sub[x]).join("");for(let j=0;j+1<w.length;j++)pairs.add(w.slice(j,j+2));}
 if(pairs.size===m)break;
}
function ck(x,m){if(!x)throw Error(m);}
ck([...pairs].sort().join(",")==="13,14,23,24,31,32,41,42","pair closure");
function image(w){return [...w].map(x=>sub[x]).join("");}
function d(w){return [...w].flatMap(x=>code[x]);}
function det(mat){
 let n=mat.length;if(!n)return 1n;
 const a=mat.map(r=>r.map(BigInt));let b=1n,s=1n;
 for(let k=0;k<n-1;k++){
  let j=k;while(j<n&&a[j][k]===0n)j++;
  if(j===n)return 0n;
  if(j!==k){[a[j],a[k]]=[a[k],a[j]];s=-s;}
  const p=a[k][k];
  for(let i=k+1;i<n;i++){
    for(let h=k+1;h<n;h++){const x=p*a[i][h]-a[i][k]*a[k][h];ck(x%b===0n,"Bareiss");a[i][h]=x/b;}
    a[i][k]=0n;
  }
  b=p;
 }
 return s*a[n-1][n-1];
}
function mod(x,p){return (x%p+p)%p;}
function rootResidue(w,s,n,p){
 const z=w[s],u=Array.from({length:n-1},(_,i)=>w[s+i+1]-w[s+i]);
 const a=u.map((x,i)=>[...u.map((_,j)=>mod(w[s+i+j+2]-2*w[s+i+j+1]+w[s+i+j],p)),mod(x,p)]);
 for(let k=0;k<n-1;k++){
  let j=k;while(j<n-1&&a[j][k]%3===0)j++;
  if(j===n-1)return null;
  [a[j],a[k]]=[a[k],a[j]];let l=1;while(a[k][k]*l%p!==1)l++;
  for(let h=k;h<n;h++)a[k][h]=a[k][h]*l%p;
  for(let i=0;i<n-1;i++)if(i!==k){
   const v=a[i][k];for(let h=k;h<n;h++)a[i][h]=mod(a[i][h]-v*a[k][h],p);
  }
 }
 return mod(u.reduce((v,x,i)=>v+x*a[i][n-1],-z),p);
}
function matrix(w,s,n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>w[s+i+j]+2));}
function scope(words){
 let count=0,mod3=0,mod9=0,abs=0,hist=[];
 for(const [w,maxShift] of words)for(let n=1;n<=32;n++)for(let s=0;s<Math.min(maxShift,w.length-2*n+2);s++){
   const v=det(matrix(w,s,n));ck(v!==0n,"exact zero");
   let t=v,k=0;while(t%3n===0n){t/=3n;k++;}hist[k]=(hist[k]??0)+1;count++;abs=Math.max(abs,k);
   if(k){
     mod3++;
     const e=rootResidue(w,s,n,9);ck(e!==null,"expected unit D");
     ck((e===2)===(k>=2),"mod9 threshold disagreement");if(k>=2)mod9++;
   }
 }
 return {count,mod3,mod9,maxValuation:abs,hist};
}
let v="1";while(v.length<512)v=image(v);const prefix=d(v);
console.log(JSON.stringify({prefix:scope([[prefix,512]]),start14Order16:det(matrix(prefix,14,16)).toString(),start6Order19:det(matrix(prefix,6,19)).toString()}));
let block={1:"1",2:"2",3:"3",4:"4"};
while(2*block[1].length<63)for(const a of Object.keys(block))block[a]=image(block[a]);
const words=[...pairs].map(ab=>{const w=d(block[ab[0]]+block[ab[1]]);return [w,w.length];});
console.log(JSON.stringify({allShiftFactorManifest:scope(words),pairCount:pairs.size,blockLength:2*block[1].length}));
