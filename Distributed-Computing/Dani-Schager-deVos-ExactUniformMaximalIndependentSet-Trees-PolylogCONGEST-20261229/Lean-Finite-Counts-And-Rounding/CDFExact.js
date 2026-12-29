let rng=0x9e3779b97f4a7c15n;const mask=(1n<<64n)-1n;
function rand(m){rng=(rng*6364136223846793005n+1442695040888963407n)&mask;return Number(rng%BigInt(m))}
function rnd(z,b){if(z===0n)return z;let e=z.toString(2).length-1;if(e<=b)return z;let u=1n<<BigInt(e-b);return ((z+u-1n)/u)*u}
let checkedCDF=0, zeroDen=0, changedCDF=0, assignments=0, maxD=0n;
for(let trial=0;trial<2500;trial++){
 let deg=rand(9), bits=8+rand(5),base=1n<<BigInt(bits), xs=[],ys=[],sz=[];
 for(let i=0;i<deg;i++){let t=Array.from({length:3},()=>rand(5)==0?0n:BigInt(1+rand(1<<20)));xs.push(t);ys.push(t.map(x=>rnd(x,bits)));sz.push(1+rand(12))}
 let N=sz.reduce((a,b)=>a+b,0), e=BigInt(N);
 if(2n*e>base)throw Error("smallness");
 let a=0n,b=0n,A=0n,B=0n, salt=rand(97), salt2=rand(11);
 function rec(i,tx,ty,code,hasA){if(i===deg){assignments++;if((code+salt)%7<2 || (salt2%2===0&&!hasA))return;b+=tx;B+=ty;if((code*17+salt)%13<6){a+=tx;A+=ty}return}for(let s=0;s<3;s++)rec(i+1,tx*xs[i][s],ty*ys[i][s],code*3+s,hasA||s===0)}
 rec(0,1n,1n,0,false)
 if(b===0n){if(B!==0n)throw Error("den zero");zeroDen++;continue}
 if(B===0n||a>A||b>B||a>b||A>B)throw Error("mass order")
 let diff=A*b-a*B;if(diff<0n)diff=-diff;
 if(diff*base>2n*e*B*b)throw Error("CDF bound");
 let ep=(base+1n)**e,bp=base**e;
 if(diff*bp>(ep-bp)*B*b)throw Error("CDF factor bound");
 if(diff>0n)changedCDF++;if(B>maxD)maxD=B;checkedCDF++;
}
let mantissa=0;
for(let d=1;d<=128;d++)for(let n=d;n<2*d;n++)for(let b=0;b<=12;b++){
 let B=1n<<BigInt(b),D=BigInt(d),N=BigInt(n),q=(B*N+D-1n)/D;
 if(q*D<B*N||q*D>(B+1n)*N)throw Error("mantissa");
 mantissa++;
}
let result={seed:"0x9e3779b97f4a7c15",trials:2500,checkedCDF,zeroDen,changedCDF,assignments,maxD:maxD.toString(),mantissa};
console.log(JSON.stringify(result))

