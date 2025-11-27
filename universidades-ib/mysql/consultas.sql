-- Distribución por enfoque
SELECT ENFOQUE_PROGRAMA, COUNT(*) AS total_programas
FROM universidades
GROUP BY ENFOQUE_PROGRAMA
ORDER BY total_programas DESC;

-- Distribución por estado y enfoque
SELECT ESTADO, ENFOQUE_PROGRAMA, COUNT(*) AS total
FROM universidades
GROUP BY ESTADO, ENFOQUE_PROGRAMA
ORDER BY ESTADO, total DESC;
