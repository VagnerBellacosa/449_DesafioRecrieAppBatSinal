const priorities = ['Baixa','Média','Alta','Crítica'];
const categories = ['Suspeita','Resgate','Segurança','Outros'];
const statuses = ['Registrada','Em análise','Encerrada'];
function validate(f){const e={}; if(f.name.trim().length<3)e.name='Informe ao menos 3 caracteres'; if(!/^\d{10,13}$/.test(f.phone.replace(/\D/g,'')))e.phone='Informe 10 a 13 dígitos'; if(!f.location.trim())e.location='Informe uma localização'; if(f.notes.trim().length<10)e.notes='Descreva em pelo menos 10 caracteres'; if(!priorities.includes(f.priority))e.priority='Prioridade inválida'; if(!categories.includes(f.category))e.category='Categoria inválida'; return e;}
function stats(rows){return {total:rows.length,active:rows.filter(r=>r.status!=='Encerrada').length,critical:rows.filter(r=>r.priority==='Crítica'&&r.status!=='Encerrada').length};}
function search(rows,q){q=q.trim().toLowerCase();return rows.filter(r=>[r.id,r.category,r.status,r.priority,r.location].some(v=>v.toLowerCase().includes(q)));}
module.exports={priorities,categories,statuses,validate,stats,search};
