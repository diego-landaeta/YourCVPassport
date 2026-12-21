-- Completa las experiencias de seis perfiles de ISEIE e ISEIH con su LinkedIn (Aida Palma,
-- Susana Caravaca, Cuca Miquel, Juan Orcajada, María Morán y Lucía Pisano) e idiomas de Juan.
begin;
-- Aida Palma
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select p.id, v.pos, v.comp, v.ini::date, v.fin::date, false, v.descr, v.loc from profiles p, (values
 ('Tutora de cursos universitarios de perfeccionamiento','Universidad de Extremadura · Facultad de Formación del Profesorado','2014-11-15','2015-05-15','Tutora de los cursos «Educador/a experto/a en TDAH y trastornos de conducta» (noviembre de 2014 a febrero de 2015) y «Educador/a experto/a en Atención Temprana» (febrero a mayo de 2015).','Cáceres'),
 ('Maestra de Educación Infantil en prácticas','Colegio Santo Ángel','2011-03-15','2011-07-15','Prácticas del Grado en Educación Infantil en el aula de infantil.','Badajoz'),
 ('Auxiliar administrativa','Serviacón Asesores','2011-06-15','2011-09-15','Tareas administrativas y de atención en una asesoría.','Badajoz'),
 ('Promotora','Logista','2011-10-15','2012-01-15','Promoción de producto en punto de venta.','Badajoz'),
 ('Promotora','LIDL Supermercados','2012-11-15','2012-12-15','Promoción de producto en tienda durante la campaña de Navidad.','Cáceres'),
 ('Cajera','Carrefour','2006-08-15','2007-02-15','Atención al cliente y caja.','Sevilla'),
 ('Auxiliar administrativa','Vorsevi','2005-05-15','2009-11-15','Gestión administrativa en una empresa de ingeniería, control de calidad y laboratorio de la construcción.','Sevilla')
) v(pos,comp,ini,fin,descr,loc) where p.slug='aida-palma';

-- Susana Caravaca
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select p.id, v.pos, v.comp, v.ini::date, v.fin::date, false, v.descr, v.loc from profiles p, (values
 ('Operaria de almacén','APE Grupo','2021-06-15','2023-09-15','Preparación de pedidos y trabajo de almacén en el sector cerámico, a jornada completa mientras cursaba el Grado en Derecho.','Castellón'),
 ('Vendedora','Conforama Ibérica','2020-01-15','2021-06-15','Venta y atención al cliente en tienda, a tiempo parcial.','Castellón'),
 ('Auxiliar de adiestramiento canino','Las Azancas','2018-05-15','2019-07-15','Apoyo en el adiestramiento y el cuidado de perros en un centro canino.','Castellón'),
 ('Operaria','Servicarne 2006','2018-01-15','2018-02-15','Trabajo en planta en la industria cárnica.','Castellón'),
 ('Camarera','La Parrilla de Pollos Planes','2017-11-15','2018-01-15','Servicio de sala y atención al cliente.','Castellón'),
 ('Camarera','Lizarran','2017-04-15','2017-09-15','Servicio de sala y barra en temporada.','Castellón'),
 ('Dependienta','Babycar 2014','2014-11-15','2015-03-15','Venta y atención al cliente en tienda de puericultura.','Castellón'),
 ('Auxiliar de adiestramiento canino','Mediterrània Centro Canino','2014-05-15','2014-10-15','Apoyo en el adiestramiento, la residencia y el cuidado de perros.','Castellón'),
 ('Empaquetadora y operaria de almacén','Exclusivas Galindo','2010-10-15','2013-01-15','Tres campañas de temporada: octubre de 2010 a enero de 2011, octubre a diciembre de 2011 y diciembre de 2012 a enero de 2013.','Castellón')
) v(pos,comp,ini,fin,descr,loc) where p.slug='susana-caravaca';

-- Cuca Miquel
update experiences set start_date='2015-01-15' where company_name='Todo en Belleza' and profile_id=(select id from profiles where slug='cuca-miquel');
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select id, 'Gerente', 'Todo en Belleza con la Dra. Silvestre', '2012-03-15', null, true, 'Gestión del centro de estética y de sus tratamientos faciales y corporales, con diagnóstico de la piel y asesoramiento cosmético personalizado.', 'Madrid' from profiles where slug='cuca-miquel';

-- María Morán
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select p.id, v.pos, v.comp, v.ini::date, v.fin::date, v.act, v.descr, v.loc from profiles p, (values
 ('Fundadora y CEO','Coneshentetica','2022-11-15',null,true,'Acompaña a las farmacias para pasar de la farmacia tradicional a un centro de bienestar: formación avanzada en bienestar integral y marketing para farmacéuticos, y SalutFarma, una aplicación de IA para el día a día de la farmacia. Desde 2024, mentoría de transformación sistémica y alto rendimiento empresarial.','España (híbrido)'),
 ('Docente invitada · Grado en Farmacia','Universidad Alfonso X el Sabio','2026-05-15','2026-10-15',false,'Clases presenciales a estudiantes de quinto curso sobre gestión por categorías en la farmacia comunitaria y gestión de compras en la oficina de farmacia.','Madrid')
) v(pos,comp,ini,fin,act,descr,loc) where p.slug='maria-moran';

