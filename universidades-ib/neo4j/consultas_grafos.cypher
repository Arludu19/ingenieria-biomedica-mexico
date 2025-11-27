// Ver universidades y sus enfoques
MATCH (u:Universidad)-[:OFRECE]->(p:Programa)-[:TIENE_ENFOQUE]->(e:Enfoque)
RETURN u, p, e;

// Cluster de programas con el mismo enfoque
MATCH (p:Programa)-[:TIENE_ENFOQUE]->(e:Enfoque)
RETURN e.nombre AS enfoque, COUNT(p) AS total_programas
ORDER BY total_programas DESC;
