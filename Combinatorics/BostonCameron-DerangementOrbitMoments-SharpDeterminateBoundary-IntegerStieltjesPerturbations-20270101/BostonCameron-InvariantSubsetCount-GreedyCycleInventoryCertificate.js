// Exact greedy all-integer fixed k-subset inventory check.
let tests=0,maxRatio=0;
for(let k=3;k<=12;k++)for(let n=1;n<=2000;n++){
 let T=new Array(k+1).fill(0n);T[0]=1n;let p=new Array(k+1).fill(0);
 for(let j=1;j<=k;j++){
   while(T[k]+T[k-j]<=BigInt(n)){
     for(let l=k;l>=j;l--)T[l]+=T[l-j];
     p[j]++;
   }
 }
 if(T[k]!==BigInt(n))throw Error("greedy mismatch "+k+" "+n);
 // Reconstruct the polynomial independently from inventory.
 let U=new Array(k+1).fill(0n);U[0]=1n;
 for(let j=k;j>=1;j--)for(let b=0;b<p[j];b++)for(let l=k;l>=j;l--)U[l]+=U[l-j];
 if(U[k]!==BigInt(n))throw Error("reverse mismatch");
 maxRatio=Math.max(maxRatio,...p.map(a=>a/n**(1/k)));tests++;
}
console.log("PASS",tests,"greedy inventories and reverse-order polynomial coefficients; max sampled ratio",maxRatio.toFixed(9));