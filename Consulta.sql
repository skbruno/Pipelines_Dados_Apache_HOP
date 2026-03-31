--Select que busca todos os artigos com nome ano e meio de divulgaçao que tenha no seu titulo as palavras inteligencia artificial

SELECT nomeArtigo, anoArtigo, meio_divulgacao  FROM producoes 
WHERE to_tsvector(nomeArtigo) @@ to_tsquery('Inteligência & artificial');

Inteligência artificial em ambientes virtuais de ensino e aprendizagem: Uma proposta de modelo


-- Busca todos os pesquisadores que publicaram os artigos que tenha no seu titulo dados e que tenha o nome cardoso

SELECT p.nome AS nome_pesquisador, pr.nomeArtigo FROM pesquisadores p
JOIN producoes pr ON p.pesquisadores_id = pr.pesquisadores_id
WHERE to_tsvector(p.nome || ' ' || pr.nomeArtigo) @@ to_tsquery('Cardoso & dados');