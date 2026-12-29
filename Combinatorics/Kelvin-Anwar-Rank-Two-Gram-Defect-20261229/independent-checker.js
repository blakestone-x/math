"use strict";
function dot(a,b){return a.reduce((s,x,i)=>s+x*b[i],0)}
function transpose(M){return M[0].map((_,j)=>M.map(r=>r[j]))}
function defect(M){const n=M.length,k=M[0].reduce((a,b)=>a+b),l=k*(k-1)/(n-1);return M.map((r,i)=>M.map((s,j)=>i===j?0:dot(r,s)-l))}
function rankTwo(E){let i=E.findIndex(r=>r.some(x=>x!==0));if(i<0)return false;let j=E[i].findIndex(x=>x!==0),a=E[i][j];return E.every((r,u)=>r.every((x,v)=>a*x===E[u][i]*E[j][v]+E[u][j]*E[i][v]))}
function equalRepair(M,E,mu){const n=M.length,F=defect(transpose(M));let i=E.findIndex(r=>r.some(x=>x!==0)),j=E[i].findIndex(x=>x!==0);let p=F.findIndex(r=>r.some(x=>x!==0)),q=F[p].findIndex(x=>x!==0);
for(const u of [i,j])for(const v of [p,q]){let X=E[u].map(Math.sign),Y=F[v].map(Math.sign);if(dot(X,X)*dot(Y,Y)!==4*(mu-1))continue;for(let z of [-1,1]){let D=M.map((r,a)=>r.map((x,b)=>x-z*X[a]*Y[b]));if(D.some(r=>r.some(x=>x!==0&&x!==1)))continue;if(defect(D).every(r=>r.every(x=>x===0)))return true;}}return false;}
let matrices=0,rank2=0,equality=0,repairs=0,designs=0,hist={};
function inspect(M){matrices++;let n=M.length,k=M[0].reduce((a,b)=>a+b),mu=k*(n-k)/(n-1),E=defect(M),s=E.flat().reduce((a,b)=>a+b*b,0);if(!s){designs++;return}if(!rankTwo(E))return;rank2++;hist[n+":"+s]=(hist[n+":"+s]||0)+1;if(s<8*(mu-1))throw Error("lower");if(s===8*(mu-1)){equality++;if(!equalRepair(M,E,mu))throw Error("repair");repairs++;}}
const n=7,k=3,rows=[];for(let m=0;m<1<<n;m++){let r=Array.from({length:n},(_,j)=>(m>>j)&1);if(r.reduce((a,b)=>a+b)===k)rows.push(r)}
const cap=Array(n).fill(k),M=[];function enumerate(start){if(M.length===n){inspect(M);return;}const rem=n-M.length-1;for(let i=start;i<rows.length;i++){const r=rows[i];if(cap.some((x,j)=>x<r[j]||x-r[j]>rem))continue;M.push(r);r.forEach((x,j)=>cap[j]-=x);enumerate(i);r.forEach((x,j)=>cap[j]+=x);M.pop();}}
enumerate(0);

let rectangles=0,compositions=0;
for(const p of [11,19,31,43]){
  const squares=new Set(Array.from({length:(p-1)/2},(_,i)=>(i+1)**2%p));
  const D=Array.from({length:p},(_,i)=>Array.from({length:p},(_,j)=>+squares.has((i-j+p)%p)));
  const mu=(p+1)/4;if(defect(D).flat().some(Boolean))throw Error("Paley");
  for(let j=1;j<p;j++){
    const a=[],b=[];for(let i=0;i<p;i++){if(D[i][0]>D[i][j])a.push(i);if(D[i][0]<D[i][j])b.push(i);}
    if(a.length!==mu||b.length!==mu)throw Error("mu");
    for(let h=1;h<=mu;h++)for(let shift=0;shift<mu;shift++){
      let M=D.map(r=>r.slice());for(let z=0;z<h;z++)for(let i of [a[(z+shift)%mu],b[(z+2*shift)%mu]])for(let c of [0,j])M[i][c]^=1;
      let E=defect(M),s=E.flat().reduce((a,b)=>a+b*b,0);
      if(s!==8*h*(mu-h)||(h<mu)!==rankTwo(E))throw Error("rect formula");
      inspect(M);rectangles++;
    }
  }
  let seed=123;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return(seed>>>5)%n};
  for(let z=0;z<80;z++){let M=D.map(r=>r.slice());for(let t=0;t<4;t++){let i=rnd(p),j=rnd(p);if(i===j)continue;let a=[],b=[];for(let c=0;c<p;c++){if(M[i][c]>M[j][c])a.push(c);if(M[i][c]<M[j][c])b.push(c);}if(!a.length)continue;let x=a[rnd(a.length)],y=b[rnd(b.length)];for(let u of [i,j])for(let v of [x,y])M[u][v]^=1;inspect(M);compositions++;}}
}

console.log(JSON.stringify({matrices,rank2,equality,repairs,designs,rectangles,compositions,hist}));
