// Exact small-pattern diagnostics; analytic proof handles all lengths.
const F=[[1n,1n,0n],[1n,0n,0n],[0n,1n,0n]], T=[[1n,1n,1n],[1n,0n,0n],[0n,1n,0n]];
const J=[[1n,1n],[1n,0n],[0n,1n]];
function mul(a,b){return a.map(row=>b[0].map((_,j)=>row.reduce((s,u,i)=>s+u*b[i][j],0n)))}
function det(a){return a[0][0]*a[1][1]-a[0][1]*a[1][0]}
let d0=-1n,d1=0n,d2=2n, state=J, zeros=[];
for(let t=0;t<=100;t++){
 let direct=det(state.slice(0,2));
 if(direct!==d0)throw Error("det recurrence "+t);
 if(!direct)zeros.push(t);
 state=mul(T,state); [d0,d1,d2]=[d1,d2,d0-d1-d2];
}
console.log("gap determinant direct comparisons 101; zeros in scan",zeros.join(","));
let total=0, nonsingular=0, singular=0, ratioChecks=0;
for(let L=1;L<=16;L++){
 let n0=0,n1=0;
 for(let mask=1;mask<(1<<L);mask++){
  // F at set bits; rotate to position of first F and begin after it.
  let f=0;while(!(mask&(1<<f)))f++;
  let mat=J,t=0, collapse=false,prod=1n;
  for(let z=1;z<=L;z++){
   let pos=(f+z)%L, isF=!!(mask&(1<<pos));
   mat=mul(isF?F:T,mat);
   if(isF){if(t===1||t===14)collapse=true;t=0;}else t++;
  }
  // At post-F the two-coordinate state is last two components.
  let M=mat.slice(1,3), D=det(M), tr=M[0][0]+M[1][1];
  if((D===0n)!==collapse)throw Error("gap equivalence "+L+" "+mask);
  if(D===0n){n0++;singular++}
  else{n1++;nonsingular++; if((mask!==((1<<L)-1))&& (2n*(D<0n?-D:D)>tr || tr<=2n))throw Error("trace bound"); ratioChecks++}
  total++;
 }
 // coefficient of L[z^L](-log(1-G)) by k-compositions.
 let dp=Array(L+1).fill(0n);dp[0]=1n;let marked=0n;
 // derivative zG'/(1-G): renewal denominator via dp of arbitrary gaps
 for(let n=1;n<=L;n++)for(let g=1;g<=n;g++)if(g!==2&&g!==15)dp[n]+=dp[n-g];
 for(let g=1;g<=L;g++)if(g!==2&&g!==15)marked+=BigInt(g)*dp[L-g];
 if(marked!==BigInt(n1))throw Error("count identity");
 console.log("L="+L+" singular="+n0+" nonsingular="+n1+" exact GF="+marked.toString());
}
console.log("total="+total+" singular="+singular+" nonsingular="+nonsingular+" traceChecks="+ratioChecks+" PASS");
