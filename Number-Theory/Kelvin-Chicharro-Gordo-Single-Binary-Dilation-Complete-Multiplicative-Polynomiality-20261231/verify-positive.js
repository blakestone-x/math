// Exact diagnostic: single dyadic polynomiality family, not proof of necessity.
function assert(x,s){if(!x)throw Error(s)}
function pow(a,n){return a**BigInt(n)}
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function v2(n){let i=0;while(n%2===0){n/=2;i++}return [i,n]}
let cases=0, rec=0, pair=0, sums=0, mob=0, compare=0;
for(let r=0;r<=7;r++)for(let c=-9;c<=(r===0?1:0);c++){
  const C=BigInt(c),a=[1n];
  for(let i=0;i<12;i++)a.push(2n*a[i]-C*pow(2n,r*i));
  function g(n){const [i,m]=v2(n);return a[i]*pow(BigInt(m),r)}
  function R(n){return pow(BigInt(2*n-1),r)-C*pow(BigInt(n),r)}
  let f=Array(1025).fill(0n),S=0n,P=0n;
  for(let n=1;n<=1024;n++){
    f[n]=g(n);for(let d=1;d<n;d++)if(n%d===0)f[n]-=f[d];
    assert(f[n]>=0n,'f negative');mob++;
    if(n<=512){
      assert(g(2*n-1)+g(2*n)-2n*g(n)===R(n),'binary recurrence');rec++;
      S+=g(2*n-1)+g(2*n)-2n*g(n);P+=R(n);assert(S===P,'sum');sums++;
      // Source comparison for applicable 3-coprime x.
      if(n%2===0&&(2*n-1)%3!==0){const [i,m]=v2(n);const b=g(3);const ci=2n*a[i]-a[i+1], cip=2n*a[i-1]-a[i];assert(b*R(n)-R(3*n-1)-(2n-a[1])*R(3*n/2)===b*((2n-a[1])*cip-ci)*g(m),'3 comparison identity');compare++}
    }
  }
  for(let m=1;m<=32;m++)for(let n=1;n<=32;n++)if(gcd(m,n)===1){assert(g(m*n)===g(m)*g(n),'g multiplicativity');assert(f[m*n]===f[m]*f[n],'f multiplicativity');pair++}
  cases++;
}
console.log({cases,rec,pair,sums,mob,compare});

