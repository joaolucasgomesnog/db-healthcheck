SELECT 
  d.cpf,
  d.nome,
  d.inscricao
FROM dependent d
WHERE d.inscricao >= 50000
  AND d.cpf IN (
    SELECT cpf
    FROM dependent
    WHERE inscricao >= 50000
    GROUP BY cpf
    HAVING COUNT(DISTINCT nome) > 1
  )
ORDER BY d.cpf, d.nome;
