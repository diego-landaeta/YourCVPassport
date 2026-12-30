# Despliegue de la rama de correcciones (informe de testeo + seguridad)

El orden importa: el frontend nuevo lee la vista `profiles_full`, la vista
`public_stamps` y la columna `is_premium`, que crean las migraciones de la fase 1.
Si se sube el frontend antes, los CV públicos muestran "Perfil no encontrado" y el
dashboard falla (`42703 column is_premium does not exist`).

Cada migración explica en su cabecera su orden, qué revisar antes y cómo revertir.

## 0. Antes de empezar

- [ ] Copia de seguridad de la base de datos (Supabase → Database → Backups).
- [ ] Rotar las claves que estuvieron expuestas: `service_role` de Supabase, la API
      key de Gemini y la de Resend (Resend deja de usarse; revocarla).
- [ ] Revocar ya en producción la RPC `increment` (abierta a `anon`):
      ```sql
      select oid::regprocedure from pg_proc where proname = 'increment';
      revoke execute on function public.increment(<firma>) from public, anon, authenticated;
      ```

## 1. Secretos de las Edge Functions

`supabase secrets set ...` o Project Settings → Edge Functions. Nunca en el repo ni
en variables `VITE_*`.

| Secreto | Obligatorio | Uso |
|---|---|---|
| `BREVO_API_KEY` | sí | Todos los correos (`_shared/email.ts`) y el boletín |
| `SENDER_EMAIL` | recomendado | Remitente, p. ej. `no-reply@yourcvpassport.com` |
| `BREVO_SENDER_NAME`, `BREVO_SENDER_EMAIL` | opcional | Nombre y remitente del boletín |
| `BREVO_NEWSLETTER_LIST_ID` | sí (boletín) | Lista de Brevo del boletín |
| `BREVO_DOI_TEMPLATE_ID`, `BREVO_DOI_TEMPLATE_ID_EN` | sí (boletín) | Plantillas de doble opt-in ES/EN |
| `PRESS_INBOX_EMAIL` | sí (prensa) | Buzón que recibe el formulario de prensa |
| `ANTHROPIC_API_KEY` | sí | IA (Claude; ya no está en el frontend). Sustituye a `GEMINI_API_KEY` desde el 29/10/2026 |
| `UPSTASH_REDIS_REST_URL`, `UPSTASH_REDIS_REST_TOKEN` | recomendado | Rate limit (sin ellos no limita) |
| `VERIFICATION_CODE_SECRET` | recomendado | Firma de códigos de verificación (si falta, usa la service role) |
| `TWILIO_ACCOUNT_SID`, `TWILIO_AUTH_TOKEN`, `TWILIO_PHONE_NUMBER` | si hay SMS | Verificación por SMS |
| `CORS_EXTRA_ORIGINS` | opcional | Orígenes extra separados por comas (p. ej. staging) |
| `APP_URL` | opcional | Por defecto `https://yourcvpassport.com` |
| `BILLING_ENABLED` | para cobrar | Interruptor de los pagos. Sin `true` no se cobra nada aunque estén las claves de Stripe. Se pone el último. Ver `docs/pagos-stripe.md` |
| `BILLING_TEST_USER_IDS` | opcional | UUID de cuentas de prueba separados por comas: con clave de prueba de Stripe, solo ellas pueden pagar |
| `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET` | para cobrar | Pagos con Stripe. Sin ellos los pagos quedan «muy pronto» y nada se rompe. Ver `docs/pagos-stripe.md` |
| `STRIPE_PRICE_PRO_MONTHLY`, `STRIPE_PRICE_PRO_ANNUAL`, `STRIPE_PRICE_STARTER_MONTHLY`, `STRIPE_PRICE_STARTER_ANNUAL`, `STRIPE_PRICE_GROWTH_MONTHLY`, `STRIPE_PRICE_GROWTH_ANNUAL`, `STRIPE_PRICE_CREDITS_50`, `STRIPE_PRICE_CREDITS_150`, `STRIPE_PRICE_CREDITS_300`, `STRIPE_PRICE_CREDITS_1000` | para cobrar | Price IDs de Stripe de cada producto (EUR). Un producto sin su price sigue «muy pronto» |

- [ ] Brevo: autenticar el dominio `yourcvpassport.com` (registros SPF, DKIM y DMARC
      que da Brevo en Senders & IP → Domains). Sin esto los correos van a spam.
- [ ] Brevo: crear la lista del boletín y las plantillas de doble opt-in.

### Supabase Auth (que ningún correo ni enlace muestre "Supabase")

- [ ] Authentication → URL Configuration: `Site URL` = `https://yourcvpassport.com`;
      `Redirect URLs` con `https://yourcvpassport.com/**` y `https://www.yourcvpassport.com/**`.
- [ ] Authentication → SMTP Settings: SMTP de Brevo, remitente
      `YourCVPassport <no-reply@yourcvpassport.com>` (cubre los correos que envía
      Supabase por su cuenta: cambio de email, invitaciones desde el dashboard).
