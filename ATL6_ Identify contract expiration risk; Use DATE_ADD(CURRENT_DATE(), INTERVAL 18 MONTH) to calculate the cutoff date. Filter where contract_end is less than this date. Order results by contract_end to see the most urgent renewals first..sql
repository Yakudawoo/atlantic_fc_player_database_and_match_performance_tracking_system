SELECT
    player_id,
    name,
    position,
    contract_end
FROM atlanticfc.players
-- WHERE contract_end < DATE_ADD(CURRENT_DATE(), INTERVAL 18 MONTH)
/*problème : 
incluait des contrats déjà expirés
--> aucune utilité
--> utiliser BETWEEN pour filtrer
*/

WHERE contract_end BETWEEN CURRENT_DATE()
                        AND DATE_ADD(CURRENT_DATE(), INTERVAL 18 MONTH)
ORDER BY contract_end;
/*ici ---> Les joueurs encore sous contrat
ET dont le contrat expire dans les 18 prochains mois*/

