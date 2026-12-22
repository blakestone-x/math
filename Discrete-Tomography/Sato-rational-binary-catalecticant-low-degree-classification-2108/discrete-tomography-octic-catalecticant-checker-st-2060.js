// Exact finite check for octic catalecticant rank and known 12+12 switching component.
// Run with Node.js; no packages or floating point comparisons.
const p=11,n=8,e=3;
const binom=[1,8,28,56,70,56,28,8,1];
const mod=x=>((x%p)+p)%p;
const inv=x=>{for(let i=1;i<p;i++)if(mod(x*i)===1)return i;throw Error("nonunit")};
function rank(a){
 let i=0;
 for(let j=0;j<a[0].length;j++){
   let k=i;while(k<a.length&&a[k][j]===0)k++;
   if(k===a.length)continue;
   [a[i],a[k]]=[a[k],a[i]];
   const v=inv(a[i][j]);
   for(let l=j;l<a[0].length;l++)a[i][l]=mod(a[i][l]*v);
   for(let k=0;k<a.length;k++)if(k!==i){
     const q=a[k][j];for(let l=j;l<a[0].length;l++)a[k][l]=mod(a[k][l]-q*a[i][l]);
   }
   i++;
 }
 return i;
}
let total=0;
function check(rs){
 let c=[1];
 for(const r of rs){
   let d=Array(c.length+1).fill(0);
   for(let i=0;i<c.length;i++){
     if(r===p)d[i+1]=c[i];
     else{d[i]=mod(d[i]+c[i]);d[i+1]=mod(d[i+1]-r*c[i]);}
   }
   c=d;
 }
 let h=c.map((x,j)=>mod(x*inv(binom[j])));
 let H=Array.from({length:n-e+1},(_,i)=>h.slice(i,i+e+1));
 if(rank(H)!==4)throw Error("rank failure "+rs);
 total++;
}
let cnt=Array(12).fill(0);cnt[0]=cnt[1]=cnt[11]=1;
function rec(a,x){
 if(a.length===5){check([0,1,11,...a]);return;}
 for(let i=x;i<12;i++)if(cnt[i]<4){cnt[i]++;rec([...a,i],i);cnt[i]--}
}
rec([],0);
if(total!==4323)throw Error("normalization count "+total);
check([0,0,0,0,11,11,11,11]);
if(total!==4324)throw Error("total count");
const dirs=[[1,0],[0,1],[1,1],[1,-1],[2,1],[1,2],[2,-1],[3,1]];
let m=new Map([["0,0",1]]);
for(const [a,b] of dirs){
 const next=new Map;
 const put=(k,c)=>next.set(k,(next.get(k)||0)+c);
 for(const [k,c] of m){
   const [x,y]=k.split(",").map(Number);
   put(k,-c);put([x+a,y+b].join(","),c);
 }
 m=new Map([...next].filter(([k,c])=>c!==0));
}
const A=[],B=[];
for(const [k,c] of m){
 const z=k.split(",").map(Number);
 if(c===1)A.push(z);else if(c===-1)B.push(z);else throw Error("nonunit coefficient");
}
if(A.length!==12||B.length!==12)throw Error("support size");
for(const [a,b] of dirs){
 const d=new Map;
 for(const [sign,S] of [[1,A],[-1,B]])for(const [x,y] of S){
  const t=b*x-a*y;d.set(t,(d.get(t)||0)+sign);
 }
 if([...d.values()].some(v=>v!==0))throw Error("X-ray mismatch");
}
console.log("PASS",total,"rank cases;",A.length,"+",B.length,"points;",dirs.length,"directions");
console.log("A",JSON.stringify(A),"B",JSON.stringify(B));

