'use strict';
// Check interval arithmetic only. Run the exact lattice checkers separately.
const F=(n,d=1n)=>({n:BigInt(n),d:BigInt(d)});
const cmp=(a,b)=>{const x=a.n*b.d-b.n*a.d;return x<0n?-1:x>0n?1:0};
const add=(a,b)=>F(a.n*b.d+b.n*a.d,a.d*b.d);
const neg=(a)=>F(-a.n,a.d);
const mul=(a,b)=>F(a.n*b.n,a.d*b.d);
const zero=F(0),one=F(1),two=F(2),half=F(1,2);
const data=[
 ['endpoint',zero,F(1,600000)],
 ...[331776n,110592n,36864n,12288n].map(d=>{
  const a=F(1,d), k=F(41,140), r=add(one,mul(k,a));
  return ['1/'+d,add(two,neg(mul(add(two,neg(a)),r))),add(mul(add(one,a),r),neg(one))];
 }),
 ['1/6144',F(347653,5734400000),F(245249,1146880000)],
 ['1/3072',F(521551,4300800000),F(262777,614400000)],
 ['1/1536',F(104953,430080000),F(367609,430080000)],
 ['1/768',F(10501,21504000),F(183833,107520000)],
 ['1/384',F(5563,5376000),F(521,153600)],
 ['1/192',F(2153,1075200),F(7337,1075200)],
 ['1/96',F(2353,537600),F(7249,537600)],
 ['1/48',F(109,13440),F(263,9600)],
 ['1/24',F(1061,67200),F(149,2688)],
 ['1/12',F(17,480),F(53,480)],
 ['1/6',F(23,336),F(11,48)],
 ['1/3',F(4,21),F(47,105)],
 ['1/2',F(13,35),half]
];
if(cmp(data[0][1],zero)!==0||cmp(data.at(-1)[2],half)!==0)throw Error('extent');
for(let i=0;i<data.length;i++){
 const [k,l,h]=data[i];if(cmp(l,h)>=0)throw Error('empty '+k);
 if(i && cmp(l,data[i-1][2])>=0)throw Error('no strict overlap '+k);
 if(i && cmp(h,data[i-1][2])<=0)throw Error('not advancing '+k);
}
console.log({intervals:data.map(([k,l,h])=>[k,String(l.n)+'/'+String(l.d),String(h.n)+'/'+String(h.d)]),covers:'[0,1/2]',overlaps:'all positive length'});
