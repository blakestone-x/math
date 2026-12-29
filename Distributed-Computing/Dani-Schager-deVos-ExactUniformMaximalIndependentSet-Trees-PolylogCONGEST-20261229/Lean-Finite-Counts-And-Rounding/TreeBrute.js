function prod(xs){return xs.reduce((a,b)=>a*b,1n)}
let allShapes=[], shapesBySize=[[]], idx=0;
for(let n=1;n<=7;n++){
  let out=[];
  function gen(rem,start,children){
    if(rem===0){out.push({id:idx++,n,children:[...children]});return}
    for(let k=start;k<allShapes.length;k++){let s=allShapes[k];if(s.n>rem)break;children.push(s);gen(rem-s.n,k,children);children.pop()}
  }
  gen(n-1,0,[]);shapesBySize[n]=out;allShapes.push(...out)
}
function flatten(s){let nodes=[];function rec(t){let i=nodes.length;nodes.push({stub:!!t.stub,children:[]});nodes[i].children=t.children.map(rec);return i}rec(s);return nodes}
function local(ts){
 let a=prod(ts.map(t=>t[1]+t[2])),c=prod(ts.map(t=>t[1]));
 let b=0n,p=1n;for(let j=0;j<ts.length;j++){b+=p*ts[j][0]*prod(ts.slice(j+1).map(t=>t[0]+t[1]));p*=ts[j][1]}
 if(b+c!==prod(ts.map(t=>t[0]+t[1])))throw Error("partition");
 return [a,b,c]
}
function round(z,b){if(z===0n)return z;let e=z.toString(2).length-1;if(e<=b)return z;let u=1n<<BigInt(e-b);return ((z+u-1n)/u)*u}
function evalCounts(nodes,pins,b){let exact=[],approx=[],size=[];for(let i=nodes.length-1;i>=0;i--){let node=nodes[i];if(node.stub){exact[i]=approx[i]=[1n,1n,1n];size[i]=0;continue;}let x=local(node.children.map(j=>exact[j])),y=local(node.children.map(j=>approx[j]));if(pins[i]===1){x[0]=y[0]=0n;}else if(pins[i]===2){x[1]=x[2]=y[1]=y[2]=0n;}size[i]=1+node.children.reduce((s,j)=>s+size[j],0);if(b!==null){y=y.map(z=>round(z,b));let base=1n<<BigInt(b),num=base+1n,ex=BigInt(size[i]);for(let s=0;s<3;s++){if(y[s]<x[s]||y[s]*(base**ex) > x[s]*(num**ex)||(y[s]===0n)!==(x[s]===0n))throw Error("round error")}}exact[i]=x;approx[i]=y}return {exact:exact[0],approx:approx[0]}}
function brute(nodes){
 let actual=nodes.flatMap((x,i)=>x.stub?[]:[i]);let n=actual.length;
 let counts=Array.from({length:3**n},()=>[0n,0n,0n]), states=Array(nodes.length).fill(0);
 function rec(j){
   if(j<nodes.length){for(let s=0;s<3;s++){states[j]=s;rec(j+1)}return}
   for(let i=0;i<nodes.length;i++){let t=nodes[i];if(t.stub)continue;let vals=t.children.map(k=>states[k]);let p=states[i];if(p===0){if(vals.some(s=>s===0))return}else if(p===1){if(vals.includes(2)||!vals.includes(0))return}else if(vals.some(s=>s!==1))return}
   function pins(k,code,pow){if(k===actual.length){counts[code][states[0]]++;return}pins(k+1,code,pow*3);pins(k+1,code+(states[actual[k]]===0?2:1)*pow,pow*3)}
   pins(0,0,1)
 }rec(0);return {counts,actual}
}
let cases=0,roundCases=0,stubCases=0,roundedChanged=0,maxCount=0n,structures=0;
function checkShape(s,stub=false){let nodes=flatten(s),{counts,actual}=brute(nodes);structures++;for(let code=0;code<counts.length;code++){let pins=Array(nodes.length).fill(0),z=code;for(let j of actual){pins[j]=z%3;z=Math.floor(z/3)}let q=evalCounts(nodes,pins,null).exact;for(let k=0;k<3;k++){if(q[k]!==counts[code][k])throw Error("brute mismatch");if(q[k]>maxCount)maxCount=q[k]}cases++;if(stub)stubCases++;for(let b of [0,1,2,3]){let {exact,approx}=evalCounts(nodes,pins,b);roundCases++;if(approx.some((v,k)=>v!==exact[k]))roundedChanged++}}}
for(let s of allShapes)checkShape(s);
for(let s of allShapes.filter(s=>s.n<=4)){
  // Add one stub to every actual vertex separately, preserving rooted order.
  for(let j=0;j<s.n;j++){
    let k=0;function clone(t){let i=k++;let ch=t.children.map(clone);if(i===j)ch.push({stub:true,children:[]});return {children:ch}}
    checkShape(clone(s),true)
  }
}
let result={rootedShapesBySize:shapesBySize.map(x=>x.length),structures,cases,stubCases,roundCases,roundedChanged,maxCount:maxCount.toString()};
console.log(JSON.stringify(result))

