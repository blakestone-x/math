const result=(function(){
const counts={directClocks:0,directStates:0,fullClockStates:0,recurrenceWords:0,coreExclusion:0,sentinelExclusion:0,mainMainSelections:0,mainSecondarySelections:0};
function check(v,msg){if(!v)throw Error(msg)}
const ac=n=>Array(n).fill(0n);
function union(a,b){return a.concat(b.map(v=>v<<BigInt(a.length)))}
function ord(a,b){const mask=(1n<<BigInt(a.length))-1n;return a.concat(b.map(v=>(v<<BigInt(a.length))|mask))}
function row(P,A){let I=0n;for(let i=0;i<P.length;i++)if(A>>BigInt(i)&1n)I|=P[i]|(1n<<BigInt(i));let out=0n;for(let i=0;i<P.length;i++)if(!(I>>BigInt(i)&1n)&&(P[i]&I)===P[i])out|=1n<<BigInt(i);return out}
function pop(x){let n=0;while(x){x&=x-1n;n++}return n}
const words=[null,null,[0,5]];
for(let m=3;m<=1002;m++) {
 if(m%2===1) words[m]=words[m-1].concat(6);
 else{let j=m/2-1,u=j%2?1:3;words[m]=[0,u,...words[m-2].slice(1).map((v,i)=>v+6*((i+1)%2)),u+1]}
 check(words[m].length===m&&new Set(words[m]).size===m,'distinct'); counts.recurrenceWords++;
}
const ps=[null,null,ac(5)];
for(let m=2;m<=22;m++){
 if(m>2){if(m%2)ps[m]=ord(ps[m-1],ac(6));else{let j=m/2-1,u=j%2?1:3;ps[m]=ord(ord(ac(u),union(ps[m-2],ac(6))),ac(u+1))}}
 check(ps[m].length<=7*m,'size bound');
 let A=0n,w=[];for(let i=0;i<m;i++){w.push(pop(A)); A=row(ps[m],A);counts.directStates++}
 check(A===0n&&JSON.stringify(w)===JSON.stringify(words[m]),'actual main');
 counts.directClocks++;
}
for(let m of [2,3,4]){const P=ps[m],N=P.length,seen=new Set();for(let x=0n;x<(1n<<BigInt(N));x++){let isA=true;for(let i=0;i<N;i++)if((x>>BigInt(i)&1n)&&(x&P[i])){isA=false;break}if(!isA||seen.has(x))continue;let y=x,n=0;do{check(!seen.has(y),'orbit intersection');seen.add(y);y=row(P,y);n++;counts.fullClockStates++}while(y!==x);if(x===0n)check(n===m,'actual full main');}}
const prime=n=>{for(let p=2;;p++)if(p>n&&Array.from({length:Math.floor(Math.sqrt(p))-1},(_,i)=>i+2).every(d=>p%d))return p};
const gcd=(a,b)=>b?gcd(b,a%b):a;
for(let B of [0,1,2,3,5])for(let L=1;L<=12;L++){
 let p=prime(Math.max(L,2)),M=2*p,C=2*B+1,D=C+B+1,S=2*D,T=(7*M+2)*S;
 let I=Array.from({length:Math.max(0,L-2)},(_,i)=>i+3).concat(p,2*p);
 const w=m=>words[m-1].map(x=>x*S).concat(T);
 for(let m of I){
   const a=w(m), bands=a.map((x,i)=>[x+(i===m-1?0:C),x+(i===m-1?0:C)+B]);
   const hits=(x,z)=>bands.map(([lo,hi])=>x+z+B>=lo&&x+z<=hi);
   for(let s=0;s<=7*M*S;s++){check(!hits(s,C)[m-1]&&!hits(s,0)[m-1],'core sentinel');counts.coreExclusion++}
   for(let s=1;s<T;s++){const hit=hits(s,0).map((v,i)=>v||hits(s,C)[i]||hits(T-s,0)[i]||hits(T-s,C)[i]);check(hit.filter(Boolean).length<=2,'sentinel secondary');counts.sentinelExclusion++}
   for(let n of I){if(m%n)continue;const b=w(n);
     for(let h=0;h<n;h++){let mask=Array(m).fill(false);for(let j=0;j<m;j++){const H=hits(b[j%n],(j+h)%n===0?0:C);mask=mask.map((v,i)=>v||H[i])}check(mask.every(Boolean)===(n===m&&h===1),'main/main isolate');counts.mainMainSelections++}
     if(m%2===0)for(let s=1;s<C;s++)for(let h=0;h<2;h++){let mask=Array(m).fill(false);for(let j=0;j<m;j++){const H=hits(b[j%n],(j+h)%2?s:C-s);mask=mask.map((v,i)=>v||H[i])}check(!mask.every(Boolean),'main/secondary isolate');counts.mainSecondarySelections++}
   }
 }
}
return counts;
})();
console.log(JSON.stringify(result));