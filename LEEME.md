# Checklist Eje Cafetero · cómo publicarla

## 1. Supabase (guarda las listas)
1. Entra a supabase.com y crea un proyecto nuevo (plan gratis).
2. Ve a **SQL Editor → New query**, pega todo `supabase.sql` y dale **Run**.
3. Ve a **Project Settings → API** y copia:
   - **Project URL** (ej. `https://abcd1234.supabase.co`)
   - **anon public key**
4. Abre `index.html` y pégalos en las dos líneas de configuración del principio del script:
   `SUPABASE_URL` y `SUPABASE_ANON_KEY`.

La anon key está hecha para ir en páginas públicas. Las reglas del SQL solo dejan leer y guardar las listas de Cristian, Yaneth y Eliana, y nadie puede borrar.

## 2. GitHub Pages (la página)
1. Crea un repositorio público, por ejemplo `checklist-eje-cafetero`.
2. Sube `index.html` a la raíz.
3. **Settings → Pages → Deploy from a branch → main / (root) → Save**.
4. En uno o dos minutos queda en `https://TU-USUARIO.github.io/checklist-eje-cafetero/`.

## Cómo se usa
- Cada uno abre el enlace y escoge su nombre (el celular lo recuerda).
- La primera vez marca lo que necesita de las 50 cosas y le da **Armar mi lista**.
- Luego marca **Lo tengo** y **Empacado**, pone notas y agrega cosas propias.
- En las pestañas de los otros se ven sus listas en solo lectura.
- Desde el 25 de diciembre la página muestra el aviso de revisión y el filtro "Solo lo que falta empacar" ayuda a cerrar.
