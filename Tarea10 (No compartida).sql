SELECT
    p.rut || '-' || p.dv_rut AS "RUT",
    p.nombre || ' ' || p.apellido AS "Nombre Completo",
    p.email AS "Correo Electrónico",
    g.nombre_genero AS "Género",
    e.nombre_estado_civil AS "Estado Civil"
FROM
    Personal p
JOIN
    Genero g ON p.id_genero = g.id_genero
JOIN
    Estado_Civil e ON p.id_estado_civil = e.id_estado_civil
ORDER BY
    "Nombre Completo" ASC;
    
    
    SELECT
    c.nombre_empresa AS "Compañía",
    COUNT(p.id_personal) AS "Total Empleados"
FROM
    Compania c
JOIN
    Personal p ON c.id_compania = p.id_compania
GROUP BY
    c.nombre_empresa
ORDER BY
    "Total Empleados" DESC;
    
    
    
    SELECT
    p.nombre || ' ' || p.apellido AS "Nombre Empleado",
    p.sueldo AS "Sueldo",
    c.nombre_empresa AS "Empresa"
FROM
    Personal p
JOIN
    Compania c ON p.id_compania = c.id_compania
WHERE
    p.sueldo > 700000 -- Puedes ajustar este valor
ORDER BY
    "Sueldo" DESC;
    
    
    SELECT
    p.nombre || ' ' || p.apellido AS "Nombre del Titulado",
    t.nombre_titulo AS "Título Obtenido",
    d.nombre_dominio AS "Dominio",
    to_char(ti.fecha_titulacion, 'DD-MON-YYYY') AS "Fecha de Titulación"
FROM
    Titulacion ti
JOIN
    Personal p ON ti.id_personal = p.id_personal
JOIN
    Titulo t ON ti.id_titulo = t.id_titulo
JOIN
    Dominio d ON ti.id_dominio = d.id_dominio
ORDER BY
    "Nombre del Titulado" ASC;
    
    
    SELECT
    c.nombre_empresa AS "Compañía",
    SUM(p.sueldo) AS "Suma Total de Sueldos"
FROM
    Compania c
JOIN
    Personal p ON c.id_compania = p.id_compania
GROUP BY
    c.nombre_empresa
ORDER BY
    "Suma Total de Sueldos" DESC;
    
    
    SELECT
    c.nombre_empresa AS "Empresa",
    cm.nombre_comuna AS "Comuna",
    r.nombre_region AS "Región"
FROM
    Compania c
JOIN
    Comuna cm ON c.id_comuna = cm.id_comuna
JOIN
    Region r ON cm.id_region = r.id_region
WHERE
    r.nombre_region = 'Biobio' -- Ajusta la región de interés
ORDER BY
    "Empresa" ASC;
    
    
    
    SELECT
    g.nombre_genero AS "Género",
    TRUNC(AVG(p.sueldo)) AS "Sueldo Promedio"
FROM
    Personal p
JOIN
    Genero g ON p.id_genero = g.id_genero
GROUP BY
    g.nombre_genero
ORDER BY
    "Sueldo Promedio" DESC;
    
    
    
    SELECT
    c.nombre_empresa AS "Compañía",
    i.nombre_idioma AS "Idioma Principal"
FROM
    Compania c
JOIN
    Idioma i ON c.id_idioma = i.id_idioma
ORDER BY
    "Compañía" ASC;
    
    
    SELECT
    r.nombre_region AS "Región",
    COUNT(cm.id_comuna) AS "Total de Comunas Registradas"
FROM
    Region r
LEFT JOIN -- Usamos LEFT JOIN para incluir regiones que quizás no tengan comunas aún
    Comuna cm ON r.id_region = cm.id_region
GROUP BY
    r.nombre_region
ORDER BY
    "Total de Comunas Registradas" DESC;
    
    
    SELECT
    p.nombre || ' ' || p.apellido AS "Personal Titulado en Dominio",
    d.nombre_dominio AS "Dominio",
    t.nombre_titulo AS "Título"
FROM
    Titulacion ti
JOIN
    Personal p ON ti.id_personal = p.id_personal
JOIN
    Dominio d ON ti.id_dominio = d.id_dominio
JOIN
    Titulo t ON ti.id_titulo = t.id_titulo
WHERE
    d.nombre_dominio = 'Finanzas' -- Ajusta el dominio de interés
ORDER BY
    "Personal Titulado en Dominio" ASC;