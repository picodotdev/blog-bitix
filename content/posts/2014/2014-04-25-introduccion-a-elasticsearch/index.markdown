---
pid: 21
type: "post"
title: "Introducción a Elasticsearch"
url: "/2014/04/introduccion-a-elasticsearch/"
date: 2014-04-25T17:15:05+02:00
updated: 2026-12-18T19:00:00+02:00
index: true
rss: true
sharing: true
comments: true
imageHead: "image:header.svg"
imagePost: "image:header.svg"
tags: ["software", "programacion", "planeta-codigo"]
summary: "Elasticsearch es una base de datos NoSQL de documentos, basada en Apache Lucene, que destaca por sus búsquedas de texto completo. En este artículo repasamos sus conceptos fundamentales y, con un clúster en Docker Compose, aprendemos a crear índices, indexar documentos, definir _mappings_, hacer búsquedas y obtener agregaciones."
---

{{% post %}}

{{< logotype image="elastic-elasticsearch.svg" >}}

[Elasticsearch][elasticsearch] es una base de datos NoSQL de documentos especializada en búsquedas, destacando por búsquedas a texto completo con análisis de textos, generalmente no es la base de datos principal de almacenamiento sino que se suele utilizar como una base de datos secundaria desnormalizada. La base de datos principal puede ser una base de datos relacional con los datos normalizados cuyos datos son exportados e indexados a Elasticsearch.

Ofrece una interfaz REST y usa internamente [Apache Lucene][apache-lucene] para el análisis e indexación. Los datos se guardan en índices que serán las tablas de base de datos relacional, en cada índice se guardan documentos en formato JSON que serían las filas en una base de datos relacional y cada documento JSON tiene campos que serían las columnas en una base de datos relacional.

Elasticsearch destaca por sus búsquedas con _fuzziness_ y texto completo, agregaciones, análisis de texto con soporte para varios idiomas.

La documentación de Elasticsearch es una documentación de referencia, para aprender en mi caso probablemente he necesitado buscar algún manual, libro y cursos que me explicase de una forma más didáctica.

{{< tableofcontents >}}

## Conceptos: Cluster, índices, documentos, shards y réplicas

Para Elasticsearch una instancia de servidor es un nodo y todo nodo está en un cluster aunque el cluster esté formado por un único nodo. Normalmente, un cluster en producción está compuesto de varios nodos para aumentar la disponibilidad y el rendimiento. También normalmente los nodos están en diferentes máquinas aunque para desarrollo pueden estar en una misma máquina. 

Los documentos es el elemento básico que almacena Elasticsearch, el documento se proporciona en formato JSON. Los documentos se analizan y almacenan en índices para una búsqueda rápida posterior. Los índices se particionan en _shards_ y estos se distribuyen entre los nodos. Los _shards_ permiten el escalado horizontal, a su vez cada _shard_ puede tener varias copias o replicas que también se distribuyen entre los nodos.

{{< image
    gallery="true"
    image1="image:elasticsearch-conceptos.svg" optionsthumb1="650x450" title1="Conceptos de Elasticsearch"
    caption="Conceptos de Elasticsearch" >}}

## Inverted index

Los documentos se analizan y se indexan en un índice invertido o _inverted index_. El índice invertido está compuesto por una tabla que relaciona los términos extraídos del análisis de los campos del documento y que documentos contienen el término. Un índice guarda documentos de un mismo concepto como un índice para países, compras, libros u otro concepto del dominio de la aplicación. En el índice se almacenan algunos metadatos adicionales además de los términos, como la posición del término en el documento.

{{< image
    gallery="true"
    image1="image:inverted-index.svg" optionsthumb1="650x450" title1="Índice invertido"
    caption="Índice invertido o inverted index" >}}

## Character filter, tokenizer, token filter

El análisis de los campos del documento se compone de:

* Un _character filter_, que elimina algunos caracteres del campo, adecuando el texto a un formato más limpio. Un filtro puede ser para eliminar caracteres de puntuación como «,», «.», «?», «!» y «“».
* Un _tokenizer_ que trocea un texto en diferentes elementos, pueden ser palabras.
* Un _token filter_, que procesa los tokens generados por el tokenizer que los puede modificar, puede añadir o eliminar tokens. Por ejemplo para transformar el token en su raíz, o convertir un token en su sinónimo.

