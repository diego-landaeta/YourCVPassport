-- ============================================================================
-- SEED: Directora ISEIE e ISEIH · María Adoración Morán González (Farmacia)
-- Date: 2026-12-21 · Issue #27
-- Un solo perfil para las dos escuelas: es la misma persona en
--   · https://iseie.com/director/maria-adoracion-moran-gonzalez/ (Curso en Farmacia Deportiva)
--   · https://iseih.com/instructores/maria-adoracion-moran-gonzalez/ (Diplomado en Aromaterapia
--     Terapéutica Aplicada; de aquí sale la Universidad de Salamanca)
--   · LinkedIn https://www.linkedin.com/in/dori-mor%C3%A1n/ (21/12/2026: pide iniciar sesión,
--     no se pudo leer; solo se enlaza)
-- Template: passport · Brand color: #1E40AF (ISEIE, su primera escuela)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen; las titulaciones sin fecha, como CERTIFICATION sin fecha.
--
-- Fechas de ISEIE e ISEIH: aproximadas (diciembre de 2026, cuando se publicaron sus fichas).
-- Farmacias que Brillan: «desde 2020» según las fichas (mes desconocido: enero, día 15).
-- Titular de farmacia (Girona y Madrid, más de veinte años), adjunta en Asturias y delegada en
-- Johnson & Johnson: sin fechas, van en el resumen.
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/12/maria-moran-gonzalez.jpg
-- (448 px de origen), subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       maria.moran@iseie.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'maria-moran';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- María Adoración Morán González
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'maria.moran@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario maria.moran@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'María Adoración Morán González',
  headline = 'Farmacéutica · CEO y directora de Servicios y Formación de Farmacias que Brillan · Directora de programas en ISEIE e ISEIH',
  summary = 'Licenciada en Farmacia por la Universidad de Salamanca, con más de 25 años en el sector farmacéutico: gestión de oficina de farmacia, dirección de equipos, formación, servicios profesionales e innovación. Desde 2020 es CEO y directora de Servicios y Formación de Farmacias que Brillan, donde impulsa proyectos de innovación para la farmacia comunitaria y acompaña a profesionales con sus métodos propios FARO y MAM. Antes fue titular de oficina de farmacia en Girona y Madrid durante más de veinte años, farmacéutica adjunta en Asturias y delegada de zona en Johnson & Johnson. Ha creado cursos para Academia MDF y protocolos de servicios farmacéuticos, y es autora del libro «Quién eres». Dirige el Curso en Farmacia Deportiva de ISEIE y el Diplomado en Aromaterapia Terapéutica Aplicada de ISEIH.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'España', country_code = 'ES',
  slug = 'maria-moran', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'María Adoración Morán · Farmacéutica · ISEIE e ISEIH',
  meta_description = 'Farmacéutica con más de 25 años en el sector, CEO de Farmacias que Brillan. Dirige el Curso en Farmacia Deportiva de ISEIE y un diplomado de ISEIH.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/2026e992-781e-4c0b-9a3a-0840d5655627-1797870189645.jpg',
  linkedin_url = 'https://www.linkedin.com/in/dori-mor%C3%A1n/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Farmacia Deportiva', '2026-12-15', NULL, true, 'Dirige y tutoriza el curso (en remoto) desde su conocimiento técnico y empresarial de la farmacia y su experiencia en suplementación y servicios de salud.', 1),
  (p, 'ISEIH - Instituto Superior de Estudios Innovadores Holísticos', 'Directora y tutora · Diplomado en Aromaterapia Terapéutica Aplicada', '2026-12-15', NULL, true, 'Dirige y tutoriza el diplomado (en remoto).', 2),
  (p, 'Farmacias que Brillan', 'CEO y directora de Servicios y Formación', '2020-01-15', NULL, true, 'Proyectos de innovación para la farmacia comunitaria, propuestas formativas para farmacéuticos y sus equipos, y mentoring de profesionales con sus métodos propios FARO y MAM, centrados en la transformación sistémica y la regulación emocional.', 3);

-- STAGE 3: EDUCATION · sin fechas en la fuente: va en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Gestión de oficina de farmacia', 'EXPERT', 1),
  (p, 'Farmacia comunitaria', 'EXPERT', 2),
  (p, 'Servicios profesionales farmacéuticos', 'EXPERT', 3),
  (p, 'Formación de equipos de farmacia', 'EXPERT', 4),
  (p, 'Dirección de equipos', 'EXPERT', 5),
  (p, 'Mentoring de profesionales', 'ADVANCED', 6),
  (p, 'Dermocosmética y fotoprotección', 'ADVANCED', 7),
  (p, 'Suplementación, vitaminas y adaptógenos', 'ADVANCED', 8),
  (p, 'Gestión por categorías y compras', 'ADVANCED', 9),
  (p, 'Dermoanálisis y bioimpedancia', 'ADVANCED', 10),
  (p, 'Inteligencia emocional', 'ADVANCED', 11),
  (p, 'Innovación en farmacia', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programas que dirige
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Farmacia Deportiva', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/curso-en-farmacia-deportiva/', 1),
  (p, 'Diplomado en Aromaterapia Terapéutica Aplicada', 'Programa que dirige en ISEIH.', 'OTHER', 'https://iseih.com/diplomados/diplomado-en-aromaterapia-terapeutica-aplicada/', 2),
  (p, 'Cursos para Academia MDF', 'Formación para el sector sobre dermocosmética, salud capilar, vitaminas y adaptógenos, salud digestiva y fotoprotección, y protocolos de servicios como la medición de la presión arterial, el dermoanálisis o la bioimpedancia.', 'OTHER', NULL, 3);

-- STAGE 6c: PORTFOLIO · publicaciones
INSERT INTO portfolio_items (profile_id, title, description, type, sort_order) VALUES
  (p, 'Quién eres', 'Libro publicado por Editorial Atlantis.', 'WRITING', 21);

-- STAGE 7: PORTFOLIO · titulación (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Licenciatura en Farmacia', 'Universidad de Salamanca', NULL, NULL, 'CERTIFICATION', 11);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'maria.moran@iseie.com');