-- Lucía Pisano
update experiences set position='Psicóloga y mentora de meditación', company_name='Práctica propia (online)', start_date='2017-08-15',
 description='Programas estructurados de mindfulness, meditación y bienestar emocional para adultos y, a veces, para niños. Más de diez ediciones de programas online de tres meses para grupos de 10 a 12 personas: entrevista inicial, diseño de las sesiones, facilitación por Zoom, práctica guiada y seguimiento.'
 where position like 'Psicóloga · Programas de mindfulness%' and profile_id=(select id from profiles where slug='lucia-pisano');
update experiences set position='Psicóloga · Programa JobPath', company_name='Seetec Employment and Skills Ireland', start_date='2015-08-15', end_date='2017-11-15', location='Irlanda',
 description='Programa de empleo del Ministerio de Protección Social irlandés para personas en paro de larga duración: plan de progresión personal con cada cliente, formación prelaboral, orientación profesional, sesiones individuales y simulacros de entrevista.'
 where position='Psicóloga en el área de Recursos Humanos' and profile_id=(select id from profiles where slug='lucia-pisano');
update experiences set start_date='2024-10-15', end_date='2025-10-15' where company_name like 'VIU%' and profile_id=(select id from profiles where slug='lucia-pisano');
update experiences set end_date='2025-09-15', is_current=false where company_name like 'UNIR%' and profile_id=(select id from profiles where slug='lucia-pisano');
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select id, 'Psicóloga · Orientación laboral para inmigrantes españoles', 'Helpingjob Human Resources', '2015-01-15', '2015-06-15', false, 'Programa financiado por el Gobierno de España para la integración laboral de jóvenes españoles en Irlanda: talleres de búsqueda de empleo, CV y carta de presentación irlandeses, simulacros de entrevista y orientación individual. Superó el objetivo de 210 participantes.', 'Dublín (Irlanda)' from profiles where slug='lucia-pisano';

-- Juan Orcajada
update experiences set start_date='2021-09-15' where company_name like 'Dynamics%' and profile_id=(select id from profiles where slug='juan-orcajada');
insert into experiences (profile_id, position, company_name, start_date, end_date, is_current, description, location)
select p.id, v.pos, v.comp, v.ini::date, v.fin::date, false, v.descr, v.loc from profiles p, (values
 ('Fisioterapeuta en prácticas','Real Madrid C.F.','2023-11-15','2023-12-15','Prácticas con la cantera de la sección de fútbol: readaptación de lesiones y vendaje funcional.','Madrid'),
 ('Fisioterapeuta y readaptador · Tercera RFEF','Alcantarilla FC Universae','2022-08-15','2023-05-15','Fisioterapia deportiva, prevención de lesiones y readaptación del primer equipo.','Murcia'),
 ('Fisioterapeuta y readaptador · Tercera RFEF','EG El Palmar CF','2020-12-15','2022-05-15','Fisioterapia deportiva, prescripción de ejercicio y readaptación del primer equipo.','Murcia'),
 ('Fisioterapeuta y readaptador · División de Honor Juvenil','CD Murcia FS','2020-10-15','2021-06-15','Fisioterapia y readaptación del equipo juvenil de fútbol sala.','Murcia'),
 ('Fisioterapeuta','M10 Salud y Fitness','2019-09-15','2021-06-15','Fisioterapia y prescripción de ejercicio en centro de salud y fitness.','Murcia'),
 ('Fisioterapeuta y readaptador · Tercera RFEF','Lorca FC','2019-08-15','2020-11-15','Fisioterapia deportiva y readaptación del primer equipo.','Lorca (Murcia)'),
 ('Fisioterapeuta · Juvenil Nacional','Real Murcia CF','2019-01-15','2019-06-15','Fisioterapia y readaptación del equipo juvenil.','Murcia')
) v(pos,comp,ini,fin,descr,loc) where p.slug='juan-orcajada';
insert into languages (profile_id, name, level, is_native, sort_order)
select p.id, v.n, v.l, false, v.o from profiles p, (values ('Inglés','C2',2),('Francés','B2',3),('Italiano','B2',4)) v(n,l,o) where p.slug='juan-orcajada';

-- Orden: la dirección en ISEIE/ISEIH primero; luego lo actual y lo más reciente
with o as (select e.id, row_number() over (partition by e.profile_id order by (e.company_name ilike 'ISEI%') desc, e.is_current desc, e.start_date desc) rn
  from experiences e join profiles p on p.id=e.profile_id where p.slug in ('aida-palma','susana-caravaca','cuca-miquel','juan-orcajada','maria-moran','lucia-pisano'))
update experiences e set sort_order=o.rn from o where o.id=e.id;
delete from profile_translations where profile_id in (select id from profiles where slug in ('aida-palma','susana-caravaca','cuca-miquel','juan-orcajada','maria-moran','lucia-pisano'));
commit;