* [Text analysis](https://www.elastic.co/docs/manage-data/data-store/text-analysis)

## Cluster de Elasticsearch con Docker Compose

Para los ejemplos de consultas he utilizado el siguiente cluster de Elasticsearch formado por dos nodos y la instancia de Kibana que tiene un editor que ofrece asistencia de código al crear las consultas y una interfaz gráfica desde el navegador para ejecutarlas, disponible en la dirección _https://localhost:5601/app/dev_tools_ con usuario _elastic_ un contrseña _elasticsearch_.

{{< code file="docker-compose.yaml" language="yaml" options="" >}}
{{< code file="docker-compose-up.sh" language="bash" options="" >}}

Para acceder a Kibana es necesario crear un usuario.

{{< code file="create-kibana-user.sh" language="bash" options="" >}}

Las siguientes consultas devuelven el estado de cluster, índices y _shards_.

{{< code file="cluster-health.sh" language="bash" options="" >}}
{{< code file="cluster-health.json" language="json" options="" >}}
{{< code file="cluster-health.query" language="plain" options="" >}}

{{< image
    gallery="true"
    image1="image:elasticsearch-kibana-devtools.webp" optionsthumb1="650x450" title1="Elasticsearch health"
    caption="Elasticsearch health" >}}

## Crear un índice

Para poder guardar documentos en Elasticsearch es necesario crear primero un índice. Elasticsearch ofrece una interfaz REST para su interacción. Las peticiones pueden lanzarse desde la línea de comandos con el comando _curl_ y desde la interfaz gráfica devtools que ofrece [Kibana][kibana]. Al crear el índice es posible indica el número de _shards_ y réplicas.

{{< code file="create-index.sh" language="bash" options="" >}}
{{< code file="create-index.query" language="plain" options="" >}}
{{< code file="index-status.sh" language="bash" options="" >}}
{{< code file="index-status.query" language="plain" options="" >}}

## Indexar un documento

Una vez creado el índice ya es posible indexar documentos. Los documentos a indexar se proporcionan en formato JSON.

{{< code file="index-document.query" language="plain" options="" >}}

## Indexar documentos de forma masiva

Elasticsearch puede indexar millones de documentos en un índice, hacerlo uno a uno no es lo más eficiente. Dado que Elasticsearch se suele utilizar como base de datos secundaria es habitual realizar una indexación de forma masiva o _bulk_.

El formato que se utiliza es NDJSON, cada documento se indexa con dos líneas, una primera línea para indicar el identificativo del documento y una segunda línea para el documento.

{{< code file="index-documents.sh" language="bash" options="" >}}
{{< code file="books-bulk.ndjson" language="json" options="" >}}

## Definir un _mapping_ para un índice

Los índices tienen un esquema o _mapping_ que define la estructura de los documentos que se indexa y como se analizan los documentos. En caso de no definir uno Elasticsearch lo infiere a partir del documento que se indexa. El _mapping_ es el esquema de los documentos en una base de datos relacional, que define que campos tienen los documentos, de que tipo y que analizadores se utilizan. Para ser más estrictos en lo que se indexa en un índice es posible definir el _mapping_ por adelantado. Un mismo campo de un documento se puede analizar de diferentes formas al indexar, mutifields.

* [Mapping](https://www.elastic.co/docs/manage-data/data-store/mapping)

{{< code file="create-index-mapping.query" language="plain" options="" >}}
{{< code file="get-mapping.query" language="plain" options="" >}}

## Hacer una búsqueda

Indexados los documentos Elasticsearch ofrece una colección muy amplia de búsquedas. Por términos, ids, prefijos, patrones y más.

* [Term-level queries](https://www.elastic.co/docs/reference/query-languages/query-dsl/term-level-queries)

{{< code file="search-term.query" language="plain" options="" >}}
{{< code file="search-ids.query" language="plain" options="" >}}
{{< code file="search-prefix.query" language="plain" options="" >}}
{{< code file="search-wildcard.query" language="plain" options="" >}}
{{< code file="search-exists.query" language="plain" options="" >}}
{{< code file="search-bool.query" language="plain" options="" >}}

## Búsquedas de texto completo o _full text search_

Las búsquedas a texto completo analizan también la frase de búsqueda transformándola en los mismos términos que se han indexado para buscar coincidencias.

* [Full text queries](https://www.elastic.co/docs/reference/query-languages/query-dsl/full-text-queries)

{{< code file="search-match.query" language="plain" options="" >}}

## Configurar los resultados de búsqueda

Hay varios parámetros que afectan a los resultados de búsqueda como el número de resultados, criterio de ordenación y paginación.

{{< code file="search-configure-results.query" language="plain" options="" >}}

## Agregaciones

Las agregaciones permiten devolver no datos de documentos individuales sino datos calculados de varios documentos, como el mínimo, máximo o media de un campo para los resultados de los documentos de una consulta.

{{< code file="search-stats.query" language="plain" options="" >}}

Algunas búsquedas devuelven los datos agrupados en rangos o _buckets_. Por ejemplo para conocer el número de compras en un estado junto con las compras en ese estado.

{{< code file="search-range.query" language="plain" options="" >}}
{{< code file="search-histogram.query" language="plain" options="" >}}

## Varias consultas en una misma petición

Es posible realizar varias consultas en una misma petición y obtener los resultados de las consultas en la misma respuesta. Esto ayuda a reducir el número de peticiones individuales a realizar a Elasticsearch.

{{< code file="search-multiple-queries.query" language="plain" options="" >}}

## Otras funcionalidades

Elasticsearch ofrece muchas formas de hacer búsquedas como las mostradas en los anteriores casos. El número de funcionalidades que ofrece es amplio y no es fácil abarcar todo en un solo artículo. Otras funcionalidades que ofrece son:

* Facetas
* Sinónimos
* Resaltado o _highlighting_

{{% sourcecode git="blog-ejemplos/tree/master/Elasticsearch" command="docker compose up" %}}

{{% /post %}}
