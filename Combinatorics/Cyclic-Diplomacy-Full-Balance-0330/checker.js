function sequence(k){
 if(k<3)throw new RangeError("k >= 3");
 let n=2*k,W=Array.from({length:n},(_,j)=>j%2?n-1-(j-1)/2:j/2);
 const rev=x=>x.slice().reverse();
 if(k%3===0||k%3===1){
   let h=Math.floor(k/3),i=k%3===0?2*h-1:2*h;
   return [...rev(W.slice(i+1)),...W.slice(0,i+1)];
 }
 const h=Math.floor(k/9),r=k%9;
 let i,j,flipC=false;
 if(r===2){i=6*h;j=14*h+2}
 else if(r===5){i=6*h+2;j=10*h+5}
 else if(r===8){i=6*h+4;j=10*h+8;flipC=true}
 else throw Error("residue");
 return [...rev(W.slice(i+1,j+1)),...rev(W.slice(j+1)),...(flipC?rev(W.slice(0,i+1)):W.slice(0,i+1))];
}
function verify(k,full=false){
 let n=2*k,a=sequence(k),c=Array(k+1).fill(0);
 if(a.length!==n||new Set(a).size!==n||a.some(x=>x<0||x>=n))throw Error("permutation");
 for(let i=0;i<n;i++){let d=Math.abs(a[i]-a[(i+1)%n]);c[Math.min(d,n-d)]++}
 if(c[0]!==0||c[k]!==1||c.slice(1,k).filter(x=>x===3).length!==1||c.slice(1,k).some(x=>x!==2&&x!==3))throw Error("distance counts k="+k);
 if(full){
  let m=Array.from({length:n},()=>Array(n).fill(0)),L=Array.from({length:n},(_,i)=>a.map(v=>(v+i)%n));
  for(let i=0;i<n;i++){
   if(new Set(L[i]).size!==n||new Set(L.map(row=>row[i])).size!==n)throw Error("Latin");
   for(let j=0;j<n;j++){let u=L[i][j],v=L[i][(j+1)%n];m[Math.min(u,v)][Math.max(u,v)]++}
  }
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(m[i][j]!==2&&m[i][j]!==3)throw Error("balance");
 }
}
for(let k=3;k<=1000;k++)verify(k,k<=30);
for(let k of [10001,10002,10003,99998,99999,100000,100001,100002,100003])verify(k);
console.log("All 998 consecutive k=3..1000 and 9 large cases pass exact length profile; 28 full Latin squares k=3..30 independently enumerated.");
console.log("k=5 order10 row:",sequence(5).join(","));
