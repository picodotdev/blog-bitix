---
pid: 740
type: "post"
title: "Añadir una marca de agua a una imagen o fotos de documentos personales"
url: "/2026/11/anadir-una-marca-de-agua-a-una-imagen-o-fotos-de-documentos-personales/"
aliases: ["/2026/11/anadir-una-marca-de-agua-a-una-imagen-o-fotos-de-documentos-sensibles/"]
date: 2026-11-27T18:00:00+02:00
language: "es"
index: true
rss: true
sharing: true
comments: true
promoted: false
imageHead: "image:header.webp"
imagePost: "image:header.webp"
tags: ["gnu-linux", "planeta-codigo"]
summary: "Enviar una foto del DNI para abrir una cuenta o contratar un servicio se ha vuelto algo cotidiano, pero cada copia que entregamos puede acabar en manos equivocadas tras una filtración. Una simple marca de agua dificulta su reutilización y ayuda a identificar el origen de la fuga. En este artículo vemos cómo añadir una marca de agua a una imagen en GNU/Linux con ImageMagick y un script de Bash. ¿Sabes dónde acabará la copia de tu DNI que acabas de enviar? Con ImageMagick y unas líneas de Bash puedes marcarla antes de entregarla, para dificultar su uso fraudulento y rastrear una posible filtración."
---

{{% post %}}

{{< logotype image1="linux.svg" >}}

Es ya habitual hacer gran cantidad de trámites a través de internet y las sedes electrónicas que las administraciones o empresas ponen a disposición de los ciudadanos o clientes, trámites como la apertura de cuentas en bancos o contratación de servicios con implicaciones legales.

Uno de los puntos clave de la oferta de estos servicios es la identificación. El documento más importante para la identificación en España tradicionalmente ha sido el Documento Nacional de Identidad o DNI emitido por el estado para cada uno de los ciudadanos.

Ya son varios de esos trámites administrativos que se solicita una copia digital del DNI y una copia digital de la firma manuscrita y dado que estos dos elementos pueden utilizarse para importantes trámites son datos altamente sensibles en materia de información personal.

Con un móvil es fácil hacer una foto y tener una versión digital de cualquier documento y tan fácil como hacer una foto es hacer una copia una vez digitalizada. Al mismo tiempo no son pocos los fallos de seguridad y ataques que tienen los sistemas de numerosas empresas.

Todo esto en conjunto implica que el mundo digital e internet tiene riesgos ante los cuales hay que tomar medidas.

Por el lado de las empresas, una medida es solicitar únicamente los datos personales imprescindibles para el trámite. Al mismo tiempo los sistemas tienen que adoptar medidas de identificación, donde una versión digital del DNI puede no ser suficiente para identificar a un usuario. Adoptar medidas de seguridad en los sistemas para cifrar información y con un segundo factor de autenticación para medidas adicionales a las contraseñas, las que utilizan algunos usuarios son fáciles de romper. Así como verificación de correos electrónicos y teléfonos móviles.

* [Guardar contraseñas de forma segura con KeePassXC][blogbitix-196]

Por el lado de los usuarios están añadir marcas de agua a esos documentos para que en caso de que sean objeto de una filtración de datos dificultar su utilización o conocer cuál ha sido el origen de la filtración.

{{< tableofcontents >}}

## Añadir marcas de agua a una imagen

En [GNU][gnu]/[Linux][linux] con [ImageMagick][imagemagick] es fácil añadir una marca de agua con un texto a una imagen con un comando. Por ejemplo, incluir un texto con el nombre de la empresa al que se le entrega la versión digital del documento.

Con este comando se compone una marca de agua con el texto repartido sobre toda la imagen y el texto en diagonal.

{{< code file="watermark-1.sh" language="bash" options="" >}}

Este otro script de bash añade la marca de agua no solo sobre la superficie de la imagen, también sobre los bordes de la imagen.

{{< code file="watermark-2.sh" language="bash" options="" >}}

{{< code file="watermark-2-usage.sh" language="bash" options="" >}}

La marca de agua es sutil y ligera pero apreciable, ¿una entidad aceptaría este documento con marca de agua? Si la revisión es automática seguramente sí, si la revisión es manual depende de lo estrictos de los protocolos de la identifiación o del agente que lo revisa.

{{< image
    gallery="true"
    image1="image:dni-original.webp" optionsthumb1="300x200" title1="Ejemplo de DNI original"
    image2="image:dni-watermark.webp" optionsthumb2="300x200" title2="Ejemplo de DNI con marca de agua"
    caption="Ejemplo de DNI original y con marca de agua" >}}

## Otras medidas de seguridad

Además de añadir una marca de agua o como alternativa otras formas de limitar los datos expuestos en el DNI se puede optar por tapar el número de soporte del DNI que identifica la tarjeta física, el CAN utilizado para las lecturas sin contacto o la zona MRZ en el reverso utilizado para la lectura automatizada con reconocimiento de caracteres. 

En España, la AEPD y el RGPD indican que solo se deben pedir datos necesarios y proporcionados. Una empresa que dificulta la baja o pide más de lo necesario puede ser denunciada. Conviene verificar la normativa vigente antes de citarla.

{{< image
    gallery="true"
    image1="image:dni-esquema.webp" optionsthumb1="300x200" title1="Esquema del DNI"
    caption="Esquema del DNI" >}}

{{< reference >}}
* [Añadir marcas de agua a imágenes con ImageMagick](https://elblogdepicodev.blogspot.com/2011/05/anadir-marcas-de-agua-con-imagemagick.html)
{{< /reference >}}

{{% /post %}}

