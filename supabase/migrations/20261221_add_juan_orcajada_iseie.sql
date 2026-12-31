-- ============================================================================
-- SEED: Director ISEIE · Juan Orcajada Pérez (Fisioterapia · Dolor crónico e ictus)
-- Date: 2026-12-21 · Issue #27
-- No hay CV suyo en la carpeta de directores. Fuentes públicas (consultadas el 21/12/2026):
--   · [ISEIE] https://iseie.com/director/juan-orcajada-perez/ (bio, cargo, programas, fútbol,
--     prácticas en el Real Madrid CF, FIFA Diploma, Grado en Nutrición en curso)
--   · [TTL] todostuslibros.com, ficha de autor: Grado en Fisioterapia por la Universidad de Murcia
--     (promoción 2015-2019), Máster en Fisioterapia Deportiva (Universidad San Jorge), posgrado en
--     ejercicio terapéutico, Experto en ejercicio preventivo (Universidad Francisco de Vitoria)
--   · [DYN] dynamicsalud.com (fisioterapeuta, readaptador y entrenador personal; Murcia) y
--     resultado de Google de dynamicsalud.es (máster en fisioterapia deportiva, Universidad
--     Europea - Real Madrid; experto en entrenamiento de fuerza y readaptación)
--   · [REG] datoscif.es: administrador mancomunado de Dynamics Movimiento para la Salud SLP
--     desde el 28/05/2025
--   · [PUB] Fisioterapia (Elsevier) 2020, doi 10.1016/j.ft.2020.05.003; Dialnet 8234187, 8215921
--     y 8215917 (revista NPunto); libros en Amazon (Formación Alcalá; Grupo Editor RCA, 20/11/2020)
--   · Instagram @juanorcajada (resultado público de Google)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: diciembre de 2026 (ficha). Dynamics: «desde 2021» según la ficha
-- (enero por convención). Estudios: septiembre-junio por convención.
-- Sin fecha en ninguna fuente, van en el resumen: las cinco temporadas en el fútbol (3.ª RFEF y
-- juvenil nacional del Real Murcia CF), las prácticas en el Real Madrid CF y el Grado en
-- Nutrición (último curso). Másteres y posgrados sin año: CERTIFICATION sin fecha.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/12/juan-orcajada-perez.jpg
--
-- ⚠️  PREREQUISITO: usuario en Auth (juan.orcajada@iseie.com); aborta si no existe.
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'juan-orcajada';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Juan Orcajada Pérez
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'juan.orcajada@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario juan.orcajada@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Juan Orcajada Pérez',
  headline = 'Fisioterapeuta y readaptador deportivo · Director de Dynamics, Clínica de Fisioterapia (Murcia) · Director de programas en ISEIE',
  summary = 'Fisioterapeuta y readaptador deportivo, graduado en Fisioterapia por la Universidad de Murcia (2015-2019), con dos másteres en Fisioterapia Deportiva, un posgrado en ejercicio terapéutico y el FIFA Diploma in Football Medicine. Desde 2021 dirige Dynamics, Clínica de Fisioterapia, en Murcia, donde compagina la gestión con la práctica asistencial, la readaptación de lesiones, el entrenamiento de fuerza y el ejercicio terapéutico. Ha trabajado cinco temporadas en el fútbol, en equipos de 3.ª RFEF y en el juvenil nacional del Real Murcia CF, e hizo prácticas en el Real Madrid CF. Coautor de dos libros y de artículos sobre ejercicio terapéutico, tendinopatías y COVID-19. Cursa el último año del Grado en Nutrición. En ISEIE dirige un diplomado sobre dolor crónico y un curso sobre ictus.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Murcia, Región de Murcia, España', country_code = 'ES',
  slug = 'juan-orcajada', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Juan Orcajada · Fisioterapeuta y readaptador · ISEIE',
  meta_description = 'Fisioterapeuta y readaptador deportivo, director de Dynamics (Murcia). Dirige en ISEIE un diplomado de dolor crónico y un curso de rehabilitación en ictus.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/7290eb89-4b5c-451d-87ef-f5429ff4b021-1797870188632.jpg',
  instagram_url = 'https://www.instagram.com/juanorcajada/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [ISEIE]
  (p, 'ISEIE Innovation School', 'Director y tutor · Diplomado en Terapia Manual y Ejercicio para el Dolor Crónico y Curso en Rehabilitación en Fisioterapia de Pacientes con Ictus', '2026-12-15', NULL, true, 'En remoto', 'Dirige y tutoriza los dos programas desde su especialización en lesión musculoesquelética, readaptación y ejercicio terapéutico.', 1),
  -- [ISEIE] [DYN] [REG]
  (p, 'Dynamics, Centro de Fisioterapia, Deporte y Salud', 'Director de la clínica, fisioterapeuta y readaptador', '2021-01-15', NULL, true, 'Murcia', 'Gestión del centro junto con la práctica asistencial: fisioterapia, readaptación de lesiones, entrenamiento de fuerza, entrenamiento personal y ejercicio terapéutico. Responsable del área de fisioterapia y readaptación. Desde mayo de 2025 es administrador mancomunado de la sociedad Dynamics Movimiento para la Salud SLP.', 2);

