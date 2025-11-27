
# Análisis de la Oferta Académica de Ingeniería Biomédica en México

### Modelo Híbrido: Base de Datos Relacional (MySQL) + Grafos (Neo4j)

Este proyecto integra **datos educativos de Ingeniería Biomédica en México** y los organiza mediante un enfoque híbrido que combina:

* **MySQL** para estructurar, limpiar y consultar información académica.
* **Neo4j (Graph DB)** para visualizar relaciones complejas, patrones y clusters educativos.

El propósito principal es generar una **visión integral, comparativa y analítica** de la oferta nacional de programas universitarios, facilitando la toma de decisiones para organismos académicos, instituciones educativas, acreditadoras y equipos de análisis.

### Autor: Luis Dueñas
Este repositorio contiene el trabajo final del curso Modelado de Datos de la Maestría en Cómputo Aplicado.

---

## Problemática

Actualmente no existe un repositorio público, actualizado y centralizado que permita:

* Comparar los **enfoques curriculares** de cada programa.
* Entender la **distribución geográfica** de las universidades que ofrecen Ingeniería Biomédica.
* Identificar diferencias entre **instituciones públicas y privadas**.
* Analizar **competencias de egreso**, modalidades, planes de estudio y áreas de especialización.
* Detectar **brechas formativas** o regiones sin oferta académica suficiente.

Lo anterior limita la capacidad de las universidades y organismos acreditadores (como **CACEI**) para:

* Realizar benchmarking académico.
* Evaluar fortalezas y áreas de oportunidad.
* Planear expansión de programas.
* Mejorar procesos de acreditación y calidad.

---

## Solución Propuesta

El proyecto construye una **base de datos consolidada** y un **grafo educativo nacional**, permitiendo:

* Centralizar datos de universidades, programas y enfoques.
* Realizar consultas SQL avanzadas para análisis estadístico.
* Visualizar relaciones mediante grafos:

  * Universidad → Programa → Enfoque
* Identificar clusters académicos y regiones con tendencias curriculares similares.
* Generar insumos visuales y analíticos para acreditación CACEI y procesos institucionales.

---

# Estructura del Proyecto

```
universidades-ib/
│
├── data/
│   ├── universidades.csv
│   └── limpieza/
│
├── mysql/
│   ├── modelo_relacional.png
│   ├── create_tables.sql
│   ├── inserts.sql
│   └── consultas.sql
│
├── neo4j/
│   ├── import.cypher
│   ├── consultas_grafos.cypher
│   └── visualizacion.png
│
├── presentacion.pdf
│
└── README.md
```

---

# Base de Datos Relacional (MySQL)

### Contiene información estructurada sobre:

* Tipo de institución (pública/privada)
* Estado
* Universidad
* Modalidad (presencial, distancia, híbrida)
* Programa (carrera)
* Año de apertura
* Periodos académicos
* Enfoque del programa (clínico, tecnológico, regulatorio, empresarial)
* Competencias de egreso
* Datos de contacto institucional
* Página web y seguimiento
* Información de prácticas o vinculación

### Comandos útiles (consultas.sql)

```sql
SELECT ENFOQUE_PROGRAMA, COUNT(*) AS total
FROM universidades
GROUP BY ENFOQUE_PROGRAMA
ORDER BY total DESC;
```

```sql
SELECT ESTADO, COUNT(*) AS total_programas
FROM universidades
GROUP BY ESTADO
ORDER BY total_programas DESC;
```

> Más consultas en `mysql/consultas.sql`.

---

# Base de Datos de Grafos (Neo4j)

El modelo en grafos permite representar relaciones complejas entre universidades, programas y enfoques.

### Relaciones principales

* `(Universidad)-[:OFRECE]->(Programa)`
* `(Programa)-[:TIENE_ENFOQUE]->(Enfoque)`

### Consultas clave (consultas_grafos.cypher)

Obtener el grafo general:

```cypher
MATCH (u:Universidad)-[:OFRECE]->(p:Programa)-[:TIENE_ENFOQUE]->(e:Enfoque)
RETURN u, p, e;
```

Programas por enfoque:

```cypher
MATCH (p:Programa)-[:TIENE_ENFOQUE]->(e:Enfoque)
RETURN e.nombre AS enfoque, COUNT(p) AS total
ORDER BY total DESC;
```

Identificación de clusters educativos:

```cypher
MATCH (p:Programa)-[:TIENE_ENFOQUE]->(e:Enfoque)
RETURN e, collect(p);
```

---

# Visualizaciones

El proyecto incluye:

* Modelo entidad-relación (MySQL)
* Grafo de universidades-programas-enfoques
* Distribuciones por estado y modalidad
* Presentación ejecutiva

---

# Conclusiones

El análisis híbrido relacional + grafos permite:

* Construir una **base de datos nacional unificada** de la oferta de Ingeniería Biomédica.
* Generar comparaciones objetivas entre instituciones.
* Entender la **diversidad de enfoques curriculares** en México.
* Proveer insumos claros y reproducibles para procesos de **acreditación** como CACEI.
* Decisiones estratégicas para expansión o mejora de programas de Ingeniería Biomédica.

---

# Próximos pasos

* Integrar **mallas curriculares completas**.
* Añadir infraestructura, laboratorios y líneas de investigación.
* Crear un **dashboard interactivo** con los datos.
* Publicar una **API pública** o repositorio automatizado.

---

# Contribuciones

Pull requests, mejoras, visualizaciones adicionales y extensiones del dataset son bienvenidas.

