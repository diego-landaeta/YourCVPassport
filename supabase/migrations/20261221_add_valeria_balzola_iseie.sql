-- ============================================================================
-- SEED: Directora ISEIE · Valeria Balzola (Asesoría de imagen y colorimetría)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseie.com/director/valeria-balzola/ (bio, programa y LinkedIn)
--   · LinkedIn https://www.linkedin.com/in/valeria-balzola-72889b145/ (21/12/2026: pide iniciar
--     sesión, no se pudo leer; solo se enlaza)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen.
--
-- Fecha de ISEIE: aproximada (noviembre de 2026, cuando se publicó su ficha en iseie.com).
-- Marketing (diez años, Madrid y Barcelona) y su práctica de asesoría: sin fechas, van en el resumen.
-- Idiomas: la ficha no los declara; se ponen italiano y español porque se formó entre Italia y
-- España, trabaja en Barcelona y en Milán. Nivel C2 en los dos a falta de confirmarlo con ella.
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/11/IMG_9445-1.jpeg
-- (foto de cuerpo entero; recorte centrado en la cara), subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       valeria.balzola@iseie.com
--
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
  summary = 'Asesora de imagen formada entre Italia y España, especializada en análisis de color y asesoramiento personalizado. Con base en Barcelona y actividad en distintas ciudades de Europa, acompaña a sus clientes a construir una imagen coherente, auténtica y alineada con sus objetivos personales y profesionales. Antes trabajó diez años en marketing entre Madrid y Barcelona, los cinco últimos vinculada al sector de la belleza. Su práctica abarca el análisis de color, el estudio de la forma del rostro y del cuerpo, la optimización del armario, el personal shopper y la definición del estilo personal; con su método «amoRcromia» une color y emoción. Organiza talleres y sesiones con empresas y marcas, entre ellas sesiones de armocromía para empleados de The Walt Disney Company en Milán.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Barcelona, Cataluña, España', country_code = 'ES',
  slug = 'valeria-balzola', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Valeria Balzola · Asesora de imagen y colorimetría · ISEIE',
  meta_description = 'Asesora de imagen especializada en análisis de color y armocromía, formada entre Italia y España. Dirige el Máster en Asesoría de Imagen Avanzada de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/be69e108-a68e-4c17-b1cf-d3d02c224974-1797870191620.jpg',
  linkedin_url = 'https://www.linkedin.com/in/valeria-balzola-72889b145/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', '2026-11-15', NULL, true, 'Dirige y tutoriza el máster (en remoto) con una perspectiva práctica e internacional basada en la atención personalizada, el análisis cromático y la colaboración con el sector de la belleza: el color, la armonía y el estilo aplicados a las necesidades y los objetivos de cada cliente.', 1);

-- STAGE 4: LANGUAGES (ver cabecera)
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Italiano', 'C2', false, 1),
  (p, 'Español', 'C2', false, 2);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Análisis de color (armocromía)', 'EXPERT', 1),
  (p, 'Asesoría de imagen personal', 'EXPERT', 2),
  (p, 'Estudio de la forma del rostro y del cuerpo', 'EXPERT', 3),
  (p, 'Definición del estilo personal', 'EXPERT', 4),
  (p, 'Optimización del armario', 'ADVANCED', 5),
  (p, 'Personal shopper', 'ADVANCED', 6),
  (p, 'Talleres y sesiones para empresas', 'ADVANCED', 7),
  (p, 'Marketing en el sector de la belleza', 'ADVANCED', 8),
  (p, 'Comunicación de marca', 'ADVANCED', 9);

-- STAGE 6: PORTFOLIO · programa que dirige en ISEIE y su método
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/masters/master-en-asesoria-de-imagen-avanzada-colorimetria-profesional/', 1),
  (p, 'Método «amoRcromia»', 'Su método de asesoría, que combina color y emoción para favorecer el autoconocimiento, la confianza y la expresión de la identidad.', 'OTHER', NULL, 2),
  (p, 'Sesiones de armocromía en The Walt Disney Company (Milán)', 'Sesiones de análisis de color para empleados de la compañía.', 'OTHER', NULL, 3);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'valeria.balzola@iseie.com');
