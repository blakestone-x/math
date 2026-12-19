"use strict";
const count=(j,k)=>{
const d=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])+a[1]*(b[2]*c[0]-b[0]*c[2])+a[2]*(b[0]*c[1]-b[1]*c[0]);
const E=[[j,0,0],[0,j,0],[0,0,j]],mod=x=>(x%j+j)%j;
const canon=v=>v.find(x=>x)<0?v.map(x=>-x).join():v.join();
const member=v=>v.every((x,i)=>Number.isInteger(x)&&mod(x)==(i<k?mod(v[0]):0));
const arr=[];for(let a=-j;a<=j;a++)for(let b=-j;b<=j;b++)for(let c=-j;c<=j;c++){let v=[a,b,c];if(v.find(x=>x)>0&&member(v)&&!E.some(e=>canon(e)==canon(v)))arr.push(v);}
let good=0,bad=[],cnt=0,illegal=0,maxBad=0;
const sub=(a,b)=>a.map((x,i)=>x-b[i]);
const add=(a,b,t)=>a.map((x,i)=>x+t*b[i]);
const hull=A=>{const V=A.concat(A.map(a=>a.map(x=>-x))),F=[];for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)for(let k=j+1;k<V.length;k++){const a=V[i],b=sub(V[j],a),c=sub(V[k],a); let lo=0,hi=0;for(const v of V){const e=d(b,c,sub(v,a));lo=Math.min(lo,e);hi=Math.max(hi,e);if(lo<0&&hi>0)break;}if(lo==0&&hi>0)F.push([a,b,c,1]);if(hi==0&&lo<0)F.push([a,b,c,-1]);}return F;};
const hasU=A=>{const P=new Set(A.map(canon));for(const a0 of A)for(const b0 of A)for(const c0 of A)if(Math.abs(d(a0,b0,c0))==j*j)for(const s of [-1,1])for(const t of [-1,1]){let a=a0,b=b0.map(x=>s*x),c=c0.map(x=>t*x);for(const z of [-1,1])if([[a,b],[b,c],[a,c]].every(([u,v])=>P.has(canon(add(u,v,z)))))return true;}return false;};
for(let i=0;i<arr.length;i++)for(let a=i+1;a<arr.length;a++)for(let b=a+1;b<arr.length;b++){const A=E.concat([arr[i],arr[a],arr[b]]);let M=0;for(const x of A)for(const y of A)for(const z of A)M=Math.max(M,Math.abs(d(x,y,z)));if(M>j**3)continue;cnt++;const F=hull(A),ex=[];let err=false;for(const v of arr){let min=Infinity;for(const [a,b,c,s] of F)min=Math.min(min,s*d(b,c,sub(v,a)));if(min>0){err=true;break;}if(min==0&&!A.some(a=>a==v))ex.push(v);}
if(err){illegal++;continue;}A.push(...ex);for(const x of A)for(const y of A)for(const z of A)M=Math.max(M,Math.abs(d(x,y,z)));if(M>j**3){illegal++;continue;}if(hasU(A))good++;else{bad.push(A);maxBad=Math.max(maxBad,A.length); if(j===2 && !A.some((u,i)=>A.slice(i+1).some(v=>member(u.map((x,r)=>(x-v[r])/2))))) throw new Error('index two with no repeated parity'); if(j===3 && (A.length!==6 || !A.some(v=>v.join()==='1,1,1'))) throw new Error('index three localization failed'); if(j===1) throw new Error('index one without six-contact basis');}
}return{j,k,n:arr.length,cnt,illegal,good,nbad:bad.length,maxBad,examples:bad.slice(0,6),bad};};
const want=[
 [1,1,10,16,0,16,0],
 [2,1,19,286,286,0,0],
 [2,2,16,180,84,72,24],
 [2,3,14,164,84,74,6],
 [3,1,28,1164,1164,0,0],
 [3,2,22,562,562,0,0],
 [3,3,18,388,308,74,6]
];
for(const row of want){
 const [j,k]=row,x=count(j,k);
 const got=[j,k,x.n,x.cnt,x.illegal,x.good,x.nbad];
 if(got.join()!==row.join())throw new Error(`bad census: ${got}`);
 console.log(got.join(" "));
}
console.log("All seven exact contact cases passed.");
