"use strict";
const MAX=156,QMAX=312,ENUMMAX=22;
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function vp(n,p){if(!n)return Infinity;let v=0;while(n%p===0){n/=p;v++}return v}
let maxAbs=0;function exact(x){if(!Number.isSafeInteger(x))throw Error('unsafe');maxAbs=Math.max(maxAbs,Math.abs(x));return x}
function div(a,b){let c=a.slice(),d=Array(a.length-b.length+1).fill(0);for(let i=d.length-1;i>=0;i--){d[i]=c[i+b.length-1];for(let j=0;j<b.length;j++)c[i+j]=exact(c[i+j]-exact(d[i]*b[j]))}if(c.some(x=>x))throw Error("division");return d}
const phi=[null];for(let q=1;q<=QMAX;q++){let a=Array(q+1).fill(0);a[0]=-1;a[q]=1;for(let d=1;d<q;d++)if(q%d===0)a=div(a,phi[d]);phi[q]=a}
const powers=phi.map((p,q)=>{if(q<2)return null;let v=Array(p.length-1).fill(0);v[0]=1;let rows=[v];for(let k=1;k<=MAX;k++){let last=v[v.length-1];v=[0,...v.slice(0,-1)].map((x,j)=>exact(x-exact(last*p[j])));rows.push(v)}return rows});
function vanishes(D,q){let rows=powers[q];if(rows[0].length>MAX)return false;for(let j=0;j<rows[0].length;j++){let s=0;for(let d of D)s=exact(s+rows[d][j]);if(s)return false}return true}
function poly(D,q,p){if(q%p||D.length!==p)return false;const h=q/p;return D.every(d=>(d-D[0])%h===0)&&new Set(D.map(d=>d%q)).size===p}
function regular(D,q){if(q%2)return false;for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)if(Math.abs(D[i]-D[j])%q===q/2){let R=D.filter((_,k)=>k!==i&&k!==j);if(poly(R,q,5))return true;for(let a=0;a<5;a++)for(let b=a+1;b<5;b++)if(Math.abs(R[a]-R[b])%q===q/2&&poly(R.filter((_,k)=>k!==a&&k!==b),q,3))return true;}return false}
let sets=0,tests=0,zeros=0,seven=0,reg=0,exo=0,two=0,exohigh=0,coverChecks=0,maxCost=0;
function check(D){if(D.reduce(gcd)!==1)return;sets++;let R=[],A=[],E=false;
for(let q=2;q<=QMAX;q++){tests++;if(!vanishes(D,q))continue;zeros++;R.push(q);if(q===7){seven++;if(new Set(D.map(x=>x%7)).size!==7)throw Error("seven");continue}
if(regular(D,q)){reg++;A.push(q);if(q>2*D[6])throw Error("pair bound");}
else{exo++;if(q!==30||![3,4].includes(D.filter(x=>x%2).length))throw Error("exotic "+D+" q"+q);E=true}}
let cover=[];let a=[...new Set(A.map(q=>vp(q,2)))];if(a.length>2)throw Error("levels "+D);if(a.length===2)two++;
if(E){cover.push([2,1]);let high=A.filter(q=>vp(q,2)>1);if(high.length){exohigh++;let v=vp(high[0],3);if(v<1||!high.every(q=>vp(q,3)===v))throw Error("exotic high "+D);cover.push([3,v])}}
else cover=a.map(x=>[2,x]);let cost=cover.reduce((p,[q])=>p*q,1);maxCost=Math.max(maxCost,cost);for(let q of R)if(q!==7){coverChecks++;if(!cover.some(([p,a])=>vp(q,p)===a))throw Error("cover");}
if(cost>=7)throw Error("cost");
}
function rec(D){if(D.length===7)return check(D);for(let x=D[D.length-1]+1;x<=ENUMMAX-(6-D.length);x++)rec([...D,x])}
rec([0]);check([0,13,23,132,139,149,156]);console.log({sets,tests,zeros,seven,reg,exo,two,exohigh,coverChecks,maxCost,maxAbs});
