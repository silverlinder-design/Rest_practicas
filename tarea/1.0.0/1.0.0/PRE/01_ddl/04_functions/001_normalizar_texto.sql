-- Crear función para normalizar
CREATE OR REPLACE FUNCTION normalizar_texto(p_texto VARCHAR2)
RETURN VARCHAR2 IS
BEGIN
  RETURN UPPER(
    TRANSLATE(p_texto,
      'áéíóúàèìòùâêîôûäëïöüçñÁÉÍÓÚÀÈÌÒÙÂÊÎÔÛÄËÏÖÜÑÇ',
      'AEIOUAEIOUAEIOUAEIOUCNAEIOUAEIOUAEIOUAEIOUNC'
    )
  );
END;
/

GRANT EXECUTE ON normalizar_texto TO &APP_ROLE;