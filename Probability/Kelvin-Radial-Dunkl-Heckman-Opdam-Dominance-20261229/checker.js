// Exact root reflection and dominance-Jacobian diagnostics (Node.js).
const gcd=(a,b)=>{a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a};
const Q=(a,b=1n)=>{if(b<0n){a=-a;b=-b}let d=gcd(a,b);return[a/d,b/d]};
const plus=([a,b],[c,d])=>Q(a*d+b*c,b*d);
function gram(diag,edges){let G=diag.map((x,i)=>diag.map((_,j)=>i===j?BigInt(x):0n));for(let [i,j,x] of edges)G[i][j]=G[j][i]=BigInt(x);return G}
const chain=(n,w=-1)=>Array.from({length:n-1},(_,i)=>[i,i+1,w]);
let fixtures=[];
for(let n=2;n<=8;n++){
 fixtures.push(["A"+n,gram(Array(n).fill(2),chain(n)),n*(n+1)]);
 fixtures.push(["B"+n,gram([...Array(n-1).fill(2),1],chain(n)),2*n*n]);
 fixtures.push(["C"+n,gram([...Array(n-1).fill(2),4],[...chain(n-1),[n-2,n-1,-2]]),2*n*n]);
 if(n>=4)fixtures.push(["D"+n,gram(Array(n).fill(2),[...chain(n-1),[n-3,n-1,-1]]),2*n*(n-1)]);
 if(n>=6)fixtures.push(["E"+n,gram(Array(n).fill(2),[[0,1,-1],[0,2,-1],[2,3,-1],[0,4,-1],...Array.from({length:n-5},(_,i)=>[i+4,i+5,-1])]),({6:72,7:126,8:240})[n]]);
}
fixtures.push(["F4",gram([4,4,2,2],[[0,1,-2],[1,2,-2],[2,3,-1]]),48],
 ["G2",gram([2,6],[[0,1,-3]]),12]);
let systems=0,roots=0,reflections=0,positives=0,signs=0,strict=0,paired=0;
for (let [name,G,expected] of fixtures){
 let n=G.length,map=new Map(),queue=[];
 const dot=(c,j)=>c.reduce((a,x,i)=>a+x*G[i][j],0n);
 const norm=c=>c.reduce((a,x,i)=>a+x*dot(c,i),0n);
 function add(c){let k=c.join(",");if(!map.has(k)){map.set(k,c);queue.push(c);}}
 function refl(c,j){let t=2n*dot(c,j),d=G[j][j];if(t%d)throw Error("noninteger reflection");let out=c.slice();out[j]-=t/d;return out;}
 for(let i=0;i<n;i++)add(Array.from({length:n},(_,j)=>i===j?1n:0n));
 for(let k=0;k<queue.length;k++){let c=queue[k];for(let j=0;j<n;j++){let d=refl(c,j);if(norm(c)!==norm(d))throw Error("length");add(d);reflections++;}if(queue.length>expected)throw Error(name+" count growth");}
 if(queue.length!==expected)throw Error(name+" count");systems++;roots+=queue.length;
 let P=queue.filter(c=>c.every(x=>x>=0n));
 if(P.length*2!==queue.length)throw Error("mixed root");positives+=P.length;
 let minnorm=P.reduce((a,c)=>norm(c)<a?norm(c):a,norm(P[0]));
 for(let hcase=0;hcase<4;hcase++){
  let h=Array.from({length:n},(_,i)=>BigInt(1+((i+1)*(hcase+1))%7));
  let den=c=>c.reduce((a,x,i)=>a+x*h[i],0n);
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){
   let J=Q(0n);
   for(let c of P){let a=dot(c,j),t=den(c),k=norm(c)===minnorm?1n:2n;
    J=plus(J,Q(-c[i]*a*k,2n*t*t));
    if(c[i]>0n&&a>0n){
     let d=refl(c,j);if(!d.every(x=>x>=0n)||d[i]!==c[i]||dot(d,j)!==-a||den(d)>=t)throw Error("pair");
     paired++;
    }
   }
   if(J[0]<0n)throw Error(name+" sign");signs++;
   if(G[i][j]<0n){if(J[0]<=0n)throw Error(name+" adjacent strict");strict++;}
  }
 }
}
console.log({systems,roots,reflections,positives,signs,strict,paired});
