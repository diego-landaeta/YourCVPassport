-- ============================================================================
-- SEED: Directora ISEIE · Cuca Miquel (Cosmética y Dermofarmacia)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseie.com/director/cuca-miquel/ (bio, cargo, programas, LinkedIn, Instagram y Facebook)
--   · LinkedIn https://www.linkedin.com/in/cuca-miquel-silvestre/ (21/12/2026: pide iniciar sesión,
--   ·   no se pudo leer; solo se enlaza)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen; la formación sin fecha, como CERTIFICATION sin fecha.
--
-- Fecha de ISEIE: aproximada (noviembre de 2026, cuando se publicó su ficha en iseie.com).
-- Diez Minutos: «colabora desde 2016» según la ficha (mes desconocido: enero, día 15).
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/11/cuca-2.jpg,
-- subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       cuca.miquel@iseie.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'cuca-miquel';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Cuca Miquel
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'cuca.miquel@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario cuca.miquel@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Cuca Miquel',
  headline = 'Experta en cosmética y dermofarmacia · Directora del centro Todo en Belleza · Columnista en Diez Minutos · Directora en ISEIE',
  summary = 'Experta en cosmética y dermofarmacia centrada en el cuidado personalizado de la piel. Dirige el centro estético Todo en Belleza y ha creado su propia línea cosmética, «Las Pócimas de Cuca Miquel». Su actividad abarca el asesoramiento cosmético, el diseño de cuidados faciales personalizados, talleres y conferencias. Es autora del libro «Cómo hacer frente al acné» y desde 2016 escribe como columnista de belleza y cuidado de la piel en la revista Diez Minutos. Se ha formado en cosmética y dermofarmacia, formulación cosmética, microbiota de la piel, patologías dermatológicas frecuentes, acné, fitoterapia cosmética e imagen personal. En ISEIE dirige y tutoriza el Curso en Cosmética y Dermofarmacia y el Curso de Dermocosmética.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'España', country_code = 'ES',
  slug = 'cuca-miquel', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Cuca Miquel · Cosmética y dermofarmacia · Directora ISEIE',
  meta_description = 'Experta en cosmética y dermofarmacia, directora de Todo en Belleza y columnista en Diez Minutos. Dirige el Curso en Cosmética y Dermofarmacia de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/d8972508-28ce-412f-8f0a-8fcc952cd900-1797870187827.jpg',
  linkedin_url = 'https://www.linkedin.com/in/cuca-miquel-silvestre/',
  instagram_url = 'https://www.instagram.com/todo.en.belleza_cucamiquel/',
  portfolio_url = 'https://www.facebook.com/www.todoenbelleza.es/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Cosmética y Dermofarmacia y Curso de Dermocosmética', '2026-11-15', NULL, true, 'Dirige y tutoriza los cursos (en remoto) con una perspectiva práctica basada en la atención personalizada, el conocimiento de los ingredientes cosméticos y la divulgación: relacionar las características de cada piel con la elección de productos y con rutinas adaptadas a cada persona.', 1),
  (p, 'Revista Diez Minutos', 'Columnista de belleza y cuidado de la piel', '2016-01-15', NULL, true, 'Colaboradora habitual con contenidos sobre belleza, cosmética y cuidado de la piel.', 2);

-- STAGE 3: EDUCATION · sin fechas en la fuente: van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Dermocosmética', 'EXPERT', 1),
  (p, 'Asesoramiento cosmético personalizado', 'EXPERT', 2),
  (p, 'Cuidados faciales personalizados', 'EXPERT', 3),
  (p, 'Tratamiento cosmético del acné', 'EXPERT', 4),
  (p, 'Formulación cosmética', 'ADVANCED', 5),
  (p, 'Microbiota de la piel', 'ADVANCED', 6),
  (p, 'Fitoterapia cosmética', 'ADVANCED', 7),
  (p, 'Patologías dermatológicas frecuentes', 'ADVANCED', 8),
  (p, 'Divulgación en belleza y cosmética', 'EXPERT', 9),
  (p, 'Talleres y conferencias', 'ADVANCED', 10),
  (p, 'Dirección de centro estético', 'EXPERT', 11);

-- STAGE 6: PORTFOLIO · programas que dirige en ISEIE
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Cosmética y Dermofarmacia', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/cosmetica-y-dermofarmacia/', 1),
  (p, 'Curso de Dermocosmética', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/dermocosmetica/', 2),
  (p, 'Las Pócimas de Cuca Miquel', 'Su propia línea de productos cosméticos.', 'OTHER', NULL, 3);

-- STAGE 6c: PORTFOLIO · publicaciones
INSERT INTO portfolio_items (profile_id, title, description, type, sort_order) VALUES
  (p, 'Cómo hacer frente al acné', 'Libro de divulgación sobre el cuidado de la piel con acné.', 'WRITING', 21);

-- STAGE 7: PORTFOLIO · formación (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Formación en Cosmética y Dermofarmacia', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Formación en Formulación Cosmética', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Formación en Microbiota de la Piel', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Formación en Patologías Dermatológicas Frecuentes y Acné', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Formación en Fitoterapia Cosmética', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Formación en Imagen Personal', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'cuca.miquel@iseie.com');
