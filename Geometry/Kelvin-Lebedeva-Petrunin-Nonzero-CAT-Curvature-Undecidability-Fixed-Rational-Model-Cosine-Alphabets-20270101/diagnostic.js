const D=[0,1,3,4,12,13,15,16], t=64n;
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
const q=(a,b=1n)=>{let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g]};
const add=(x,y)=>q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);const mul=(x,y)=>q(x[0]*y[0],x[1]*y[1]);const key=x=>x.join('/');
const comp=(x,y)=>x[0]*y[1]-y[0]*x[1];
function rad(d,sign){let z=BigInt(d),den=t*t+sign*z,a=q(t*t-sign*z,den),b=q(2n*t,den);return [[a,b],[add(mul(a,a),mul(q(-sign*z),mul(b,b))),mul(q(2n),mul(a,b))]];}
for(let sign of [-1n,1n]) {let dict=new Map([[key(q(1n)),q(1n)]]), pairs=0, midpointTests=0;
for(let d of D.slice(1)){let v=rad(d,sign);for(let [a,b] of v)dict.set(key(a),a);let [a,b]=v[0],[A,B]=v[1];if(key(add(mul(a,A),mul(q(sign*BigInt(d)),mul(b,B))))!==key(a))throw Error("midpoint");midpointTests++;}
for(let d of D.slice(1))for(let e of D.slice(1))for(let f of D){if((d+e-f)**2>4*d*e)continue;for(let [a,b]of rad(d,sign))for(let [A,B]of rad(e,sign)){let v=add(mul(a,A),mul(q(sign*BigInt(d+e-f),2n),mul(b,B)));if(sign===1n?comp(v,q(1n))>0n||comp(v,q(1n,2n))<0n:comp(v,q(1n))<0n)throw Error("range");dict.set(key(v),v);pairs++;}}
let vals=[...dict.values()].sort((a,b)=>Number(comp(a,b)));
console.log(JSON.stringify({sign:String(sign),validPairTypes:pairs,midpointTests,alphabetSize:vals.length,min:key(vals[0]),max:key(vals.at(-1))}));
}
