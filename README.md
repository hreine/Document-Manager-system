# DMS - Sistema de Gestión de Entregas y Documentos

Un sistema de escritorio robusto para la gestión de documentos, pedidos, envíos e informes, desarrollado en Delphi.

## Introducción

**DMS (Delivery/Document Manager System)** es una aplicación cliente-servidor diseñada para optimizar los procesos logísticos y de gestión documental. Construida en 2016 utilizando Delphi, la aplicación ofrece una solución completa para el seguimiento de pedidos, la asociación de documentos, la generación de informes y la gestión de envíos.

## Tecnologías Utilizadas

*   **Lenguaje de Programación:** Delphi (Object Pascal)
*   **Base de Datos:** PostgreSQL
*   **Framework de Acceso a Datos:** FireDAC
*   **Framework de UI:** VCL (Visual Component Library)
*   **Componentes Adicionales:**
    *   DevExpress VCL Components (para una interfaz de usuario enriquecida)
    *   Ribbon UI
*   **Informes:**
    *   Rave Reports
    *   FastReport

## Características Principales

*   **Gestión de Órdenes:** Carga y procesamiento de órdenes de servicio.
*   **Asociación de Documentos:** Vinculación de documentos relevantes a cada orden o envío.
*   **Impresión y Reportes:** Generación de etiquetas, tapas e informes detallados.
*   **Gestión de Remisiones y Manifiestos:** Creación y recepción de remisiones, y generación de manifiestos de carga.
*   **Consulta de Guías:** Seguimiento y consulta del estado de las guías de envío.
*   **Administración de Maestros:** Gestión de usuarios, ciudades, oficinas y privilegios de acceso.

## Prerrequisitos

Para compilar y ejecutar este proyecto, necesitarás:

*   **IDE de Delphi:** Una versión de Embarcadero RAD Studio (probablemente de la serie XE) que sea compatible con los componentes del proyecto.
*   **Componentes de Terceros:** Instalar las versiones correspondientes de los componentes de DevExpress VCL.
*   **Base de Datos:** Una instancia de PostgreSQL en funcionamiento.

## Instalación y Configuración

1.  **Clonar el Repositorio:**
    ```bash
    git clone https://github.com/tu-usuario/dms-project.git
    ```
2.  **Configurar la Base de Datos:**
    *   Crea un archivo `dms.ini` en el directorio del ejecutable.
    *   Configura los parámetros de conexión a tu base de datos PostgreSQL en el archivo `dms.ini`:
        ```ini
        [ZDB]
        HostName=tu_servidor_postgres
        Database=simes
        User=tu_usuario_codificado_en_base64
        Password=tu_contraseña_codificada_en_base64

        [GENERAL]
        RaveFiles=ruta_a_tus_reportes_rave
        ```
    *   **Nota:** El usuario y la contraseña en el archivo `dms.ini` deben estar codificados en Base64.

3.  **Compilar el Proyecto:**
    *   Abre el proyecto `DMS.dpr` en el IDE de Delphi.
    *   Compila y ejecuta la aplicación desde el IDE.

## Estructura del Proyecto

*   `DMS/`: Contiene el código fuente principal de la aplicación de escritorio.
    *   `view/`: Formularios y la interfaz de usuario.
    *   `model/`: Módulos de datos y lógica de negocio.
    *   `utilidades/`: Funciones y clases de ayuda.
    *   `reports/`: Archivos de informes de FastReport.
*   `docuprintdll/`: Código fuente de una librería DLL auxiliar, probablemente para funciones de impresión.
*   `rave/`: Archivos de informes de Rave Reports.

## Licencia

Este proyecto está bajo la Licencia MIT. Consulta el archivo `LICENSE` para más detalles.


## Enlaces de Videos de su funcionamiento

https://youtu.be/t8eIc9wjXcg
https://youtu.be/gdFTfAXycXM
https://youtu.be/N-R_H_yuDIU
https://youtu.be/M6of8gN-xKE
https://youtu.be/HmFam_de_RM
https://youtu.be/B3CbBjlUj0E
https://youtu.be/eb3EWie5sYU
https://youtu.be/CBVxo_tmAVo
