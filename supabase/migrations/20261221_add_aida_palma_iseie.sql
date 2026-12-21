-- ============================================================================
-- SEED: Directora ISEIE · Aida María Palma López (Educación · Montessori e Infantil)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [FICHA] https://iseie.com/director/aida-maria-palma-lopez/ y su ficha de directora en la
--     carpeta de directores de ISEIE (formación, Síndrome de Down Cáceres, Divertea, Universidad de
--     Extremadura, programas). Sin vídeo de presentación todavía.
--   · [JUNTA] Adjudicaciones de interinidades de maestros de la Junta de Extremadura (listados
--     públicos, copia en sindicatopide.org): 07/11/2023 CEIP El Brocense (Brozas); 10/09/2024 CEIP
--     Stmo. Cristo del Risco (Sierra de Fuentes), media jornada, hasta el 31/12/2024; 04/09/2026
--     CEIP Castra Caecilia (Cáceres). Todas en la especialidad de Educación Infantil.
--   · [CEIP] Web del CEIP Stmo. Cristo del Risco (sites.google.com/educarex.es): página con su nombre
--     en el curso 2024/2025.
--   · [PRENSA] Europa Press (12/11/2024) y El Periódico Extremadura (08/12/2024): promotora del
--     proyecto solidario «Maestros por Valencia» tras la DANA, desde el CEIP Cristo del Risco.
--   · [IG] Su cuenta pública @_aidapalma (Instagram) y su página de Facebook: docente de la
--     Universidad Popular Felipe Trigo desde 2012; sus seis cursos online de 220 h (publicaciones de
--     noviembre y diciembre de 2026); formación en Psicopedagogía y Neurodivergencias; divulgación
--     sobre TDAH y altas capacidades; cuentos personalizados (16/12/2026).
--   · [ESC] Escavador (resultado de Google): monografía «Análisis del tratamiento del espectro autista
--     desde la terapia ABA», Universidad de Extremadura, 2013.
-- NO se pasa: correo ni teléfono que aparecen en sus redes, el DNI de los listados oficiales ni
-- datos de salud que ella cuenta en sus redes. LinkedIn no se ha consultado.
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: noviembre de 2026 (ficha). Universidad Popular: «desde 2012» (enero por
-- convención). El Brocense: la adjudicación no da fin («sin determinar»); se pone el final de ese
-- curso (junio de 2024) por convención. Cristo del Risco: fin del 31/12/2024 según la adjudicación.
-- Los estudios no tienen año en ninguna fuente: CERTIFICATION sin fecha.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/11/foto-Aida-Palma.png
--
-- ⚠️  PREREQUISITO: usuario en Auth (aida.palma@iseie.com); aborta si no existe.
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'aida-palma';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Aida María Palma López
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'aida.palma@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario aida.palma@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Aida María Palma López',
  headline = 'Maestra de Educación Infantil y especialista en Atención Temprana y neurodiversidad · Directora del Curso en Educación Montessori de ISEIE',
  summary = 'Maestra de Educación Infantil en la escuela pública de Extremadura, terapeuta infantil y especialista en atención temprana y neurodiversidad. Graduada en Educación Infantil con especialidad en Atención Temprana y Máster en Antropología Social por la Universidad de Extremadura, donde fue profesora colaboradora de Atención a la Diversidad. Ha trabajado en la Asociación Síndrome de Down de Cáceres y en el centro de Atención Temprana Divertea. Desde 2012 imparte cursos online en la Universidad Popular Felipe Trigo sobre TDAH, altas capacidades, atención temprana, psicomotricidad, psicología infantil y trastornos del comportamiento. En 2024, tras la DANA, impulsó «Maestros por Valencia», con más de 600 docentes. En ISEIE dirige los cursos de Educación Montessori y de Educación Infantil.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Cáceres, Extremadura, España', country_code = 'ES',
  slug = 'aida-palma', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Aida María Palma · Educación Infantil y Montessori · ISEIE',
  meta_description = 'Maestra de Educación Infantil, especialista en Atención Temprana y máster en Antropología Social. Directora del Curso en Educación Montessori de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/82ec81bb-62a5-4bb6-909b-e070be8385a8-1797870186402.jpg',
  instagram_url = 'https://www.instagram.com/_aidapalma/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [FICHA]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Educación Montessori y Curso de Educación Infantil', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza los dos cursos desde la educación infantil, la atención temprana y la atención a la diversidad: observación, acompañamiento del desarrollo, autonomía y respeto por los ritmos individuales de cada niño, con los contenidos llevados a situaciones educativas reales.', 1),
  -- [JUNTA]
  (p, 'CEIP Castra Caecilia · Junta de Extremadura', 'Maestra interina de Educación Infantil', '2026-09-15', NULL, true, 'Cáceres', 'Maestra de Educación Infantil en un colegio público de Cáceres desde el curso 2026/2027.', 2),
  -- [IG]
  (p, 'Universidad Popular Felipe Trigo', 'Docente de formación online', '2012-01-15', NULL, true, 'En remoto', 'Imparte cursos online de 220 horas dirigidos a docentes, educadores, profesionales de la salud, estudiantes y familias: TDAH; Altas Capacidades; Atención Temprana y Desarrollo Infantil; Curso avanzado en Psicomotricidad y Desarrollo Infantil; Experto en Técnicas de Atención al Alumnado con Trastornos del Comportamiento; Psicología Infantil y Juvenil; y Animación Infantil.', 3),
  -- [JUNTA] [CEIP] [PRENSA]
  (p, 'CEIP Santísimo Cristo del Risco · Junta de Extremadura', 'Maestra interina de Educación Infantil', '2024-09-15', '2024-12-15', false, 'Sierra de Fuentes (Cáceres)', 'Maestra de Educación Infantil a media jornada. Desde este colegio puso en marcha en noviembre de 2024 «Maestros por Valencia», un proyecto solidario de clases virtuales, apoyo emocional y cuentos dramatizados para los niños afectados por la DANA, al que se unieron más de 600 docentes de toda España.', 4),
  -- [JUNTA]
  (p, 'CEIP El Brocense · Junta de Extremadura', 'Maestra interina de Educación Infantil', '2023-11-15', '2024-06-15', false, 'Brozas (Cáceres)', 'Maestra de Educación Infantil en un colegio público de la provincia de Cáceres.', 5);

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS [FICHA] [IG]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Educación infantil', 'EXPERT', 1),
  (p, 'Atención temprana', 'EXPERT', 2),
  (p, 'Atención a la diversidad', 'EXPERT', 3),
  (p, 'TDAH y altas capacidades', 'EXPERT', 4),
  (p, 'Pedagogía Montessori', 'ADVANCED', 5),
  (p, 'Psicomotricidad y desarrollo infantil', 'EXPERT', 6),
  (p, 'Intervención en trastornos del comportamiento', 'ADVANCED', 7),
  (p, 'Psicología infantil y juvenil', 'ADVANCED', 8),
  (p, 'Integración sensorial', 'ADVANCED', 9),
  (p, 'Formación online de docentes y familias', 'EXPERT', 10),
  (p, 'Divulgación sobre neurodiversidad', 'EXPERT', 11),
  (p, 'Logopedia escolar y pedagogía terapéutica', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programas que dirige, cursos que imparte y proyectos
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Educación Montessori', 'Programa que dirige en ISEIE Innovation School: fundamentos del método, preparación del ambiente, materiales, etapas del desarrollo y observación.', 'OTHER', 'https://iseie.com/cursos/curso-montessori/', 1),
  (p, 'Curso de Educación Infantil', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/educacion-infantil/', 2),
  (p, 'Curso de Atención Temprana y Desarrollo Infantil', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo: fundamentos, áreas del desarrollo, detección, intervención, juego y acompañamiento familiar.', 'OTHER', 'https://www.instagram.com/p/DghrawfiHBz/', 3),
  (p, 'Curso avanzado en Psicomotricidad y Desarrollo Infantil', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo.', 'OTHER', 'https://www.instagram.com/p/Dgh8zAuiCyq/', 4),
  (p, 'Experto en Técnicas de Atención al Alumnado con Trastornos del Comportamiento', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo.', 'OTHER', 'https://www.instagram.com/p/DgiYa_oiO_T/', 5),
  (p, 'Curso de Psicología Infantil y Juvenil', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo: psicología evolutiva y educativa, aprendizaje, lenguaje, Piaget y bienestar emocional.', 'OTHER', 'https://www.instagram.com/p/DgibOBrCNB1/', 6),
  (p, 'Maestros por Valencia', 'Proyecto solidario que promovió en noviembre de 2024: más de 600 docentes ofrecieron clases virtuales y apoyo emocional a niños afectados por la DANA.', 'OTHER', 'https://www.europapress.es/extremadura/noticia-mas-600-docentes-unen-proyecto-solidario-sierra-fuentes-dar-clases-virtuales-dana-20241112163430.html', 7),
  (p, 'Cuentos personalizados con intención educativa', 'Proyecto propio (diciembre de 2026): cuentos escritos para cada niño sobre autoestima, emociones, miedos y otros temas.', 'OTHER', 'https://www.instagram.com/p/DhBjKhqMJYG/', 8);

-- STAGE 6c: PORTFOLIO · publicaciones y prensa
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Análisis del tratamiento del espectro autista desde la terapia ABA', 'Monografía, Universidad de Extremadura, 2013.', 'WRITING', NULL, 21),
  (p, 'Maestros de Cáceres por Valencia: «El objetivo es que los niños afectados por la Dana no pierdan el curso»', 'Reportaje sobre su proyecto en El Periódico Extremadura, 8 de diciembre de 2024.', 'WRITING', 'https://www.elperiodicoextremadura.com/caceres-local/2024/12/08/maestros-caceres-valencia-objetivo-ninos-111921845.html', 22);

-- STAGE 7: PORTFOLIO · titulaciones y certificaciones [FICHA] [IG] (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Máster en Antropología Social', 'Universidad de Extremadura', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Grado en Educación Infantil, especialidad en Atención Temprana', 'Titulación universitaria', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Certificación universitaria en Logopedia Escolar', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Certificación universitaria en Pedagogía Terapéutica', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Formación en Integración Sensorial', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Formación en Psicopedagogía y Neurodivergencias', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'aida.palma@iseie.com');
