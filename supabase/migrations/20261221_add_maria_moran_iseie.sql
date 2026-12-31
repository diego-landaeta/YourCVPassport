-- ============================================================================
-- SEED: Directora ISEIE e ISEIH · María Adoración Morán González (Farmacia)
-- Date: 2026-12-21 · Issue #27
-- Un solo perfil para las dos escuelas. Fuentes:
--   · [CV] CV que la propia directora entregó a ISEIE (diciembre de 2026): puestos con años,
--     docencia, Academia MDF, métodos propios, publicaciones, formación, premios e idiomas.
--   · [ISEIE] https://iseie.com/director/maria-adoracion-moran-gonzalez/ (Curso en Farmacia Deportiva)
--   · [ISEIH] https://iseih.com/instructores/maria-adoracion-moran-gonzalez/ (Diplomado en
--     Aromaterapia Terapéutica Aplicada). En el CV propone el curso de Aromaterapia y Aceites
--     Esenciales; en las webs lo que dirige es lo de arriba, y eso es lo que figura.
--   · LinkedIn https://www.linkedin.com/in/dori-mor%C3%A1n/ (solo se enlaza)
-- Del CV NO se pasa: teléfono ni correo personal.
-- Template: passport · Brand color: #1E40AF (ISEIE, su primera escuela)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. El CV da solo años: inicio en enero y fin en diciembre por convención
-- (MEDIFORM sí trae meses: mayo-octubre de 2026). ISEIE e ISEIH: diciembre de 2026, cuando
-- se publicaron sus fichas. La formación académica no trae años en el CV: va como
-- CERTIFICATION sin fecha (education exige start_date).
-- «Inglés: básico» del CV → A2.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/12/maria-moran-gonzalez.jpg
--
-- ⚠️  PREREQUISITO: usuario en Auth (maria.moran@iseie.com); aborta si no existe.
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
  summary = 'Licenciada en Farmacia por la Universidad de Salamanca, con más de 25 años en el sector: gestión de oficina de farmacia, dirección de equipos, formación, servicios profesionales e innovación. Desde 2020 es CEO y directora de Servicios y Formación de Farmacias que Brillan, donde ha creado los métodos FARO y MAM. En 2026 dirigió la formación de MEDIFORM y dio clase de gestión por categorías y de compras en el Grado en Farmacia de la Universidad Alfonso X. Fue titular de farmacia en Girona y Madrid de 2000 a 2021. Ha grabado cursos para Academia MDF y es autora de «Quién eres». Premio CaixaBank Mujer Profesional Autónoma 2021 y ponente en INFARMA 2022 y 2023. Dirige el Curso en Farmacia Deportiva de ISEIE y el Diplomado en Aromaterapia Terapéutica Aplicada de ISEIH.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Madrid, España', country_code = 'ES',
  slug = 'maria-moran', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'María Adoración Morán · Farmacéutica · ISEIE e ISEIH',
  meta_description = 'Farmacéutica con más de 25 años en el sector, CEO de Farmacias que Brillan. Dirige el Curso en Farmacia Deportiva de ISEIE y un diplomado de ISEIH.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/2026e992-781e-4c0b-9a3a-0840d5655627-1797870189645.jpg',
  linkedin_url = 'https://www.linkedin.com/in/dori-mor%C3%A1n/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [ISEIE]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Farmacia Deportiva', '2026-12-15', NULL, true, 'En remoto', 'Dirige y tutoriza el curso desde su conocimiento técnico y empresarial de la farmacia y su experiencia en suplementación y servicios de salud.', 1),
  -- [ISEIH]
  (p, 'ISEIH - Instituto Superior de Estudios Innovadores Holísticos', 'Directora y tutora · Diplomado en Aromaterapia Terapéutica Aplicada', '2026-12-15', NULL, true, 'En remoto', 'Dirige y tutoriza el diplomado.', 2),
  -- [CV]
  (p, 'Farmacias que Brillan', 'CEO y directora de Servicios y Formación', '2020-01-15', NULL, true, NULL, 'Dirección y desarrollo de proyectos de innovación para la farmacia comunitaria. Propuestas formativas para farmacéuticos y equipos de farmacia. Herramientas para mejorar la gestión, la experiencia del paciente y el desarrollo del negocio. Acompañamiento a profesionales y emprendedores mediante mentoring y herramientas de transformación sistémica. Creadora del Método FARO y del Método MAM.', 3),
  (p, 'MEDIFORM', 'Directora de Formación y Servicios', '2026-05-15', '2026-10-15', false, NULL, 'Dirección y desarrollo de acciones formativas para el sector farmacéutico, diseño de contenidos y propuestas de formación, y servicios y proyectos orientados a la evolución de la farmacia. Clases presenciales en la Universidad Alfonso X a estudiantes de quinto curso del Grado en Farmacia sobre gestión por categorías en la farmacia comunitaria y gestión de compras en la oficina de farmacia.', 4),
  (p, 'Oficina de farmacia propia', 'Farmacéutica titular de oficina de farmacia', '2000-01-15', '2021-12-15', false, 'Girona y Madrid', 'Dirección y gestión integral de oficinas de farmacia: equipos, compras, categorías y organización. Desarrollo de servicios y estrategias de atención al paciente, e implantación de iniciativas de innovación y mejora de la gestión.', 5),
  (p, 'Oficina de farmacia', 'Farmacéutica adjunta en oficina de farmacia', '1995-01-15', '2000-12-15', false, 'Asturias', NULL, 6),
  (p, 'Johnson & Johnson', 'Delegada de zona', '1988-01-15', '1994-12-15', false, NULL, NULL, 7),
  (p, 'Farmacén', 'Adjunta a Dirección Técnica', '1987-01-15', '1988-12-15', false, NULL, NULL, 8);

