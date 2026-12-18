// Exact finite part of the basis proof. All permutations through size 8.
function griddable(p){
 const n=p.length;
 for(let x=0;x<=n;x++){
  let lo=0,hi=n;
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
   const a=p[i],b=p[j];
   if(j<x){
    if(a<b)lo=Math.max(lo,a);else hi=Math.min(hi,a-1);
   }else if(i>=x&&a<b){
    lo=Math.max(lo,a);hi=Math.min(hi,b-1);
   }
  }
  if(lo<=hi)return true;
 }
 return false;
}
const expected=["2134","34125","34152","34512","35124","45123","463152","463512","563142","563412"];
const found=[];
for(let n=0;n<=8;n++){
 const p=Array.from({length:n},(_,i)=>i+1);
 let visited=0, good=0;const start=found.length;
 function enumerate(k){
  if(k<n){for(let q=k;q<n;q++){
   [p[k],p[q]]=[p[q],p[k]];enumerate(k+1);[p[k],p[q]]=[p[q],p[k]];
  }return;}
  visited++;
  if(griddable(p)){good++;return;}
  for(let j=0;j<n;j++){
   const minor=p.filter((_,i)=>i!==j).map(a=>a-+(a>p[j]));
   if(!griddable(minor))return;
  }
  found.push(p.join(""));
 }
 enumerate(0);
 if(visited!==Array.from({length:n},(_,i)=>i+1).reduce((a,b)=>a*b,1))throw Error("Permutation enumeration incomplete");
 console.log([n,visited,good,found.length-start].join(","));
}
found.sort((a,b)=>a.length-b.length||a.localeCompare(b));
if(found.join(",")!==expected.join(","))throw Error("Unexpected basis "+found.join(","));
console.log(found.join(","));
