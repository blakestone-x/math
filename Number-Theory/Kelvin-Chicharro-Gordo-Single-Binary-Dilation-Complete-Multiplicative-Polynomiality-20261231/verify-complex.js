function assert(x,s){if(!x)throw Error(s)}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
let sparse=0, rec=0, sums=0, pairs=0, translation=0, states=0;
for(let a=-10;a<=10;a++){
  function g(n){if(n===1)return 1n;let j=0;while(n%2===0){n/=2;j++}return n===1?BigInt(a)*2n**BigInt(j-1):0n}
  let f=Array(1025).fill(0n),S=0n;
  for(let n=1;n<=1024;n++){f[n]=g(n);for(let d=1;d<n;d++)if(n%d===0)f[n]-=f[d];if(n<=512){let q=g(2*n-1)+g(2*n)-2n*g(n);assert(q===(n===1?BigInt(a-1):0n),'sparse recurrence');rec++;S+=q;assert(S===BigInt(a-1),'sparse constant');sums++}}
  for(let m=1;m<=32;m++)for(let n=1;n<=32;n++)if(gcd(m,n)===1){assert(g(m*n)===g(m)*g(n),'g sparse multiplicative');assert(f[m*n]===f[m]*f[n],'f sparse multiplicative');pairs++}sparse++;
}
for(let i=1;i<=18;i++)for(const p of [5,11,17,23,29,41,47,53,59]){
 let A=2**(i+1)-2;if(A%p===0)continue;let mod=p*p,seen=new Set([1]),queue=[1];
 for(let j=0;j<queue.length;j++){let x=queue[j];for(let y of [(2*x-1)%mod,((2**(i+1))*x-1)%mod]){y=(y+mod)%mod;if(!seen.has(y)){seen.add(y);queue.push(y)}}}
 assert(seen.size===mod&&seen.has(p),'translation orbit');translation++;states+=seen.size;
}
let bad=0;for(let m=1;m<=1000;m+=2)if(m%3===2){let x=m,found=false;for(let k=0;k<6;k++){if(x%3===0&&x%9!==0)found=true;x=(2*x-1)%9}assert(found,'L orbit hits v3=1');bad++}
console.log({sparse,rec,sums,pairs,translation,states,bad});

let symbolic=0, coeffRec=0, coeffPair=0;
function add(u,v){return[u[0]+v[0],u[1]+v[1]]}
function sub(u,v){return[u[0]-v[0],u[1]-v[1]]}
function scale(u,a){return[u[0]*a,u[1]*a]}
function eq(u,v){return u[0]===v[0]&&u[1]===v[1]}
function mul(u,v){assert(u[1]*v[1]===0n,'unexpected quadratic');return[u[0]*v[0],u[0]*v[1]+u[1]*v[0]]}
for(let r=0;r<=10;r++){
 const a=[[1n,0n]];
 for(let i=0;i<12;i++)a.push(sub(scale(a[i],2n),[0n,2n**BigInt(r*i)]));
 function g(n){let i=0;while(n%2===0){n/=2;i++}return scale(a[i],BigInt(n)**BigInt(r))}
 let f=Array.from({length:1025},()=>[0n,0n]);
 for(let n=1;n<=1024;n++){f[n]=g(n);for(let d=1;d<n;d++)if(n%d===0)f[n]=sub(f[n],f[d]);if(n<=512){assert(eq(sub(add(g(2*n-1),g(2*n)),scale(g(n),2n)),[BigInt(2*n-1)**BigInt(r),-(BigInt(n)**BigInt(r))]),'symbolic recurrence');coeffRec++}}
 for(let m=1;m<=32;m++)for(let n=1;n<=32;n++)if(gcd(m,n)===1){assert(eq(g(m*n),mul(g(m),g(n))),'symbolic g multiplicative');assert(eq(f[m*n],mul(f[m],f[n])),'symbolic f multiplicative');coeffPair++}symbolic++;
}
console.log({symbolic,coeffRec,coeffPair});
