SELECT inscricao, nome, cobranca, bairro_c, cidade_c, cep
FROM contract
WHERE inscricao >= 50000
  AND (cep = '' OR LENGTH(cep) != 8);
