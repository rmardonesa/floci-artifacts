# Infraestructura Viva — Artefactos de configuración (AWS)

Este repositorio contiene los artefactos de configuración del proyecto **Infraestructura Viva**, una propuesta de arquitectura cloud que modela la migración de la infraestructura on-premise de una organización hacia servicios administrados de AWS.

El proyecto cubre las capas fundamentales de una arquitectura en la nube: cómputo, bases de datos relacionales y NoSQL, almacenamiento de objetos, red virtual, mensajería y distribución de contenido.

## Entorno de trabajo

La práctica se desarrolló sobre un emulador local de AWS ([Floci](https://github.com/floci-io/floci-ui)), ejecutado en Docker, lo que permite aprovisionar y probar servicios sin costo ni dependencia de una cuenta cloud. Los servicios se operaron mediante AWS CLI v2 contra el endpoint local, y se utilizó la consola web del emulador para la verificación visual de los recursos con cobertura de interfaz. Las pruebas de SQL se realizaron en SQLiteOnline.

Las credenciales e identificadores de cuenta empleados son valores ficticios propios del entorno de emulación y no corresponden a credenciales reales de AWS.

## Contenido del repositorio

Los archivos están organizados por servicio. Cada carpeta contiene los artefactos de configuración utilizados en los comandos de la AWS CLI.

- **Storage** (Almacenamiento de objetos — S3)
  - `lifecycle.json` — política de ciclo de vida de S3 (transición a GLACIER a 30 días y DEEP_ARCHIVE a 90 días)
  - `ventas.txt` — archivo de prueba para el bucket de datos frecuentes

- **SQLite/Structured** (Base de datos relacional)
  - `Tables_Querys.sql` — esquema relacional (tablas `clientes` y `ventas`), datos de prueba y consultas SQL

- **DynamoDB/Not-Structured** (Base de datos NoSQL)
  - `item1.json`, `item2.json`, `item3.json` — ítems de la tabla DynamoDB `acme-productos`
  - `query-cat.json` — valores de expresión para la consulta por índice secundario global

- **Alerts** (Notificación y mensajería — SNS/SQS)
  - `redrive.json` — política de reintentos (dead-letter queue con máximo de 3 intentos) para la cola SQS

- **Hosting** (Alojamiento web y contenidos — S3/CloudFront)
  - `index.html`, `error.html` — contenido del sitio estático alojado en S3
  - `bucket-policy.json` — política de acceso público de solo lectura sobre los objetos del bucket

## Componentes sin artefactos de archivo

Las capas de cómputo y red se implementaron íntegramente con comandos de la AWS CLI:

- **Cómputo (EC2)**: aprovisionamiento de instancias `t3.micro` con AMI de Amazon Linux 2.
- **Red (VPC)**: VPC con subredes pública y privada, internet gateway, grupo de seguridad con reglas de entrada y balanceador de carga de aplicación.
- **Base de datos relacional (RDS)**: configuración de instancia MySQL y grupo de parámetros.

## Recursos de la arquitectura

| Servicio | Recurso |
|----------|---------|
| S3 | `acme-datos-frecuentes`, `acme-archivo-historico`, `acme-sitio-web` |
| DynamoDB | `acme-productos` (con índice `indice-categoria`) |
| RDS | `acme-db-relacional`, `acme-params-mysql` |
| EC2 | 2 instancias `t3.micro` (Amazon Linux 2) |
| VPC | `10.0.0.0/16` con subredes `10.0.1.0/24` y `10.0.2.0/24` |
| SNS | `acme-alertas-incidentes` |
| SQS | `acme-cola-soporte`, `acme-dlq` |
| CloudFront | distribución con origen en `acme-sitio-web` |

## Cómo reproducir el entorno

1. Clonar el proyecto de emulación local de AWS: `https://github.com/floci-io/floci-ui`
2. Levantar el stack con Docker: `docker compose up -d` (emulador en `http://localhost:4566`, consola web en `http://localhost:4500`).
3. Configurar la AWS CLI apuntando al emulador:
   ```
   $env:AWS_ENDPOINT_URL="http://localhost:4566"
   $env:AWS_ACCESS_KEY_ID="test"
   $env:AWS_SECRET_ACCESS_KEY="test"
   $env:AWS_DEFAULT_REGION="us-east-1"
   ```
4. Ejecutar los comandos de cada servicio utilizando los artefactos de configuración de este repositorio.

## Nota sobre el entorno emulado

El emulador reproduce las API de AWS con alta fidelidad, pero algunas operaciones que requieren levantar contenedores reales o que aún no están implementadas se documentan como diseño verificable (por ejemplo, el aprovisionamiento del motor RDS con contenedor, los snapshots de RDS, o la ejecución sostenida de instancias EC2). En esos casos la evidencia corresponde al registro de la configuración en el emulador.
