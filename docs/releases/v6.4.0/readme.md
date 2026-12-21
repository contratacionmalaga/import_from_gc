# Import From GC 6.4.0

Esta versión usa `local.jarios:jarios-parent:3.0.1` con MariaDB Connector/J 4.0.0, Jackson 2.23.1, Logback 1.6.10 y JAXB Runtime 4.0.10. El Maven Wrapper usa Maven 3.10.3 con Java 21.

El importador fija en su `pom.xml` las versiones de `email-helper` 6.6.0, `encrypt-helper` 7.2.0, `properties-helper` 6.2.0 y `version-helper` 6.3.0.

## Antes de actualizar

1. Usa `import-from-gc-6.4.0.jar` y conserva los ficheros de configuración externos.
2. Comprueba la URL y las credenciales en `properties/bd.properties`. Connector/J 4 usa `sslMode=verify-full` por defecto y requiere que el servidor ofrezca TLS con identidad verificable. [Notas de Connector/J 4](https://mariadb.com/resources/blog/whats-new-in-mariadb-connector-j-4-0/)
3. Si compilas desde código fuente, configura el acceso a GitHub Packages o instala `jarios-parent:3.0.1` y los cuatro helpers indicados en el repositorio local de Maven.

El importador sigue usando el transporte SMTP.

## Catálogos de la PLACSP

Se actualizan los catálogos GC, incluidos los códigos de modificación de contratos y tipos de documento. El importador prioriza `nombre` y usa `name` si falta o está vacío. Así puede cargar los registros de `TaxCategoryID.gc` y `TaxSchemeID.gc`. La prueba de catálogo recorre todos los ficheros incluidos sin imponer un recuento fijo.
