import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const PortfolioApp());

String _portfolioVoice(String text) {
  return text
      .replaceAll('Participaste', 'Participé')
      .replaceAll('participaste', 'participé')
      .replaceAll('Trabajaste', 'Trabajé')
      .replaceAll('trabajaste', 'trabajé')
      .replaceAll('Trabajas', 'Trabajo')
      .replaceAll('trabajas', 'trabajo')
      .replaceAll('Llevabas', 'Llevé')
      .replaceAll('llevabas', 'llevé')
      .replaceAll('tocaste', 'toqué')
      .replaceAll('Tocaste', 'Toqué')
      .replaceAll('Gestionabas', 'Gestioné')
      .replaceAll('gestionabas', 'gestioné')
      .replaceAll('Transformaste', 'Transformé')
      .replaceAll('transformaste', 'transformé')
      .replaceAll('Colaboraste', 'Colaboré')
      .replaceAll('colaboraste', 'colaboré')
      .replaceAll('Implementaste', 'Implementé')
      .replaceAll('implementaste', 'implementé')
      .replaceAll('Mantuviste', 'Mantuve')
      .replaceAll('mantuviste', 'mantuve')
      .replaceAll('Optimizaste', 'Optimicé')
      .replaceAll('optimizaste', 'optimicé')
      .replaceAll('formaste parte', 'formé parte')
      .replaceAll('Asumiste', 'Asumí')
      .replaceAll('asumiste', 'asumí')
      .replaceAll('tu perfil', 'mi perfil');
}

String _tr(bool isEnglish, String es, String en) => isEnglish ? en : es;

