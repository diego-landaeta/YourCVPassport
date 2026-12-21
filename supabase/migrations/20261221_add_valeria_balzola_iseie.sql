-- ============================================================================
-- SEED: Directora ISEIE · Valeria Balzola (Asesoría de imagen y colorimetría)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [LI] LinkedIn, consultado el 21/12/2026:
--     https://www.linkedin.com/in/valeria-balzola-72889b145/ (experiencia con fechas desde 2013,
--     Università degli Studi di Genova, web y aptitudes con el centro donde las adquirió:
--     visagismo con Enrica Chicchio en Bolonia, estilismo en Foment Formació en Barcelona y
--     personal shopping en la Arianna Gamberini Accademy de Carpi). Manda en fechas y nombres.
--     No lista idiomas ni da la titulación de Génova.
--   · [FICHA] https://iseie.com/director/valeria-balzola/ y su ficha de directora en la carpeta de
--     directores de ISEIE (bio, máster, Disney en Milán, vídeo de presentación, LinkedIn)
--   · [WEB] valeriabalzola.com, sus cinco páginas (inicio, sobre mí, servicios, filosofía, cita):
--     italiana de Sanremo, de madre peruana; ha vivido en Londres, Bournemouth y Madrid y vive en
--     Barcelona; diez años en empresas internacionales; formada en asesoría de imagen y análisis del
--     color en Italia y Barcelona; servicios. La web no tiene prensa, blog ni fechas.
--   · [IG] Su cuenta pública @valeriabalzola y publicaciones públicas de terceros que la citan:
--       - 08/08/2024: vídeo en la calle sobre armocromía en el barrio de Sant Antoni (Barcelona)
--       - 14/06/2025: en febrero de 2025, sesiones de armocromía en un evento en la tienda
--         insignia de Versace en Milán, de la mano de su mentora, la consultora Enrica Chicchio
--       - 26/04/2026 (@_vintageria_): sesiones de armocromía en La Vintagería (Sanremo) el 1 y 2 de mayo
--       - 07/06/2026 (@espaciosamalua): taller de colorimetría
--       - 01/10/2026: sesiones de asesoría en Ginebra desde el 11 de octubre
--       - 03/10/2026 y 08/10/2026: pop-up en La Vintagería, del 5 al 11 de octubre
--       - 25/11/2026 (@ingalichtenfeld) y 18/12/2026: sesiones en el taller-tienda de Inga
--         Lichtenfeld en Bruselas el 12 de diciembre, su primer evento allí
--       - 17/12/2026 (@confetty1981): pop-up en La Vintagería del 19 al 30 de diciembre
--   · TikTok de Palomita Concept Store (Barcelona): sesión gratuita de colorimetría profesional con
--     ella (sin fecha visible)
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: noviembre de 2026 (ficha). Asesoría propia: julio de 2023 según
-- LinkedIn (Instagram solo la mostraba desde mayo de 2024; manda LinkedIn). Trayectoria anterior:
-- el mes que da LinkedIn; MiArcade (septiembre-octubre de 2016, freelance) va dentro de su etapa
-- freelance. Eventos: el mes en que se celebraron. Sin fecha en ninguna fuente, van en el resumen:
-- las sesiones en Disney (Milán).
-- Formación: sin año en ninguna fuente, CERTIFICATION sin fecha. De Génova LinkedIn da solo la
-- universidad: se pone «Estudios universitarios», sin inventar la titulación.
-- Idiomas: italiano nativo (web); español C1, deducido de su trabajo en España desde 2013 (Madrid y
-- Barcelona); inglés B2: ninguna fuente da el nivel, pero vivió en Londres y Bournemouth y ofrece sesiones
-- en inglés en Ginebra y Bruselas).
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
  summary = 'Asesora de imagen italiana, de Sanremo, especializada en análisis de color (armocromía). Estudió en la Università degli Studi di Genova y se formó en visagismo con Enrica Chicchio (Bolonia), en estilismo en Foment Formació (Barcelona) y en personal shopping en Carpi. Antes pasó diez años en marketing digital y contenidos, en lastminute.com group y Rumbo (Madrid) y en Treatwell (Barcelona), ya en el sector de la belleza. Desde 2023 tiene su propia asesoría en Barcelona, con su método «amoRcromia»: color, rostro, cuerpo, armario y estilo. Ha llevado sus sesiones a Milán, Sanremo, Ginebra y Bruselas: en 2025, un evento en la tienda insignia de Versace, y sesiones para empleados de The Walt Disney Company. En ISEIE dirige el Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional.',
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

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [FICHA]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza el máster con una perspectiva práctica e internacional basada en la atención personalizada, el análisis cromático y la colaboración con el sector de la belleza: el color, la armonía y el estilo aplicados a las necesidades y los objetivos de cada cliente.', 1),
  -- [LI] [WEB] [IG]
  (p, 'Valeria Balzola · amoRcromia', 'Asesora de imagen y especialista en análisis de color', '2023-07-15', NULL, true, 'Barcelona', 'Asesoría propia: análisis de color (armocromía) con el método de las cuatro estaciones, forma del rostro (peinado, accesorios y maquillaje) y del cuerpo, armario inteligente según la paleta, estilismo para el día a día y ocasiones especiales, y personal shopper. Sesiones individuales, a domicilio y en talleres con tiendas y espacios, como Palomita Concept Store (Barcelona) o el taller de colorimetría con Espacios Amalua (junio de 2026). En octubre de 2026 llevó sus sesiones a Ginebra.', 2),
  -- [IG]
  (p, 'La Vintagería (Sanremo)', 'Asesora de imagen en pop-ups de armocromía y facial shape', '2026-05-15', NULL, true, 'Sanremo, Italia', 'Sesiones de armocromía y forma del rostro en la tienda, junto a otras marcas: 1 y 2 de mayo, del 5 al 11 de octubre y del 19 al 30 de diciembre de 2026.', 3),
  (p, 'Inga Lichtenfeld (taller-tienda)', 'Asesora de color invitada', '2026-12-15', '2026-12-15', false, 'Bruselas, Bélgica', 'Sesiones de análisis de color y de estampados en el taller-tienda de moda consciente de Inga Lichtenfeld el 12 de diciembre de 2026, su primer evento en Bruselas.', 4),
  (p, 'Versace · tienda insignia de Milán', 'Asesora de color en evento privado', '2025-02-15', '2025-02-15', false, 'Milán, Italia', 'Sesiones de armocromía en un evento exclusivo de la marca, de la mano de la consultora de imagen Enrica Chicchio, su mentora, junto a estilistas y calígrafas que convirtieron cada estación cromática en una obra.', 5),
  -- [LI]
  (p, 'Treatwell', 'Especialista en contenidos del marketplace italiano', '2018-10-15', '2023-05-15', false, 'Barcelona', 'Creación de contenidos para el marketplace italiano de la plataforma de reservas de belleza y bienestar, con las pautas de la marca y el foco en la conversión. Gestión de proyectos de localización y nuevas ideas para mejorar la experiencia de usuario.', 6),
  (p, 'Italianway', 'Hospitalidad y experiencia de cliente', '2018-05-15', '2018-10-15', false, 'Sanremo, Italia', 'Atención y experiencia de cliente en hospitalidad.', 7),
  (p, 'Freelance', 'Estratega de redes sociales y editora de contenidos', '2016-04-15', '2018-08-15', false, 'Italia y España', 'Estrategias digitales para marcas: concepto de marca y presencia en redes sociales. Entre sus clientes, la startup MiArcade (Madrid, en remoto, septiembre y octubre de 2016), para la que diseñó la estrategia de marketing digital de su lanzamiento.', 8),
  (p, 'Ente Scuola Edile della provincia di Savona', 'Docente', '2017-04-15', '2017-06-15', false, 'Savona, Italia', 'Docente por cuenta propia en el centro de formación del sector de la construcción de la provincia de Savona.', 9),
  (p, 'N-EXiT', 'Marketing digital', '2016-11-15', '2017-03-15', false, 'Sanremo, Italia', 'Marketing digital y comunicación.', 10),
  (p, 'lastminute.com group', 'Social media manager, editora web y especialista en reputación online', '2014-02-15', '2016-06-15', false, 'Madrid', 'Notoriedad de marca con storytelling para Crocierissime.it, Rumbo.es y Lastminute.es: campañas, concursos y gestión de comunidades en redes sociales. Creó y editó el blog de cruceros «C''era una volta in Crociera» de Crocierissime, con contenidos para mejorar el posicionamiento, y una estrategia de contenidos con blogueros e influencers italianos de cruceros. Con atención al cliente, revisión de menciones y opiniones negativas en línea (TripAdvisor) y pautas para responderlas.', 11),
  (p, 'Rumbo', 'Back office', '2013-02-15', '2014-05-15', false, 'Madrid', 'Tareas de back office en la agencia de viajes online.', 12);