-- STAGE 3: EDUCATION [TTL]
INSERT INTO education (profile_id, institution_name, degree, field_of_study, start_date, end_date, sort_order) VALUES
  (p, 'Universidad de Murcia', 'Grado en Fisioterapia', 'Fisioterapia', '2015-09-15', '2019-06-15', 1);

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS [ISEIE] [DYN] [TTL]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Fisioterapia deportiva', 'EXPERT', 1),
  (p, 'Readaptación de lesiones', 'EXPERT', 2),
  (p, 'Ejercicio terapéutico', 'EXPERT', 3),
  (p, 'Dolor musculoesquelético y dolor crónico', 'EXPERT', 4),
  (p, 'Entrenamiento de fuerza', 'EXPERT', 5),
  (p, 'Terapia manual', 'ADVANCED', 6),
  (p, 'Lesiones de LCA y tendinopatías', 'ADVANCED', 7),
  (p, 'Ecografía muscular', 'ADVANCED', 8),
  (p, 'Entrenamiento con restricción del flujo sanguíneo', 'ADVANCED', 9),
  (p, 'Ejercicio preventivo en patologías crónicas', 'ADVANCED', 10),
  (p, 'Medicina del fútbol', 'ADVANCED', 11),
  (p, 'Gestión de clínica de fisioterapia', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programas que dirige [ISEIE]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Diplomado en Terapia Manual y Ejercicio para el Dolor Crónico', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/diplomados/diplomado-en-terapia-manual-y-ejercicio-para-el-dolor-cronico/', 1),
  (p, 'Curso en Rehabilitación en Fisioterapia de Pacientes con Ictus', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/curso-en-rehabilitacion-en-fisioterapia-de-pacientes-con-ictus/', 2);

-- STAGE 6c: PORTFOLIO · publicaciones [PUB]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Tendinopatía de miembro inferior: principios fundamentales y actuación clínica fisioterápica', 'Libro, Grupo Editor RCA, 1.ª edición, noviembre de 2020. Con Javier Bleda Andrés y Marina Serrano Valero.', 'WRITING', 'https://www.amazon.com.mx/dp/841860204X', 21),
  (p, 'Desarrollo diagnóstico en fisioterapia del aparato locomotor', 'Libro, Formación Alcalá. Con Javier Bleda Andrés.', 'WRITING', 'https://www.amazon.es/dp/8418980095', 22),
  (p, 'Ejercicio físico: un posible aliado en la prevención de complicaciones en personas susceptibles de contraer COVID-19', 'Artículo en Fisioterapia (Elsevier), 2020, vol. 42, n.º 5.', 'WRITING', 'https://doi.org/10.1016/j.ft.2020.05.003', 23),
  (p, 'Efectos del ejercicio terapéutico en aspectos funcionales de niños con parálisis cerebral: revisión sistemática', 'Artículo en NPunto, 2020. Con Javier Bleda Andrés.', 'WRITING', 'https://dialnet.unirioja.es/servlet/articulo?codigo=8234187', 24),
  (p, 'Eficacia de la facilitación neuromuscular propioceptiva frente al estiramiento estático en personas con artrosis de rodilla', 'Revisión sistemática y metaanálisis en NPunto, 2021, vol. 4, n.º 42. Con Javier Bleda Andrés.', 'WRITING', 'https://dialnet.unirioja.es/servlet/articulo?codigo=8215921', 25),
  (p, 'Tendinopatía de miembro inferior: principios fundamentales y actuación clínica fisioterápica (artículo)', 'Artículo en NPunto, 2021, vol. 4, n.º 42.', 'WRITING', 'https://dialnet.unirioja.es/servlet/articulo?codigo=8215917', 26);

-- STAGE 7: PORTFOLIO · posgrados y diplomas (sin año en las fuentes)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Máster en Fisioterapia Deportiva', 'Universidad San Jorge', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster en Fisioterapia Deportiva', 'Universidad Europea - Real Madrid', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Posgrado en Ejercicio Terapéutico en Dolor Musculoesquelético', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Experto Universitario en Ejercicio Preventivo en Patologías Crónicas', 'Universidad Francisco de Vitoria', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'FIFA Diploma in Football Medicine', 'FIFA', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Grado en Nutrición (cursa el último año)', 'Estudios en curso', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'juan.orcajada@iseie.com');
