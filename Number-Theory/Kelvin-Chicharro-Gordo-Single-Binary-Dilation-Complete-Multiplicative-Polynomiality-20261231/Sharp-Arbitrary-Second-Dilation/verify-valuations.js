function assert(x,s){if(!x)throw Error(s)}
function val(n){let i=0;while(n%2n===0n){n/=2n;i++}return i}
function invOdd(u,m){let a=1n;for(let s=1n;s<m;s*=2n){if((u*a)%(2n*s)!==1n)a+=s}return a%m}
let progress=0, fixed=0, sparse=0,powers=0;
for(let q=2n;q<=100n;q++){
 let s=val(q),j0=2n**BigInt(s),u=q/j0;
 if(u===1n){powers++;continue}
 for(let i=8;i<=15;i++){
  if(i<=s+1)continue;let M=2n**BigInt(i-s+1),n=(invOdd(u,M)*(1n+2n**BigInt(i-s)))%M;
  n+=M*2n;assert(n%2n===1n&&val(q*n-j0)===i,'critical progression');progress++;
  for(let j=0n;j<q;j++)if(j!==j0){assert(val(q*n-j)===val(j0>j?j0-j:j-j0),'fixed other v2');fixed++}
 }
 for(let i=18;i<=26;i++){
  let P=2n**BigInt(i),n=(P+q-1n)/q;
  assert(n!==2n**BigInt(val(n)),'n power2');let count=0;
  for(let j=0n;j<q;j++){let y=q*n-j;if(y===2n**BigInt(val(y)))count++}
  assert(count===1&&q*n-P>=0n&&q*n-P<q,'sparse block');sparse++;
 }
}
console.log({progress,fixed,sparse,powers});
