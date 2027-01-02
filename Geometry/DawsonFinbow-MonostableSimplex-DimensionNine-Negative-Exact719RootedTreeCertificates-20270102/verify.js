// Exact independent verifier #2. Standard Node.js only.
// Run: node verify.js certificate.json
const fs=require("fs");
const data=JSON.parse(fs.readFileSync(process.argv[2]||"certificate.json","utf8"));
function assert(x){if(!x)throw Error("certificate failure")}
const memo=new Map([[1,["()"]]]);
function trees(n){
 if(memo.has(n))return memo.get(n);
 let c=[];
 for(let k=1;k<n;k++)for(let t of trees(k))c.push([t,k]);
 c.sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:0);
 let out=[];
 function go(rem,start,acc){
  if(rem===0){out.push("("+acc.join("")+")");return}
  for(let i=start;i<c.length;i++)if(c[i][1]<=rem)
     go(rem-c[i][1],i,[...acc,c[i][0]]);
 }
 go(n-1,0,[]);out.sort();memo.set(n,out);return out;
}
function parents(t){
 let q=[],p=[];
 for(let c of t){
  if(c==="("){p.push(q.length?q[q.length-1]:-1);q.push(p.length-1)}
  else{assert(c===")"&&q.length>0);q.pop()}
 }
 assert(q.length===0&&p.length===10&&p[0]===-1);
 assert(p.slice(1).every((v,j)=>v>=0&&v<j+1));return p;
}
function matrix(p,w){
 assert(w.length===9&&w.every(x=>Number.isSafeInteger(x)&&x>=0));
 let n=p.length-1,a=Array.from({length:n},()=>Array(n).fill(0n));
 for(let i=1;i<=n;i++){
  let wi=BigInt(w[i-1]),j=p[i];a[i-1][i-1]+=2n*wi;
  if(j===0){for(let k=0;k<n;k++){a[i-1][k]+=wi;a[k][i-1]+=wi}}
  else{a[i-1][j-1]-=wi;a[j-1][i-1]-=wi}
 }
 return a;
}
function bareissPD(a){
 let n=a.length,prev=1n;
 for(let k=0;k<n;k++){
  let d=a[k][k];assert(d>0n);
  for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){
   let z=d*a[i][j]-a[i][k]*a[k][j];assert(z%prev===0n);
   a[i][j]=z/prev;
  }
  prev=d;
 }
 return prev;
}
const counts=Array.from({length:10},(_,j)=>trees(j+1).length);
assert(counts.join(",")==="1,1,2,4,9,20,48,115,286,719");
const ts=trees(10);assert(ts.length===719&&new Set(ts).size===719);
assert(data.length===719);
let minDet=null,maxWeight=0;
for(let i=0;i<719;i++){
 const w=data[i],det=bareissPD(matrix(parents(ts[i]),w));
 minDet=minDet===null||det<minDet?det:minDet;
 maxWeight=Math.max(maxWeight,...w);
}
assert(minDet===4n&&maxWeight===113);
console.log("PASS counts "+counts.join(","));
console.log("PASS 719 exact PD certificates; min determinant="+minDet+", max weight="+maxWeight);
