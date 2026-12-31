'use strict';
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a),mod=(a,m)=>((a%m)+m)%m;
function units(v){if(v===1)return[0];return Array.from({length:v},(_,i)=>i).filter(i=>gcd(i,v)===1);}
function fac(n){let x=1n;for(let j=2;j<=n;j++)x*=BigInt(j);return x;}
function binom(n,k){let r=1n;for(let j=1;j<=k;j++)r=r*BigInt(n-j+1)/BigInt(j);return r;}
function mob(n){let r=1;for(let p=2;p<=n;p++){if(n%p===0){n/=p;r=-r;if(n%p===0)return 0;}}return r;}
function ram(v,t){const g=gcd(v,t);let x=0;for(let d=1;d<=g;d++)if(g%d===0)x+=d*mob(v/d);return BigInt(x);}
function parts(n,min=1){if(n===0)return [[]];let out=[];for(let j=min;j<=n;j++)for(const q of parts(n-j,j))out.push([j,...q]);return out;}
function permcount(p){let z=1n,c=new Map();for(const l of p){z*=BigInt(l);c.set(l,(c.get(l)||0)+1);}for(const j of c.values())z*=fac(j);return fac(p.reduce((a,b)=>a+b,0))/z;}
function count(v,n){if(v===1)return 1n;const ex=(n%2===1&&v%2===0),r=n-Number(ex),U=units(v);let num=0n;
 for(const a of U){if(ex&&mod(a-1,v/2)!==0)continue;
  for(const p of parts(r)){const sums=[],M=permcount(p);let ok=true;for(const l of p){let s=0,z=1;for(let j=0;j<l;j++){s=(s+z)%v;z=z*a%v;}if(z!==1){ok=false;break;}sums.push(s);}if(!ok)continue;
   let term=0n;for(let t=0;t<v;t++){let x=ex?ram(v/2,t):1n;for(const s of sums)x*=ram(v,t*s);term+=x;}num+=M*term;
  }
 }
 const den=BigInt(v*U.length)*fac(r);if(num%den!==0n)throw Error('noninteger');return num/den;
}
let directCases=0,vectors=0,primeChecks=0,formulaChecks=0;
function brute(v,n){const U=units(v),ex=n%2===1&&v%2===0,seen=new Set(),initial=ex?Array.from({length:v},(_,i)=>i).filter(i=>gcd(i,v)===2).map(i=>[i,1]):[[1]];
 for(const start of initial){function rec(x,sum){if(x.length===n-1){let y=mod(-sum,v);if(gcd(y,v)!==1)return;let b=[...x,y],best;vectors++;for(const a of U){let c=b.map(i=>mod(i*a,v)).sort((i,j)=>i-j).join(',');if(best===undefined||c<best)best=c;}seen.add(best);return;}for(const a of U)rec([...x,a],sum+a);}rec(start,start.reduce((a,b)=>a+b,0));}
 return BigInt(seen.size);
}
for(let v=2;v<=15;v++)for(let n=4;n<=7;n++){let a=count(v,n),b=brute(v,n);if(a!==b)throw Error(JSON.stringify({v,n,a:String(a),b:String(b)}));directCases++;}
function prime(v){if(v<2)return false;for(let j=2;j*j<=v;j++)if(v%j===0)return false;return true;}
for(let v=2;v<=61;v++)if(prime(v))for(let n=4;n<=15;n++){const a=count(v,n);let f;if(v===2&&n%2===1)f=1n;else{let r=binom(v+n-2,n)+BigInt(v-1)*BigInt(Number(n%v===0)-Number((n-1)%v===0));if(r%BigInt(v))throw Error('prime intermediate');r/=BigInt(v);for(let e=2;e<=n;e++)if(n%e===0&&(v-1)%e===0)r+=BigInt(units(e).length)*binom((v-1+n)/e-1,n/e);if(r%BigInt(v-1))throw Error('prime final');f=r/BigInt(v-1);}if(f!==a)throw Error('prime failure');primeChecks++;}
console.log({directCases,vectors,primeChecks});