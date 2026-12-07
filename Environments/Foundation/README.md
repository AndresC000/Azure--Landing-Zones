
# Azure Landing Zone | Foundation v1.0.0

## 1. Descripción del proyecto

Azure Landing Zone Foundation es una solución de infraestructura como código (IaC) desarrollada con Terraform para implementar una arquitectura base en Microsoft Azure.

El proyecto utiliza un diseño modular que permite reutilizar componentes, administrar configuraciones entre diferentes suscripciones y mantener un control de versiones mediante Git.

Foundation representa el primer nivel de una arquitectura evolutiva compuesta por tres versiones:

| Versión |   Nivel   |         Estado          |
|---------|-----------|-------------------------|
| v1.0.0  | Foundation| Desarrollo y validación |
| v2.0.0  | Enterprise| Planeado                |
| v3.0.0  | Advanced  | Planeado                |

**Autor:** Andrés Bernardo Chacón de la Cruz  
**Tecnología principal:** Terraform  
**Plataforma:** Microsoft Azure  
**Repositorio:** [Azure--Landing-Zones](https://github.com/AndresC000/Azure--Landing-Zones)

---

## 2. Objetivos

La implementación de Foundation tiene los siguientes objetivos:

- Automatizar el aprovisionamiento de infraestructura en Azure.
- Implementar una arquitectura modular y reutilizable.
- Centralizar configuraciones mediante variables y outputs.
- Incorporar controles básicos de seguridad y gobernanza.
- Facilitar el despliegue en diferentes suscripciones.
- Administrar versiones mediante Git y tags.
- Permitir la evolución hacia arquitecturas Enterprise y Advanced.
- Facilitar la recuperación de versiones anteriores del código.

---

## 3. Arquitectura modular

Foundation está integrada por ocho módulos Terraform.

|    Módulo    |                   Responsabilidad                   |
|--------------|-----------------------------------------------------|
| Naming       | Generación estandarizada de nombres                 |
| Subscription | Administración de Resource Group y Management Group |
| Security     | Key Vault, protección y Microsoft Defender          |
| Identity     | Grupos de Microsoft Entra ID y asignaciones RBAC    |
| Governance   | Definiciones y asignaciones de Azure Policy         |
| Logging      | Log Analytics Workspace                             |
| Monitoring   | Azure Monitor Action Group                          |
| FinOps       | Presupuestos y alertas de consumo                   |

Los módulos se integran desde `Environments/Foundation/main.tf`.

### Estructura del proyecto

```text
Azure--Landing-Zones/
│
├── Modules/
│   ├── Naming/
│   ├── Subscription/
│   ├── Security/
│   ├── Identity/
│   ├── Governance/
│   ├── Logging/
│   ├── Monitoring/
│   └── FinOps/
│
├── Environments/
│   └── Foundation/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── provider.tf
│       ├── .terraform.lock.hcl
│       └── README.md
│
├── .gitignore
└── README.md
```

---

## 4. Versiones y dependencias

La configuración Foundation utiliza las siguientes versiones:

|    Componente    | Versión |
|------------------|---------|
| Terraform        | 1.17.x  |
| AzureRM Provider | 5.16.0  |
| AzureAD Provider | 3.10.0  |

Los proveedores están definidos mediante `required_providers` y sus versiones seleccionadas se registran en `.terraform.lock.hcl`.

Este archivo se mantiene bajo control de versiones para facilitar la reproducibilidad de los despliegues.

---

## 5. Configuración por entorno

Foundation utiliza variables para adaptar su comportamiento a diferentes suscripciones de Azure.

Los módulos opcionales permiten habilitar o deshabilitar determinadas funcionalidades según los permisos y requisitos del entorno.

### Variables de configuración

|         Variable          |                      Descripción                       |
|---------------------------|--------------------------------------------------------|
| `create_management_group` | Controla la creación del Management Group              |
| `enable_identity`         | Controla la implementación de Identity                 |
| `enable_governance`       | Controla la implementación de Governance               |
| `enable_defender`         | Controla la administración de planes Defender Standard |
| `enable_key_vault_lock`   | Controla el bloqueo de eliminación de Key Vault        |
| `enable_purge_protection` | Controla la protección contra purga                    |

### Configuración utilizada en Azure for Students

```hcl
create_management_group = false

enable_identity = false

enable_governance = false

enable_defender = false

enable_key_vault_lock = false

enable_purge_protection = false
```

Esta configuración permite ejecutar un laboratorio reducido sin intentar crear los componentes deshabilitados.

**Nota:** Terraform no detecta automáticamente qué servicios permite una suscripción. Las funcionalidades deben configurarse explícitamente.

---

## 6. Pruebas realizadas

### Entorno de laboratorio

**Suscripción:** Azure for Students  
**Región utilizada:** North Central US  
**Herramienta de despliegue:** Terraform

Se realizaron pruebas de inicialización, validación, planificación, aprovisionamiento y eliminación de infraestructura.

### Recursos desplegados exitosamente

|           Recurso          |    Módulo    |
|----------------------------|--------------|
| Azure Resource Group       | Subscription |
| Azure Key Vault            | Security     |
| Log Analytics Workspace    | Logging      |
| Azure Monitor Action Group | Monitoring   |
| Azure Consumption Budget   | FinOps       |

**Resultado:** cinco recursos desplegados correctamente.

### Incidencias identificadas

Durante las pruebas se encontraron las siguientes restricciones:

1. Permisos insuficientes para consultar Management Groups.
2. Restricciones regionales aplicadas mediante Azure Policy.
3. Proveedores de recursos pendientes de registro.
4. Diferencias en el formato de identificadores de suscripción requerido por determinados recursos.
5. Necesidad de adaptar configuraciones de seguridad para facilitar la limpieza del laboratorio.

Las incidencias se resolvieron mediante ajustes de configuración y registro de proveedores.

---

## 7. Procedimiento de despliegue

### Inicialización

Desde `Environments/Foundation`:

```bash
terraform init
```

### Validación

```bash
terraform validate
```

### Planificación

```bash
terraform plan
```

### Generación de plan

```bash
terraform plan -out=foundation.tfplan
```

### Despliegue

```bash
terraform apply foundation.tfplan
```

**Advertencia:** antes de aplicar, verificar la suscripción, permisos, recursos propuestos y posibles costos.

Los archivos `.tfvars`, planes y estados pueden contener información sensible y no deben publicarse.

---

## 8. Limpieza del laboratorio

Para evitar consumos innecesarios, los recursos de laboratorio deben eliminarse al finalizar las pruebas.

### Revisar destrucción

```bash
terraform plan -destroy
```

### Eliminar infraestructura

```bash
terraform destroy
```

### Verificar estado

```bash
terraform state list
```

Adicionalmente, se debe comprobar en Azure Portal:

- Eliminación del Resource Group.
- Eliminación del presupuesto.
- Estado de Key Vault y su eliminación temporal.
- Ausencia de recursos facturables remanentes.

### Resultado de la prueba

Se ejecutó exitosamente el proceso de destrucción de la infraestructura.

El estado de Terraform quedó vacío y se realizaron comprobaciones de limpieza en Azure Portal.

---

## 9. Control de versiones

El proyecto utiliza Git para administrar la evolución de la infraestructura.

### Estrategia de versionamiento

| Versión objetivo | Descripción |
|------------------|-------------|
|      v1.0.0      |  Foundation |
|      v2.0.0      |  Enterprise |
|      v3.0.0      |  Advanced   |
 
### Rama de desarrollo

```text
LZ/Fundation
```

Los cambios se desarrollan y validan en la rama correspondiente antes de integrarse a `main`.

Una vez aprobada una versión, se podrá identificar mediante un tag de Git.

Ejemplo:

```bash
git tag v1.0.0
```

El tag se creará únicamente cuando Foundation cumpla los criterios de liberación establecidos.

### Rollback

Git permite recuperar versiones anteriores del código Terraform.

Sin embargo, recuperar una versión del código no revierte automáticamente la infraestructura desplegada.

Cualquier reversión debe evaluarse mediante `terraform plan` y considerar el estado de Terraform, las dependencias y los recursos existentes.

---

## 10. Validaciones pendientes

Aunque el laboratorio reducido se desplegó correctamente, Foundation todavía requiere validación completa en el entorno empresarial.

### Pendientes

- [x] Integración de ocho módulos.
- [x] Inicialización de Terraform.
- [x] Validación de configuración.
- [x] Despliegue reducido en Azure for Students.
- [x] Destrucción de recursos de laboratorio.
- [x] Sincronización de código mediante Git.
- [ ] Validación de Management Groups.
- [ ] Validación de Identity y asignaciones RBAC.
- [ ] Validación de Governance y Azure Policy.
- [ ] Validación de configuraciones empresariales de Security.
- [ ] Despliegue completo en laboratorio empresarial.
- [ ] Aprobación y publicación de Foundation v1.0.0.

---

## 11. Consideraciones de seguridad y costos

- No almacenar credenciales en archivos versionados.
- Mantener los archivos de estado protegidos.
- Utilizar estados independientes por entorno.
- Revisar las asignaciones RBAC antes de aplicarlas.
- Evitar habilitar servicios de pago innecesarios durante las pruebas.
- Recordar que Azure Budget genera alertas, pero no detiene automáticamente el consumo.
- Verificar la eliminación de recursos después de cada laboratorio.

---

## 12. Próximas etapas

Una vez completada la validación empresarial de Foundation, el proyecto continuará con:

### Enterprise v2.0.0

Ampliación de las capacidades de infraestructura, seguridad y gobernanza mediante módulos reutilizables.

### Advanced v3.0.0

Evolución de la arquitectura hacia capacidades avanzadas, de acuerdo con los requisitos establecidos para este nivel.

El objetivo es conservar una arquitectura modular y versionada, evitando duplicaciones innecesarias de código.

---

## Estado del proyecto

**Foundation v1.0.0: laboratorio reducido validado.**

La infraestructura fue desplegada y eliminada correctamente en Azure for Students.

La validación empresarial completa y la publicación de la versión definitiva permanecen pendientes.