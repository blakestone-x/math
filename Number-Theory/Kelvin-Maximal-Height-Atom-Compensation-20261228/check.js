function run(b,c,allBases){
 const N=2*b*c,QN=4*c,m=b/2,h=4;
 function add(a,d){return ((a&1)^(d&1))+2*((Math.floor(a/2)%b+Math.floor(d/2)%b)%b)+2*b*((Math.floor(a/(2*b))+Math.floor(d/(2*b)))%c)}
 function neg(a){return(a&1)+2*((b-Math.floor(a/2)%b)%b)+2*b*((c-Math.floor(a/(2*b)))%c)}
 function q(a){return (a&1)+2*(Math.floor(a/2)%2)+4*Math.floor(a/(2*b))}
 function qa(a,d){return ((a%4)^(d%4))+4*((Math.floor(a/4)+Math.floor(d/4))%c)}
 function mul(a,k){let x=0;for(let j=0;j<k;j++)x=add(x,a);return x}
 function ord2(a){return a!==0&&qa(a,a)===0}
 function ordc(a){let x=0;for(let i=1;i<=c;i++){x=qa(x,a);if(!x)return i===c}return false}
 let allord2=Array.from({length:QN},(_,i)=>i).filter(ord2),allordc=Array.from({length:QN},(_,i)=>i).filter(ordc);
 let lifts=Array.from({length:QN},()=>[]);for(let x=0;x<N;x++)lifts[q(x)].push(x);
 let bases=0,cases=0,unifC=0,zeroMissing=0,maxMissing=0,exactFail=0,charFail=0,tripleC4=0,zeroFail=0;
 const basisList=allBases?allord2.flatMap(a=>allord2.filter(b=>a!==b).flatMap(b=>allordc.map(z=>[a,b,z]))):[[1,2,4]];
 for(let [A,B,Z] of basisList){
 let map=new Map(),gpow=[],p=0;for(let j=0;j<c;j++){gpow.push(p);for(let u=0;u<4;u++){let x=qa(qa(p,u&1?A:0),u&2?B:0);map.set(x,[u,j])}p=qa(p,Z)}
 if(map.size!==QN)continue;bases++;
 for(let a0=0;a0<c;a0++)for(let a1=0;a1<c;a1++){
  let a2=(1-a0-a1+2*c)%c, aa=[a0,a1,a2],ww=[A,B,qa(A,B)],qs=aa.map((v,i)=>qa(ww[i],gpow[v]));
  let terms=[];
  function verify(){
   cases++;const Y=terms.slice(0,c-1).reduce(add,0), L0=terms[c-1],L1=terms[c],L2=add(h,neg(terms.reduce(add,0))), LL=[L0,L1,L2];
   if(q(L2)!==qs[2])throw Error("bad L2");
   const unif=terms.slice(0,c-1).every(x=>x===terms[0]);if(unif)unifC++;
   let S=[...Array(m-2).fill(h),...terms,L2], cnt=Array(N).fill(0);cnt[0]=1;
   for(let a of S){let d=cnt.slice();for(let x=0;x<N;x++)d[add(x,a)]+=cnt[x];cnt=d;}
   if(cnt[0]!==1)zeroFail++;
   let predicted=new Set();
   for(let i=0;i<3;i++){
    const L=LL[i],a=aa[i];
    if(unif){let test=add(L,neg(mul(terms[0],a)));if(add(test,test)===h){for(let r=0;r<c;r++)predicted.add(add(add(L,mul(terms[0],r)),neg(h)))}}
    else if((2*a)%c===0&&add(L,L)===h)predicted.add(add(L,neg(h)));
    else if((2*a)%c===2){let test=add(L,Y);if(add(test,test)===h)predicted.add(add(test,neg(h)))}
   }
   let actual=[];for(let x=0;x<N;x++)if(!cnt[x])actual.push(x);
   if(actual.length!==predicted.size||actual.some(x=>!predicted.has(x)))exactFail++;
   if(![1,2,3].some(l=>actual.every(x=>{let [u,j]=map.get(q(x));return ((u&l)&1)^(((u&l)>>1)&1)})))charFail++;
   if(!actual.length)zeroMissing++;maxMissing=Math.max(maxMissing,actual.length);
   if(c===4&&!unif&&aa.every(a=>(2*a)%c===2))tripleC4++;
  }
  function rec(k){if(k===c+1){verify();return}let t=k<c-1?Z:qs[k-(c-1)];for(let a of lifts[t]){terms.push(a);rec(k+1);terms.pop()}}
  rec(0);
 }
}
 return {b,c,bases,cases,unifC,zeroMissing,maxMissing,exactFail,charFail,zeroFail,tripleC4}
}
const a=run(4,4,true),b=run(6,6,false);
for(const r of [a,b]) if(r.exactFail||r.charFail||r.zeroFail) throw Error("mismatch");
if(a.cases!==98304||b.cases!==78732||a.tripleC4!==18432) throw Error("case count");
console.log(a);console.log(b);
