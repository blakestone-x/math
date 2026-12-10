'use strict';
const Q=1n<<96n;
const floor=(x,y)=>x/y,ceil=(x,y)=>(x+y-1n)/y;
function atan(g){let lo=0n,hi=0n;for(let k=0;k<=51;k++){let d=BigInt(2*k+1)*BigInt(g)**BigInt(2*k+1),v=floor(Q,d),w=ceil(Q,d);
 if(k%2){lo-=w;hi-=v}else{lo+=v;hi+=w}}
 // 51 is odd: the omitted tail is nonnegative and bounded by the next term.
 hi+=ceil(Q,105n*BigInt(g)**105n);return [lo,hi]}
const [a5,b5]=atan(5),[a239,b239]=atan(239),piL=16n*a5-4n*b239,piH=16n*b5-4n*a239;

const limit=1000000;
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
let total=0,small=0,pcount=0,ps=[],by=[];
for(let a=303;a<=limit;a+=2){const A=BigInt(a),m=A*piL/(2n*Q);if((A*piH/(2n*Q))!==m)throw Error('pi rounding undecided');
 let j=0;while(2**j<a)j++; // log(a)<(7/10)j
 if(5n*A*(A*piL-2n*Q*m)>=2n*Q*BigInt(95+14*j))continue;
 total++;if(a<=10001)small++;by[j]=(by[j]||0)+1;if(prime(a)){pcount++;ps.push(a)}
}
console.log('closed-index range tested:',303,limit);
console.log('multipliers passing conservative necessary filter, through 10001:',total,small);
console.log('passing counts by ceil(log2(a)):',by.map((z,j)=>z?j+':'+z:null).filter(Boolean).join(' '));
console.log('prime multipliers passing:',pcount,ps.join(', '));