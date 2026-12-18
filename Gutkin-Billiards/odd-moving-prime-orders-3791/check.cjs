const assert=require("node:assert/strict");
function gcd(a,b){return b?gcd(b,a%b):a;}
function modpow(a,e,m){let r=1n;while(e){if(e&1n)r=r*a%m;a=a*a%m;e>>=1n;}return r;}
const expected=new Map([[15,[[2,7]]],[21,[[4,5]]],[25,[[3,8]]],[35,[[2,17]]],[36,[[5,7]]],[45,[[4,11]]],[52,[[3,17]]],[55,[[2,27]]],[95,[[2,47]]]]);
const mset=new Set([12,15,20,21,25,28,35,36,44,45,52,55,65,95]);
for(const m of mset){
  const choices=[];
  for(let L=2;L*L<=m-1;L++){if((m-1)%L)continue;
    const M=(m-1)/L;if(gcd(L,M)!==1)continue;
    choices.push([L,M]);
    const p=2n*BigInt(m-1);
    assert(modpow(BigInt(L),p,BigInt(m))!==1n || modpow(BigInt(L),p,BigInt(M))!==1n);
  }
  assert.deepEqual(choices,expected.get(m)??[]);
}
console.log("All nine coprime lead splits excluded in 14 small cases.");
