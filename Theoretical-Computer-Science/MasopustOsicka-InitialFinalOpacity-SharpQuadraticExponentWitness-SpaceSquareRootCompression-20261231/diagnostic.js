const text=(x)=>console.log(JSON.stringify(x,null,2));
// A direct nondeterministic phase-state replay for the two correlated-endpoint checkers.
function run(word,m,mode,j,rule){let cur=new Set(["S,"+j+",1"]);for(let a of word){let nxt=new Set();for(let state of cur){let [p,x,y,z]=state.split(","),i=Number(x),v=Number(y);let add=(...q)=>nxt.add(q.join(","));if(p==="E"){add("E",i);continue}
if(mode==="counter"){
 if(p==="S"){add("S",i,a==="H"?1:0);if(a==="D"&&v){add("P",i,1);add("C",i,1)}}
 else if(p==="P"){if(a==="D"){add("P",i,v);add("C",i,v)}else if(a==="0"||a==="1")add("P",i,v*Number(a))}
 else if(p==="C"&&(a==="0"||a==="1")){if(i>1)add("C",i-1,v*Number(a));else add("R",m,v^Number(a))}
 else if(p==="R"){if(a==="D"){if(i===1)add("T",1,v);else add("R",i-1,v)}else add("R",i,v)}
 else if(p==="T"&&(a==="0"||a==="1")){if(Number(a)!==v)add("E",i);if(i<m)add("T",i+1,v)}
}else{
 if(p==="S"){add("S",i,1);if(a==="D")add("G",i)}
 else if(p==="G"){if("01X".includes(a))add("C",i,a)}
 else if(p==="C"){if("01".includes(a)){if(i>1)add("C",i-1,a);else add("N",v===0?"0":v===1?"1":"X",a)}}
 else if(p==="N"){if("01X".includes(a))add("R",m,rule(x,y,a))}
 else if(p==="R"){if(a==="D"){if(i===1)add("Z",v);else add("R",i-1,v)}else add("R",i,v)}
 else if(p==="Z"){if("01X".includes(a))add("T",1,i)}
 else if(p==="T"&&"01".includes(a)){if(Number(a)!==v)add("E",i);if(i<m)add("T",i+1,v)}
}
}cur=nxt}return cur.has("E,"+j)}
function C(n,m){let s="";for(let i=0;i<m*m;i++){if(i%m===0)s+="D";s+=(n>>i)&1}return s}
function G(n,m){let b=Array.from({length:m*m},(_,i)=>String((n>>i)&1));let s="";for(let i=0;i<m*m;i+=m)s+="D"+(i?b[i-1]:"X")+b.slice(i,i+m).join("")+(i+m<b.length?b[i+m]:"X");return s}
const rule=(a,b,c)=>(a==="X"?0:Number(a))^Number(b)^(c==="X"?0:Number(c));
function update(n,m){let b=Array.from({length:m*m},(_,i)=>String((n>>i)&1));let z=0;for(let i=0;i<b.length;i++)z|=rule(b[i-1]??"X",b[i],b[i+1]??"X")<<i;return z}
function defect(w,m,mode){for(let j=1;j<=m;j++)if(run(w,m,mode,j,rule))return true;return false}
let log=[];for(let m=1;m<=3;m++){let N=1<<(m*m),pairs=0;let samples=[];if(m<3){for(let i=0;i<N;i++)for(let j=0;j<N;j++)samples.push([i,j])}else {let z=1234567;for(let t=0;t<2048;t++){z=(z*1664525+1013904223)>>>0;let a=z%N;z=(z*1664525+1013904223)>>>0;let b=(z>>>12)%N;samples.push([a,b],[a,(a+1)%N],[a,update(a,m)])}}
for(let [a,b] of samples){if(defect(C(a,m)+"H"+C(b,m),m,"counter")!==(b!==(a+1)%N))throw Error("counter mismatch");if(defect(G(a,m)+"H"+G(b,m),m,"local")!==(b!==update(a,m)))throw Error("local mismatch");pairs++}
let complete=Array.from({length:N},(_,i)=>C(i,m)).join("H");if(defect(complete,m,"counter"))throw Error("valid full counter rejected");
log.push({m,N,pairs,counterDiagonal:true,localGhostDiagonal:true,fullCounterLength:complete.length})}text(log);
