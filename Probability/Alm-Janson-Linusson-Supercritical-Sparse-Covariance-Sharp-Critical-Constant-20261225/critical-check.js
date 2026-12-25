// Exact rational interval checker for AJL critical constant formula.
// All bracket sign decisions use BigInt rational arithmetic.
// Taylor bound exp(x), 0<=x<=4: S_40 < exp(x) < S_40 + term_41/(1-x/42).
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let r=a%b;a=b;b=r}return a||1n}
class Q {
 constructor(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}if(!d)throw Error('zero denom');let g=gcd(n,d);this.n=n/g;this.d=d/g}
 add(q){return new Q(this.n*q.d+q.n*this.d,this.d*q.d)}
 sub(q){return new Q(this.n*q.d-q.n*this.d,this.d*q.d)}
 mul(q){return new Q(this.n*q.n,this.d*q.d)}
 div(q){return new Q(this.n*q.d,this.d*q.n)}
 cmp(q){let a=this.n*q.d-q.n*this.d;return a>0n?1:a<0n?-1:0}
 sq(){return this.mul(this)}
 approx(){return Number(this.n.toString().slice(0,15))/Number(this.d.toString().slice(0,15))*10**(this.n.toString().replace('-','').length-this.d.toString().length)}
}
const z=new Q(0),o=new Q(1),two=new Q(2),three=new Q(3),four=new Q(4);
function dec(s){let [a,b='']=s.split('.');return new Q(BigInt(a+b),10n**BigInt(b.length))}
function assert(b,msg){if(!b)throw Error(msg)}
function expBounds(x){assert(x.cmp(z)>=0&&x.cmp(four)<=0,'exp interval');let term=o,sum=o;for(let i=1;i<=40;i++){term=term.mul(x).div(new Q(i));sum=sum.add(term)}let next=term.mul(x).div(new Q(41));return [sum,sum.add(next.div(o.sub(x.div(new Q(42)))))]}
function uBracket(d,lo,hi){let elo=expBounds(d.mul(o.sub(lo))),ehi=expBounds(d.mul(o.sub(hi)));assert(lo.mul(elo[1]).cmp(o)<0,'lo below smaller fixed point');assert(hi.mul(ehi[0]).cmp(o)>0,'hi above smaller fixed point');assert(hi.cmp(o)<0,'smaller fixed point branch');return [lo,hi]}
function gBound(d,lo,hi){let l=d.mul(lo),h=d.mul(hi);let low=three.add(l.sq()).sub(four.mul(hi)).div(o.sub(l).sq()).add(two.mul(l)).sub(d).add(lo.sq().mul(o.add(l.sq())).div(o.sub(d.mul(lo.sq()))));let high=three.add(h.sq()).sub(four.mul(lo)).div(o.sub(h).sq()).add(two.mul(h)).sub(d).add(hi.sq().mul(o.add(h.sq())).div(o.sub(d.mul(hi.sq()))));return [low,high]}
const rows=[['2.7','0.08440741','0.08440743',1],['3.5','0.03401523','0.03401525',1],['3.7561','0.02574829','0.02574831',1],['3.7562','0.02574551','0.02574553',-1],['4','0.01982739','0.01982742',-1]];
for(let [ds,ls,hs,sign] of rows){let d=dec(ds),[l,h]=uBracket(d,dec(ls),dec(hs)),[gl,gh]=gBound(d,l,h);assert(sign===1?gl.cmp(z)>0:gh.cmp(z)<0,'g sign '+ds)}
assert(expBounds(dec('1.7'))[0].cmp(dec('5.4'))>0,'union base <1');
assert(dec('0.08440743').cmp(dec('0.09'))<0,'u(2.7)<.09');
assert(dec('3.5').mul(dec('0.03401523')).cmp(dec('0.115'))>0,'lambda(3.5)>.115');
assert(dec('0.03401525').cmp(dec('0.04'))<0,'u(3.5)<.04');
assert(dec('3.5').mul(dec('0.03401525')).cmp(dec('0.14'))<0,'lambda(3.5)<.14');
assert(three.sub(four.mul(dec('0.09'))).div(o.sub(dec('0.115')).sq()).add(two.mul(dec('0.115'))).sub(dec('3.5')).cmp(z)>0,'positive entire lower interval');
assert(four.mul(dec('0.04')).div(dec('0.86').sq().mul(dec('0.86'))).cmp(o)<0,'strict negative derivative upper bound');
console.log('PASS exact 5 fixed point brackets, g signs, critical d in (3.7561,3.7562), all sign/derivative constants');