-- ============================================================================
-- SEED: Directora ISEIE · Cuca Miquel (Cosmética y Dermofarmacia)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [FICHA] https://iseie.com/director/cuca-miquel/ y su ficha de directora en la carpeta de
--     directores de ISEIE (bio, programas, vídeos de presentación, redes)
--   · [WEB] cucamiquel.com (sobre nosotros: coach de belleza, CEO de Todo en Belleza, autora;
--     jurado de certámenes; formación) y todoenbelleza.es (quiénes somos: formación, centro en
--     Madrid, estudio de la piel online o presencial, columnista en Diez Minutos)
--   · [DM] diezminutos.es: página de autora (coach de belleza, más de 5.000 rostros estudiados,
--     servicio online desde 2018, jurado de certámenes) y artículo del 29/10/2024 sobre la
--     presentación de su libro (Editorial Sar Alejandría)
--   · LinkedIn https://www.linkedin.com/in/cuca-miquel-silvestre/ (solo se enlaza)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: noviembre de 2026 (ficha). Diez Minutos: «desde 2016» (ficha; enero
-- por convención). Estudio de la piel online: «desde 2018» (Diez Minutos; enero por convención).
-- Ninguna fuente da años de la formación: CERTIFICATION sin fecha. Tampoco hay fecha de apertura
-- del centro ni de los certámenes en los que es jurado: van en el resumen.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/11/cuca-2.jpg
--
-- ⚠️  PREREQUISITO: usuario en Auth (cuca.miquel@iseie.com); aborta si no existe.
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
  headline = 'Coach de belleza y experta en dermocosmética · CEO de Todo en Belleza · Columnista en Diez Minutos · Directora en ISEIE',
  summary = 'Coach de belleza y experta en dermocosmética y patologías de la piel, especializada en casos de acné y rosácea. Es CEO de Todo en Belleza, su centro en Madrid, donde ha estudiado más de 5.000 rostros, y desde 2018 hace también estudios de la piel online. Ha creado su propia línea cosmética, «Las Pócimas de Cuca Miquel». Desde 2016 firma el consultorio de belleza de la revista Diez Minutos, y en 2024 publicó el libro «Cómo hacer frente al acné» (Editorial Sar Alejandría). Es jurado de certámenes de belleza como Miss Mundo España, Miss y Míster Internacional y Miss Universo España. Su formación incluye másteres en Dermofarmacia y Formulación Cosmética, Tratamiento del Acné e Imagen Personal. En ISEIE dirige y tutoriza el Curso en Cosmética y Dermofarmacia y el Curso de Dermocosmética.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Madrid, España', country_code = 'ES',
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
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [FICHA]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Cosmética y Dermofarmacia y Curso de Dermocosmética', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza los cursos con una perspectiva práctica basada en la atención personalizada, el conocimiento de los ingredientes cosméticos y la divulgación: relacionar las características de cada piel con la elección de productos y con rutinas adaptadas a cada persona.', 1),
  -- [WEB] [DM]
  (p, 'Todo en Belleza', 'CEO y coach de belleza · Estudios de la piel presenciales y online', '2018-01-15', NULL, true, 'Madrid', 'Dirige su centro en Madrid, donde hace estudios y diagnósticos de la piel, asesoramiento cosmético y cuidados faciales personalizados, con especial atención al acné y la rosácea. Desde 2018 ofrece también el estudio de la piel online a clientas de toda España y del extranjero. Desde el centro ha creado su línea de cosmética «Las Pócimas de Cuca Miquel».', 2),
  -- [FICHA] [DM]
  (p, 'Revista Diez Minutos', 'Columnista · Consultorio de belleza', '2016-01-15', NULL, true, NULL, 'Colaboradora habitual con su Consultorio de Belleza y contenidos sobre belleza, cosmética y cuidado de la piel.', 3);

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS [FICHA] [WEB]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Dermocosmética', 'EXPERT', 1),
  (p, 'Estudio y diagnóstico de la piel', 'EXPERT', 2),
  (p, 'Tratamiento cosmético del acné', 'EXPERT', 3),
  (p, 'Cuidado de la piel con rosácea', 'EXPERT', 4),
  (p, 'Asesoramiento cosmético personalizado', 'EXPERT', 5),
  (p, 'Cuidados faciales personalizados', 'EXPERT', 6),
  (p, 'Formulación cosmética', 'ADVANCED', 7),
  (p, 'Microbiota de la piel', 'ADVANCED', 8),
  (p, 'Fitoterapia cosmética', 'ADVANCED', 9),
  (p, 'Divulgación en belleza y cosmética', 'EXPERT', 10),
  (p, 'Talleres y conferencias', 'ADVANCED', 11),
  (p, 'Dirección de centro estético', 'EXPERT', 12);

-- STAGE 6: PORTFOLIO · programas que dirige y marca propia
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Cosmética y Dermofarmacia', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/cosmetica-y-dermofarmacia/', 1),
  (p, 'Curso de Dermocosmética', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/dermocosmetica/', 2),
  (p, 'Las Pócimas de Cuca Miquel', 'Su propia línea de cosmética, creada desde su centro Todo en Belleza para cada tipo de piel.', 'OTHER', 'https://www.cucamiquel.com/', 3);

-- STAGE 6b: PORTFOLIO · vídeos [FICHA]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Presentación del Curso en Cosmética y Dermofarmacia', 'Vídeo de presentación para ISEIE Innovation School.', 'VIDEO', 'https://youtu.be/OP4X7Zzi3og', 6),
  (p, 'Presentación del Curso de Dermocosmética', 'Vídeo de presentación para ISEIE Innovation School.', 'VIDEO', 'https://youtu.be/azoCGZIEOeY', 7);

-- STAGE 6c: PORTFOLIO · publicaciones y prensa [DM]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Cómo hacer frente al acné', 'Libro, Editorial Sar Alejandría, 2024: guía con rutinas, técnicas de maquillaje, consejos de envejecimiento y yoga facial.', 'WRITING', 'https://www.diezminutos.es/moda-belleza/belleza/a62734276/cuca-miquel-presenta-libro-como-hacer-frente-al-acne-mister-miss/', 21),
  (p, 'Consultorio de belleza en Diez Minutos', 'Sus artículos como columnista de la revista.', 'WRITING', 'https://www.diezminutos.es/author/286555/cuca-miquel/', 22);

-- STAGE 7: PORTFOLIO · formación [WEB] (sin fecha ni centro en las fuentes)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Máster en Dermofarmacia y Formulación Cosmética', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster Propio en Tratamiento del Acné', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Experta Universitaria en Cosmética y Dermofarmacia', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Experta Universitaria en Microbiota de la Piel', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Experta Universitaria en Patologías Dermatológicas más Frecuentes', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Experta Universitaria en Fitoterapia Cosmética', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 16),
  (p, 'Máster Profesional en Imagen Personal', 'Formación profesional', NULL, NULL, 'CERTIFICATION', 17),
  (p, 'Máster Universitario en Dirección de Pymes', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 18);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'cuca.miquel@iseie.com');
