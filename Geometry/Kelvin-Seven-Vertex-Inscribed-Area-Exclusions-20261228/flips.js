const faces=[[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,3,5],[2,4,5],[3,4,6],[3,5,6],[4,5,6]],[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,4,5],[3,4,5],[2,3,6],[2,5,6],[3,5,6]],[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[2,3,5],[2,4,5],[3,4,5],[1,3,6],[1,4,6],[3,4,6]],[[0,1,4],[0,1,5],[1,2,4],[1,2,5],[2,3,4],[2,3,5],[3,0,4],[3,0,6],[3,5,6],[0,5,6]],[[0,1,5],[0,1,6],[1,2,5],[1,2,6],[2,3,5],[2,3,6],[3,4,5],[3,4,6],[4,0,5],[4,0,6]]];
function edges(f){return [...new Set(f.flatMap(t=>[[t[0],t[1]],[t[0],t[2]],[t[1],t[2]]].map(e=>e.sort((a,b)=>a-b).join(","))))].sort()}
function degree(f){let d=Array(7).fill(0);for(let e of edges(f))for(let x of e.split(",").map(Number))d[x]++;return d.sort((a,b)=>a-b).join(",")}
const degreeTypes=faces.map(degree);
function flipTable(f){let es=edges(f),out={};for(let e of es){let [i,j]=e.split(",").map(Number),inc=f.filter(t=>t.includes(i)&&t.includes(j));if(inc.length!==2)throw Error("not a triangulation");
let [k,l]=inc.map(t=>t.find(x=>x!==i&&x!==j)),opp=[k,l].sort((a,b)=>a-b).join(",");
if(es.includes(opp)){out[e]=0;continue}
const newfaces=f.filter(t=>!inc.includes(t)).concat([[i,k,l],[j,k,l]]);
let t=degreeTypes.indexOf(degree(newfaces))+1;if(!t)throw Error("unknown");out[e]=t}
return out}
let A=flipTable(faces[3]),B=flipTable(faces[4]);
let t5edges=Object.keys(A).filter(e=>A[e]===5).sort();
if(JSON.stringify(t5edges)!==JSON.stringify(["0,3","0,5","3,5"]))throw Error("wrong T4 flip list");
if(faces[3].some(t=>t5edges.filter(e=>e.split(",").map(Number).every(x=>t.includes(x))).length>1))throw Error("T5-producing edges share triangle");
if(Object.values(A).some(x=>![0,1,3,5].includes(x)))throw Error("T4 other flip");
for(let [e,t] of Object.entries(B)){let [i,j]=e.split(",").map(Number);if(t!==(j<5?2:4))throw Error("T5 flip type")}
console.log(JSON.stringify({degrees:degreeTypes,T4:A,T5:B}));
