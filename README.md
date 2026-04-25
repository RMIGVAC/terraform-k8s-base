# Multi-Cloud Kubernetes Infrastructure (IaaS Layer)

Este repositorio contiene la implementación de **Infrastructure as Code (IaC)** mediante Terraform para el despliegue automatizado de la infraestructura base de un clúster de Kubernetes. El diseño permite aprovisionar recursos de cómputo y red en entornos altamente heterogéneos: **AWS, Azure, Google Cloud, OpenStack y VMware vSphere**.

## Arquitectura del Clúster

El despliegue estandariza una topología robusta diseñada para entornos de producción:

* **Control Plane (Masters):** 3 Nodos (Size: Medium)
* **Data Plane (Workers):** 5 Nodos (Size: Large - 4 vCPU, 16GB RAM)

![Arquitectura de Kubernetes](img/cluster_k8s.jpg)

### Decisiones de Diseño (SRE Perspective)

Como ingenieros de fiabilidad (SRE), la arquitectura se ha definido bajo los siguientes pilares:

1.  **Quórum y Tolerancia a Fallos (etcd):** Kubernetes utiliza `etcd` para almacenar el estado del clúster. Para garantizar la consistencia y evitar el escenario de *split-brain*, se requiere un número impar de nodos para el quórum. Con **3 masters**, el sistema mantiene la operatividad incluso ante la pérdida total de uno de ellos.
2.  **Alta Disponibilidad (HA):** La redundancia del plano de control asegura que las operaciones de la API de Kubernetes nunca se interrumpan, permitiendo mantenimientos rotativos sin downtime.
3.  **Escalabilidad y Reparto de Carga:** Disponer de **5 workers** permite una distribución de carga eficiente. Esta escala facilita estrategias de despliegue avanzadas (Canary, Blue/Green) y proporciona suficiente capacidad para absorber picos de tráfico inesperados.
4.  **Agnosticismo de Nube:** El código abstrae las complejidades de cada proveedor, permitiendo que la "unidad de cómputo" sea tratada de igual forma en una nube pública que en un centro de datos on-premise.

---

## Infrastructure as Code (IaC) y Operaciones

La adopción de IaC en este proyecto no es solo una elección técnica, sino una decisión operativa estratégica:

* **Automatización de Pipelines:** Al estar definido en código, la infraestructura se integra naturalmente en pipelines de CI/CD, permitiendo que la creación del clúster sea un paso más en el ciclo de vida del software.
* **Gestión Heterogénea Unificada:** Resolvemos el problema de operar nubes diversas mediante una única codebase. Terraform actúa como el "traductor" universal para AWS, Azure, GCP, OpenStack y VMware.
* **Documentación y Auditoría:** El estado de la infraestructura está documentado en el código y versionado en Git. Esto elimina el "conocimiento tribal" y permite saber exactamente quién, cuándo y por qué se cambió un recurso.
* **Recuperación ante Desastres:** La capacidad de recrear un entorno completo (3 masters + 5 workers + redes) en minutos reduce drásticamente el MTTR (*Mean Time To Recovery*).

---

## Estructura del Repositorio

Este repositorio es la implementación de un despliegue automatizado de la infraestructura virtual de un cluster de Kubernetes. La innovación es que de forma centralizada permite escoger la tecnología de virtualización subyacente entre las principales tecnología de Cloud Pública/Privada del sector de TI. Para ello emplea el lenguaje Terraform, altamente versátil y muy extendido dentro de la comunidad.

![Implementación del despliegue de Kubernetes](img/IaC_for_PublicPrivateCloud.jpg)

```text
.
├── main.tf                 # Orquestador principal (Switch de nubes)
├── variables.tf            # Definiciones de escala (3+5) y tipos de instancia
├── outputs.tf              # IPs para inventarios de Ansible
└── modules/
    ├── azure/              # Lógica de VMs D2s/D4s y NSG en Azure
    ├── gcp/                # Lógica de instancias e2 y Firewall tags en GCP
    ├── aws/                # Recursos EC2 y Security Groups
    ├── openstack/          # Instancias v2 y Security Groups
    └── vsphere/            # Provisión de VMs sobre plantillas vCenter

## Guía de Uso

1.  **Configurar credenciales:** Asegúrate de tener exportadas las variables de entorno del proveedor (ej. `ARM_CLIENT_ID` para Azure o `GOOGLE_CREDENTIALS` para GCP).
2.  **Inicializar:**
    ```bash
    terraform init
    ```
3.  **Desplegar:**
    ```bash
    # Ejemplo para desplegar en Azure
    terraform apply -var="target_cloud=azure" -var="image_id=[ID_DE_IMAGEN]"
    ```


