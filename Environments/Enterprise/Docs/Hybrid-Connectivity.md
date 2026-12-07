# Hybrid Connectivity Design | Enterprise v2.0.0

## 1. Arquitectura seleccionada

Se propone una arquitectura de conectividad híbrida basada en
Site-to-Site VPN (S2S), utilizando Azure VPN Gateway como punto
de conexión entre la infraestructura On-Premises y Microsoft Azure.

La solución se integrará con la arquitectura Hub-Spoke
definida para la Landing Zone Enterprise v2.0.0.

## 2. Componentes de arquitectura

|      Componente     |               Función              |
|---------------------|------------------------------------|
| On-Premises Network | Red corporativa local              |
| Customer VPN Device | Dispositivo VPN de la organización |
| Azure VPN Gateway   | Terminación del túnel IPsec/IKE    |
| Hub VNet            | Red central de conectividad        |
| Spoke VNet          | Red de aplicaciones                |
| VNet Peering        | Conectividad entre Hub y Spoke     |

## 3. Direccionamiento IP de referencia

|   Componente  |       CIDR     |
|---------------|----------------|
| On-Premises   | 192.168.0.0/16 |
| Hub VNet      | 10.0.0.0/16    |
| Spoke VNet    | 10.1.0.0/16    |
| GatewaySubnet | 10.0.255.0/27  |

Los rangos son ilustrativos y deberán validarse antes
de implementar la solución en un entorno empresarial.

## 4. Diseño de conectividad

La comunicación propuesta seguirá este recorrido:

1. El tráfico se origina en la red On-Premises.
2. El dispositivo VPN corporativo establece una conexión IPsec/IKE.
3. El túnel Site-to-Site conecta con Azure VPN Gateway.
4. Azure VPN Gateway recibe el tráfico en la Hub VNet.
5. El tráfico alcanza la Spoke VNet mediante las rutas
   y configuraciones de gateway transit correspondientes.

## 5. Decisión de arquitectura

Se selecciona Site-to-Site VPN como alternativa inicial
para conectar una red corporativa local con Azure.

La decisión considera:

- Conectividad cifrada sobre Internet.
- Integración con la arquitectura Hub-Spoke.
- Menor complejidad inicial frente a alternativas de mayor escala.
- Posibilidad de evaluar ExpressRoute o Virtual WAN
  cuando los requisitos empresariales lo justifiquen.

## 6. Consideraciones técnicas pendientes

- Validar los rangos IP reales.
- Identificar el dispositivo VPN On-Premises.
- Definir el direccionamiento público del dispositivo VPN.
- Seleccionar la SKU de Azure VPN Gateway.
- Definir el uso de BGP o rutas estáticas.
- Configurar gateway transit y use remote gateways.
- Definir parámetros IPsec/IKE.
- Almacenar de forma segura las claves compartidas.
- Evaluar disponibilidad y redundancia.
- Estimar costos del gateway y transferencia de datos.

## 7. Diseño de enrutamiento

La arquitectura utilizará Azure VPN Gateway en la Hub VNet
como punto central de conectividad híbrida.
### Rutas previstas

- On-Premises: 192.168.0.0/16
- Hub VNet: 10.0.0.0/16
- Spoke VNet: 10.1.0.0/16

El tráfico entre On-Premises y Azure utilizará
el túnel Site-to-Site VPN.

La conectividad hacia Spoke requerirá Gateway Transit
y propagación de rutas correctamente configurados.

Se evaluará BGP o enrutamiento estático según
las capacidades del dispositivo VPN corporativo.

## 8. Diseño de seguridad

La conectividad híbrida contemplará:

- Cifrado IPsec/IKE para el túnel VPN.
- Autenticación mediante clave compartida protegida.
- Restricción del tráfico a redes autorizadas.
- Control de acceso mediante NSG cuando corresponda.
- Monitoreo del estado de la conexión VPN.
- Protección de credenciales y secretos.

Las claves de autenticación no deberán almacenarse
directamente en el código Terraform.

## 9. Validación futura

Antes de implementar la conexión será necesario:

1. Confirmar los rangos IP reales.
2. Verificar la compatibilidad del dispositivo VPN local.
3. Seleccionar la SKU de Azure VPN Gateway.
4. Configurar GatewaySubnet.
5. Configurar la conexión Site-to-Site.
6. Configurar Gateway Transit.
7. Verificar las rutas entre On-Premises y Spoke.
8. Probar conectividad y controles de seguridad

## 10. Estado

**Diseño de referencia en desarrollo.**

La solución no está desplegada.

Su implementación dependerá de los requisitos
y recursos autorizados para el entorno empresarial.