// Exact arbitrary-m NC moment evaluator, no external packages.
// T=sum_{j=1}^m Y_j^2, independent from S=Y0; T has all free cumulants m.
// A=S^2 has all free cumulants 1. S has only the second cumulant 1.
const assert=require('node:assert/strict');
function evaluate(m,terms,orders){
  m=BigInt(m);
  const memo=new Map([['',1n]]);
  function moment(w){
    if(memo.has(w))return memo.get(w);
    const c=w[0];
    let out=0n;
    // Select the rest of the first block, in increasing order.
    function select(i,last,weight,size){
      if(i===w.length){
        const k=c==='S'?(size===2?1n:0n):c==='A'?1n:m;
        out+=k*weight*moment(w.slice(last+1));
        return;
      }
      select(i+1,last,weight,size);
      if(w[i]===c)select(i+1,i,weight*moment(w.slice(last+1,i)),size+1);
    }
    select(1,0,1n,1);
    memo.set(w,out);
    return out;
  }
  function power(n,w='',weight=1n){
    if(!n)return weight*moment(w);
    return terms.reduce((v,[c,s])=>v+power(n-1,w+s,weight*c),0n);
  }
  return orders.map(n=>power(n));
}
const cubic=evaluate(8,[[2n,'ST'],[2n,'TS'],[-8n,'SSS']],[1,2,3,4]);
assert.deepStrictEqual(cubic,[0n,384n,0n,289024n]);
assert.equal(cubic[3]-2n*cubic[1]**2n,-5888n);
const quartic=evaluate(50,[[2n,'AT'],[2n,'TA'],[-50n,'AA']],[1,2,3,4]);
assert.deepStrictEqual(quartic,[100n,16200n,2985600n,591527200n]);
const [x,y,z,u]=quartic;
assert.equal(u-4n*x*z+6n*x*x*y-3n*x**4n-2n*(y-x*x)**2n,-7592800n);
console.log('PASS cubic, quartic exact moments and negative fourth free cumulants');