-- STAGE 4: LANGUAGES [WEB] [LI]
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Italiano', 'Native', true, 1),
  (p, 'Español', 'C1', false, 2),
  (p, 'Inglés', 'B2', false, 3);

-- STAGE 5: SKILLS [FICHA] [WEB] [IG] [LI]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Análisis de color (armocromía)', 'EXPERT', 1),
  (p, 'Método de las cuatro estaciones cromáticas', 'EXPERT', 2),
  (p, 'Asesoría de imagen personal', 'EXPERT', 3),
  (p, 'Visagismo y análisis de la forma del rostro', 'EXPERT', 4),
  (p, 'Análisis de la forma del cuerpo (body shape)', 'EXPERT', 5),
  (p, 'Estilismo de moda', 'EXPERT', 6),
  (p, 'Coaching de imagen', 'ADVANCED', 7),
  (p, 'Organización del armario por paleta', 'ADVANCED', 8),
  (p, 'Personal shopper', 'ADVANCED', 9),
  (p, 'Talleres, pop-ups y activaciones en tienda', 'EXPERT', 10),
  (p, 'Colaboración con marcas', 'ADVANCED', 11),
  (p, 'Marketing digital y redes sociales', 'ADVANCED', 12),
  (p, 'Contenidos y localización para marketplaces', 'ADVANCED', 13),
  (p, 'Imagen corporativa', 'ADVANCED', 14);