String _enText(String text) {
  const map = <String, String>{
    'Quién soy': 'Who I am',
    'Soy un perfil técnico con experiencia real en software empresarial, apps multiplataforma, integración con dispositivos, automatización y sistemas de datos.':
        'I am a technical profile with real experience in enterprise software, cross-platform apps, device integration, automation and data systems.',
    'Cómo me gusta trabajar': 'How I like to work',
    'Busco claridad, criterio y capacidad de bajar problemas complejos a soluciones entendibles. Quiero que este portfolio suene a trabajo técnico serio, no a plantilla.':
        'I aim for clarity, judgment and the ability to turn complex problems into understandable solutions. I want this portfolio to feel like serious technical work, not a template.',
    'Cómo puede crecer': 'How it can grow',
    'La estructura ya está preparada para sumar más casos, una versión en inglés, capturas reales, enlaces y cualquier proyecto personal con el mismo formato.':
        'The structure is already prepared to add more case studies, a full English version, real screenshots, links and any personal project with the same format.',
    'Java y comunicaciones': 'Java and communications',
    'Mi núcleo técnico está aquí: diseño de APIs, lógica de negocio, seguridad, integraciones, persistencia, mensajería y servicios robustos con Java y Spring.':
        'My technical core is here: API design, business logic, security, integrations, persistence, messaging and robust services with Java and Spring.',
    'Spring en profundidad': 'Spring in depth',
    'Trabajo especialmente cómodo con Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security y JPA para construir backends fiables y bien estructurados.':
        'I am especially comfortable with Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security and JPA to build reliable and well-structured backends.',
    'Frontend y apps': 'Frontend and apps',
    'Desarrollo con Flutter y Angular, pensando en interfaz, flujo, conexión con backend y experiencia operativa.':
        'I build with Flutter and Angular, focusing on interface, flow, backend connection and operational experience.',
    'IoT, datos y operación': 'IoT, data and operations',
    'Trabajo con sensores, edge, ingesta, automatización, telemetría y modelado de almacenamiento para operación real.':
        'I work with sensors, edge, ingestion, automation, telemetry and storage modeling for real operations.',
    'Estos son algunos de los proyectos que mejor explican cómo trabajo.':
        'These are some of the projects that best explain how I work.',
    'Ya he convertido mi experiencia en casos de estudio con narrativa técnica y arquitectura visual, desde producto conectado e industrial hasta sistemas críticos y arquitectura enterprise.':
        'I have already turned my experience into case studies with technical storytelling and visual architecture, from connected and industrial products to critical systems and enterprise architecture.',
    'Siguiente capa': 'Next layer',
    'Ahora esta base ya parece un portfolio real. Solo falta seguir afinando métricas, enlaces, capturas, foto y el tono final con el que quiero presentarme.':
        'This already looks like a real portfolio. What remains is refining metrics, links, screenshots, photo and the final tone I want to present myself with.',
    'Listo para seguir puliendo': 'Ready to keep refining',
    'Esquema de arquitectura': 'Architecture overview',
    'Reto': 'Challenge',
    'Mi papel': 'My role',
    'Puntos clave': 'Key points',
    'Integra · Power Platform': 'Integra · Power Platform',
    'Construí soluciones de digitalización de procesos conectadas a datos de negocio y automatización sobre ecosistema Microsoft.':
        'I built process digitalization solutions connected to business data and automation on the Microsoft ecosystem.',
    'Integra · Sensorización on premise': 'Integra · On-premise sensing',
    'Diseñé y trabajé en un proyecto más arquitectónico: sensórica, IA, actuadores, backend Java, datos temporales, visualización y OpenShift.':
        'I designed and worked on a more architectural project: sensing, AI, actuators, Java backend, time-series data, visualization and OpenShift.',
    'ITIX · Flota de cisternas': 'ITIX · Tanker fleet',
    'Desarrollé una plataforma full stack con trazabilidad física, seguridad mediante NFC y QR, eventos de negocio y control de contaminación.':
        'I developed a full stack platform with physical traceability, NFC and QR security, business events and contamination control.',
    'Calypso · Sensores de viento': 'Calypso · Wind sensors',
    'Llevé dos apps Flutter conectadas a hardware: telemetría BLE/LoRa, gráficas, calibración y actualización de dispositivos vía BLE.':
        'I led two Flutter apps connected to hardware: BLE/LoRa telemetry, charts, calibration and BLE device updates.',
    'Abai · Salud pública': 'Abai · Public health',
    'Trabajé en modernización de legado para administración pública: Java 21, Angular-Liferay, Spring Boot y evolución de XML a REST/JSON.':
        'I worked on legacy modernization for public administration: Java 21, Angular-Liferay, Spring Boot and moving from XML to REST/JSON.',
    'Mercadona IT · RRHH corporativo': 'Mercadona IT · Corporate HR',
    'Participé en arquitectura hexagonal, Kafka, despliegues enterprise y colaboración a gran escala en sistemas clave de negocio.':
        'I worked on hexagonal architecture, Kafka, enterprise deployments and large-scale collaboration in key business systems.',
    'Akkodis · Routing ferroviario': 'Akkodis · Railway routing',
    'Me asenté en mensajería JMS, keepalives, debugging experto y calidad extrema sobre una plataforma crítica para ADIF.':
        'I consolidated myself in JMS messaging, keepalives, expert debugging and extreme quality over a critical platform for ADIF.',
    'Arquitectura backend con Java y Spring':
        'Backend architecture with Java and Spring',
    'Perfil': 'Profile',
    'Habilidades': 'Skills',
    'Experiencia': 'Experience',
    'Selección': 'Selection',
    'Proyectos': 'Projects',
    'Flutter para apps móviles y web': 'Flutter for mobile and web apps',
    'IoT, sensórica, OCR y automatización': 'IoT, sensing, OCR and automation',
    'CI/CD, contenedores y entornos enterprise':
        'CI/CD, containers and enterprise environments',
    'Power Platform, IoT, backend y arquitectura de datos':
        'Power Platform, IoT, backend and data architecture',
    '2023 · Zaragoza': '2023 · Zaragoza',
    '2024 · Zaragoza': '2024 · Zaragoza',
    '2024 - 2025 · Zaragoza': '2024 - 2025 · Zaragoza',
    'Administración pública · Aragón': 'Public administration · Aragon',
    '01/04/2025 - 27/11/2025 · Valencia': '01/04/2025 - 27/11/2025 · Valencia',
    '2025 - Actual · Remoto / Madrid': '2025 - Present · Remote / Madrid',
    'En Integra toqué dos mundos distintos: primero digitalización interna sobre ecosistema Microsoft; después un proyecto industrial mucho más profundo con sensorización, automatización y arquitectura de datos desde cero.':
        'At Integra I worked in two different worlds: first internal digitalization on the Microsoft ecosystem; then a much deeper industrial project with sensing, automation and data architecture built from scratch.',
    'Aplicación Power Apps conectada a backend .NET':
        'Power Apps application connected to a .NET backend',
    'Gestión operativa con formularios, datos empresariales y automatización':
        'Operational management with forms, business data and automation',
    'Había que construir una solución útil para negocio integrando formularios, automatización y acceso controlado a datos repartidos entre varias fuentes.':
        'The goal was to build a useful business solution integrating forms, automation and controlled access to data spread across multiple sources.',
    'Participé en una aplicación conectada a backend .NET y flujos de Power Automate, apoyada en SQL Server y SharePoint para digitalizar procesos y unir interfaz, lógica y almacenamiento.':
        'I worked on an application connected to a .NET backend and Power Automate flows, supported by SQL Server and SharePoint to digitalize processes and connect interface, logic and storage.',
    'Power Apps para captura e interfaz':
        'Power Apps for capture and interface',
    'Backend .NET para servicios y validaciones':
        '.NET backend for services and validations',
    'Power Automate para procesos y sincronizaciones':
        'Power Automate for processes and synchronizations',
    'SQL Server y SharePoint como capa de datos':
        'SQL Server and SharePoint as the data layer',
    'Frontend': 'Frontend',
    'Formularios': 'Forms',
    'Interfaz operativa': 'Operational interface',
    'Servicios': 'Services',
    'Validaciones': 'Validations',
    'Lógica de negocio': 'Business logic',
    'Automatización': 'Automation',
    'Flujos': 'Flows',
    'Procesos': 'Processes',
    'Datos': 'Data',
    'Datos empresariales': 'Business data',
    'Sensorización de 25 servidores en entorno on premise':
        'Sensing of 25 servers in an on-premise environment',
    'IoT industrial con sensórica, automatización y arquitectura de datos':
        'Industrial IoT with sensing, automation and data architecture',
    'El proyecto exigía monitorizar presencia, temperatura, humedad y contexto físico de un parque de servidores, integrando sensores, cámaras con IA, actuadores y automatizaciones sobre infraestructura corporativa.':
        'The project required monitoring presence, temperature, humidity and the physical context of a server estate, integrating sensors, AI cameras, actuators and automations over corporate infrastructure.',
    'Trabajé en una arquitectura completa con captura en IoT Hub, procesamiento con Functions en Java, servicios Spring Boot, visualización Angular, datos en InfluxDB y SQL Server, almacenamiento de imágenes en blobs, alertas por correo y despliegue on premise en OpenShift.':
        'I worked on a complete architecture with capture through IoT Hub, processing with Java Functions, Spring Boot services, Angular visualization, data in InfluxDB and SQL Server, image storage in blobs, email alerts and on-premise deployment in OpenShift.',
    'Diseño de arquitectura de base de datos desde cero':
        'Database architecture design from scratch',
    'Integración de sensores, actuadores y proveedor hardware':
        'Integration of sensors, actuators and hardware provider',
    'Schedulers, automatizaciones, alertas y flujos de operación':
        'Schedulers, automations, alerts and operational flows',
    'Trabajo end-to-end con enfoque de producto técnico':
        'End-to-end work with a technical product mindset',
    'Captura': 'Capture',
    'Sensores de presencia': 'Presence sensors',
    'Cámaras con IA': 'AI cameras',
    'Temperatura y humedad': 'Temperature and humidity',
    'Actuadores': 'Actuators',
    'Ingesta': 'Ingestion',
    'Schedulers': 'Schedulers',
    'Procesamiento': 'Processing',
    'Integraciones': 'Integrations',
    'Correo de eventos': 'Event email',
    'Reglas de umbral': 'Threshold rules',
    'Operación': 'Operations',
    'Plataforma de gestión de flotas de camiones cisterna':
        'Tanker truck fleet management platform',
    'Registro de vertidos, control de entradas y salidas, trazabilidad de mangueras y seguridad con NFC y QR':
        'Discharge tracking, entry and exit control, hose traceability and security with NFC and QR',
    'Había que construir desde cero una solución capaz de registrar todo lo que entraba y salía de instalaciones y camiones, securizar operativas de campo con QR y NFC, y mantener trazabilidad de mangueras, limpiezas, cambios y usos para reducir riesgos de contaminación.':
        'The system had to be built from scratch to register everything entering and leaving facilities and trucks, secure field operations with QR and NFC, and keep traceability of hoses, cleanings, replacements and uses to reduce contamination risk.',
    'Participé en una aplicación full stack con Flutter y backend en Java/Spring Boot, apoyada en mensajería, procesos batch, seguridad robusta y despliegue sobre infraestructura containerizada. La plataforma combinaba operación en campo, validación de accesos, eventos de negocio y persistencia híbrida para dar trazabilidad completa al proceso.':
        'I worked on a full stack application with Flutter and a Java/Spring Boot backend, supported by messaging, batch processing, robust security and containerized infrastructure. The platform combined field operations, access validation, business events and hybrid persistence to provide full process traceability.',
    'Aplicación Flutter construida desde cero para operación real':
        'Flutter application built from scratch for real operations',
    'Seguridad de procesos mediante QR, NFC y Spring Security':
        'Process security through QR, NFC and Spring Security',
    'Registro detallado de instalaciones, camiones y mangueras':
        'Detailed tracking of facilities, trucks and hoses',
    'Arquitectura orientada a eventos, procesos batch y tareas programadas':
        'Event-driven architecture, batch processes and scheduled tasks',
    'Operación en campo': 'Field operations',
    'Registro de movimientos': 'Movement logging',
    'Seguridad y dominio': 'Security and domain',
    'Trazabilidad de activos': 'Asset traceability',
    'Procesos y eventos': 'Processes and events',
    'Infraestructura y datos': 'Infrastructure and data',
    'Dominios y puertos': 'Domains and ports',
    'Flutter, BLE, LoRa y software conectado a hardware':
        'Flutter, BLE, LoRa and software connected to hardware',
    'En este contexto trabajé sobre producto conectado real: dos aplicaciones Flutter para sensores de viento, recepción de telemetría BLE y LoRa, visualización de datos, calibración, grabación de sesiones y actualización de versiones de dispositivo vía Bluetooth.':
        'In this context I worked on real connected product: two Flutter applications for wind sensors, BLE and LoRa telemetry reception, data visualization, calibration, session recording and device version updates via Bluetooth.',
    'Apps Flutter para sensores de viento y dispositivos conectados':
        'Flutter apps for wind sensors and connected devices',
    'Lectura BLE, datos retransmitidos por LoRa, gráficas, calibración y conexión con otros dispositivos':
        'BLE reading, LoRa-relayed data, charts, calibration and connection with other devices',
    'El reto era construir y mantener dos aplicaciones móviles conectadas a hardware real, capaces de recibir datos BLE de sensores de viento, trabajar con dispositivos retransmitidos por LoRa, mostrar gráficas, grabar datos, calibrar equipos y facilitar integración con otros dispositivos como gafas Ranger o miras de armas.':
        'The challenge was to build and maintain two mobile applications connected to real hardware, capable of receiving BLE data from wind sensors, working with LoRa-relayed devices, showing charts, recording data, calibrating equipment and integrating with other devices such as Ranger glasses or weapon sights.',
    'Llevé dos apps en Flutter. Una orientada a operación y lectura de datos, donde gestionaba recepción BLE y datos retransmitidos, visualización de telemetría, calibración y grabación. Otra centrada en configuración, consultando desde Odoo las últimas versiones disponibles de los dispositivos y permitiendo su actualización vía BLE.':
        'I led two Flutter apps. One focused on operation and data reading, where I handled BLE reception and relayed data, telemetry visualization, calibration and recording. The other focused on configuration, querying Odoo for the latest device versions and allowing BLE updates.',
    'Mantenimiento y evolución de dos aplicaciones Flutter':
        'Maintenance and evolution of two Flutter applications',
    'Integración BLE con sensores y dispositivos externos':
        'BLE integration with sensors and external devices',
    'Soporte a datos normales y datos LoRa retransmitidos':
        'Support for normal data and LoRa-relayed data',
    'Actualización de dispositivos vía BLE a partir de versiones obtenidas desde Odoo':
        'Device update via BLE using versions retrieved from Odoo',
    'Dispositivos': 'Devices',
    'Sensores de viento': 'Wind sensors',
    'LoRa retransmitido': 'Relayed LoRa',
    'Gafas Ranger': 'Ranger glasses',
    'Miras': 'Scopes',
    'Telemetría': 'Telemetry',
    'App de operación': 'Operations app',
    'Lectura de datos': 'Data reading',
    'Gráficas': 'Charts',
    'Grabación': 'Recording',
    'Calibración': 'Calibration',
    'App de configuración': 'Configuration app',
    'Consulta a Odoo': 'Query to Odoo',
    'Versiones': 'Versions',
    'Actualización BLE': 'BLE update',
    'Actualización OTA': 'OTA update',
    'Backoffice y producto': 'Backoffice and product',
    'Gestión de versiones': 'Version management',
    'Soporte a producto conectado': 'Connected product support',
    'Modernización de legado, backend público y soporte web/móvil':
        'Legacy modernization, public backend and web/mobile support',
    'Flutter, Java, trazabilidad operativa y seguridad de flota':
        'Flutter, Java, operational traceability and fleet security',
    'En Abai trabajé para la administración pública de salud aragonesa sobre una plataforma con bastante peso de legado técnico. El trabajo mezclaba automatización de procesos, mantenimiento de plataforma web y backend, evolución tecnológica y adaptación entre protocolos antiguos y APIs más modernas.':
        'At Abai I worked for the Aragon public health administration on a platform with significant technical legacy. The work mixed process automation, web platform and backend maintenance, technological evolution and adaptation between old protocols and more modern APIs.',
    'Modernización de plataforma de salud pública y migración tecnológica':
        'Public health platform modernization and technology migration',
    'Angular-Liferay, backend Java/Spring Boot, migración a Java 21 y evolución de integraciones':
        'Angular-Liferay, Java/Spring Boot backend, migration to Java 21 and integration evolution',
    'El sistema combinaba frontend web en Angular con Liferay, backend Java con librerías antiguas, procesos automatizados y protocolos heredados en XML. El reto no era solo mantenerlo operativo, sino planificar y ejecutar una evolución tecnológica segura para reducir deuda técnica sin romper servicios críticos.':
        'The system combined an Angular web frontend with Liferay, a Java backend with old libraries, automated processes and legacy XML protocols. The challenge was not only to keep it running, but to plan and execute a safe technological evolution to reduce technical debt without breaking critical services.',
    'Participé en la administración funcional y técnica de la plataforma, en el backend Java/Spring Boot y en la estimación de dificultades y procedimientos para migrar aplicaciones desde Java 7 y 8 hacia Java 21. Además, transformé integraciones basadas en XML hacia APIs REST con JSON, trabajé con PostgreSQL, colas internas de procesamiento en Java y JMS para los flujos más críticos, colaboré con despliegues y automatizaciones con Jenkins y entornos sobre WildFly, y también toqué la parte móvil en Android Java e iOS con Swift.':
        'I took part in the functional and technical administration of the platform, in the Java/Spring Boot backend and in estimating difficulties and procedures to migrate applications from Java 7 and 8 to Java 21. I also transformed XML-based integrations into REST APIs with JSON, worked with PostgreSQL, internal Java processing queues and JMS for the most critical flows, collaborated on deployments and automations with Jenkins and WildFly environments, and also touched the mobile side in Android Java and iOS with Swift.',
    'Migración de Java 7/8 a Java 21 con análisis de impacto':
        'Migration from Java 7/8 to Java 21 with impact analysis',
    'Trabajo sobre plataforma web Angular + Liferay':
        'Work on Angular + Liferay web platform',
    'Refactor de protocolos XML hacia JSON y API REST':
        'Refactor from XML protocols to JSON and REST API',
    'Procesamiento interno con colas Java, JMS, Jenkins y soporte móvil nativo':
        'Internal processing with Java queues, JMS, Jenkins and native mobile support',
    'Canales': 'Channels',
    'Web Angular': 'Angular web',
    'Procesos automatizados': 'Automated processes',
    'Backend público': 'Public backend',
    'Colas internas Java': 'Internal Java queues',
    'JMS crítico': 'Critical JMS',
    'Modernización': 'Modernization',
    'Migración Java 7/8 -> 21': 'Java 7/8 -> 21 migration',
    'Estimación de impacto': 'Impact estimation',
    'Procedimientos': 'Procedures',
    'Refactor técnico': 'Technical refactor',
    'XML legado': 'Legacy XML',
    'Compatibilidad': 'Compatibility',
    'Java backend, arquitectura hexagonal y ecosistema CI/CD enterprise':
        'Java backend, hexagonal architecture and enterprise CI/CD ecosystem',
    'Este bloque refuerza la parte más enterprise de mi perfil. Participé en el mantenimiento y evolución de sistemas corporativos de RRHH con arquitectura hexagonal, eventos de negocio, Kafka, despliegues automatizados y trabajo coordinado con múltiples equipos internos en un entorno de gran escala.':
        'This block reinforces the most enterprise side of my profile. I worked on the maintenance and evolution of corporate HR systems with hexagonal architecture, business events, Kafka, automated deployments and coordinated work with multiple internal teams in a large-scale environment.',
    'Evolución de arquitectura backend para RRHH corporativo':
        'Backend architecture evolution for corporate HR',
    'Hexagonal architecture, Kafka, CI/CD, cloud y operación sobre múltiples entornos':
        'Hexagonal architecture, Kafka, CI/CD, cloud and operation across multiple environments',
    'Había que evolucionar una arquitectura que soportaba procesos críticos de Recursos Humanos, como evaluación del desempeño, nóminas de Portugal y otros sistemas corporativos, garantizando calidad, coherencia, escalabilidad e integridad de datos dentro de un ecosistema muy amplio y con muchos equipos implicados.':
        'The architecture had to evolve while supporting critical Human Resources processes such as performance evaluation, Portugal payroll and other corporate systems, ensuring quality, consistency, scalability and data integrity within a very broad ecosystem involving many teams.',
    'Trabajé como desarrollador backend Java participando en módulos de dominio, adaptadores, casos de uso y eventos de negocio bajo principios de TDD y Clean Architecture. Implementé y mantuve tópicos Kafka para sincronización entre aplicaciones, trabajé con bases de datos relacionales y MongoDB, y formé parte del ciclo completo de calidad y entrega usando CloudBees, Spinnaker, GitHub Enterprise, SonarQube, Kubernetes y OpenShift.':
        'I worked as a Java backend developer on domain modules, adapters, use cases and business events under TDD and Clean Architecture principles. I implemented and maintained Kafka topics for synchronization across applications, worked with relational databases and MongoDB, and took part in the full quality and delivery cycle using CloudBees, Spinnaker, GitHub Enterprise, SonarQube, Kubernetes and OpenShift.',
    'Desarrollo sobre arquitectura hexagonal y framework interno corporativo':
        'Development on hexagonal architecture and internal corporate framework',
    'Kafka para replicación y sincronización de datos de negocio':
        'Kafka for replication and synchronization of business data',
    'Trabajo con Oracle, PostgreSQL, SQL Server, MongoDB y buckets':
        'Work with Oracle, PostgreSQL, SQL Server, MongoDB and buckets',
    'CI/CD enterprise con CloudBees, Spinnaker, SonarQube y despliegues controlados':
        'Enterprise CI/CD with CloudBees, Spinnaker, SonarQube and controlled deployments',
    'Dominio y negocio': 'Domain and business',
    'Casos de uso': 'Use cases',
    'Adaptadores': 'Adapters',
    'Eventos de negocio': 'Business events',
    'RRHH corporativo': 'Corporate HR',
    'Backend y datos': 'Backend and data',
    'Framework interno': 'Internal framework',
    'Oracle/PostgreSQL/SQL Server': 'Oracle/PostgreSQL/SQL Server',
    'Entrega y calidad': 'Delivery and quality',
    'Pipelines como código': 'Pipelines as code',
    'Infraestructura': 'Infrastructure',
    'Sistemas críticos, mensajería JMS y soporte experto sobre routing ferroviario':
        'Critical systems, JMS messaging and expert support on railway routing',
    'Este bloque termina de asentar mi perfil como alguien capaz de entrar en sistemas grandes, críticos y con mucho contexto técnico acumulado. Trabajo sobre una aplicación de enrutamiento ferroviario para ADIF, con alta exigencia de fiabilidad, coordinación diaria con cliente y resolución de incidencias en un ecosistema muy amplio de microservicios y librerías.':
        'This block further establishes my profile as someone able to enter large, critical systems with a lot of accumulated technical context. I work on a railway routing application for ADIF, with high reliability demands, daily client coordination and incident resolution in a very broad ecosystem of microservices and libraries.',
    'Soporte y evolución de plataforma de routing ferroviario':
        'Support and evolution of the railway routing platform',
    'JMS, keepalives, debugging profundo, calidad estricta y coordinación con servicios externos':
        'JMS, keepalives, deep debugging, strict quality and coordination with external services',
    'La aplicación era grande y compleja: 17 microservicios, 72 librerías Java, comunicaciones con múltiples servicios externos, colas JMS, schedulers, concurrencia y una exigencia altísima de estabilidad por tratarse de un sistema ferroviario para ADIF. El trabajo no era solo desarrollar, sino sostener, entender y corregir software crítico con rapidez y precisión.':
        'The application was large and complex: 17 microservices, 72 Java libraries, communications with multiple external services, JMS queues, schedulers, concurrency and extremely high stability demands because it was a railway system for ADIF. The work was not only to develop, but to sustain, understand and fix critical software with speed and precision.',
    'Trabajé en soporte, resolución de bugs y mejora de una plataforma enorme con enfoque muy fuerte en depuración de nivel alto. Optimicé la implementación de keepalives sobre colas JMS, participé en el desarrollo de una plataforma de configuración en Angular, trabajé con arquitectura hexagonal, AMQ, bases de datos relacionales y MariaDB, schedulers, multithreading y flujos de integración, manteniendo además estándares muy exigentes de calidad con 0 code smells y cobertura total en Sonar. También asumí coordinación con servicios externos, reuniones diarias con cliente y traducción de explicaciones funcionales a soluciones de código.':
        'I worked on support, bug fixing and improvement of a huge platform with a very strong focus on high-level debugging. I optimized keepalive implementation over JMS queues, participated in developing an Angular configuration platform, worked with hexagonal architecture, AMQ, relational databases and MariaDB, schedulers, multithreading and integration flows, while maintaining very strict quality standards with 0 code smells and full Sonar coverage. I also handled coordination with external services, daily client meetings and turning functional explanations into code solutions.',
    'Optimización de keepalives en mensajería JMS para mejorar estabilidad':
        'Optimization of keepalives in JMS messaging to improve stability',
    'Soporte y debugging experto sobre 17 micros y 72 librerías Java':
        'Support and expert debugging across 17 microservices and 72 Java libraries',
    'Desarrollo de plataforma de configuración en Angular':
        'Development of a configuration platform in Angular',
    'Exigencia de 0 code smells y cobertura 100% en Sonar':
        'Requirement of 0 code smells and 100% Sonar coverage',
    'Aplicación crítica': 'Critical application',
    '17 microservicios': '17 microservices',
    '72 librerías Java': '72 Java libraries',
    'Routing ferroviario': 'Railway routing',
    'Servicios externos': 'External services',
    'Mensajería y ejecución': 'Messaging and execution',
    'Keepalives': 'Keepalives',
    'Desarrollo y calidad': 'Development and quality',
    'Debugging experto': 'Expert debugging',
    'Operación y coordinación': 'Operations and coordination',
    'BBDD relacionales': 'Relational databases',
    'Cliente diario': 'Daily client contact',
    'Equipos multidisciplinares': 'Multidisciplinary teams',
    'Abai / Salud Arag\u00f3n': 'Abai / Aragon Public Health',
    'Backend .NET': '.NET backend',
    'Arquitectura hexagonal': 'Hexagonal architecture',
    'Cobertura 100% Sonar': '100% Sonar coverage',
    'Aqu\u00ed el foco pasa de la sens\u00f3rica industrial a una plataforma de trazabilidad y control operativo para camiones cisterna. El valor del proyecto estaba en securizar operaciones f\u00edsicas, registrar movimientos reales y evitar contaminaciones mediante seguimiento preciso de activos, mangueras y accesos.':
        'Here the focus shifts from industrial sensing to a platform for traceability and operational control for tanker trucks. The project value was in securing physical operations, logging real movements, and preventing contamination through precise tracking of assets, hoses, and access points.',
  };
  final normalized = _portfolioVoice(text);
  return map[text] ?? map[normalized] ?? text;
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  bool _isEnglish = false;
  bool _isDarkMode = true;
  _VtmSite _activeSite = _VtmSite.portfolio;

  void _toggleLanguage() => setState(() => _isEnglish = !_isEnglish);
  void _toggleTheme() => setState(() => _isDarkMode = !_isDarkMode);
  void _showPortfolio() => setState(() => _activeSite = _VtmSite.portfolio);
  void _showFreelance() => setState(() => _activeSite = _VtmSite.freelance);

  @override
  Widget build(BuildContext context) {
    final body = GoogleFonts.outfitTextTheme();
    final darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF08121C),
      brightness: Brightness.dark,
      textTheme: body.copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 74,
          fontWeight: FontWeight.w700,
          height: .94,
          color: Colors.white,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 52,
          fontWeight: FontWeight.w700,
          height: .96,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        titleLarge: GoogleFonts.spaceGrotesk(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: body.bodyLarge?.copyWith(
          color: const Color(0xFFD6E3EF),
          fontSize: 18,
          height: 1.65,
        ),
        bodyMedium: body.bodyMedium?.copyWith(
          color: const Color(0xFF9AB0C4),
          fontSize: 15,
          height: 1.65,
        ),
      ),
    );
    final lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      brightness: Brightness.light,
      textTheme: body.copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 74,
          fontWeight: FontWeight.w700,
          height: .94,
          color: const Color(0xFF102333),
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 52,
          fontWeight: FontWeight.w700,
          height: .96,
          color: const Color(0xFF102333),
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF102333),
        ),
        titleLarge: GoogleFonts.spaceGrotesk(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF102333),
        ),
        bodyLarge: body.bodyLarge?.copyWith(
          color: const Color(0xFF2A435A),
          fontSize: 18,
          height: 1.65,
        ),
        bodyMedium: body.bodyMedium?.copyWith(
          color: const Color(0xFF526C82),
          fontSize: 15,
          height: 1.65,
        ),
      ),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Victor Tejero Millaruelo',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      themeAnimationCurve: Curves.easeInOutCubic,
      themeAnimationDuration: const Duration(milliseconds: 500),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 550),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: _activeSite == _VtmSite.portfolio
            ? PortfolioHomePage(
                key: const ValueKey('portfolio-site'),
                isEnglish: _isEnglish,
                isDarkMode: _isDarkMode,
                onToggleLanguage: _toggleLanguage,
                onToggleTheme: _toggleTheme,
                onSwitchToFreelance: _showFreelance,
              )
            : FreelanceHomePage(
                key: const ValueKey('freelance-site'),
                isEnglish: _isEnglish,
                isDarkMode: _isDarkMode,
                onToggleLanguage: _toggleLanguage,
                onToggleTheme: _toggleTheme,
                onSwitchToPortfolio: _showPortfolio,
              ),
      ),
    );
  }
}

