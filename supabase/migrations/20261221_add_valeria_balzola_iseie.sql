-- ============================================================================
-- SEED: Directora ISEIE · Valeria Balzola (Asesoría de imagen y colorimetría)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [FICHA] https://iseie.com/director/valeria-balzola/ y su ficha de directora en la carpeta de
--     directores de ISEIE (bio, máster, vídeo de presentación, LinkedIn)
--   · [WEB] valeriabalzola.com: sobre mí (italiana de Sanremo, de madre peruana; ha vivido en
--     Londres, Bournemouth y Madrid y vive en Barcelona; diez años en empresas internacionales;
--     formada en asesoría de imagen y análisis del color en Italia y Barcelona), servicios y filosofía
--   · Instagram @valeriabalzola
--   · LinkedIn https://www.linkedin.com/in/valeria-balzola-72889b145/ (solo se enlaza)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: noviembre de 2026 (ficha). Ninguna fuente da fechas de su etapa en
-- marketing, de su actividad como asesora ni de su formación: van en el resumen y en
-- CERTIFICATION sin fecha. Idiomas: italiano nativo (web); el español no tiene nivel en ninguna
-- fuente y va sin nivel; del inglés no hay nivel y no se pone.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/11/IMG_9445-1.jpeg
--
-- ⚠️  PREREQUISITO: usuario en Auth (valeria.balzola@iseie.com); aborta si no existe.
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'valeria-balzola';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Valeria Balzola
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'valeria.balzola@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario valeria.balzola@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Valeria Balzola',
  headline = 'Asesora de imagen y especialista en análisis de color (armocromía) · Creadora del método «amoRcromia» · Directora en ISEIE',
  summary = 'Asesora de imagen italiana, de Sanremo, formada en asesoría de imagen y análisis del color entre Italia y Barcelona. Ha vivido en Londres, Bournemouth y Madrid, y hoy trabaja desde Barcelona con clientes de distintas ciudades de Europa. Antes de dedicarse a la imagen pasó diez años en marketing en empresas internacionales entre Madrid y Barcelona, los cinco últimos en el sector de la belleza. Su práctica abarca el análisis de color, el estudio de la forma del rostro y del cuerpo, la organización del armario, el personal shopper y la definición del estilo personal. Con su concepto «amoRcromia» une la armonía del color y el amor propio. Organiza talleres y sesiones con empresas y marcas, entre ellas sesiones de armocromía para empleados de The Walt Disney Company en Milán.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Barcelona, Cataluña, España', country_code = 'ES',
  slug = 'valeria-balzola', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Valeria Balzola · Asesora de imagen y colorimetría · ISEIE',
  meta_description = 'Asesora de imagen especializada en análisis de color y armocromía, formada entre Italia y España. Dirige el Máster en Asesoría de Imagen Avanzada de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/be69e108-a68e-4c17-b1cf-d3d02c224974-1797870191620.jpg',
  linkedin_url = 'https://www.linkedin.com/in/valeria-balzola-72889b145/',
  instagram_url = 'https://www.instagram.com/valeriabalzola/',
  portfolio_url = 'https://www.valeriabalzola.com/'
WHERE id = p;

-- STAGE 2: EXPERIENCES [FICHA]
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza el máster con una perspectiva práctica e internacional basada en la atención personalizada, el análisis cromático y la colaboración con el sector de la belleza: el color, la armonía y el estilo aplicados a las necesidades y los objetivos de cada cliente.', 1);

-- STAGE 4: LANGUAGES [WEB]
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Italiano', 'Native', true, 1),
  (p, 'Español', NULL, false, 2);

-- STAGE 5: SKILLS [FICHA] [WEB]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Análisis de color (armocromía)', 'EXPERT', 1),
  (p, 'Método de las cuatro estaciones cromáticas', 'EXPERT', 2),
  (p, 'Asesoría de imagen personal', 'EXPERT', 3),
  (p, 'Análisis de la forma del rostro', 'EXPERT', 4),
  (p, 'Análisis de la forma del cuerpo', 'EXPERT', 5),
  (p, 'Definición del estilo personal', 'EXPERT', 6),
  (p, 'Organización del armario por paleta', 'ADVANCED', 7),
  (p, 'Personal shopper', 'ADVANCED', 8),
  (p, 'Talleres y sesiones para empresas', 'ADVANCED', 9),
  (p, 'Marketing en el sector de la belleza', 'ADVANCED', 10),
  (p, 'Comunicación de marca', 'ADVANCED', 11),
  (p, 'Asesoría de imagen online', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programa que dirige, método y servicios
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/masters/master-en-asesoria-de-imagen-avanzada-colorimetria-profesional/', 1),
  (p, 'Análisis del color «amoRcromia»', 'Su concepto de análisis del color, que combina la armonía cromática con el amor propio: paleta según el tono de piel, ojos, cabello y barba, con reflejos de cabello, maquillaje, cejas, accesorios y metales. Sesión de hora y media.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 2),
  (p, 'Análisis de la forma del rostro y del cuerpo', 'Estudio de proporciones para orientar accesorios, gafas, cortes de cabello, maquillaje y prendas.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 3),
  (p, 'Organización del armario y personal shopper', 'Fondo de armario según la paleta y el estilo, y selección de prendas clave para renovarlo de forma consciente.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 4),
  (p, 'Sesiones de armocromía en The Walt Disney Company (Milán)', 'Sesiones de análisis de color para empleados de la compañía.', 'OTHER', NULL, 5);

-- STAGE 6b: PORTFOLIO · vídeo [FICHA]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Presentación del Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', 'Vídeo de presentación para ISEIE Innovation School.', 'VIDEO', 'https://youtu.be/CyBxvI6x-20', 6);

-- STAGE 7: PORTFOLIO · formación [WEB] (sin fecha ni centro en las fuentes)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Formación en asesoría de imagen y análisis del color', 'Formación en Italia y Barcelona', NULL, NULL, 'CERTIFICATION', 11);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'valeria.balzola@iseie.com');
