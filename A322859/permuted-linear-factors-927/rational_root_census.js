const A=[1,2,4,14,52,256,1396,9064,62420,500000,4250180,40738880];
function divisors(x){let d=[];for(let t=1;t*t<=x;t++)if(x%t===0){d.push(t);if(t*t!==x)d.push(x/t)}return d}
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
for(let n=2;n<=12;n++){let a=A.slice(0,n),D=[...new Set(a.flatMap(divisors))],V=a.map(BigInt),out=[],choices=0,nodes=0;for(let p of D.filter(v=>v%2===0))for(let q of D.filter(v=>v%2===1)){if(gcd(p,q)!=1)continue;let P=BigInt(p),Q=BigInt(q),end=a.reduce((m,v,j)=>m+(v%q===0?1<<j:0),0);let count=0,first=null,path=[];choices++;
function rec(mask,c){nodes++;if(!mask){if(c===0n){count++;if(first===null)first=path.slice()}return}if(!(mask&end))return;if((mask&(mask-1))===0){let i=31-Math.clz32(mask);if(c+V[i]===0n){count++;if(first===null)first=path.concat(i+1)}return}
for(let z=mask;z;z&=z-1){let bit=z&-z,i=31-Math.clz32(bit),t=c+V[i];if(t%P===0n){path.push(i+1);rec(mask^bit,-t/P*Q);path.pop()}}}
rec((1<<n)-1,0n);if(count)out.push([p,q,count,first])}console.log(n,choices,nodes,JSON.stringify(out))}
