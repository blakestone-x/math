
function check(a,b,N,color,start){if(color(1)!==start)throw Error("start");let adj=0,tr=0;for(let i=1;i<N;i++){if(color(i)&&color(i+1))throw Error("adj");adj++}for(let x=1;a*x+b<=N;x++)for(let y=1,z=a*x+b;z<=N;y++,z+=b){if(color(x)===color(y)&&color(y)===color(z))throw Error("mono "+[x,y,z]);tr++}return {adj,tr}}
function force(a,b,N,start,rows,conf){let C=new Map([[1,start]]);let put=(v,c)=>{if(v<1||v>N)throw Error("range");if(C.has(v)&&C.get(v)!==c)throw Error("assignment");C.set(v,c)};for(let [v,c,w] of rows){if(w.length===1){if(Math.abs(v-w[0])!==1||C.get(w[0])!==1||c!==0)throw Error("bad adj")}else{let [x,y,z]=w;if(a*x+b*y!==z||!w.includes(v)||w.some(t=>t<1||t>N))throw Error("bad eq "+w);for(let t of w)if(t!==v&&C.get(t)!==1-c)throw Error("missing force "+[v,c,w]);if(w.every(t=>t===v))throw Error("self")}put(v,c)}let [x,y,z]=conf;if(a*x+b*y!==z||!conf.every(t=>t>=1&&t<=N&&C.has(t)&&C.get(t)===C.get(x)))throw Error("bad conflict");return C.size}

function original(){
let exactCases=0,A=0,T=0,F=0;for(let g=9;g<=201;g+=12){let a=2*g,b=3*g,S=5*g,M0=30*g*g+3*g,M1=20*g*g+3*g;
let c0=n=>(n<15*g?n%3===0:n%g===0&&(n/g)%3!==0)?1:0,c1=n=>n===1||(n%g===0&&(n/g===10||n/g>=12))?1:0;
for(let [N,c,s] of [[M0-1,c0,0],[M1-1,c1,1]]){let r=check(a,b,N,c,s);A+=r.adj;T+=r.tr;exactCases++}
let u=(5*g+3)/2,v=(10*g+3)/3,q=u/2,C=g*(10*g+6),D=M1,E=5*g*u;
let rows=[[2,0,[1]],[S,0,[1,1,S]],[10*g,1,[2,2,10*g]],[C,1,[S,2,C]],[D,0,[10*g,1,D]],[u,1,[u,S,D]],[v,1,[S,v,D]],[q,0,[q,u,C]],[v+1,0,[v]],[E,1,[q,v+1,E]]];F+=force(a,b,D,1,rows,[u,u,E]);}
let r=check(4,6,123,n=>((n<20&&n%2===0)||n%4===2)?1:0,0);A+=r.adj;T+=r.tr;exactCases++;
r=check(4,6,121,n=>((n<=17&&n%2===1)||n===20||(n>=28&&n%4===0))?1:0,1);A+=r.adj;T+=r.tr;exactCases++;
F+=force(4,6,124,0,[[10,1,[1,1,10]],[11,0,[10]],[100,0,[10,10,100]],[70,1,[1,11,70]],[16,1,[1,16,100]],[7,0,[7,7,70]],[5,0,[10,5,70]],[124,0,[16,10,124]],[12,1,[7,12,100]],[26,1,[5,1,26]],[20,1,[1,20,124]],[112,0,[10,12,112]],[25,0,[26]],[2,0,[2,2,20]]],[25,2,112]);
F+=force(4,6,122,1,[[2,0,[1]],[10,0,[1,1,10]],[20,1,[2,2,20]],[100,1,[10,10,100]],[19,0,[20]],[86,0,[20,1,86]],[16,0,[1,16,100]],[122,1,[2,19,122]],[13,1,[2,13,86]],[76,1,[16,2,76]],[11,0,[11,13,122]],[82,0,[1,13,82]],[4,0,[13,4,76]]],[4,11,82]);
return {colorings:exactCases,adjacency:A,triples:T,forcedAssignments:F};

}
function broaderOdd(){
let exactCases=0,A=0,T=0,F=0;
for(let g=3;g<=99;g++){if(g%6!==3&&g%6!==5)continue;let a=2*g,b=3*g,S=5*g,M1=20*g*g+3*g,M0=g%6===3?30*g*g+3*g:25*g*g;
let c0=g%6===3?(n=>(n<15*g?n%3===0:n%g===0&&(n/g)%3!==0)?1:0):(n=>(n>=5*g&&n%g===0)?1:0);
let c1=n=>n===1||(n%g===0&&(n/g===10||n/g>=12))?1:0;
for(let [N,c,s] of [[M0-1,c0,0],[M1-1,c1,1]]){let r=check(a,b,N,c,s);A+=r.adj;T+=r.tr;exactCases++}
let D=M1,C=g*(15*g+4),base=[[2,0,[1]],[S,0,[1,1,S]],[10*g,1,[2,2,10*g]],[C,1,[2,S,C]],[D,0,[10*g,1,D]]];
if(g%6===3){
let u=(5*g+3)/2,v=(10*g+3)/3,w=u+1,p=u/3,q=5*g/3,X=g*(2+3*u),Y=g*(2+3*v),Z=5*g*v,z=5*g+2;
let rows=base.concat([[u,1,[u,S,D]],[v,1,[S,v,D]],[w,0,[u]],[X,0,[1,u,X]],[Y,0,[1,v,Y]],[Z,0,[v,v,Z]],[p,1,[w,p,X]],[q,1,[w,q,Y]],[p-1,0,[p]],[z,0,[z,q,C]]]);F+=force(a,b,D,1,rows,[p-1,z,Z]);
}else{
let x=(20*g-1)/3,y=(5*g+3)/2,q=(10*g+1)/3,E=g*(20*g+1);let rows=base.concat([[x,1,[2,x,D]],[y,1,[y,S,D]],[q,0,[y,q,C]],[E,0,[1,x,E]]]);F+=force(a,b,D,1,rows,[S,q,E]);}
}
return {colorings:exactCases,adjacency:A,triples:T,forcedAssignments:F};

}
function evenClass(){
let exactCases=0,A=0,T=0,F=0;
for(let g=2;g<=98;g+=6){let a=2*g,b=3*g,S=5*g,B=10*g,M1=30*g*g+g,M0=30*g*g+2*g;
let c0=n=>(n<10*g?n%2===0:n%g===0&&(n/g)%2!==0)?1:0;
let c1=n=>((n<=10*g-3&&n%2===1)||(n%g===0&&(n/g===10||(n/g>=14&&(n/g)%2===0))))?1:0;
for(let [N,c,s] of [[M0-1,c0,0],[M1-1,c1,1]]){let r=check(a,b,N,c,s);A+=r.adj;T+=r.tr;exactCases++}
let D0=g*(20*g+3),u=(20*g-1)/3,E=g*(20*g+1),v=B-1,F0=M1,q=(10*g+1)/3;
let rows=[[2,0,[1]],[S,0,[1,1,S]],[B,1,[2,2,B]],[D0,0,[B,1,D0]],[u,1,[2,u,D0]],[E,0,[1,u,E]],[v,0,[B]],[F0,1,[2,v,F0]],[q,1,[S,q,E]]];F+=force(a,b,F0,1,rows,[B,q,F0]);}
return {colorings:exactCases,adjacency:A,triples:T,forcedAssignments:F};

}
console.log(JSON.stringify({original:original(),broaderOdd:broaderOdd(),evenClass:evenClass()},null,2));