-- STAGE 6: PORTFOLIO · programa que dirige, método, servicios y eventos
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', 'Programa que dirige en ISEIE Innovation School: análisis cromático, tipología morfológica, estilismo e identidad visual para personas y marcas.', 'OTHER', 'https://iseie.com/masters/master-en-asesoria-de-imagen-avanzada-colorimetria-profesional/', 1),
  (p, 'Análisis del color «amoRcromia»', 'Su concepto de análisis del color, que une la armonía cromática y el amor propio: paleta según el tono de piel, ojos, cabello y barba, con reflejos, maquillaje, cejas, accesorios y metales. Sesión de hora y media.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 2),
  (p, 'Análisis de la forma del rostro y del cuerpo', 'Estudio de proporciones para orientar accesorios, gafas, cortes de cabello, maquillaje y prendas.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 3),
  (p, 'Organización del armario y personal shopper', 'Fondo de armario según la paleta y el estilo, y selección de prendas clave para renovarlo de forma consciente.', 'OTHER', 'https://www.valeriabalzola.com/servicios', 4),
  (p, 'Armocromía en la tienda insignia de Versace (Milán, febrero de 2025)', 'Sesiones de armocromía en un evento exclusivo de la marca.', 'OTHER', 'https://www.instagram.com/p/DK4k3q5ICzr/', 5),
  (p, 'Pop-ups de imagen en La Vintagería (Sanremo, 2026)', 'Armocromía y facial shape en mayo, octubre y diciembre de 2026.', 'OTHER', 'https://www.instagram.com/reel/DeD_odlsWWw/', 7),
  (p, 'Análisis de color en el taller de Inga Lichtenfeld (Bruselas, diciembre de 2026)', 'Su primer evento en Bruselas.', 'OTHER', 'https://www.instagram.com/reel/DhGDyYoo0u9/', 8),
  (p, 'Sesiones de armocromía en The Walt Disney Company (Milán)', 'Sesiones de análisis de color para empleados de la compañía.', 'OTHER', NULL, 9),
  (p, 'Blog de cruceros «C''era una volta in Crociera»', 'Blog que creó y editó para Crocierissime.it (lastminute.com group) entre 2014 y 2016.', 'WRITING', NULL, 21);

-- STAGE 6b: PORTFOLIO · vídeos [FICHA] [IG]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Presentación del Máster en Asesoría de Imagen Avanzada y Colorimetría Profesional', 'Vídeo de presentación para ISEIE Innovation School.', 'VIDEO', 'https://youtu.be/CyBxvI6x-20', 6),
  (p, '¿Conoces la armocromía? En la calle en Sant Antoni (Barcelona)', 'Vídeo de agosto de 2024: muestra con pañuelos cálidos y fríos cómo cambia el rostro con el color.', 'VIDEO', 'https://www.instagram.com/reel/C-c0rnetKcc/', 10);

-- STAGE 7: PORTFOLIO · formación [LI] [WEB] (sin fecha en las fuentes)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Estudios universitarios', 'Università degli Studi di Genova', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Formación en visagismo', 'Enrica Chicchio · Bolonia (Italia)', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Formación en estilismo', 'Foment Formació · Barcelona', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Formación en personal shopping', 'Arianna Gamberini Accademy · Carpi (Italia)', NULL, NULL, 'CERTIFICATION', 14);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'valeria.balzola@iseie.com');
