---
pid: 741
type: "post"
title: "Proteger con una contraseña un documento PDF"
url: "/2026/12/proteger-con-una-contrasena-un-documento-pdf/"
date: 2026-12-04T00:00:00+02:00
language: "es"
index: true
rss: true
sharing: true
comments: true
promoted: false
imageHead: "image:header.svg"
imagePost: "image:header.svg"
tags: ["gnu-linux", "planeta-codigo"]
summary: "Continuando con el artículo de la semana pasada, en el que añadía una marca de agua a la imagen del DNI, hoy toca proteger el documento completo.  En este artículo cómo cifrar un PDF con contraseña usando el comando `qpdf`, cómo comunicar esa contraseña por email sin revelarla (indicando solo de qué datos se compone y en qué formato). Unas medidas básicas para tranmitir información personal de especial interés."
---

{{% post %}}

{{< logotype image1="linux.svg" >}}

En este artículo está releacionado con el de la semana pasada en el que incluía un par de comandos para añadir una marca de agua a una imagen de un documento tan sensible como el Documento Nacional de Identidad o DNI en España.

* [Añadir una marca de agua a una imagen o fotos de documentos personales][blogbitix-740]

El caso es que el DNI era para incluirlo en un documento para tramitar una baja de un servicio ofrecido por una compañia. Esa compañia requería un escrito para tramitar la baja, para el alta ningún problema y todo rápido sin muchos requerimientos pero para la baja dificultando el proceso en la medida de lo posible.

Ese documento iba a contener la imagen del DNI con lo que era también sensible y puesto a añadir medidas de seguridad que menos y siendo recomendable añadir una contraseña para poder abrirlo. En esencia el objetivo es cifrar ese documento de modo que no pueda ser abierto sin la contraseña. Al enviar ese documento sabía que iba a perder el control de él y a expensas de las medidas de seguridad de la empresa receptora del documento, ya sea emails o sistemas internos. Ante un fallo de seguridad de esa compañía mis datos podrían quedar expuestos.

{{< tableofcontents >}}

## Como cifrar y requerir una contraseña a un documento PDF

El documento era un archivo PDF que contenía el texto de mi requerimiento mi firma digital y dos imágenes con el DNI tanto del anverso como del reverso.

La utilidad qpdf permite cifrar y añadir una contraseña a un documento PDF. El comando incluye la contraseña a establecer y el nombre del archivo a generar.

{{< code file="command.sh" language="bash" options="" >}}

Para verificar el resultado una vez que el documento tiene contraseña el visor de documentos PDF la solicita al intentar abrirlo. Con la contraseña correcta el documento se visualiza en el visor.

{{< image
    gallery="true"
    image1="image:documento-cifrado.webp" optionsthumb1="650x450" title1="Documento cifrado con contraseña"
    caption="Documento cifrado con contraseña" >}}

## La forma de comunicar la contraseña

El siguiente problema es como comunicar la contraseña por email sin que un atacante la conozca en caso de acceder al correo electrónico por el que se envía el documento. Asi que como contraseña no indique cual erra sino por que datos estaba compuesta y en que formato, esto puede incluir en número del DNI, fecha de nacimiento y número de teléfono móvil que son datos que tenía la empresa del servicio.

El número del DNI, fecha de nacimiento y número de teléfono móvil no forman una contraseña fuerte o recomendable pero al menos establece una conrtraseña y dificulta el proceso mínimamente, acceder al documento ya requeriría romper la seguridad del documento de forma explícita o con instrucciones si es por fuerza bruta o requiere poseer los datos con lo que el problema de seguridad necesario es aún más grande.

{{% /post %}}