-- STAGE 3: EDUCATION · el CV no da años: va en STAGE 7 como CERTIFICATION sin fecha

-- STAGE 4: LANGUAGES [CV]
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1),
  (p, 'Inglés', 'A2', false, 2);

-- STAGE 5: SKILLS [CV: competencias y áreas de especialización]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Gestión de oficina de farmacia', 'EXPERT', 1),
  (p, 'Innovación en farmacia comunitaria', 'EXPERT', 2),
  (p, 'Servicios profesionales farmacéuticos', 'EXPERT', 3),
  (p, 'Dirección de proyectos formativos', 'EXPERT', 4),
  (p, 'Diseño de temarios y contenidos docentes', 'EXPERT', 5),
  (p, 'Formación presencial y online', 'EXPERT', 6),
  (p, 'Gestión por categorías y compras', 'EXPERT', 7),
  (p, 'Liderazgo y gestión de equipos', 'EXPERT', 8),
  (p, 'Inteligencia emocional y mentoring', 'ADVANCED', 9),
  (p, 'Herramientas sistémicas y transformación organizacional', 'ADVANCED', 10),
  (p, 'Desarrollo de modelos de negocio', 'ADVANCED', 11),
  (p, 'Dermocosmética, suplementación y fotoprotección', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programas que dirige y formación que ha creado
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Farmacia Deportiva', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/curso-en-farmacia-deportiva/', 1),
  (p, 'Diplomado en Aromaterapia Terapéutica Aplicada', 'Programa que dirige en ISEIH.', 'OTHER', 'https://iseih.com/diplomados/diplomado-en-aromaterapia-terapeutica-aplicada/', 2),
  (p, 'Cursos online grabados para Academia MDF', 'Manchas cutáneas; cuidado dermoacné; caída capilar; vitaminas y adaptógenos; talleres y eventos en la oficina de farmacia; salud de la mujer (molestias inflamatorias y recurrencias); salud digestiva y detox; cuidados de verano y fotoprotección.', 'OTHER', 'https://academiamdf.com/cursos/', 3),
  (p, 'Protocolos de servicios profesionales en farmacia para MDF', 'Prevención y medición de la presión arterial, servicio de dermoanálisis, servicio de bioimpedancia e implantación del área de complementos alimenticios y suplementación.', 'OTHER', NULL, 4),
  (p, 'Curso online de inteligencia emocional', 'Formación propia, disponible en Hotmart.', 'OTHER', 'https://go.hotmart.com/Y95816851Y?dp=1', 5),
  (p, 'Método FARO', 'Método propio de transformación sistémica y alto rendimiento empresarial para emprendedores y profesionales: definir la situación, comprenderla haciendo visible el sistema y actuar, en un recorrido mensual de cuatro sesiones.', 'OTHER', NULL, 6),
  (p, 'Método MAM', 'Método propio de regulación emocional y creatividad aplicada al crecimiento personal y profesional.', 'OTHER', NULL, 7);

-- STAGE 6c: PORTFOLIO · publicaciones [CV]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Quién eres', 'Libro publicado por Editorial Atlantis.', 'WRITING', 'https://sigloactuallibros.com/es/libro/quien-eres_M630710040', 21),
  (p, 'Publicaciones sobre crecimiento personal y herramientas antiestrés', 'Otras obras de la autora.', 'WRITING', 'https://www.amazon.es/stores/author/B0G54FH1LH', 22);

-- STAGE 7: PORTFOLIO · formación, premios y ponencias [CV] (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Licenciatura en Farmacia', 'Universidad de Salamanca', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster en Coaching, Liderazgo, Programación Neurolingüística e Inteligencia Emocional', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Formación especializada en herramientas sistémicas y desarrollo humano', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Premio CaixaBank Mujer Profesional Autónoma 2021', 'CaixaBank', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Ponente en INFARMA 2022 y 2023', 'INFARMA', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Reconocimiento nacional por un proyecto innovador de farmacia', 'Reconocimiento profesional', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'maria.moran@iseie.com');
