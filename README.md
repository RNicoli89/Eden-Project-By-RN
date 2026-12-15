# Eden Bilingual School Garden — V1

Portal privado para administración escolar. Esta versión está separada del prototipo anterior y del despliegue de producción que ya existía.

## Funciones

- Panel general con alumnos inscritos, matrículas, ingresos y saldos del año elegido.
- Filtro global por año escolar, incluida la vista **Todo el historial**. Los expedientes, matrículas, cargos y recibos quedan agrupados por año escolar.
- Expedientes permanentes, dos contactos familiares, notas y foto tomada desde el teléfono o cargada como JPG, PNG o WebP de hasta 5 MB.
- Matrícula manual con opción **Prematrícula** y precio configurable por alumno. Registrar una matrícula crea el cargo pendiente sin obligar a recibir un pago.
- Cargos individuales y conceptos personalizados **Otros**, aplicables a un alumno, a un grado o a todos los inscritos en el año elegido. La vista previa estima el número y monto y omite cargos duplicados con el mismo concepto y vencimiento.
- Tarifas institucionales en lempiras, que se pueden ajustar en Configuración. El personal puede guardar precios especiales por alumno para cargos futuros.
- Registro de pagos en efectivo o transferencia, selección manual de cargos, pagos parciales y anticipos.
- Recargos configurables, días de gracia y opción para exonerar un recargo dejando el motivo.
- Recibos internos consultables posteriormente, desde Recibos y desde el perfil del alumno, con impresión o guardado en PDF.
- Reportes por año escolar, mes, trimestre calendario (enero–marzo, abril–junio, julio–septiembre, octubre–diciembre) y fechas personalizadas.
- Carné con frente y reverso, foto del alumno y contacto familiar. La impresión está preparada al tamaño CR80 de 85.6 × 54 mm.
- Eliminación permanente de expedientes con confirmación del código del alumno.

## Primer acceso

1. Abre el portal e ingresa tu correo autorizado: robertonicoli89@gmail.com o marher454@gmail.com.
2. Si aún no tienes contraseña, selecciona **Crear contraseña por primera vez**, escribe una contraseña propia y revisa tu correo para confirmar la cuenta.
3. Si ya tenías cuenta pero no recuerdas la contraseña, usa **Olvidé mi contraseña**.
4. Inicia sesión. La aplicación y las políticas RLS de Supabase limitan el acceso a esos dos correos; no se usa una clave administrativa en el navegador.

Si el correo de confirmación no llega, revisa el correo no deseado y las URL de redirección configuradas en Auth del proyecto Supabase.

## Configuración de despliegue

El proyecto Vercel necesita estas variables para producción y vista previa:

- VITE_SUPABASE_URL: URL API del proyecto nuevo de V1.
- VITE_SUPABASE_PUBLISHABLE_KEY: clave pública del proyecto nuevo de V1.

La clave pública no es una clave administrativa. Las tablas y fotos requieren sesión y están protegidas por RLS. Nunca agregues service_role, contraseñas ni datos personales al repositorio.

Para desarrollo local, copia .env.example a .env.local y usa la clave pública del proyecto de V1. No subas .env.local al repositorio.

## Tarifas y prematrícula

Precios iniciales en lempiras: prematrícula L 1,000; matrícula L 2,200; libros L 4,500 para 1ro–6to y L 3,500 para Kinder/Preparatoria; camisa polo L 450; uniforme de física L 650; mantenimiento de aires y uso de mobiliario L 700; mensualidad L 1,720. La administración puede editar estas tarifas y registrar un monto especial por alumno.

Configura en **Configuración** la fecha inicial y final de la prematrícula. La fecha final incluye ese día. La V1 no prematricula automáticamente a ningún alumno.

## Datos

Los datos operativos residen en el proyecto Supabase nuevo de V1. La base de datos del proyecto fuente y el despliegue anterior permanecen intactos. El archivo de origen está aislado en el nuevo proyecto. Los cargos repetidos que no pudieron conciliarse quedaron archivados y no forman parte de los saldos activos. Los expedientes cuya identidad requiere confirmación aparecen marcados para revisión.

## Impresión

Desde el expediente abre **Carné imprimible** o **Historial de recibos**. Al imprimir el carné se preparan el frente y el reverso en páginas separadas para impresión a doble cara; si la impresora no permite dúplex, imprime cada página y voltea el plástico. El recibo es un comprobante interno, no fiscal.

## Desarrollo

Comandos para desarrollo local: npm install, npm run dev y npm run build.

Vercel sirve la carpeta dist generada por Vite. El proyecto de Vercel de V1 utiliza este repositorio y permanece separado del proyecto anterior.

