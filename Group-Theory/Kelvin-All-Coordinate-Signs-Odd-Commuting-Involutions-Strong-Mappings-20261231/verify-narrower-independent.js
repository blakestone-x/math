const assert=(x,m)=>{if(!x)throw Error(JSON.stringify(m))},mod=(x,m)=>(x%m+m)%m;
function source(n,i,t){let M=3**n,m=M/3,f,c;if(n===2){c=[0,1,5][i];f=i<2?Math.floor(t/3):[1,0,2,2,1,0,0,2,1][t]}
else if(n===3){c=[0,1,14][i];f=i===0?Math.floor(t/9):i===1?mod(1+Math.floor(t/9),3):([0,26].includes(t)||(10<=t&&t<=16))?0:([8,9].includes(t)||(19<=t&&t<=25))?1:2}
else{c=[0,-80,-40][i];f=i===0?Math.floor(t/m):i===1?Math.floor(mod(t-18,M)/m):(10<=t&&t<=m+7)||(2*m+8<=t&&t<=2*m+9)?0:(8<=t&&t<=9)||(m+10<=t&&t<=2*m+7)?1:2}
return[mod(f+i,3),mod(4*t+c,M)]}
let inputs=0,out=0;
for(let n=2;n<=9;n++){let M=3**n;for(let sign of [1,-1]){let V=Array.from({length:4},()=>new Uint8Array(3*M));for(let i=0;i<3;i++)for(let t=0;t<M;t++){let [a,b]=source(n,i,t);a*=sign;b*=sign;let X=[[a,b],[a+i,b+t],[a-i,b-t],[i+sign*a,t-sign*b]];X.forEach(([u,v],j)=>{let k=mod(u,3)*M+mod(v,M);assert(!V[j][k],[n,sign,i,t,j]);V[j][k]=1;out++});inputs++}}}
function det(A){if(A.length===1)return A[0][0];return A[0].reduce((s,x,i)=>s+(-1)**i*x*det(A.slice(1).map(row=>row.filter((_,j)=>j!==i))),0)}
let dcount=0;
for(let [B,alpha] of [[[[0,1],[1,1]],[1,-1]],[[[1,1,1],[1,1,0],[1,0,0]],[1,1,-1]],[[[0,1,1],[1,1,0],[1,0,0]],[1,-1,-1]]]){for(let sign of [1,-1]){let A=B.map(r=>r.map(x=>sign*x)),d=A.length;for(let M of [A,A.map((r,i)=>r.map((x,j)=>x+(i===j))),A.map((r,i)=>r.map((x,j)=>x-(i===j))),A.map((r,i)=>r.map((x,j)=>sign*alpha[i]*x+(i===j)))]){assert(det(M)%3!==0,"singular");dcount++}}}
console.log({sourceInputs:inputs,sourceOutputs:out,matrixDetChecks:dcount});
{
// Each pair is coefficient of m and constant; inequalities exact for m>=27.
const assert=(x,m)=>{if(!x)throw Error(JSON.stringify(m))};
const A=[[[0,0],[1,0],0],[[1,0],[2,0],1],[[2,0],[3,0],2]],
B=[[[0,0],[0,18],2],[[0,18],[1,18],0],[[1,18],[2,18],1],[[2,18],[3,0],2]],
C=[[[0,0],[0,8],2],[[0,8],[0,10],1],[[0,10],[1,8],0],[[1,8],[1,10],2],[[1,10],[2,8],1],[[2,8],[2,10],0],[[2,10],[3,0],2]];
let compares=0,checks=0;
function le(a,b){compares++;return b[0]>=a[0]&&27*(b[0]-a[0])+b[1]-a[1]>=0}
function max(a,b){if(le(a,b))return b;if(le(b,a))return a;throw Error("nonuniform max "+JSON.stringify([a,b]))}
function min(a,b){if(le(a,b))return a;if(le(b,a))return b;throw Error("nonuniform min "+JSON.stringify([a,b]))}
function shifted(L,d,i,mult){let out=[];for(let [a,b,f] of L)for(let k=-1;k<=1;k++){let lo=max([a[0]+3*k,a[1]-d],[0,0]),hi=min([b[0]+3*k,b[1]-d],[3,0]);if(le(hi,lo))continue;assert(le(lo,hi),"uniform interval");out.push([lo,hi,(f+mult*i)%3])}return out}
for(let [D,mult] of [[[0,20,10],1],[[0,16,8],2]]){let L=[A,B,C].map((a,i)=>shifted(a,D[i],i,mult));for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)for(let [a,b,x]of L[i])for(let [c,d,y]of L[j])if(x===y){assert(le(min(b,d),max(a,c)),["collision",D,i,j,a,b,c,d,x]);checks++}}
console.log({symbolicComparisons:compares,sameLabelDisjointChecks:checks});
}