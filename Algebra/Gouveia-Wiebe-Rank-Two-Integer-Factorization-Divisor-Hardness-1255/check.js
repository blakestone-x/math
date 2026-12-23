// Supplementary exhaustive check of the lattice encoding for 1 <= L <= U <= N <= 20.
// Candidate generators bracket the required central and opposite-slope columns,
// so their x coordinates are positive and at most 2. Enumerate them without
// assuming the claimed symmetric form or divisor criterion.
let cases=0, pairTests=0, yes=0, factCount=0;
for(let N=1;N<=20;N++)for(let U=1;U<=N;U++)for(let L=1;L<=U;L++){
 const expected=Array.from({length:U-L+1},(_,i)=>i+L).filter(d=>N%d===0);
 let got=[];
 const points=[];
 for(let x=1;x<=2;x++)for(let y=-U*x;y<=U*x;y++)points.push([x,y]);
 for(let [x1,y1] of points.filter(p=>p[1]<0))
 for(let [x2,y2] of points.filter(p=>p[1]>0)){
  pairTests++;
  let det=x1*y2-y1*x2;
  if(![[2,0],[2*N,2*N],[2*N,-2*L*N]].every(([x,y])=>{
   let a=x*y2-y*x2,b=x1*y-y1*x;
   return a>=0&&b>=0&&a%det===0&&b%det===0;
  }))continue;
  if(x1!==1||x2!==1||y1!==-y2)throw Error("classification");
  got.push(y2);
 }
 if(got.sort((a,b)=>a-b).join()!=expected.join())throw Error([N,L,U,got,expected]);
 cases++;yes+=+!!got.length;factCount+=got.length;
}
console.log({cases,pairTests,yes,factCount});
// Expected: { cases: 1540, pairTests: 1830906, yes: 867, factCount: 1556 }
