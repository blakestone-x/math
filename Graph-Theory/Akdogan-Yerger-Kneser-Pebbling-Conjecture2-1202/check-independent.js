const assert=(x,msg)=>{if(!x)throw Error(msg)};
function choose(n,k){let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n-i+1)/BigInt(i);return c}
let t0=600n;
assert(9n**200n*3n**218n*4n**(218n*t0)*2n**(200n*t0)>=400n**200n*4n**218n*9n**(200n*t0),"tail");
assert(4n**218n*2n**200n>9n**200n,"base");
let count=0;
for(let t=55;t<600;t++){
  let bin=[1n];
  for(let i=1;i<=t;i++)bin.push(bin[i-1]*BigInt(t-i+1)/BigInt(i));
  let S=0n;
  for(let d=1;d<=t+1;d++)S+=BigInt(t+1)*(1n<<BigInt(t+1-d))*bin[Math.floor(d/2)]*bin[Math.ceil(d/2)-1];
  let c=BigInt(t%2===0?3*t/2+1:3*(t+1)/2),B=S/c+1n,n=choose(2*t+1,t),h=BigInt(n.toString(2).length-1);
  assert(200n**200n*B**200n<=9n**200n*n**218n*h**109n,"failed "+t);
  count++;
}
console.log("PASS: tail and all "+count+" finite inequalities");
