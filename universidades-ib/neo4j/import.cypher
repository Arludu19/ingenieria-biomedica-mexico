LOAD CSV WITH HEADERS FROM 'file:///universidades.csv' AS row
MERGE (u:Universidad {nombre: row.UNIVERSIDAD, estado: row.ESTADO})
MERGE (p:Programa {nombre: row.CARRERA, modalidad: row.MODALIDAD})
MERGE (e:Enfoque {nombre: row.ENFOQUE_PROGRAMA})
MERGE (u)-[:OFRECE]->(p)
MERGE (p)-[:TIENE_ENFOQUE]->(e);
