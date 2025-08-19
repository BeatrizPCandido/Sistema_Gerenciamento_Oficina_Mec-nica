# Sistema_Gerenciamento_Oficina_Mec-nica

# 🛠️ Sistema de Gerenciamento de Oficina Mecânica

## 📌 Descrição
Este projeto apresenta o **esquema conceitual** de um sistema de **controle e gerenciamento de execução de ordens de serviço em uma oficina mecânica**.  
O modelo foi desenvolvido a partir de uma narrativa, contemplando **clientes, veículos, ordens de serviço, equipes, mecânicos, serviços e peças**.

O objetivo é organizar as informações da oficina de forma clara e estruturada, permitindo que o sistema registre **ordens de serviço**, calcule valores de mão-de-obra e peças utilizadas, além de controlar a execução dos serviços por equipes de mecânicos.

---

## 📌 Estrutura do Modelo ER

### Entidades Principais
- **Cliente**: responsável por um ou mais veículos.  
- **Veículo**: pertence a um cliente e pode gerar ordens de serviço.  
- **Ordem de Serviço (OS)**: controla os serviços e peças utilizados, além do status e datas.  
- **Equipe**: grupo de mecânicos responsáveis pela execução da OS.  
- **Mecânico**: profissional com especialidade que pertence a uma equipe.  
- **Serviço**: tarefas cadastradas com valores de referência.  
- **Peça**: componentes que podem ser utilizados em uma OS.  

---

## 📌 Relacionamentos
- Um **cliente** possui vários **veículos**.  
- Cada **veículo** pode ter várias **ordens de serviço**.  
- Uma **ordem de serviço** é atribuída a uma **equipe**.  
- Uma **equipe** é formada por **mecânicos**.  
- Uma **ordem de serviço** pode incluir vários **serviços** e várias **peças**.  

---

## 📌 Observações
- Caso algum detalhe não esteja na narrativa, foram feitas **assunções de contexto** (por exemplo: cliente pode ter telefone/email).  
- Os valores totais da OS são calculados a partir da soma dos **serviços + peças** associados.  

---

## 📌 Próximos Passos
- Criar o **DER** (Diagrama Entidade-Relacionamento) no **DB Designer** ou outra ferramenta gráfica.  
- Exportar o esquema lógico para **SQL**.  
- Implementar o banco de dados para testes práticos.  

---
📍 Desenvolvido por Beatriz ✨
