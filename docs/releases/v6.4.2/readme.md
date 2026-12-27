# import-from-gc 6.4.2

## Cambios desde 6.4.1

| Componente | Versión anterior | Versión nueva |
|---|---|---|
| jarios-parent | 3.0.1 | 3.1.0 |
| email-helper | 6.6.1 | 6.6.2 |
| encrypt-helper | 7.2.1 | 7.2.2 |
| properties-helper | 6.2.1 | 6.2.2 |
| version-helper | 6.3.1 | 6.3.2 |
| Google Java Format | 1.36.1 | 2.0.0 |

Spotless 3.12.0 hereda el nuevo formateador del parent. Se han reformateado 2 archivos Java sin cambios previstos en la lógica de importación.

En GitHub Actions, `actions/setup-java` pasa de v5.7.0 a v6.3.0 y `actions/upload-artifact` de v7.0.1 a v7.0.2.

## Despliegue

Se mantiene Java 21. Esta actualización no requiere cambios de esquema ni de configuración. Sustituye el ejecutable anterior por `import-from-gc-6.4.2.jar` y comprueba la versión al arrancar. Conserva los catálogos GC y la configuración externa.
