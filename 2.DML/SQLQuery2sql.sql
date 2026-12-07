/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/

	USE Turismo_ADVM;
	GO

	--Insertar Datos Tabla ADVM.PAIS
	Select * from ADVM.Pais
	INSERT INTO ADVM.Pais
	Select
		nombrepais,
		codigoiso,
		GETDATE()
	from TURISMO_JLLB.JLLB.pais

	--Cargar Datos Tabla Nacionalidad
	Select * from ADVM.Nacionalidad

	select * from TURISMO_JLLB.JLLB.Nacionalidad

	INSERT INTO ADVM.Nacionalidad
	select 
		nomnacionalidad as nom_nacionalidad, --tabla de origen (as) tabla de destino
		idpais,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.Nacionalidad

	--Cargar Datos Tabla Region
	Select * from ADVM.Region

	select * from TURISMO_JLLB.JLLB.Region

	INSERT INTO ADVM.Region
	Select 
		nomregion,
		codigoubigeo,
		idpais,
		Fecha_registro
	from TURISMO_JLLB.JLLB.region

	--Cargar Datos Tabla Subregion (Provincias)
	Select * from ADVM.Subregion

	select * from TURISMO_JLLB.JLLB.subregion

	INSERT INTO ADVM.Subregion
	Select 
		nomsubregion,
		codigo_ubigeo,
		idregion,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.subregion

	--Cargar Datos Tabla Ciudad (Distritos)
	Select * from ADVM.ciudad

	select * from TURISMO_JLLB.JLLB.ciudad

	INSERT INTO ADVM.ciudad
	Select 
		nomciudad,
		codigo_ubigeo,
		idsubregion,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.ciudad
	-- Cargar Datos Tabla Direccion (distritos)
DELETE advm.Direccion
dbcc CHECKIDENT ('ADVM.Direccion', reseed, 0)
ALTER TABLE advm.direccion
ALTER COLUMN altitud DECIMAL(10,2) NULL;

ALTER TABLE advm.direccion
ALTER COLUMN longitud DECIMAL(11,8) NULL;

select * from advm.Direccion
Select * from TURISMOPERU_JLLB.jllb.direccion
INSERT INTO advm.direccion
SELECT
    id_ciudad,
    -- Extraer tipo de vía
    LEFT(calle, CHARINDEX(' ', calle) - 1) AS tipo_calle,
    -- Extraer nombre de la calle
    LTRIM(
        SUBSTRING(
		calle,
		CHARINDEX(' ', calle) + 1,
        LEN(calle)
    )) AS calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.jllb.DIRECCION
