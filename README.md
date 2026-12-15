# Eden Bilingual School Garden — V1

Portal administrativo privado para la administración escolar. Esta aplicación es una V1 funcional separada del prototipo y del despliegue de producción anterior.

## Funciones

- Panel general con matrículas, cobros, saldos y actividad reciente.
- Expedientes permanentes de alumnos, dos contactos familiares y notas.
- Foto del alumno: captura desde la cámara del teléfono o carga de imagen JPG, PNG o WebP de hasta 5 MB.
- Matrículas por ciclo; la prematrícula y la matrícula pueden guardarse sin registrar un pago.
- Cobros escolares individuales. Los libros se validan contra el grado del ciclo.
- Registro de pagos en efectivo o transferencia, selección manual de cargos, pagos parciales, pagos anticipados y anticipos sin asignar.
- Precios especiales guardados por alumno, concepto y ciclo, incluidos cargos futuros.
- Recargos configurables, periodo de gracia y registro de exoneraciones con motivo.
- Comprobantes internos consultables desde el listado de recibos o el expediente, imprimibles y guardables como PDF.
- Carné escolar con frente y reverso, foto y datos familiares, listo para imprimir a doble cara.
- Reportes imprimibles y configuración de ciclos, tarifas, vigencia de prematrícula y recargos.
- Eliminación permanente de expedientes con confirmación mediante el código del alumno.

## Primer acceso

1. El equipo autorizado abre el portal y elige **Crear contraseña por primera vez** para `robertonicoli89@gmail.com`.
2. Confirma la cuenta desde el correo recibido y vuelve al portal para iniciar sesión.
3. La aplicación comprueba el correo autorizado y Supabase RLS vuelve a comprobarlo en cada consulta. No se usa una clave administrativa en el navegador.

Si el correo de confirmación no llega, revisa la carpeta de correo no deseado y la configuración de URL de redirección de Auth del proyecto Supabase.

## Configuración de despliegue

El proyecto Vercel necesita estas dos variables de entorno para producción y vista previa:

- `VITE_SUPABASE_URL`: URL API del proyecto de V1.
- `VITE_SUPABASE_PUBLISHABLE_KEY`: clave pública/publishable del proyecto de V1.

La clave publishable no es una clave administrativa. Las tablas y fotos se protegen mediante políticas RLS y acceso autenticado al correo autorizado. Nunca agregues `service_role`, contraseñas ni datos personales al repositorio.

Para desarrollo local, copia `.env.example` a `.env.local` y agrega la clave publishable desde la configuración del proyecto. El repositorio no debe contener `.env.local`.

## Precios iniciales

Importes en lempiras: prematrícula L 1,000; matrícula L 2,200; libros L 4,500 para 1ro–6to y L 3,500 para Kinder/Preparatoria; camisa polo L 450; uniforme de física L 650; mantenimiento de aires y uso de mobiliario L 700; mensualidad L 1,720. La administración puede editar las tarifas institucionales y guardar un monto especial por estudiante.

El periodo de prematrícula queda apagado hasta que se configuren fechas de inicio y vencimiento en **Configuración**. La fecha final es inclusiva. Las prematrículas 2027 se ingresan manualmente; no se promueven ni crean matrículas de forma automática.

## Datos migrados

Los datos operativos residen en el proyecto nuevo de Supabase. Los datos fuente de EBSG no se modifican. La copia completa original está en un esquema privado de archivo en el proyecto nuevo. Cargos mensuales repetidos que no podían conciliarse se mantienen archivados y no se suman a los saldos operativos. Los expedientes de identidad no inequívoca se señalan para revisión manual. La V1 no contiene registros de prueba generados por la interfaz.

## Impresión

Desde un expediente abre **Carné imprimible** o **Historial de recibos**. El botón **Imprimir / guardar PDF** abre el diálogo del dispositivo; se puede imprimir o elegir guardar en PDF. Para carné a doble cara, configura impresión en ambas caras si la impresora lo permite; si no, imprime cada lado por separado.

## Desarrollo

```sh
npm install
npm run dev
npm run build
```

Vercel sirve el contenido de `dist/` con Vite. El proyecto de Vercel de V1 usa este repositorio y permanece separado del proyecto anterior.

