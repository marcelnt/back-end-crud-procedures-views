select *, date_format (tbl_jogo.data_lancamento, "%Y-%m-%d") as data_lancamento_novo from tbl_jogo order by id desc;
##### VIEW

create view vw_selectAllJogos as 
	select *, date_format (tbl_jogo.data_lancamento, "%Y-%m-%d") as data_lancamento_novo 
    from tbl_jogo
    order by id desc;
    

select * from vw_selectAllJogos;

SHOW FULL TABLES WHERE Table_type = 'VIEW';

drop view vw_selectAllJogos;

###### PROCEDURE
#Delete Jogo
DELIMITER $$
create procedure procDeleteJogo (IN idJogo int)
BEGIN
	if idJogo > 0 then
		delete from tbl_jogo where id = idjogo;
	end if;
END $$

##Inserir Jogo
DELIMITER $$
create procedure procInsertJogo (IN dados JSON)
BEGIN
	insert into tbl_jogo (   
							nome,
							data_lancamento,
							versao,
							tamanho,
							descricao,
							foto_capa,
							link,
							senha
						) 
                        SELECT
							json_dados.nome,
							json_dados.data_lancamento,
							json_dados.versao,
                            json_dados.tamanho,
                            json_dados.descricao,
                            json_dados.foto_capa,
                            json_dados.link,
                            json_dados.senha
						FROM
							JSON_TABLE(dados, '$'
								COLUMNS (
									nome VARCHAR(80) PATH '$.nome',
									data_lancamento DATE PATH '$.data_lancamento',
									versao VARCHAR(10) PATH '$.versao',
                                    tamanho VARCHAR(10) PATH '$.tamanho',
                                    descricao VARCHAR(255) PATH '$.descricao',
                                    foto_capa VARCHAR(200) PATH '$.foto_capa',
                                    link VARCHAR(200) PATH '$.link',
                                    senha VARCHAR(200) PATH '$.senha'
								)
							) AS json_dados;
                        
END $$

## Update jogo
DELIMITER $$
create procedure procUpdateJogo (IN dados JSON)
BEGIN
update tbl_jogo, 
		JSON_TABLE(dados, '$'
			COLUMNS (
				nome_jogo VARCHAR(80) PATH '$.nome',
				data_lancamento_jogo DATE PATH '$.data_lancamento',
				versao_jogo VARCHAR(10) PATH '$.versao',
				tamanho_jogo VARCHAR(10) PATH '$.tamanho',
				descricao_jogo VARCHAR(255) PATH '$.descricao',
				foto_capa_jogo VARCHAR(200) PATH '$.foto_capa',
				link_jogo VARCHAR(200) PATH '$.link',
				senha_jogo VARCHAR(200) PATH '$.senha',
                id_jogo INT PATH '$.id'
			)
		) AS json_dados
set
		nome  			= json_dados.nome_jogo,
		data_lancamento = json_dados.data_lancamento_jogo,
		versao          = json_dados.versao_jogo,
		tamanho         = json_dados.tamanho_jogo,
		descricao       = json_dados.descricao_jogo,      
		foto_capa       = json_dados.foto_capa_jogo,
		link            = json_dados.link_jogo,
		senha           = json_dados.senha_jogo
		where id = json_dados.id_jogo;
                        
END $$



SHOW PROCEDURE STATUS;

drop procedure procUpdateJogo;

CALL procDeleteJogo(25);

