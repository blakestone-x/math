// Exact BigInt rational plateau-tent beta integral check; no dependencies.
// Run node checker.js. Expected 2730 values, 2310 strict comparisons, zero equality/fail.
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
const r=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};
const add=(x,y)=>r(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),mul=(x,y)=>r(x[0]*y[0],x[1]*y[1]),neg=x=>[-x[0],x[1]],sub=(x,y)=>add(x,neg(y)),pow=(x,m)=>r(x[0]**BigInt(m),x[1]**BigInt(m));
function bin(n,k){let z=1n;for(let j=1;j<=k;j++)z=z*BigInt(n-j+1)/BigInt(j);return z}
function I(k,l,m,a,b){let z=r(0);for(let j=0;j<l;j++){let t=k+m+j;z=add(z,mul(r((j%2?-1n:1n)*bin(l-1,j),BigInt(t)),sub(pow(b,t),pow(a,t))))}return z}
let count=0,comparisons=0,equality=0,fail=[];
for(let n=4;n<=24;n++)for(let j=1;j<=10;j++){
 let a=r(j,20),b=sub(r(1),a),v=[];
 for(let k=1;k<n;k++){let l=n-k;
 let z=add(add(I(k,l,1,r(0),a),mul(a,I(k,l,0,a,b))),sub(I(k,l,0,b,r(1)),I(k,l,1,b,r(1))));
 v[k]=mul(r(k*l),z);count++;}
 for(let k=2;k<n-1;k++){let z=sub(add(v[k-1],v[k+1]),mul(r(2),v[k]));comparisons++;if(z[0]<0n)fail.push([n,j,k]);if(!z[0])equality++;}
}
if(fail.length||equality||count!==2730||comparisons!==2310)throw Error(JSON.stringify({count,comparisons,equality,fail}));
console.log(JSON.stringify({count,comparisons,equality,fail}));
