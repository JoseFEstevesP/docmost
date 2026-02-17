# Docmost - Documentación de Instalación y Uso

## Tabla de Contenidos

1. [Requisitos del Sistema](#requisitos-del-sistema)
2. [Instalación](#instalación)
3. [Configuración](#configuración)
4. [Uso Básico](#uso-básico)
5. [Gestión de Usuarios](#gestión-de-usuarios)
6. [Configuración de Espacios](#configuración-de-espacios)
7. [Resolución de Problemas](#resolución-de-problemas)

---

## Requisitos del Sistema

### Hardware Mínimo

| Recurso | Mínimo   | Recomendado |
| ------- | -------- | ----------- |
| CPU     | 1 núcleo | 2+ núcleos  |
| RAM     | 1 GB     | 2+ GB       |
| Disco   | 5 GB     | 20+ GB      |

### Software Requerido

- **Docker** versión 20.10+
- **Docker Compose** versión 2.0+
- Navegador web moderno (Chrome, Firefox, Edge)

### Puertos Requeridos

| Puerto | Servicio         |
| ------ | ---------------- |
| 80     | HTTP (Nginx)     |
| 443    | HTTPS (opcional) |

---

## Instalación

### 1. Preparar el Entorno

```bash
# Crear directorio de instalación
mkdir -p ~/docmost && cd ~/docmost

# Descargar archivos de configuración
# (o copiar desde .env.example y docker compose.yml)
```

### 2. Configurar Variables de Entorno

```bash
# Copiar el archivo de ejemplo
cp .env.example .env

# Editar con tus valores
nano .env
```

### 3. Iniciar los Contenedores

```bash
docker compose up -d
```

### 4. Verificar que todo funcione

```bash
# Ver estado de contenedores
docker compose ps

# Ver logs de la aplicación
docker logs docmost_app --tail 50
```

### 5. Acceder a Docmost

Abre tu navegador en: **http://localhost**

---

## Configuración

### Configuración de Correo (SMTP)

El correo es **necesario** para invitar usuarios al sistema.

#### Gmail

1. Ve a https://myaccount.google.com/security
2. Activa "Verificación en 2 pasos"
3. Ve a https://myaccount.google.com/apppasswords
4. Genera una contraseña de aplicación
5. Configura en `.env`:

```env
MAIL_DRIVER=smtp
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=tu_correo@gmail.com
SMTP_PASSWORD=xxxx xxxx xxxx xxxx
SMTP_SECURE=false
MAIL_FROM_ADDRESS=tu_correo@gmail.com
MAIL_FROM_NAME=Docmost
```

#### Otros servicios SMTP

Simplemente cambia los valores según tu proveedor:

```env
MAIL_DRIVER=smtp
SMTP_HOST=smtp.tu-servidor.com
SMTP_PORT=587
SMTP_USERNAME=tu_usuario
SMTP_PASSWORD=tu_contraseña
SMTP_SECURE=false
```

### Configuración de Almacenamiento

Por defecto usa almacenamiento local. Para S3:

```env
STORAGE_DRIVER=s3
AWS_S3_ACCESS_KEY_ID=tu_access_key
AWS_S3_SECRET_ACCESS_KEY=tu_secret_key
AWS_S3_REGION=us-east-1
AWS_S3_BUCKET=tu_bucket
```

---

## Uso Básico

### Primer Inicio

1. Accede a **http://localhost**
2. Completa los datos del workspace:
   - Nombre del workspace
   - Nombre completo del admin
   - Correo del admin
   - Contraseña
3. ¡Listo! Ya puedes usar Docmost

### Interfaz Principal

```
┌─────────────────────────────────────────────────────────────┐
│  Docmost                    [Busqueda] [Usuario] [Ajustes] │
├──────────────┬──────────────────────────────────────────────┤
│              │                                              │
│  Espacios    │  Contenido del espacio                      │
│  ─────────   │                                              │
│  □ General   │  [+] Nueva página                           │
│  □ Proyectos │                                              │
│  □ Document. │  ┌────────────────────────────────────┐     │
│              │  │ Titulo de la pagina                │     │
│  Recientes   │  │ Contenido...                       │     │
│  ─────────   │  │                                    │     │
│  > Pagina 1  │  └────────────────────────────────────┘     │
│  > Pagina 2  │                                              │
│              │                                              │
└──────────────┴──────────────────────────────────────────────┘
```

---

## Gestión de Usuarios

### Invitar Usuarios

**Nota:** Requiere SMTP configurado.

1. Ve a **Settings > Members**
2. Clic en **Invite User**
3. Ingresa el correo del nuevo usuario
4. Clic en **Send Invite**
5. El usuario recibirá un correo para registrarse

### Roles de Usuario

| Rol    | Permisos                      |
| ------ | ----------------------------- |
| Owner  | Control total del workspace   |
| Admin  | Gestionar usuarios y espacios |
| Member | Crear y editar contenido      |
| Guest  | Solo ver contenido compartido |

---

## Configuración de Espacios

### Crear un Espacio

1. En la barra lateral, clic en **+** junto a Espacios
2. Ingresa el nombre del espacio
3. (Opcional) Agrega una descripción
4. Clic en **Create**

### Permisos del Espacio

Cada espacio puede tener permisos independientes:

- **Público**: Cualquier miembro del workspace puede ver
- **Privado**: Solo miembros específicos pueden acceder

### Estructura de Contenido

```
Espacio
├── Carpeta 1
│   ├── Página 1
│   └── Página 2
├── Carpeta 2
│   └── Página 3
└── Página principal
```

---

## Resolución de Problemas

### Error 502 Bad Gateway

```bash
# Verificar que los contenedores estén corriendo
docker ps | grep docmost

# Ver logs de la aplicación
docker logs docmost_app

# Reiniciar servicios
docker compose restart
```

### No puedo enviar invitaciones

1. Verificar SMTP configurado:

```bash
docker exec docmost_app env | grep SMTP
```

2. Ver logs de correo:

```bash
docker logs docmost_app | grep -i mail
```

### La base de datos no conecta

```bash
# Verificar estado de PostgreSQL
docker logs docmost_db

# Verificar credenciales en .env
```

### Contraseña de aplicación Gmail no funciona

1. Verifica que tengas verificación en 2 pasos activa
2. Genera una nueva contraseña en apppasswords
3. La contraseña tiene 16 caracteres con espacios

### Comandos Útiles

```bash
# Ver todos los contenedores
docker compose ps

# Ver logs en tiempo real
docker compose logs -f

# Reiniciar un servicio específico
docker compose restart docmost_app

# Detener todo
docker compose down

# Eliminar volúmenes (cuidado: borra datos)
docker compose down -v
```

---

## Variables de Entorno Completas

Consulta el archivo `.env.example` para todas las variables disponibles.

---

## Seguridad Recomendada

1. ✅ Cambia la contraseña por defecto
2. ✅ Usa HTTPS en producción
3. ✅ Configura backups automáticos
4. ✅ Desactiva telemetría: `DISABLE_TELEMETRY=true`
5. ✅ Usa contraseñas fuertes para PostgreSQL

---

## Backup y Restauración

### Respaldar Base de Datos

```bash
docker exec docmost_db pg_dump -U docmost docmost > backup_$(date +%Y%m%d).sql
```

### Restaurar Base de Datos

```bash
docker exec -i docmost_db psql -U docmost docmost < backup_20240101.sql
```

---

## Actualización

```bash
# Descargar nueva versión
docker compose pull

# Recrear contenedores
docker compose up -d

# Verificar
docker compose ps
```

---

## Contacto y Soporte

- Documentación oficial: https://docmost.com/docs
- GitHub: https://github.com/docmost/docmost
- Issues: https://github.com/docmost/docmost/issues
