# Control de Alquileres

Programa para controlar los alquileres de un edificio: inquilinos, pagos mensuales, exoneraciones,
días de atraso, saldos y la planilla Excel con una hoja por departamento.

- Se usa desde la dirección web de este repositorio (GitHub Pages) y se instala como aplicación
  en Windows (Edge), Android (Chrome) e iPhone/iPad (Safari).
- Funciona sin Internet. Con Internet sincroniza los datos entre todos los equipos (Supabase).
- Cuando se publica una versión nueva, cada equipo muestra el aviso «Hay una nueva versión».

Los datos de los inquilinos **no** están en este repositorio: se guardan en cada equipo y en Supabase,
protegidos con usuario y contraseña.

`configuracion/supabase.sql` crea la tabla de sincronización (se ejecuta una sola vez en Supabase).

Creado por Ivan Baez · San Lorenzo - Paraguay
