const assert=(x,msg)=>{if(!x)throw Error(msg)};
const gcd=(a,b)=>b?gcd(b,a%b):a; const v=(q,p)=>{let a=0;while(q%p===0){q/=p;a++}return a};
function div(a,b){let c=a.slice(), out=Array(a.length-b.length+1).fill(0);for(let i=a.length-b.length;i>=0;i--){let x=c[i+b.length-1];out[i]=x;for(let j=0;j<b.length;j++)c[i+j]-=x*b[j]}return [out,c.slice(0,b.length-1)]}
let phi=[null];for(let q=1;q<=100;q++){let a=Array(q+1).fill(0);a[0]=-1;a[q]=1;for(let d=1;d<q;d++)if(q%d===0){let [u,r]=div(a,phi[d]);assert(r.every(z=>!z),"phi");a=u}phi[q]=a}
let n=0,tests=0,zeros=0,regular=0,exotic=0,seven=0,twolevel=0,exoticmixed=0;
function pairs(A,q){if(!A.length)return true;if(q%2)return false;return A.slice(1).some((d,j)=>(d-A[0]+q)%q===q/2&&pairs(A.slice(1).filter((_,i)=>i!==j),q))}
function mixed(A,q){for(let p of [3,5])if(q%p===0&&q%2===0){for(let mask=0;mask<128;mask++){let B=A.filter((_,i)=>mask>>i&1);if(B.length!==p)continue;let C=A.filter((_,i)=>!(mask>>i&1));if(new Set(B).size===p&&B.every(x=>(x-B[0]+q)%(q/p)===0)&&pairs(C,q))return true}}return false}
function classify(D){if(D.reduce(gcd)!==1)return;n++;let max=D[6], alevels=new Set(), clevels=new Set(), e=false;
for(let q=2;q<=100;q++){if(phi[q].length>max+1)continue;tests++;let a=Array(max+1).fill(0);D.forEach(x=>a[x]++);if(!div(a,phi[q])[1].every(x=>!x))continue;zeros++;let A=D.map(x=>x%q);
if(q===7){seven++;assert(new Set(A).size===7,"R7");continue}
if(mixed(A,q)){regular++;alevels.add(v(q,2));clevels.add(v(q,3));continue}
assert(q===30,"exotic q");let parity=A.filter(x=>x%2).length;assert(parity===3||parity===4,"parity");exotic++;e=true;
}
assert(alevels.size<=2,"levels");if(alevels.size===2)twolevel++;
if(e&&alevels.size){exoticmixed++;assert([...alevels].every(x=>x>=2),"a>=2");assert(clevels.size===1&&[...clevels][0]>=1,"c fixed")}
}
function rec(D,start){if(D.length===7){classify(D);return}for(let x=start;x<=18-(6-D.length);x++)rec([...D,x],x+1)}
rec([0],1);for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)for(let t=0;t<30;t++){let A=[];for(let k=0;k<5;k++)if(k===i||k===j)A.push((6*k+5+t)%30,(6*k+25+t)%30);else A.push((6*k+t)%30);A.sort((a,b)=>a-b);A=A.map(x=>x-A[0]);classify(A)}console.log({n,tests,zeros,regular,exotic,seven,twolevel,exoticmixed})