enum _VtmSite { portfolio, freelance }

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({
    super.key,
    required this.isEnglish,
    required this.isDarkMode,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onSwitchToFreelance,
  });

  final bool isEnglish;
  final bool isDarkMode;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onSwitchToFreelance;

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

extension _PortfolioL10n on BuildContext {
  bool get isEnglishMode =>
      (findAncestorStateOfType<_PortfolioAppState>()?._isEnglish) ?? false;
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final _scroll = ScrollController();
  final _heroKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();

  Future<void> _goTo(GlobalKey key) async {
    final context = key.currentContext;
    if (context == null) return;
    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      alignment: .05,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;
    final isCompactMobile = width < 560;
    final padding = isCompactMobile
        ? 16.0
        : width < 920
            ? 24.0
            : 64.0;
    final isEnglish = widget.isEnglish;
    final isDarkMode = widget.isDarkMode;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: _AuroraBackground(isDarkMode: isDarkMode)),
          SafeArea(
            child: SingleChildScrollView(
              controller: _scroll,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1440),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: padding,
                        vertical: isCompactMobile ? 16 : 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TopBar(
                          isMobile: isMobile,
                          isEnglish: isEnglish,
                          isDarkMode: isDarkMode,
                          onHero: () => _goTo(_heroKey),
                          onSkills: () => _goTo(_skillsKey),
                          onExperience: () => _goTo(_experienceKey),
                          onProjects: () => _goTo(_projectsKey),
                          onToggleLanguage: widget.onToggleLanguage,
                          onToggleTheme: widget.onToggleTheme,
                          onSwitchToFreelance: widget.onSwitchToFreelance,
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        KeyedSubtree(
                          key: _heroKey,
                          child: _HeroSection(
                            isMobile: isMobile,
                            isEnglish: isEnglish,
                            onProjects: () => _goTo(_projectsKey),
                            onExperience: () => _goTo(_experienceKey),
                            onFreelance: widget.onSwitchToFreelance,
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 26),
                        _StatsStrip(isMobile: isMobile),
                        SizedBox(height: isCompactMobile ? 36 : 56),
                        _SectionTitle(
                          eyebrow: _tr(isEnglish, 'Perfil', 'Profile'),
                          title: _tr(
                            isEnglish,
                            'Mi expertise principal está en Java, comunicaciones y backend robusto sobre ecosistema Spring.',
                            'My main expertise is Java, communications and robust backend engineering on the Spring ecosystem.',
                          ),
                          description: _tr(
                            isEnglish,
                            'Mi perfil conecta arquitectura, datos, automatización, hardware y experiencia de usuario, pero donde más nivel tengo y donde mejor rindo es en backend Java y sistemas de integración.',
                            'My profile connects architecture, data, automation, hardware and user experience, but where I perform at the highest level is Java backend and systems integration.',
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                        _ProfileGrid(isMobile: isMobile),
                        SizedBox(height: isCompactMobile ? 36 : 56),
                        KeyedSubtree(
                          key: _skillsKey,
                          child: _SectionTitle(
                            eyebrow: _tr(isEnglish, 'Habilidades', 'Skills'),
                            title: _tr(
                              isEnglish,
                              'Mi base fuerte es Java y comunicaciones; el resto del stack amplía ese núcleo.',
                              'My strongest base is Java and communications; the rest of the stack extends that core.',
                            ),
                            description: _tr(
                              isEnglish,
                              'Trabajo especialmente cómodo con Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security, JPA, mensajería e integración entre sistemas. Flutter, IoT y cloud completan ese perfil.',
                              'I am especially comfortable with Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security, JPA, messaging and system integration. Flutter, IoT and cloud complete that profile.',
                            ),
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                        _SkillsGrid(isMobile: isMobile),
                        SizedBox(height: isCompactMobile ? 36 : 56),
                        KeyedSubtree(
                          key: _experienceKey,
                          child: _SectionTitle(
                            eyebrow:
                                _tr(isEnglish, 'Experiencia', 'Experience'),
                            title: _tr(
                              isEnglish,
                              'Prefiero contar mi trayectoria por sistemas, decisiones y resultados.',
                              'I prefer to explain my path through systems, decisions and outcomes.',
                            ),
                            description: _tr(
                              isEnglish,
                              'Cada bloque baja a contexto, mi papel, stack y esquema visual de arquitectura.',
                              'Each block goes down to context, my role, stack and a visual architecture scheme.',
                            ),
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'Integra',
                          role:
                              'Power Platform, IoT, backend y arquitectura de datos',
                          period: '2023 · Zaragoza',
                          summary:
                              'En Integra tocaste dos mundos distintos: primero digitalización interna sobre ecosistema Microsoft; después un proyecto industrial mucho más profundo con sensorización, automatización y arquitectura de datos desde cero.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Aplicación Power Apps conectada a backend .NET',
                              subtitle:
                                  'Gestión operativa con formularios, datos empresariales y automatización',
                              challenge:
                                  'Había que construir una solución útil para negocio integrando formularios, automatización y acceso controlado a datos repartidos entre varias fuentes.',
                              contribution:
                                  'Participaste en una aplicación conectada a backend .NET y flujos de Power Automate, apoyada en SQL Server y SharePoint para digitalizar procesos y unir interfaz, lógica y almacenamiento.',
                              highlights: [
                                'Power Apps para captura e interfaz',
                                'Backend .NET para servicios y validaciones',
                                'Power Automate para procesos y sincronizaciones',
                                'SQL Server y SharePoint como capa de datos',
                              ],
                              chips: [
                                'Power Apps',
                                '.NET',
                                'Power Automate',
                                'SQL Server',
                                'SharePoint'
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Frontend',
                                    items: [
                                      'Power Apps',
                                      'Formularios',
                                      'Interfaz operativa'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Servicios',
                                    items: [
                                      'Backend .NET',
                                      'Validaciones',
                                      'Lógica de negocio'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Automatización',
                                    items: [
                                      'Power Automate',
                                      'Flujos',
                                      'Procesos'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Datos',
                                    items: [
                                      'SQL Server',
                                      'SharePoint',
                                      'Datos empresariales'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                            ProjectCaseStudy(
                              title:
                                  'Sensorización de 25 servidores en entorno on premise',
                              subtitle:
                                  'IoT industrial con sensórica, automatización y arquitectura de datos',
                              challenge:
                                  'El proyecto exigía monitorizar presencia, temperatura, humedad y contexto físico de un parque de servidores, integrando sensores, cámaras con IA, actuadores y automatizaciones sobre infraestructura corporativa.',
                              contribution:
                                  'Trabajaste en una arquitectura completa con captura en IoT Hub, procesamiento con Functions en Java, servicios Spring Boot, visualización Angular, datos en InfluxDB y SQL Server, almacenamiento de imágenes en blobs, alertas por correo y despliegue on premise en OpenShift.',
                              highlights: [
                                'Diseño de arquitectura de base de datos desde cero',
                                'Integración de sensores, actuadores y proveedor hardware',
                                'Schedulers, automatizaciones, alertas y flujos de operación',
                                'Trabajo end-to-end con enfoque de producto técnico',
                              ],
                              chips: [
                                'IoT Hub',
                                'Java Functions',
                                'Spring Boot',
                                'Kafka',
                                'Angular',
                                'InfluxDB',
                                'SQL Server',
                                'OpenShift',
                                'Jenkins'
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Captura',
                                    items: [
                                      'Sensores de presencia',
                                      'Cámaras con IA',
                                      'Temperatura y humedad',
                                      'Actuadores'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Ingesta',
                                    items: [
                                      'Azure IoT Hub',
                                      'Kafka',
                                      'Schedulers',
                                      'Flujos'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Procesamiento',
                                    items: [
                                      'Azure Functions Java',
                                      'Spring Boot',
                                      'Integraciones',
                                      'Correo de eventos',
                                      'Reglas de umbral'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Operación',
                                    items: [
                                      'InfluxDB',
                                      'SQL Server',
                                      'Blob Storage',
                                      'Angular',
                                      'OpenShift on premise'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'ITIX',
                          role:
                              'Flutter, Java, trazabilidad operativa y seguridad de flota',
                          period: '2024 · Zaragoza',
                          summary:
                              'Aquí el foco pasa de la sensórica industrial a una plataforma de trazabilidad y control operativo para camiones cisterna. El valor del proyecto estaba en securizar operaciones físicas, registrar movimientos reales y evitar contaminaciones mediante seguimiento preciso de activos, mangueras y accesos.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Plataforma de gestión de flotas de camiones cisterna',
                              subtitle:
                                  'Registro de vertidos, control de entradas y salidas, trazabilidad de mangueras y seguridad con NFC y QR',
                              challenge:
                                  'Había que construir desde cero una solución capaz de registrar todo lo que entraba y salía de instalaciones y camiones, securizar operativas de campo con QR y NFC, y mantener trazabilidad de mangueras, limpiezas, cambios y usos para reducir riesgos de contaminación.',
                              contribution:
                                  'Participaste en una aplicación full stack con Flutter y backend en Java/Spring Boot, apoyada en mensajería, procesos batch, seguridad robusta y despliegue sobre infraestructura containerizada. La plataforma combinaba operación en campo, validación de accesos, eventos de negocio y persistencia híbrida para dar trazabilidad completa al proceso.',
                              highlights: [
                                'Aplicación Flutter construida desde cero para operación real',
                                'Seguridad de procesos mediante QR, NFC y Spring Security',
                                'Registro detallado de instalaciones, camiones y mangueras',
                                'Arquitectura orientada a eventos, procesos batch y tareas programadas',
                              ],
                              chips: [
                                'Flutter',
                                'Java',
                                'Spring Boot',
                                'MongoDB',
                                'MariaDB',
                                'Kafka',
                                'Spring Batch',
                                'Spring Security',
                                'NFC',
                                'QR',
                                'OpenShift',
                                'Kubernetes',
                                'Jenkins',
                                'GitLab',
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Operación en campo',
                                    items: [
                                      'Flutter',
                                      'QR',
                                      'NFC',
                                      'Registro de movimientos'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Seguridad y dominio',
                                    items: [
                                      'Spring Boot',
                                      'Spring Security',
                                      'Validaciones',
                                      'Trazabilidad de activos'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Procesos y eventos',
                                    items: [
                                      'Kafka',
                                      'Spring Batch',
                                      'Schedulers',
                                      'Multithreading',
                                      'Cache'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Infraestructura y datos',
                                    items: [
                                      'MongoDB',
                                      'MariaDB',
                                      'OpenShift',
                                      'Kubernetes',
                                      'Jenkins',
                                      'GitLab',
                                      'Dominios y puertos'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'Calypso Instruments / Prodeo',
                          role:
                              'Flutter, BLE, LoRa y software conectado a hardware',
                          period: '2024 - 2025 · Zaragoza',
                          summary:
                              'En este contexto trabajaste sobre producto conectado real: dos aplicaciones Flutter para sensores de viento, recepción de telemetría BLE y LoRa, visualización de datos, calibración, grabación de sesiones y actualización de versiones de dispositivo vía Bluetooth.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Apps Flutter para sensores de viento y dispositivos conectados',
                              subtitle:
                                  'Lectura BLE, datos retransmitidos por LoRa, gráficas, calibración y conexión con otros dispositivos',
                              challenge:
                                  'El reto era construir y mantener dos aplicaciones móviles conectadas a hardware real, capaces de recibir datos BLE de sensores de viento, trabajar con dispositivos retransmitidos por LoRa, mostrar gráficas, grabar datos, calibrar equipos y facilitar integración con otros dispositivos como gafas Ranger o miras de armas.',
                              contribution:
                                  'Llevabas dos apps en Flutter. Una orientada a operación y lectura de datos, donde gestionabas recepción BLE y datos retransmitidos, visualización de telemetría, calibración y grabación. Otra centrada en configuración, consultando desde Odoo las últimas versiones disponibles de los dispositivos y permitiendo su actualización vía BLE.',
                              highlights: [
                                'Mantenimiento y evolución de dos aplicaciones Flutter',
                                'Integración BLE con sensores y dispositivos externos',
                                'Soporte a datos normales y datos LoRa retransmitidos',
                                'Actualización de dispositivos vía BLE a partir de versiones obtenidas desde Odoo',
                              ],
                              chips: [
                                'Flutter',
                                'BLE',
                                'LoRa',
                                'Odoo',
                                'Telemetría',
                                'Calibración',
                                'Actualización OTA',
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Dispositivos',
                                    items: [
                                      'Sensores de viento',
                                      'BLE',
                                      'LoRa retransmitido',
                                      'Gafas Ranger',
                                      'Miras'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'App de operación',
                                    items: [
                                      'Flutter',
                                      'Lectura de datos',
                                      'Gráficas',
                                      'Grabación',
                                      'Calibración'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'App de configuración',
                                    items: [
                                      'Flutter',
                                      'Consulta a Odoo',
                                      'Versiones',
                                      'Actualización BLE'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Backoffice y producto',
                                    items: [
                                      'Odoo',
                                      'Gestión de versiones',
                                      'Firmware',
                                      'Soporte a producto conectado'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'Abai / Salud Aragón',
                          role:
                              'Modernización de legado, backend público y soporte web/móvil',
                          period: 'Administración pública · Aragón',
                          summary:
                              'En Abai trabajaste para la administración pública de salud aragonesa sobre una plataforma con bastante peso de legado técnico. El trabajo mezclaba automatización de procesos, mantenimiento de plataforma web y backend, evolución tecnológica y adaptación entre protocolos antiguos y APIs más modernas.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Modernización de plataforma de salud pública y migración tecnológica',
                              subtitle:
                                  'Angular-Liferay, backend Java/Spring Boot, migración a Java 21 y evolución de integraciones',
                              challenge:
                                  'El sistema combinaba frontend web en Angular con Liferay, backend Java con librerías antiguas, procesos automatizados y protocolos heredados en XML. El reto no era solo mantenerlo operativo, sino planificar y ejecutar una evolución tecnológica segura para reducir deuda técnica sin romper servicios críticos.',
                              contribution:
                                  'Participaste en la administración funcional y técnica de la plataforma, en el backend Java/Spring Boot y en la estimación de dificultades y procedimientos para migrar aplicaciones desde Java 7 y 8 hacia Java 21. Además, transformaste integraciones basadas en XML hacia APIs REST con JSON, trabajaste con PostgreSQL, colas internas de procesamiento en Java y JMS para los flujos más críticos, colaboraste con despliegues y automatizaciones con Jenkins y entornos sobre WildFly, y también tocaste la parte móvil en Android Java e iOS con Swift.',
                              highlights: [
                                'Migración de Java 7/8 a Java 21 con análisis de impacto',
                                'Trabajo sobre plataforma web Angular + Liferay',
                                'Refactor de protocolos XML hacia JSON y API REST',
                                'Procesamiento interno con colas Java, JMS, Jenkins y soporte móvil nativo',
                              ],
                              chips: [
                                'Java 21',
                                'Spring Boot',
                                'Angular',
                                'Liferay',
                                'PostgreSQL',
                                'JMS',
                                'Jenkins',
                                'WildFly',
                                'XML',
                                'JSON',
                                'REST API',
                                'Android Java',
                                'Swift',
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Canales',
                                    items: [
                                      'Web Angular',
                                      'Liferay',
                                      'Android Java',
                                      'iOS Swift'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Servicios',
                                    items: [
                                      'Java',
                                      'Spring Boot',
                                      'Procesos automatizados',
                                      'Backend público',
                                      'Colas internas Java',
                                      'JMS crítico',
                                      'WildFly'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Modernización',
                                    items: [
                                      'Migración Java 7/8 -> 21',
                                      'Estimación de impacto',
                                      'Procedimientos',
                                      'Refactor técnico',
                                      'Jenkins'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Integraciones',
                                    items: [
                                      'PostgreSQL',
                                      'XML legado',
                                      'JSON',
                                      'API REST',
                                      'Compatibilidad'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'Mercadona IT',
                          role:
                              'Java backend, arquitectura hexagonal y ecosistema CI/CD enterprise',
                          period: '01/04/2025 - 27/11/2025 · Valencia',
                          summary:
                              'Este bloque refuerza la parte más enterprise de tu perfil. Participaste en el mantenimiento y evolución de sistemas corporativos de RRHH con arquitectura hexagonal, eventos de negocio, Kafka, despliegues automatizados y trabajo coordinado con múltiples equipos internos en un entorno de gran escala.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Evolución de arquitectura backend para RRHH corporativo',
                              subtitle:
                                  'Hexagonal architecture, Kafka, CI/CD, cloud y operación sobre múltiples entornos',
                              challenge:
                                  'Había que evolucionar una arquitectura que soportaba procesos críticos de Recursos Humanos, como evaluación del desempeño, nóminas de Portugal y otros sistemas corporativos, garantizando calidad, coherencia, escalabilidad e integridad de datos dentro de un ecosistema muy amplio y con muchos equipos implicados.',
                              contribution:
                                  'Trabajaste como desarrollador backend Java participando en módulos de dominio, adaptadores, casos de uso y eventos de negocio bajo principios de TDD y Clean Architecture. Implementaste y mantuviste tópicos Kafka para sincronización entre aplicaciones, trabajaste con bases de datos relacionales y MongoDB, y formaste parte del ciclo completo de calidad y entrega usando CloudBees, Spinnaker, GitHub Enterprise, SonarQube, Kubernetes y OpenShift.',
                              highlights: [
                                'Desarrollo sobre arquitectura hexagonal y framework interno corporativo',
                                'Kafka para replicación y sincronización de datos de negocio',
                                'Trabajo con Oracle, PostgreSQL, SQL Server, MongoDB y buckets',
                                'CI/CD enterprise con CloudBees, Spinnaker, SonarQube y despliegues controlados',
                              ],
                              chips: [
                                'Java',
                                'Hexagonal',
                                'TDD',
                                'Clean Architecture',
                                'Kafka',
                                'Oracle',
                                'PostgreSQL',
                                'SQL Server',
                                'MongoDB',
                                'CloudBees',
                                'Spinnaker',
                                'GitHub Enterprise',
                                'SonarQube',
                                'Kubernetes',
                                'OpenShift',
                                'AWS',
                                'GCP',
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Dominio y negocio',
                                    items: [
                                      'Casos de uso',
                                      'Adaptadores',
                                      'Eventos de negocio',
                                      'RRHH corporativo'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Backend y datos',
                                    items: [
                                      'Java',
                                      'Framework interno',
                                      'Kafka',
                                      'Oracle/PostgreSQL/SQL Server',
                                      'MongoDB'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Entrega y calidad',
                                    items: [
                                      'CloudBees',
                                      'Spinnaker',
                                      'GitHub Enterprise',
                                      'SonarQube',
                                      'Pipelines como código'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Infraestructura',
                                    items: [
                                      'Kubernetes',
                                      'OpenShift',
                                      'AWS',
                                      'GCP',
                                      'SRE',
                                      'QA'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        _CompanyShowcase(
                          isMobile: isMobile,
                          company: 'Akkodis / Siemens / ADIF',
                          role:
                              'Sistemas críticos, mensajería JMS y soporte experto sobre routing ferroviario',
                          period: '2025 - Actual · Remoto / Madrid',
                          summary:
                              'Este bloque termina de asentar tu perfil como alguien capaz de entrar en sistemas grandes, críticos y con mucho contexto técnico acumulado. Trabajas sobre una aplicación de enrutamiento ferroviario para ADIF, con alta exigencia de fiabilidad, coordinación diaria con cliente y resolución de incidencias en un ecosistema muy amplio de microservicios y librerías.',
                          projects: const [
                            ProjectCaseStudy(
                              title:
                                  'Soporte y evolución de plataforma de routing ferroviario',
                              subtitle:
                                  'JMS, keepalives, debugging profundo, calidad estricta y coordinación con servicios externos',
                              challenge:
                                  'La aplicación era grande y compleja: 17 microservicios, 72 librerías Java, comunicaciones con múltiples servicios externos, colas JMS, schedulers, concurrencia y una exigencia altísima de estabilidad por tratarse de un sistema ferroviario para ADIF. El trabajo no era solo desarrollar, sino sostener, entender y corregir software crítico con rapidez y precisión.',
                              contribution:
                                  'Trabajaste en soporte, resolución de bugs y mejora de una plataforma enorme con enfoque muy fuerte en depuración de nivel alto. Optimizaste la implementación de keepalives sobre colas JMS, participaste en el desarrollo de una plataforma de configuración en Angular, trabajaste con arquitectura hexagonal, AMQ, bases de datos relacionales y MariaDB, schedulers, multithreading y flujos de integración, manteniendo además estándares muy exigentes de calidad con 0 code smells y cobertura total en Sonar. También asumiste coordinación con servicios externos, reuniones diarias con cliente y traducción de explicaciones funcionales a soluciones de código.',
                              highlights: [
                                'Optimización de keepalives en mensajería JMS para mejorar estabilidad',
                                'Soporte y debugging experto sobre 17 micros y 72 librerías Java',
                                'Desarrollo de plataforma de configuración en Angular',
                                'Exigencia de 0 code smells y cobertura 100% en Sonar',
                              ],
                              chips: [
                                'Java',
                                'JMS',
                                'AMQ',
                                'Hexagonal',
                                'Angular',
                                'MariaDB',
                                'Relational DB',
                                'Schedulers',
                                'Multithreading',
                                'Jenkins',
                                'GitLab',
                                'SonarQube',
                                'ADIF',
                                'Siemens',
                              ],
                              layers: [
                                ArchitectureLayer(
                                    title: 'Aplicación crítica',
                                    items: [
                                      '17 microservicios',
                                      '72 librerías Java',
                                      'Routing ferroviario',
                                      'Servicios externos'
                                    ],
                                    accent: Color(0xFF69E1D6)),
                                ArchitectureLayer(
                                    title: 'Mensajería y ejecución',
                                    items: [
                                      'JMS',
                                      'AMQ',
                                      'Keepalives',
                                      'Schedulers',
                                      'Multithreading'
                                    ],
                                    accent: Color(0xFFB5FF6D)),
                                ArchitectureLayer(
                                    title: 'Desarrollo y calidad',
                                    items: [
                                      'Arquitectura hexagonal',
                                      'Angular',
                                      '0 code smells',
                                      'Cobertura 100% Sonar',
                                      'Debugging experto'
                                    ],
                                    accent: Color(0xFFF5C86B)),
                                ArchitectureLayer(
                                    title: 'Operación y coordinación',
                                    items: [
                                      'MariaDB',
                                      'BBDD relacionales',
                                      'Jenkins',
                                      'GitLab',
                                      'Cliente diario',
                                      'Equipos multidisciplinares'
                                    ],
                                    accent: Color(0xFFFF9D7A)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: isCompactMobile ? 36 : 56),
                        KeyedSubtree(
                          key: _projectsKey,
                          child: const _SectionTitle(
                            eyebrow: 'Selección',
                            title:
                                'Estos son algunos de los proyectos que mejor explican cómo trabajo.',
                            description:
                                'Ya he convertido mi experiencia en casos de estudio con narrativa técnica y arquitectura visual, desde producto conectado e industrial hasta sistemas críticos y arquitectura enterprise.',
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                        _ProjectHighlights(isMobile: isMobile),
                        SizedBox(height: isCompactMobile ? 26 : 36),
                        _CrossSiteBridgeCard(
                          isMobile: isMobile,
                          isEnglish: isEnglish,
                          title: _tr(
                            isEnglish,
                            '¿Necesitas ayuda técnica puntual o por horas?',
                            'Need technical help by hour or by sprint?',
                          ),
                          body: _tr(
                            isEnglish,
                            'También tengo una web de servicios freelance con tarifas, alcance y estimación gratuita para migración Java, performance, seguridad, auditoría y desarrollo de producto completo desde 0.',
                            'I also have a freelance services site with rates, scope and free estimation for Java migration, performance, security, technical audits and full product development from 0.',
                          ),
                          cta: _tr(
                            isEnglish,
                            'Ir a servicios freelance',
                            'Go to freelance services',
                          ),
                          onTap: widget.onSwitchToFreelance,
                        ),
                        SizedBox(height: isCompactMobile ? 36 : 56),
                        _ClosingBanner(isMobile: isMobile),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FreelanceHomePage extends StatefulWidget {
  const FreelanceHomePage({
    super.key,
    required this.isEnglish,
    required this.isDarkMode,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onSwitchToPortfolio,
  });

  final bool isEnglish;
  final bool isDarkMode;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onSwitchToPortfolio;

  @override
  State<FreelanceHomePage> createState() => _FreelanceHomePageState();
}

class _FreelanceHomePageState extends State<FreelanceHomePage> {
  final _scroll = ScrollController();
  final _heroKey = GlobalKey();
  final _servicesKey = GlobalKey();
  final _ratesKey = GlobalKey();
  final _contactKey = GlobalKey();

  Future<void> _goTo(GlobalKey key) async {
    final context = key.currentContext;
    if (context == null) return;
    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      alignment: .05,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;
    final isCompactMobile = width < 560;
    final padding = isCompactMobile
        ? 16.0
        : width < 920
            ? 24.0
            : 64.0;
    final isEnglish = widget.isEnglish;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _FreelanceBackground(isDarkMode: widget.isDarkMode),
          ),
          SafeArea(
            child: SingleChildScrollView(
              controller: _scroll,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1440),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: padding,
                      vertical: isCompactMobile ? 16 : 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FreelanceTopBar(
                          isEnglish: isEnglish,
                          isDarkMode: widget.isDarkMode,
                          onHero: () => _goTo(_heroKey),
                          onServices: () => _goTo(_servicesKey),
                          onRates: () => _goTo(_ratesKey),
                          onContact: () => _goTo(_contactKey),
                          onSwitchToPortfolio: widget.onSwitchToPortfolio,
                          onToggleLanguage: widget.onToggleLanguage,
                          onToggleTheme: widget.onToggleTheme,
                        ),
                        SizedBox(height: isCompactMobile ? 18 : 28),
                        KeyedSubtree(
                          key: _heroKey,
                          child: _FreelanceHero(
                            isMobile: isMobile,
                            isEnglish: isEnglish,
                            onServices: () => _goTo(_servicesKey),
                            onContact: () => _goTo(_contactKey),
                            onPortfolio: widget.onSwitchToPortfolio,
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 24 : 36),
                        KeyedSubtree(
                          key: _servicesKey,
                          child: _FreelanceServicesGrid(
                            isMobile: isMobile,
                            isEnglish: isEnglish,
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 24 : 34),
                        KeyedSubtree(
                          key: _ratesKey,
                          child: _FreelanceRatesPanel(isEnglish: isEnglish),
                        ),
                        SizedBox(height: isCompactMobile ? 24 : 34),
                        _CrossSiteBridgeCard(
                          isMobile: isMobile,
                          isEnglish: isEnglish,
                          title: _tr(
                            isEnglish,
                            '¿Quieres validar experiencia antes de contratar?',
                            'Want to validate experience before hiring?',
                          ),
                          body: _tr(
                            isEnglish,
                            'Puedes revisar mi portfolio técnico completo con casos reales de Java, IoT, mensajería, sistemas críticos y arquitectura enterprise.',
                            'You can review my full technical portfolio with real Java, IoT, messaging, critical systems and enterprise architecture case studies.',
                          ),
                          cta: _tr(
                            isEnglish,
                            'Ver portfolio técnico',
                            'See technical portfolio',
                          ),
                          onTap: widget.onSwitchToPortfolio,
                        ),
                        SizedBox(height: isCompactMobile ? 24 : 34),
                        KeyedSubtree(
                          key: _contactKey,
                          child: _FreelanceContactPanel(
                            isEnglish: isEnglish,
                            onPortfolio: widget.onSwitchToPortfolio,
                          ),
                        ),
                        SizedBox(height: isCompactMobile ? 24 : 34),
                        _FreelanceFooter(isEnglish: isEnglish),
                        SizedBox(height: isCompactMobile ? 18 : 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FreelanceTopBar extends StatelessWidget {
  const _FreelanceTopBar({
    required this.isEnglish,
    required this.isDarkMode,
    required this.onHero,
    required this.onServices,
    required this.onRates,
    required this.onContact,
    required this.onSwitchToPortfolio,
    required this.onToggleLanguage,
    required this.onToggleTheme,
  });

  final bool isEnglish;
  final bool isDarkMode;
  final VoidCallback onHero;
  final VoidCallback onServices;
  final VoidCallback onRates;
  final VoidCallback onContact;
  final VoidCallback onSwitchToPortfolio;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 16,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'VTM / Freelance Services',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              _tr(
                isEnglish,
                'Migración Java · Rendimiento · Seguridad · Auditoría',
                'Java migration · Performance · Security · Audit',
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _NavPill(label: _tr(isEnglish, 'Inicio', 'Home'), onTap: onHero),
            _NavPill(
              label: _tr(isEnglish, 'Servicios', 'Services'),
              onTap: onServices,
            ),
            _NavPill(
              label: _tr(isEnglish, 'Tarifas', 'Rates'),
              onTap: onRates,
            ),
            _NavPill(
              label: _tr(isEnglish, 'Estimación', 'Estimate'),
              onTap: onContact,
            ),
            _NavPill(
              label: _tr(isEnglish, 'Portfolio', 'Portfolio'),
              onTap: onSwitchToPortfolio,
            ),
            _NavPill(label: isEnglish ? 'EN' : 'ES', onTap: onToggleLanguage),
            _NavPill(
              label: isDarkMode
                  ? _tr(isEnglish, 'Modo claro', 'Light mode')
                  : _tr(isEnglish, 'Modo oscuro', 'Dark mode'),
              onTap: onToggleTheme,
            ),
          ],
        ),
      ],
    );
  }
}

class _FreelanceHero extends StatelessWidget {
  const _FreelanceHero({
    required this.isMobile,
    required this.isEnglish,
    required this.onServices,
    required this.onContact,
    required this.onPortfolio,
  });

  final bool isMobile;
  final bool isEnglish;
  final VoidCallback onServices;
  final VoidCallback onContact;
  final VoidCallback onPortfolio;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompactMobile
          ? 18
          : isMobile
              ? 24
              : 34),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF2A1220), Color(0xFF1B213A), Color(0xFF192537)]
              : const [Color(0xFFFFFFFF), Color(0xFFFFF3EC), Color(0xFFF2F8FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.09) : const Color(0xFFDCCDD2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0x22FF8B6A) : const Color(0x33FFB59D),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color:
                    isDark ? const Color(0x66FF8B6A) : const Color(0x55C96A50),
              ),
            ),
            child: Text(
              _tr(
                isEnglish,
                'Estimación inicial gratuita',
                'Free initial estimation',
              ),
              style: TextStyle(
                color:
                    isDark ? const Color(0xFFFFC9B8) : const Color(0xFF7B2E1F),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _tr(
              isEnglish,
              'Servicios freelance para construir producto desde 0 y reforzar backend Java, rendimiento y seguridad.',
              'Freelance services to build products from 0 and strengthen Java backend, performance and security.',
            ),
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isCompactMobile
                      ? 30
                      : isMobile
                          ? 42
                          : 54,
                  height: .98,
                ),
          ),
          SizedBox(height: isCompactMobile ? 12 : 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Text(
              _tr(
                isEnglish,
                'Trabajo por horas, por sprint o como partner técnico de emprendimiento. Puedo diseñar y construir un MVP completo desde 0, migrar Java legado, resolver bugs críticos, eliminar cuellos de botella de rendimiento, securizar APIs y dejar una auditoría técnica accionable.',
                'I work by hour, by sprint, or as a technical startup partner. I can design and build a complete MVP from 0, migrate legacy Java, solve critical bugs, remove performance bottlenecks, secure APIs and deliver an actionable technical audit.',
              ),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: isCompactMobile ? 16 : 18,
                    height: 1.6,
                  ),
            ),
          ),
          SizedBox(height: isCompactMobile ? 16 : 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _AccentChip(
                label: _tr(isEnglish, 'Java 8 -> 21', 'Java 8 -> 21'),
                accent: const Color(0xFFFF9D7A),
              ),
              _AccentChip(
                label: _tr(isEnglish, 'Producto 0 -> 1', 'Product 0 -> 1'),
                accent: const Color(0xFF8EC5FF),
              ),
              _AccentChip(
                label: _tr(isEnglish, 'Bugs críticos', 'Critical bug fixing'),
                accent: const Color(0xFF69E1D6),
              ),
              _AccentChip(
                label: _tr(
                  isEnglish,
                  'Spring Security',
                  'Spring Security hardening',
                ),
                accent: const Color(0xFFF5C86B),
              ),
              _AccentChip(
                label: _tr(isEnglish, 'Auditoría técnica', 'Technical audit'),
                accent: const Color(0xFFB5FF6D),
              ),
            ],
          ),
          SizedBox(height: isCompactMobile ? 18 : 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _PrimaryButton(
                label: _tr(
                  isEnglish,
                  'Ver servicios y precios',
                  'See services and rates',
                ),
                onTap: onServices,
              ),
              _SecondaryButton(
                label: _tr(
                  isEnglish,
                  'Pedir estimación gratuita',
                  'Request free estimate',
                ),
                onTap: onContact,
              ),
              _SecondaryButton(
                label: _tr(isEnglish, 'Ir al portfolio', 'Go to portfolio'),
                onTap: onPortfolio,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FreelanceServicesGrid extends StatelessWidget {
  const _FreelanceServicesGrid({
    required this.isMobile,
    required this.isEnglish,
  });

  final bool isMobile;
  final bool isEnglish;

  static const services = [
    FreelanceServiceData(
      esTitle: 'Desarrollo de producto digital desde 0',
      enTitle: 'Digital product development from 0',
      esDescription:
          'Discovery técnico, definición de MVP, arquitectura inicial, desarrollo iterativo y salida a producción para proyectos de emprendimiento.',
      enDescription:
          'Technical discovery, MVP definition, initial architecture, iterative development and production launch for startup projects.',
      esRate: '72 €/h',
      enRate: '€72/h',
      esScope: 'Incluye roadmap de producto, backlog priorizado y primer release.',
      enScope:
          'Includes product roadmap, prioritized backlog and first release.',
    ),
    FreelanceServiceData(
      esTitle: 'Migración Java y Spring',
      enTitle: 'Java and Spring migration',
      esDescription:
          'Migración segura desde Java legado (7/8/11) a Java 17/21, revisión de dependencias y plan de despliegue por fases.',
      enDescription:
          'Safe migration from legacy Java (7/8/11) to Java 17/21, dependency review and phased deployment plan.',
      esRate: '68 €/h',
      enRate: '€68/h',
      esScope: 'Incluye análisis de impacto y roadmap técnico.',
      enScope: 'Includes impact analysis and technical roadmap.',
    ),
    FreelanceServiceData(
      esTitle: 'Resolución de bugs críticos',
      enTitle: 'Critical bug fixing',
      esDescription:
          'Diagnóstico de incidencias complejas en producción, depuración avanzada y estabilización rápida sin parar operación.',
      enDescription:
          'Diagnosis of complex production incidents, advanced debugging and fast stabilization without stopping operations.',
      esRate: '62 €/h',
      enRate: '€62/h',
      esScope: 'Ideal para soporte urgente y recuperación de servicio.',
      enScope: 'Ideal for urgent support and service recovery.',
    ),
    FreelanceServiceData(
      esTitle: 'Rendimiento backend y base de datos',
      enTitle: 'Backend and database performance',
      esDescription:
          'Optimización de latencia, throughput y consumo de recursos en APIs Java/Spring, consultas SQL y procesos batch.',
      enDescription:
          'Latency, throughput and resource usage optimization for Java/Spring APIs, SQL queries and batch processes.',
      esRate: '66 €/h',
      enRate: '€66/h',
      esScope: 'Entrego métricas antes/después y plan de mejoras.',
      enScope: 'I deliver before/after metrics and an improvement plan.',
    ),
    FreelanceServiceData(
      esTitle: 'Securización de APIs y servicios',
      enTitle: 'API and service hardening',
      esDescription:
          'Refuerzo de seguridad con Spring Security, validación de flujos, gestión de permisos y revisión de superficie de ataque.',
      enDescription:
          'Security hardening with Spring Security, flow validation, permission management and attack surface review.',
      esRate: '72 €/h',
      enRate: '€72/h',
      esScope: 'Incluye checklist de riesgos y acciones priorizadas.',
      enScope: 'Includes risk checklist and prioritized actions.',
    ),
    FreelanceServiceData(
      esTitle: 'Auditoría técnica y plan de refactor',
      enTitle: 'Technical audit and refactor plan',
      esDescription:
          'Evaluación de arquitectura, deuda técnica y calidad de código con plan accionable para equipo y negocio.',
      enDescription:
          'Architecture, technical debt and code quality assessment with an actionable plan for team and business.',
      esRate: '78 €/h',
      enRate: '€78/h',
      esScope: 'Ideal para tomar decisiones antes de invertir en desarrollo.',
      enScope:
          'Ideal to make decisions before committing development investment.',
    ),
    FreelanceServiceData(
      esTitle: 'Integración entre sistemas',
      enTitle: 'System integration',
      esDescription:
          'Conexión robusta entre servicios, colas, eventos y APIs externas con foco en trazabilidad y resiliencia.',
      enDescription:
          'Robust integration across services, queues, events and external APIs focused on traceability and resilience.',
      esRate: '64 €/h',
      enRate: '€64/h',
      esScope: 'Especialmente útil en ecosistemas con múltiples equipos.',
      enScope: 'Especially useful in multi-team ecosystems.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(
          eyebrow: _tr(isEnglish, 'Servicios', 'Services'),
          title: _tr(
            isEnglish,
            'Servicios orientados a resultado, con precio por hora claro.',
            'Outcome-focused services with clear hourly pricing.',
          ),
          description: _tr(
            isEnglish,
            'Incluye tanto desarrollo puntual como construcción de producto completo desde 0. Las tarifas son orientativas y se ajustan por complejidad, urgencia y contexto técnico.',
            'Includes both focused technical interventions and complete product builds from 0. Rates are indicative and adjust by complexity, urgency and technical context.',
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: services
              .map(
                (service) => SizedBox(
                  width: isMobile ? double.infinity : 430,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        colors: isDark
                            ? const [Color(0xFF1D2338), Color(0xFF222437)]
                            : const [Color(0xFFFFFFFF), Color(0xFFFFF4EF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withOpacity(.08)
                            : const Color(0xFFE5CFCA),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                isEnglish ? service.enTitle : service.esTitle,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 7),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0x33FFB59D)
                                    : const Color(0x33FF8B6A),
                                borderRadius: BorderRadius.circular(999),
                                border:
                                    Border.all(color: const Color(0x55FF8B6A)),
                              ),
                              child: Text(
                                isEnglish ? service.enRate : service.esRate,
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFFFD9CC)
                                      : const Color(0xFF7A2C1F),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isEnglish
                              ? service.enDescription
                              : service.esDescription,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: 15,
                                height: 1.55,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isEnglish ? service.enScope : service.esScope,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: isDark
                                    ? const Color(0xFF8FD1CA)
                                    : const Color(0xFF245964),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _FreelanceRatesPanel extends StatelessWidget {
  const _FreelanceRatesPanel({required this.isEnglish});

  final bool isEnglish;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lines = [
      _tr(
        isEnglish,
        'La estimación inicial es gratuita: reviso contexto, objetivo y riesgo antes de presupuestar.',
        'Initial estimation is free: I review context, goal and risk before quoting.',
      ),
      _tr(
        isEnglish,
        'Referencia real: 40k/año trabajando 50h/semana equivale a ~15 €/h internos. Las tarifas freelance se sitúan por encima para cubrir impuestos, riesgo, tiempo no facturable y responsabilidad técnica.',
        'Real baseline: €40k/year at 50h/week is about €15/hour internal cost. Freelance rates are set higher to cover taxes, risk, non-billable time and technical accountability.',
      ),
      _tr(
        isEnglish,
        'Se puede trabajar por horas, por bolsa cerrada, por sprint técnico o por acompañamiento continuo de producto.',
        'Work can be hourly, fixed hour package, technical sprint, or continuous product partnership.',
      ),
      _tr(
        isEnglish,
        'Entrego resumen de estado, próximos pasos y riesgos para decisión de negocio.',
        'I deliver status summary, next steps and risks for business decision-making.',
      ),
    ];

    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _tr(isEnglish, 'Tarifas y forma de trabajo', 'Rates and engagement'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ...lines.map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7),
                    child: Icon(Icons.check_circle_rounded,
                        size: 16, color: Color(0xFF69E1D6)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      line,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? const Color(0xFFD6E3EF)
                                : const Color(0xFF324A60),
                            height: 1.5,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FreelanceContactPanel extends StatelessWidget {
  const _FreelanceContactPanel({
    required this.isEnglish,
    required this.onPortfolio,
  });

  final bool isEnglish;
  final VoidCallback onPortfolio;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: isDark ? const Color(0xCC1D1F31) : const Color(0xFFFFF8F5),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(.08) : const Color(0xFFE8D5CF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _tr(isEnglish, 'Estimación gratuita', 'Free estimation'),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            _tr(
              isEnglish,
              'Cuéntame tu necesidad: incidencia puntual, mejora de rendimiento o producto completo desde 0 para emprendimiento. Te devuelvo una estimación inicial sin coste con alcance recomendado.',
              'Tell me your need: focused issue, performance improvement, or complete product from 0 for a startup. I will return a no-cost initial estimate with recommended scope.',
            ),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _SecondaryButton(
                label: _tr(
                  isEnglish,
                  'Revisar casos en portfolio',
                  'Review portfolio case studies',
                ),
                onTap: onPortfolio,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FreelanceFooter extends StatelessWidget {
  const _FreelanceFooter({required this.isEnglish});

  final bool isEnglish;

  @override
  Widget build(BuildContext context) {
    return Text(
      isEnglish
          ? 'Freelance rates and scope are indicative for both focused technical work and full product builds. Final quote depends on context and constraints.'
          : 'Las tarifas y alcances freelance son orientativos tanto para trabajo puntual como para producto completo. El presupuesto final depende del contexto y restricciones.',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 13,
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF8EA6BA)
                : const Color(0xFF5F7488),
          ),
    );
  }
}

class _CrossSiteBridgeCard extends StatelessWidget {
  const _CrossSiteBridgeCard({
    required this.isMobile,
    required this.isEnglish,
    required this.title,
    required this.body,
    required this.cta,
    required this.onTap,
  });

  final bool isMobile;
  final bool isEnglish;
  final String title;
  final String body;
  final String cta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF173247), Color(0xFF0E2431)]
              : const [Color(0xFFEFF7FF), Color(0xFFF8FCFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.08) : const Color(0xFFD2DFEA),
        ),
      ),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: isMobile ? 0 : 9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.55,
                        fontSize: 15,
                      ),
                ),
              ],
            ),
          ),
          SizedBox(width: isMobile ? 0 : 18, height: isMobile ? 14 : 0),
          _PrimaryButton(label: cta, onTap: onTap),
        ],
      ),
    );
  }
}

class _FreelanceBackground extends StatelessWidget {
  const _FreelanceBackground({required this.isDarkMode});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDarkMode
                  ? const [Color(0xFF121624), Color(0xFF1A1422), Color(0xFF111A2A)]
                  : const [Color(0xFFFFFBFA), Color(0xFFF7F3FF), Color(0xFFF4FAFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        Align(
          alignment: const Alignment(-1.05, -0.8),
          child: Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF9D7A).withOpacity(isDarkMode ? .2 : .22),
                  blurRadius: 120,
                  spreadRadius: 14,
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: const Alignment(1.02, -0.28),
          child: Container(
            width: 290,
            height: 290,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF69E1D6).withOpacity(isDarkMode ? .16 : .2),
                  blurRadius: 110,
                  spreadRadius: 12,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.isMobile,
    required this.isEnglish,
    required this.isDarkMode,
    required this.onHero,
    required this.onSkills,
    required this.onExperience,
    required this.onProjects,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onSwitchToFreelance,
  });

  final bool isMobile;
  final bool isEnglish;
  final bool isDarkMode;
  final VoidCallback onHero;
  final VoidCallback onSkills;
  final VoidCallback onExperience;
  final VoidCallback onProjects;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onSwitchToFreelance;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 16,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('VTM / Portfolio',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              _tr(
                isEnglish,
                'Java · Flutter · IoT · Arquitectura · Sistemas críticos',
                'Java · Flutter · IoT · Architecture · Critical systems',
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _NavPill(label: _tr(isEnglish, 'Inicio', 'Home'), onTap: onHero),
            _NavPill(
                label: _tr(isEnglish, 'Habilidades', 'Skills'),
                onTap: onSkills),
            _NavPill(
                label: _tr(isEnglish, 'Experiencia', 'Experience'),
                onTap: onExperience),
            _NavPill(
                label: _tr(isEnglish, 'Proyectos', 'Projects'),
                onTap: onProjects),
            _NavPill(
                label: _tr(isEnglish, 'Servicios freelance', 'Freelance'),
                onTap: onSwitchToFreelance),
            _NavPill(label: isEnglish ? 'EN' : 'ES', onTap: onToggleLanguage),
            _NavPill(
              label: isDarkMode
                  ? _tr(isEnglish, 'Modo claro', 'Light mode')
                  : _tr(isEnglish, 'Modo oscuro', 'Dark mode'),
              onTap: onToggleTheme,
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.isMobile,
    required this.isEnglish,
    required this.onProjects,
    required this.onExperience,
    required this.onFreelance,
  });

  final bool isMobile;
  final bool isEnglish;
  final VoidCallback onProjects;
  final VoidCallback onExperience;
  final VoidCallback onFreelance;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return Container(
      padding: EdgeInsets.all(isCompactMobile
          ? 18
          : isMobile
              ? 24
              : 36),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF0C1D2C), Color(0xFF12364A), Color(0xFF122230)]
              : const [Color(0xFFFFFFFF), Color(0xFFEAF4FB), Color(0xFFF7FBFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.08) : const Color(0xFFCAD8E4),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFFBACAD8).withOpacity(.35),
                  blurRadius: 30,
                  offset: const Offset(0, 14),
                ),
              ],
      ),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: isMobile ? 0 : 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: isCompactMobile ? 12 : 14,
                      vertical: isCompactMobile ? 7 : 8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0x1AB5FF6D)
                        : const Color(0x3329825D),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                        color: isDark
                            ? const Color(0x55B5FF6D)
                            : const Color(0x5550A07E)),
                  ),
                  child: Text(
                    _tr(isEnglish, 'Portfolio personal en Flutter Web',
                        'Personal portfolio built in Flutter Web'),
                    style: TextStyle(
                      color: isDark
                          ? const Color(0xFFDBFFBA)
                          : const Color(0xFF184A3F),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _tr(
                    isEnglish,
                    'Soy Víctor Tejero Millaruelo.\nMi terreno fuerte es Java, comunicaciones y backend sobre Spring.',
                    'I am Victor Tejero Millaruelo.\nMy strongest ground is Java, communications and Spring backend engineering.',
                  ),
                  style: (isMobile ? text.displayMedium : text.displayLarge)
                      ?.copyWith(
                          fontSize: isCompactMobile
                              ? 34
                              : isMobile
                                  ? 44
                                  : 76,
                          height: 1.0),
                ),
                SizedBox(height: isCompactMobile ? 16 : 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 740),
                  child: Text(
                    _tr(
                      isEnglish,
                      'Mi expertise principal está en backend Java, integración entre sistemas y comunicaciones. Trabajo especialmente cómodo con Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security y JPA, y desde ahí también me muevo en Flutter, IoT y plataformas críticas.',
                      'My main expertise is Java backend, system integration and communications. I am especially comfortable with Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security and JPA, and from there I also move into Flutter, IoT and critical platforms.',
                    ),
                    style: text.bodyLarge?.copyWith(
                      fontSize: isCompactMobile ? 16 : 18,
                      height: isCompactMobile ? 1.55 : 1.65,
                    ),
                  ),
                ),
                SizedBox(height: isCompactMobile ? 18 : 24),
                Wrap(
                  spacing: isCompactMobile ? 8 : 12,
                  runSpacing: isCompactMobile ? 8 : 12,
                  children: [
                    _AccentChip(
                        label: _tr(isEnglish, 'Java + comunicaciones',
                            'Java + communications'),
                        accent: const Color(0xFF69E1D6)),
                    _AccentChip(
                        label: _tr(isEnglish, 'Spring Boot + Security',
                            'Spring Boot + Security'),
                        accent: const Color(0xFFF5C86B)),
                    _AccentChip(
                        label: _tr(isEnglish, 'JPA + Batch + WebFlux',
                            'JPA + Batch + WebFlux'),
                        accent: const Color(0xFFFF9D7A)),
                    _AccentChip(
                        label: _tr(isEnglish, 'Flutter + IoT + CI/CD',
                            'Flutter + IoT + CI/CD'),
                        accent: const Color(0xFFB5FF6D)),
                  ],
                ),
                SizedBox(height: isCompactMobile ? 20 : 28),
                Wrap(
                  spacing: isCompactMobile ? 10 : 14,
                  runSpacing: isCompactMobile ? 10 : 14,
                  children: [
                    _PrimaryButton(
                        label: _tr(
                            isEnglish, 'Ver mis proyectos', 'See my projects'),
                        onTap: onProjects),
                    _SecondaryButton(
                        label: _tr(
                            isEnglish, 'Leer experiencia', 'Read experience'),
                        onTap: onExperience),
                    _SecondaryButton(
                        label: _tr(isEnglish, 'Servicios freelance',
                            'Freelance services'),
                        onTap: onFreelance),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: isMobile ? 0 : 28, height: isMobile ? 20 : 0),
          Expanded(
            flex: isMobile ? 0 : 5,
            child: Container(
              padding: EdgeInsets.all(isCompactMobile ? 18 : 24),
              decoration: BoxDecoration(
                color:
                    isDark ? const Color(0x11000000) : const Color(0xCCFFFFFF),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(.12)
                      : const Color(0xFFD2DFEA),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _ProfilePortrait(),
                  SizedBox(height: isCompactMobile ? 14 : 18),
                  _InfoTile(
                    title: _tr(isEnglish, 'Cómo trabajo', 'How I work'),
                    content: _tr(
                      isEnglish,
                      'Donde más senior me siento es en Java, integración entre servicios, mensajería, seguridad y resolución de problemas complejos en backend.',
                      'Where I feel most senior is in Java, service integration, messaging, security and solving complex backend problems.',
                    ),
                  ),
                  SizedBox(height: isCompactMobile ? 12 : 16),
                  _InfoTile(
                    title: _tr(isEnglish, 'Qué busco construir',
                        'What I want to build'),
                    content: _tr(
                      isEnglish,
                      'Backends robustos, arquitecturas bien defendidas, automatización, comunicaciones fiables y plataformas donde el software tenga impacto real sobre la operación.',
                      'Robust backends, well-defended architectures, automation, reliable communications and platforms where software has real operational impact.',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsStrip extends StatelessWidget {
  const _StatsStrip({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    const stats = [
      ('01', 'Arquitectura backend con Java y Spring'),
      ('02', 'Flutter para apps móviles y web'),
      ('03', 'IoT, sensórica, OCR y automatización'),
      ('04', 'CI/CD, contenedores y entornos enterprise'),
    ];
    return Wrap(
      spacing: isCompactMobile ? 12 : 16,
      runSpacing: isCompactMobile ? 12 : 16,
      children: stats
          .map(
            (stat) => SizedBox(
              width: isMobile ? double.infinity : 320,
              child: _GlassPanel(
                child: Row(
                  children: [
                    Text(
                      stat.$1,
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: const Color(0xFFB5FF6D),
                              ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        isEnglish ? _enText(stat.$2) : stat.$2,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: isCompactMobile ? 14 : 16, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.eyebrow,
    required this.title,
    required this.description,
  });

  final String eyebrow;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 860),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (isEnglish ? _enText(eyebrow) : eyebrow).toUpperCase(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF7EE7D6),
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            isEnglish ? _enText(title) : title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            isEnglish ? _enText(description) : description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _ProfileGrid extends StatelessWidget {
  const _ProfileGrid({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final cards = [
      (
        'Quién soy',
        'Soy un perfil técnico con experiencia real en software empresarial, apps multiplataforma, integración con dispositivos, automatización y sistemas de datos.'
      ),
      (
        'Cómo me gusta trabajar',
        'Busco claridad, criterio y capacidad de bajar problemas complejos a soluciones entendibles. Quiero que este portfolio suene a trabajo técnico serio, no a plantilla.'
      ),
      (
        'Cómo puede crecer',
        'La estructura ya está preparada para sumar más casos, una versión en inglés, capturas reales, enlaces y cualquier proyecto personal con el mismo formato.'
      ),
    ];
    return Wrap(
      spacing: 18,
      runSpacing: 18,
      children: cards
          .map(
            (card) => SizedBox(
              width: isMobile ? double.infinity : 400,
              child: _GlassPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(isEnglish ? _enText(card.$1) : card.$1,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Text(isEnglish ? _enText(card.$2) : card.$2,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _SkillsGrid extends StatelessWidget {
  const _SkillsGrid({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    const skills = [
      SkillData(
        title: 'Java y comunicaciones',
        description:
            'Mi núcleo técnico está aquí: diseño de APIs, lógica de negocio, seguridad, integraciones, persistencia, mensajería y servicios robustos con Java y Spring.',
        tags: ['Java', 'Spring Boot', 'JPA'],
      ),
      SkillData(
        title: 'Spring en profundidad',
        description:
            'Trabajo especialmente cómodo con Spring Boot, Spring Batch, Spring WebFlux, Spring Web, Spring Security y JPA para construir backends fiables y bien estructurados.',
        tags: ['Batch', 'WebFlux', 'Security'],
      ),
      SkillData(
        title: 'Frontend y apps',
        description:
            'Desarrollo con Flutter y Angular, pensando en interfaz, flujo, conexión con backend y experiencia operativa.',
        tags: ['Flutter', 'Angular', 'Responsive'],
      ),
      SkillData(
        title: 'IoT, datos y operación',
        description:
            'Trabajo con sensores, edge, ingesta, automatización, telemetría y modelado de almacenamiento para operación real.',
        tags: ['IoT', 'Kafka', 'InfluxDB'],
      ),
    ];
    return Wrap(
      spacing: 18,
      runSpacing: 18,
      children: skills
          .map(
            (skill) => SizedBox(
              width: isMobile ? double.infinity : 310,
              child: _GlassPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(isEnglish ? _enText(skill.title) : skill.title,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Text(
                        isEnglish
                            ? _enText(skill.description)
                            : skill.description,
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: skill.tags
                          .map((tag) =>
                              _TagPill(label: isEnglish ? _enText(tag) : tag))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _CompanyShowcase extends StatelessWidget {
  const _CompanyShowcase({
    required this.isMobile,
    required this.company,
    required this.role,
    required this.period,
    required this.summary,
    required this.projects,
  });

  final bool isMobile;
  final String company;
  final String role;
  final String period;
  final String summary;
  final List<ProjectCaseStudy> projects;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return Container(
      padding: EdgeInsets.all(isCompactMobile
          ? 16
          : isMobile
              ? 22
              : 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xCC0C1A26)
            : const Color(0xF7FFFFFF),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withOpacity(.08)
              : const Color(0xFFD2DFEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: isCompactMobile ? 8 : 12,
            runSpacing: isCompactMobile ? 8 : 12,
            children: [
              Text(isEnglish ? _enText(company) : company,
                  style: Theme.of(context).textTheme.headlineMedium),
              _TagPill(label: isEnglish ? _enText(role) : role),
              _TagPill(label: isEnglish ? _enText(period) : period),
            ],
          ),
          SizedBox(height: isCompactMobile ? 12 : 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Text(
              isEnglish ? _enText(summary) : _portfolioVoice(summary),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: isCompactMobile ? 15 : 18,
                    height: isCompactMobile ? 1.55 : 1.65,
                  ),
            ),
          ),
          SizedBox(height: isCompactMobile ? 18 : 28),
          for (var i = 0; i < projects.length; i++) ...[
            _ProjectCaseStudyCard(project: projects[i], isMobile: isMobile),
            if (i != projects.length - 1)
              SizedBox(height: isCompactMobile ? 16 : 24),
          ],
        ],
      ),
    );
  }
}

class _ProjectCaseStudyCard extends StatelessWidget {
  const _ProjectCaseStudyCard({required this.project, required this.isMobile});

  final ProjectCaseStudy project;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;

    if (isMobile) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: isDark
              ? const LinearGradient(
                  colors: [Color(0xFF102131), Color(0xFF11293C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [Color(0xFFFFFFFF), Color(0xFFF4F9FD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(.08)
                : const Color(0xFFD2DFEA),
          ),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.fromLTRB(isCompactMobile ? 16 : 18,
                isCompactMobile ? 16 : 18, isCompactMobile ? 16 : 18, 8),
            childrenPadding: EdgeInsets.fromLTRB(isCompactMobile ? 16 : 18, 0,
                isCompactMobile ? 16 : 18, isCompactMobile ? 16 : 18),
            iconColor: const Color(0xFF7EE7D6),
            collapsedIconColor: const Color(0xFF7EE7D6),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEnglish ? _enText(project.title) : project.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: isCompactMobile ? 20 : 22),
                ),
                const SizedBox(height: 8),
                Text(
                  isEnglish ? _enText(project.subtitle) : project.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF7EE7D6),
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: project.chips
                      .take(5)
                      .map((chip) =>
                          _TagPill(label: isEnglish ? _enText(chip) : chip))
                      .toList(),
                ),
              ],
            ),
            children: [
              _NarrativeBlock(
                title: 'Reto',
                content: isEnglish
                    ? project.challenge
                    : _portfolioVoice(project.challenge),
              ),
              const SizedBox(height: 12),
              _NarrativeBlock(
                title: 'Mi papel',
                content: isEnglish
                    ? project.contribution
                    : _portfolioVoice(project.contribution),
              ),
              const SizedBox(height: 12),
              _NarrativeBlock(
                title: 'Puntos clave',
                bulletStyle: true,
                content: project.highlights.join('\n'),
              ),
              const SizedBox(height: 12),
              _ArchitectureBoard(layers: project.layers, isCompact: true),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF102131), Color(0xFF11293C)]
              : const [Color(0xFFFFFFFF), Color(0xFFF2F8FD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(.08)
              : const Color(0xFFD2DFEA),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFFAEC2D3).withOpacity(.24),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(isEnglish ? _enText(project.title) : project.title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontSize: 28)),
          const SizedBox(height: 8),
          Text(
            isEnglish ? _enText(project.subtitle) : project.subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isDark
                      ? const Color(0xFF7EE7D6)
                      : const Color(0xFF1C6771),
                  fontSize: 16,
                ),
          ),
          const SizedBox(height: 18),
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: isMobile ? 0 : 4,
                child: Column(
                  children: [
                    _NarrativeBlock(
                      title: 'Reto',
                      content: isEnglish
                          ? project.challenge
                          : _portfolioVoice(project.challenge),
                    ),
                    const SizedBox(height: 16),
                    _NarrativeBlock(
                      title: 'Mi papel',
                      content: isEnglish
                          ? project.contribution
                          : _portfolioVoice(project.contribution),
                    ),
                    const SizedBox(height: 16),
                    _NarrativeBlock(
                      title: 'Puntos clave',
                      bulletStyle: true,
                      content: project.highlights.join('\n'),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: project.chips
                          .map((chip) =>
                              _TagPill(label: isEnglish ? _enText(chip) : chip))
                          .toList(),
                    ),
                  ],
                ),
              ),
              SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
              Expanded(
                flex: isMobile ? 0 : 5,
                child: _ArchitectureBoard(layers: project.layers),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArchitectureBoard extends StatelessWidget {
  const _ArchitectureBoard({required this.layers, this.isCompact = false});

  final List<ArchitectureLayer> layers;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(isCompact ? 14 : 18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0B1824) : const Color(0xFFF8FBFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.08) : const Color(0xFFD2DFEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              isEnglish
                  ? _enText('Esquema de arquitectura')
                  : 'Esquema de arquitectura',
              style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: isCompact ? 12 : 16),
          for (var i = 0; i < layers.length; i++) ...[
            _ArchitectureLayerCard(layer: layers[i], isCompact: isCompact),
            if (i != layers.length - 1)
              Padding(
                padding: EdgeInsets.symmetric(vertical: isCompact ? 4 : 8),
                child: Center(
                  child: Icon(
                    isCompact
                        ? Icons.keyboard_double_arrow_down_rounded
                        : Icons.south_rounded,
                    color: const Color(0xFF6F8396),
                    size: isCompact ? 18 : 24,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _ArchitectureLayerCard extends StatelessWidget {
  const _ArchitectureLayerCard({required this.layer, this.isCompact = false});

  final ArchitectureLayer layer;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompact ? 12 : 16),
      decoration: BoxDecoration(
        color: layer.accent.withOpacity(.09),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: layer.accent.withOpacity(.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.isEnglishMode ? _enText(layer.title) : layer.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: layer.accent,
                  fontSize: isCompact ? 16 : 18,
                ),
          ),
          SizedBox(height: isCompact ? 8 : 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: layer.items
                .map(
                  (item) => Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: isCompact ? 10 : 12,
                        vertical: isCompact ? 7 : 8),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0E2230) : Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      context.isEnglishMode ? _enText(item) : item,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color:
                                isDark ? Colors.white : const Color(0xFF163247),
                            fontWeight: FontWeight.w600,
                            fontSize: isCompact ? 13 : null,
                          ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _NarrativeBlock extends StatelessWidget {
  const _NarrativeBlock({
    required this.title,
    required this.content,
    this.bulletStyle = false,
  });

  final String title;
  final String content;
  final bool bulletStyle;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnglish = context.isEnglishMode;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompactMobile ? 14 : 18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0C1B28) : const Color(0xFFF8FBFF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.06) : const Color(0xFFD2DFEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(isEnglish ? _enText(title) : title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          if (!bulletStyle)
            Text(
              isEnglish ? _enText(content) : content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: isCompactMobile ? 14 : 15,
                    height: isCompactMobile ? 1.55 : 1.65,
                  ),
            )
          else
            Column(
              children: content
                  .split('\n')
                  .map(
                    (line) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Icon(Icons.circle,
                                size: 6, color: Color(0xFF7EE7D6)),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              isEnglish ? _enText(line) : line,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: isCompactMobile ? 14 : 15,
                                    height: isCompactMobile ? 1.5 : 1.65,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _ProjectHighlights extends StatelessWidget {
  const _ProjectHighlights({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    const items = [
      HighlightData(
        title: 'Integra · Power Platform',
        body:
            'Construí soluciones de digitalización de procesos conectadas a datos de negocio y automatización sobre ecosistema Microsoft.',
        tags: ['Power Apps', '.NET', 'SharePoint'],
      ),
      HighlightData(
        title: 'Integra · Sensorización on premise',
        body:
            'Diseñé y trabajé en un proyecto más arquitectónico: sensórica, IA, actuadores, backend Java, datos temporales, visualización y OpenShift.',
        tags: ['IoT', 'Kafka', 'OpenShift'],
      ),
      HighlightData(
        title: 'ITIX · Flota de cisternas',
        body:
            'Desarrollé una plataforma full stack con trazabilidad física, seguridad mediante NFC y QR, eventos de negocio y control de contaminación.',
        tags: ['Flutter', 'Spring Security', 'Kafka'],
      ),
      HighlightData(
        title: 'Calypso · Sensores de viento',
        body:
            'Llevé dos apps Flutter conectadas a hardware: telemetría BLE/LoRa, gráficas, calibración y actualización de dispositivos vía BLE.',
        tags: ['Flutter', 'BLE', 'Odoo'],
      ),
      HighlightData(
        title: 'Abai · Salud pública',
        body:
            'Trabajé en modernización de legado para administración pública: Java 21, Angular-Liferay, Spring Boot y evolución de XML a REST/JSON.',
        tags: ['Java 21', 'Liferay', 'REST'],
      ),
      HighlightData(
        title: 'Mercadona IT · RRHH corporativo',
        body:
            'Participé en arquitectura hexagonal, Kafka, despliegues enterprise y colaboración a gran escala en sistemas clave de negocio.',
        tags: ['Hexagonal', 'Kafka', 'CloudBees'],
      ),
      HighlightData(
        title: 'Akkodis · Routing ferroviario',
        body:
            'Me asenté en mensajería JMS, keepalives, debugging experto y calidad extrema sobre una plataforma crítica para ADIF.',
        tags: ['JMS', 'Angular', 'SonarQube'],
      ),
    ];
    return Wrap(
      spacing: 18,
      runSpacing: 18,
      children: items
          .map(
            (item) => SizedBox(
              width: isMobile ? double.infinity : 400,
              child: Container(
                padding: EdgeInsets.all(isCompactMobile ? 16 : 22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    colors: isDark
                        ? const [Color(0xFF122434), Color(0xFF10202E)]
                        : const [Color(0xFFFFFFFF), Color(0xFFF2F8FD)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withOpacity(.08)
                        : const Color(0xFFD2DFEA),
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: const Color(0xFFAEC2D3).withOpacity(.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(isEnglish ? _enText(item.title) : item.title,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Text(isEnglish ? _enText(item.body) : item.body,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: isCompactMobile ? 14 : 15,
                              height: isCompactMobile ? 1.5 : 1.65,
                            )),
                    SizedBox(height: isCompactMobile ? 14 : 18),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: item.tags
                          .map((tag) =>
                              _TagPill(label: isEnglish ? _enText(tag) : tag))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ClosingBanner extends StatelessWidget {
  const _ClosingBanner({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    final isEnglish = context.isEnglishMode;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompactMobile
          ? 18
          : isMobile
              ? 24
              : 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        gradient: const LinearGradient(
          colors: [Color(0xFFB5FF6D), Color(0xFF69E1D6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Wrap(
        spacing: 18,
        runSpacing: 18,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEnglish
                      ? '© 2026 Victor Tejero Millaruelo. All rights reserved.'
                      : '© 2026 Victor Tejero Millaruelo. Todos los derechos reservados.',
                  style: const TextStyle(
                    color: Color(0xFF12303E),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  isEnglish
                      ? 'Designed and built in Flutter Web, with a focus on architecture, motion and technical storytelling.'
                      : 'Diseñado y desarrollado en Flutter Web, con foco en arquitectura, movimiento y narrativa técnica.',
                  style: const TextStyle(
                    color: Color(0xFF12303E),
                    fontSize: 15,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return Container(
      padding: EdgeInsets.all(isCompactMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xCC0C1B28) : const Color(0xF4FFFFFF),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.08) : const Color(0xFFBFD0DE),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFFB7C8D8).withOpacity(.28),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: child,
    );
  }
}

class _NavPill extends StatelessWidget {
  const _NavPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Ink(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF11283A) : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(.08)
                : const Color(0xFFBFD0DE),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: isCompactMobile ? 14 : 16,
              vertical: isCompactMobile ? 10 : 12),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white : const Color(0xFF163247),
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFFB5FF6D) : const Color(0xFF0E2431);
    final fgColor = isDark ? const Color(0xFF072033) : Colors.white;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? const [Color(0xFFB5FF6D), Color(0xFF7EE7D6)]
                : const [Color(0xFF163247), Color(0xFF214D6A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isDark ? const Color(0xFFD8FFAE) : const Color(0xFF2D5C7A),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: bgColor.withOpacity(.32),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: isCompactMobile ? 16 : 20,
              vertical: isCompactMobile ? 12 : 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: fgColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, color: fgColor, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompactMobile = MediaQuery.of(context).size.width < 560;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Ink(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF102131) : const Color(0xFFE8F1F8),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(.09)
                : const Color(0xFFBFD0DE),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: isCompactMobile ? 16 : 20,
              vertical: isCompactMobile ? 12 : 14),
          child: Text(
            label,
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF163247),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _AccentChip extends StatelessWidget {
  const _AccentChip({required this.label, required this.accent});

  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withOpacity(.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: accent.withOpacity(.28)),
      ),
      child: Text(label,
          style: TextStyle(color: accent, fontWeight: FontWeight.w700)),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnglish = context.isEnglishMode;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF11283A) : Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.07) : const Color(0xFFC7D6E3),
        ),
      ),
      child: Text(
        isEnglish ? _enText(label) : label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isDark ? Colors.white : const Color(0xFF163247),
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnglish = context.isEnglishMode;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0D2030) : const Color(0xFFF8FBFF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color:
              isDark ? Colors.white.withOpacity(.06) : const Color(0xFFD2DFEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(isEnglish ? _enText(title) : title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          Text(
            isEnglish ? _enText(content) : content,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _ProfilePortrait extends StatelessWidget {
  const _ProfilePortrait();

  static const _imagePath = 'assets/profile/me.jpeg';

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.isEnglishMode;
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: AspectRatio(
        aspectRatio: .88,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF173245), Color(0xFF0F2230)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withOpacity(.12)),
          ),
          child: Image.asset(
            _imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                padding: const EdgeInsets.all(24),
                color: const Color(0xFF102433),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.portrait_rounded,
                      size: 54,
                      color: Color(0xFF7EE7D6),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      isEnglish ? 'My photo goes here' : 'Mi foto va aquí',
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isEnglish
                          ? 'I can add an image at\nassets/profile/me.png'
                          : 'Puedo añadir una imagen en\nassets/profile/me.png',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AuroraBackground extends StatefulWidget {
  const _AuroraBackground({required this.isDarkMode});

  final bool isDarkMode;

  @override
  State<_AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<_AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: widget.isDarkMode
                      ? const [
                          Color(0xFF07111A),
                          Color(0xFF091A27),
                          Color(0xFF08121C)
                        ]
                      : const [
                          Color(0xFFF4F7FB),
                          Color(0xFFE8F1F8),
                          Color(0xFFF8FBFF)
                        ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _GridGlowPainter(progress: t),
                ),
              ),
            ),
            Align(
              alignment: Alignment(-1.05 + math.sin(t * math.pi * 2) * .12,
                  -0.92 + math.cos(t * math.pi * 2) * .08),
              child: const _BlurOrb(size: 360, color: Color(0xFF32D7C6)),
            ),
            Align(
              alignment: Alignment(1.02 + math.cos(t * math.pi * 2) * .08,
                  -0.38 + math.sin(t * math.pi * 2) * .12),
              child: const _BlurOrb(size: 300, color: Color(0xFFB5FF6D)),
            ),
            Align(
              alignment: Alignment(-0.15 + math.sin(t * math.pi * 2) * .1,
                  1.05 + math.cos(t * math.pi * 2) * .06),
              child: const _BlurOrb(size: 340, color: Color(0xFFFF9D7A)),
            ),
          ],
        );
      },
    );
  }
}

class _GridGlowPainter extends CustomPainter {
  const _GridGlowPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = const Color(0xFF8FB4C7).withOpacity(.06)
      ..strokeWidth = 1;

    const spacing = 42.0;
    final offset = progress * spacing;

    for (double x = -spacing; x < size.width + spacing; x += spacing) {
      canvas.drawLine(
          Offset(x + offset, 0), Offset(x + offset, size.height), grid);
    }
    for (double y = -spacing; y < size.height + spacing; y += spacing) {
      canvas.drawLine(
          Offset(0, y + offset), Offset(size.width, y + offset), grid);
    }

    final sweep = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFF7EE7D6).withOpacity(.08),
          Colors.transparent,
        ],
        stops: const [0, .5, 1],
        begin: Alignment(-1 + progress * 2, -1),
        end: Alignment(1 + progress * 2, 1),
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sweep);
  }

  @override
  bool shouldRepaint(covariant _GridGlowPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _BlurOrb extends StatelessWidget {
  const _BlurOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                color: color.withOpacity(.22),
                blurRadius: 120,
                spreadRadius: 24),
          ],
        ),
      ),
    );
  }
}

class FreelanceServiceData {
  const FreelanceServiceData({
    required this.esTitle,
    required this.enTitle,
    required this.esDescription,
    required this.enDescription,
    required this.esRate,
    required this.enRate,
    required this.esScope,
    required this.enScope,
  });

  final String esTitle;
  final String enTitle;
  final String esDescription;
  final String enDescription;
  final String esRate;
  final String enRate;
  final String esScope;
  final String enScope;
}

class SkillData {
  const SkillData(
      {required this.title, required this.description, required this.tags});

  final String title;
  final String description;
  final List<String> tags;
}

class ProjectCaseStudy {
  const ProjectCaseStudy({
    required this.title,
    required this.subtitle,
    required this.challenge,
    required this.contribution,
    required this.highlights,
    required this.chips,
    required this.layers,
  });

  final String title;
  final String subtitle;
  final String challenge;
  final String contribution;
  final List<String> highlights;
  final List<String> chips;
  final List<ArchitectureLayer> layers;
}

class ArchitectureLayer {
  const ArchitectureLayer({
    required this.title,
    required this.items,
    required this.accent,
  });

  final String title;
  final List<String> items;
  final Color accent;
}

class HighlightData {
  const HighlightData(
      {required this.title, required this.body, required this.tags});

  final String title;
  final String body;
  final List<String> tags;
}