- [ ] Authentication → Email Templates (Confirm signup, Invite, Magic Link, Change Email,
      Reset Password): enlazar a `{{ .SiteURL }}/<ruta>?token_hash={{ .TokenHash }}&type=<tipo>`
      en vez de `{{ .ConfirmationURL }}` (rutas `/confirm`, `/recovery`, `/callback`).
- [ ] Desplegar las funciones de correo (sección 3) a la vez o después del frontend
      (sección 4): el frontend actual no entiende los enlaces `?token_hash=`.

## 2. Migraciones de la fase 1 (aditivas, compatibles con el frontend actual)

En el SQL editor, en este orden:

- [ ] `20261005_rpc_validar_usuario.sql`
- [ ] `20261005_proteger_datos_profiles.sql`
- [ ] `20261005_proteger_evidencia_stamps.sql`
- [ ] `20261005_cerrar_politicas_abiertas.sql`
- [ ] `20261005_revocar_send_email_notification.sql`
- [ ] `20261005_recalcular_contadores_feed.sql`
- [ ] `20261007_seguridad_empresas.sql` (aborta si falta la primera)
- [ ] `20261008_stamps_insert_solo_pendiente.sql` (un usuario ya no puede crearse sellos VERIFIED)
- [ ] `20261009_proteger_datos_companies.sql` (vista `companies_full` para miembros,
      creador y admin; aborta si falta `20261007_seguridad_empresas.sql`)

## 3. Edge Functions

- [ ] `translate-texts` y `translate-profile` (`--no-verify-jwt`), y **después**
      `20261005_cerrar_escritura_text_translations.sql` y
      `20261005_cerrar_escritura_profile_translations.sql`.
- [ ] `./supabase/functions/deploy-signup.sh` (signup).
- [ ] `./supabase/functions/deploy.sh` (verificación, contraseña, magic link,
      reenvío de confirmación, registro de empresa). Exige `BREVO_API_KEY` en el entorno.
- [ ] Borrar las funciones retiradas, que siguen desplegadas con el código antiguo
      (Resend): `supabase functions delete send-email` y
      `supabase functions delete send-lead-notification`. Ver
      `supabase/functions/EMAIL.md`.
- [ ] `supabase functions deploy newsletter-contact --no-verify-jwt`
- [ ] `./supabase/functions/deploy-export-pdf.sh` y `export-docx`
- [ ] El resto de funciones modificadas: `admin-create-managed-profile`,
      `ai-cv-assistant`, `ai-optimize-description`, `get-public-profile`,
      `track-analytics`, `sitemap`.
- [ ] Pagos (después de `20261118_pagos_stripe.sql`): `create-checkout-session`,
      `create-portal-session`, `get-billing-status` y `stripe-webhook --no-verify-jwt`.
      Sin `BILLING_ENABLED=true` (o sin los secretos de Stripe) quedan durmientes. Pasos de Stripe y pruebas en
      `docs/pagos-stripe.md`.

## 4. Frontend

- [ ] `npm run build`. Comprobar que en `dist/` no hay claves (`GEMINI`, `service_role`,
      `re_`, `xkeysib-`).
- [ ] Subir `dist/` (FileZilla).
- [ ] nginx: aplicar `nginx/*.conf` (cabeceras de seguridad, CSP en `Report-Only`,
      redirección www → apex, `no-cache` en `index.html`) y `nginx -t && systemctl reload nginx`.
- [ ] Reiniciar `server.mjs` (SSR de `/cv/:slug`).

## 5. Migraciones de la fase 2 (después del frontend y las funciones)

- [ ] `20261005_privatizar_company_documents.sql`
- [ ] `20261006_cerrar_columnas_privadas_profiles_stamps.sql`. Quita a `anon` las
      columnas privadas de `profiles` y las políticas públicas de `stamps`. Revisar
      antes los avisos (WARNING) que imprime.
- [ ] `20261009b_cerrar_columnas_privadas_companies.sql`. Deja a `anon` y `authenticated`
      solo `id`, `company_name` y `logo_url` de `companies` (el resto, por
      `companies_full`). Solo con el frontend nuevo ya subido: con el antiguo, el panel
      de empresa y el de admin de empresas dejan de cargar. Revisar los avisos (WARNING).

## 6. Google y comprobaciones finales

- [ ] Pantalla de consentimiento OAuth (Google Cloud → APIs & Services → OAuth consent
      screen → Branding): nombre "YourCVPassport", logo, dominio autorizado
      `yourcvpassport.com` (verificado en Search Console), enlaces a `/privacy` y
      `/terms`. Publicar y enviar a verificación. Hasta que Google la apruebe, el
      consentimiento sigue mostrando `*.supabase.co`. Para quitarlo del todo hace
      falta un dominio propio para Supabase Auth (Custom Domain, plan de pago).
- [ ] Abrir sin sesión un CV público (`/cv/<slug>`), el feed `/comunidad` y una oferta.
- [ ] Registro, login, recuperación de contraseña y boletín: el correo llega por Brevo.
- [ ] Un admin entra y va directo a `/admin`.
- [ ] Descargar el PDF de un CV largo: sin cortes de texto entre páginas.
- [ ] Search Console: reenviar `sitemap.xml`.
