// Exact rational diagnostic for marked inclusion lower and NA upper in a complete block.
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function F(a,b=1n){if(b<0n){a=-a;b=-b}let d=gcd(a,b);return [a/d,b/d]}
function add(x,y){return F(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function mul(x,y){return F(x[0]*y[0],x[1]*y[1])}
function pow(x,n){return F(x[0]**BigInt(n),x[1]**BigInt(n))}
function le(x,y){return x[0]*y[1]<=y[0]*x[1]}
function pop(a){let n=0;while(a){a&=a-1;n++}return n}
function assert(x,m){if(!x)throw Error(m)}
let cases=0,lowerStrict=0,upperStrict=0;
for(let n=2;n<=10;n++)for(let a=1;a<=Math.floor(n/2);a++){
 let states=Array.from({length:1<<n},(_,x)=>x).filter(x=>pop(x)===a),ind=new Map(states.map((x,i)=>[x,i]));let neigh=states.map(x=>{let z=[];for(let i=0;i<n;i++)if(x>>i&1)for(let j=0;j<n;j++)if(!(x>>j&1))z.push(ind.get(x^(1<<i)^(1<<j)));return z});
 let eigen=Array.from({length:a+1},(_,j)=>BigInt(-j*(n-j+1))), degree=BigInt(a*(n-a));
 const start=ind.get((1<<a)-1);
 function Lminus(v,l){return v.map((x,i)=>neigh[i].reduce((q,j)=>q+v[j],-(degree+l)*x))}
 for(let h=1;h<=a;h++){
  let B=(1<<h)-1,v0=states.map(x=>(x&B)===B?1n:0n),projs=[];
  for(let j=0;j<=a;j++){let v=v0,den=1n;for(let l=0;l<=a;l++)if(l!==j){v=Lminus(v,eigen[l]);den*=eigen[j]-eigen[l]}projs.push(F(v[start],den))}
  for(let u of [[1n,2n],[2n,3n],[3n,4n]]){
   let q=F(0n);for(let j=0;j<=a;j++)q=add(q,mul(projs[j],pow(u,Number(-eigen[j]))));
   let eta=pow(u,n),lower=pow(u,h*(n-h)),upper=pow(add(F(BigInt(a),BigInt(n)),mul(eta,F(BigInt(n-a),BigInt(n)))),h);
   assert(le(lower,q)&&le(q,upper),"inclusion bounds "+n+","+a+","+h);if(!le(q,lower))lowerStrict++;if(!le(upper,q))upperStrict++;cases++
  }
 }
}
console.log(JSON.stringify({cases,lowerStrict,upperStrict,pass:true}));
