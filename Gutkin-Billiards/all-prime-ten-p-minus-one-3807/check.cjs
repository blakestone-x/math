const assert=require("node:assert/strict");
function primeDivisors(x){
 const out=[];for(let q=2;q*q<=x;q++){if(x%q===0)out.push(q);while(x%q===0)x/=q;}
 if(x>1)out.push(x);return out;
}
function gcd(a,b){return b?gcd(b,a%b):a;}
function mp(a,e,m){let u=1n;while(e){if(e&1n)u=u*a%m;a=a*a%m;e>>=1n;}return u;}
const candidates=[];
for(let l=2;l<=99;l++)for(const p of primeDivisors(l**4+1)){
 if(p<23||p%8!==1||(5*p-1)%l||(5*p-1)<l*l)continue;
 const m=(5*p-1)/l;if(gcd(l,m)!==1)continue;
 candidates.push([l,p,m]);
 for(let h=0;h<=1;h++)assert.notEqual((BigInt(l)**4n+1n-20n*BigInt(h*p))%(BigInt(p)**2n),0n);
}
assert.deepEqual(candidates,[[3,41,68],[4,257,321],[12,89,37],[12,233,97]]);
const splits=[];
for(let l=2;l*l<=84;l++)if(84%l===0&&gcd(l,84/l)===1)splits.push(l);
assert.deepEqual(splits,[3,4,7]);
assert.equal(mp(3n,168n,85n),16n);assert.equal(mp(7n,168n,85n),16n);
assert.equal(mp(4n,168n,289n),18n);
console.log("Exact residual bounds close four large-prime candidates and all p=17 splits.");
