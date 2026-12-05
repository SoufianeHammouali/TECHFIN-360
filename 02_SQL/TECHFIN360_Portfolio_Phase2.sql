-- TECHFIN 360 | Portfolio Business Analyst | Phase 2
-- SQLite / DB Browser for SQLite
-- Montants en EUR HT. Les commandes representent des engagements, pas des depenses payees.

-- 01 | Associer les cotations aux missions et aux fournisseurs
SELECT c.cotation_id, c.date_cotation, m.mission_id, cl.nom_client,
       m.type_mission, f.nom_fournisseur,
       c.montant_propose_ht, c.statut_cotation
FROM cotations AS c
JOIN missions AS m ON m.mission_id = c.mission_id
JOIN clients AS cl ON cl.client_id = m.client_id
JOIN fournisseurs AS f ON f.fournisseur_id = c.fournisseur_id
ORDER BY c.date_cotation DESC, c.cotation_id;

-- 02 | Suivi des bons de commande et de leurs cotations
SELECT bc.bc_id, bc.date_commande, bc.statut_bc,
       bc.mission_id, f.nom_fournisseur, bc.cotation_id,
       c.statut_cotation, c.montant_propose_ht,
       bc.montant_commande_ht,
       ROUND(bc.montant_commande_ht - c.montant_propose_ht, 2) AS ecart_commande_cotation_ht
FROM bons_commande AS bc
LEFT JOIN cotations AS c ON c.cotation_id = bc.cotation_id
LEFT JOIN fournisseurs AS f ON f.fournisseur_id = bc.fournisseur_id
ORDER BY bc.date_commande DESC, bc.bc_id;

-- 03 | Synthese des engagements de commande par statut
SELECT statut_bc, COUNT(*) AS nombre_bc,
       ROUND(SUM(montant_commande_ht), 2) AS montant_engage_ht
FROM bons_commande
GROUP BY statut_bc
ORDER BY montant_engage_ht DESC;

-- 04 | Budget prevu vs commandes engagees par mission
-- Attention : la somme des BC ne represente pas toutes les depenses reelles.
WITH engagements AS (
    SELECT mission_id, SUM(montant_commande_ht) AS commandes_ht
    FROM bons_commande
    GROUP BY mission_id
)
SELECT m.mission_id, m.region, m.type_mission,
       m.budget_prevu_ht,
       ROUND(COALESCE(e.commandes_ht, 0), 2) AS commandes_ht,
       ROUND(m.budget_prevu_ht - COALESCE(e.commandes_ht, 0), 2) AS solde_budget_vs_commandes_ht,
       ROUND(100.0 * COALESCE(e.commandes_ht, 0) / NULLIF(m.budget_prevu_ht, 0), 2)
           AS taux_engagement_pct
FROM missions AS m
LEFT JOIN engagements AS e ON e.mission_id = m.mission_id
ORDER BY taux_engagement_pct DESC, m.mission_id;

-- 05 | Budget prevu vs couts des prestations enregistrees
-- Les couts sont internes + fournisseurs, sur les lignes de prestations disponibles.
WITH couts AS (
    SELECT mission_id,
           SUM(COALESCE(cout_interne_ht, 0) + COALESCE(cout_fournisseur_ht, 0)) AS couts_ht
    FROM prestations
    GROUP BY mission_id
)
SELECT m.mission_id, m.budget_prevu_ht,
       ROUND(COALESCE(c.couts_ht, 0), 2) AS couts_prestations_ht,
       ROUND(m.budget_prevu_ht - COALESCE(c.couts_ht, 0), 2) AS ecart_budget_couts_ht,
       ROUND(100.0 * COALESCE(c.couts_ht, 0) / NULLIF(m.budget_prevu_ht, 0), 2)
           AS taux_consommation_budget_pct
FROM missions AS m
LEFT JOIN couts AS c ON c.mission_id = m.mission_id
ORDER BY taux_consommation_budget_pct DESC, m.mission_id;

-- 06 | Top 10 fournisseurs par montants de bons de commande
SELECT f.fournisseur_id, f.nom_fournisseur,
       COUNT(bc.bc_id) AS nombre_bc,
       ROUND(SUM(bc.montant_commande_ht), 2) AS montant_commandes_ht
FROM fournisseurs AS f
JOIN bons_commande AS bc ON bc.fournisseur_id = f.fournisseur_id
GROUP BY f.fournisseur_id, f.nom_fournisseur
ORDER BY montant_commandes_ht DESC
LIMIT 10;

-- 07 | Comparaison Regie vs Forfait
SELECT type_mission,
       COUNT(*) AS nombre_missions,
       ROUND(SUM(budget_prevu_ht), 2) AS budget_total_prevu_ht,
       ROUND(AVG(budget_prevu_ht), 2) AS budget_moyen_mission_ht,
       ROUND(AVG(julianday(date_fin) - julianday(date_debut)), 2)
           AS duree_moyenne_jours
FROM missions
GROUP BY type_mission
ORDER BY nombre_missions DESC;

-- 08 | Budget journalier moyen par region
-- Indicateur = moyenne des ratios budget prevu / duree calendaire de chaque mission.
SELECT region, COUNT(*) AS nombre_missions,
       ROUND(AVG(budget_prevu_ht / (julianday(date_fin) - julianday(date_debut))), 2)
           AS budget_journalier_moyen_ht
FROM missions
WHERE julianday(date_fin) - julianday(date_debut) > 0
GROUP BY region
ORDER BY budget_journalier_moyen_ht DESC;

-- 09 | Regions dont le budget journalier moyen depasse la moyenne globale
SELECT region, COUNT(*) AS nombre_missions,
       ROUND(AVG(budget_prevu_ht / (julianday(date_fin) - julianday(date_debut))), 2)
           AS budget_journalier_moyen_ht
FROM missions
WHERE julianday(date_fin) - julianday(date_debut) > 0
GROUP BY region
HAVING AVG(budget_prevu_ht / (julianday(date_fin) - julianday(date_debut))) > (
    SELECT AVG(budget_prevu_ht / (julianday(date_fin) - julianday(date_debut)) )
    FROM missions
    WHERE julianday(date_fin) - julianday(date_debut) > 0
)
ORDER BY budget_journalier_moyen_ht DESC;

-- 10 | Missions au-dessus de la moyenne globale, par region
SELECT region, COUNT(*) AS nombre_missions
FROM missions
WHERE julianday(date_fin) - julianday(date_debut) > 0
  AND budget_prevu_ht / (julianday(date_fin) - julianday(date_debut)) > (
      SELECT AVG(budget_prevu_ht / (julianday(date_fin) - julianday(date_debut)))
      FROM missions
      WHERE julianday(date_fin) - julianday(date_debut) > 0
  )
GROUP BY region
ORDER BY nombre_missions DESC;


-- 11 | Taux d'acceptation des cotations
SELECT
    statut_cotation,
    COUNT(*) AS nombre_cotations,
    ROUND(
        100.0 * COUNT(*) /
        NULLIF((SELECT COUNT(*) FROM cotations), 0),
        2
    ) AS pourcentage
FROM cotations
GROUP BY statut_cotation
ORDER BY nombre_cotations DESC;


-- 12 | Missions sans bon de commande
SELECT
    m.mission_id,
    m.region,
    m.type_mission,
    m.statut_mission,
    m.budget_prevu_ht
FROM missions AS m
LEFT JOIN bons_commande AS bc
    ON m.mission_id = bc.mission_id
WHERE bc.bc_id IS NULL
ORDER BY m.budget_prevu_ht DESC;


-- 13 | Budget restant apres engagements
SELECT
    m.mission_id,
    m.region,
    m.type_mission,
    m.budget_prevu_ht,
    ROUND(
        COALESCE(SUM(bc.montant_commande_ht), 0),
        2
    ) AS montant_engage_ht,
    ROUND(
        m.budget_prevu_ht -
        COALESCE(SUM(bc.montant_commande_ht), 0),
        2
    ) AS budget_restant_ht
FROM missions AS m
LEFT JOIN bons_commande AS bc
    ON m.mission_id = bc.mission_id
GROUP BY
    m.mission_id,
    m.region,
    m.type_mission,
    m.budget_prevu_ht
ORDER BY budget_restant_ht ASC;



-- 14 | Top 5 fournisseurs par montant engage
SELECT
    f.fournisseur_id,
    f.nom_fournisseur,
    COUNT(bc.bc_id) AS nombre_commandes,
    ROUND(
        SUM(bc.montant_commande_ht),
        2
    ) AS montant_total_engage_ht
FROM fournisseurs AS f
JOIN bons_commande AS bc
    ON f.fournisseur_id = bc.fournisseur_id
GROUP BY
    f.fournisseur_id,
    f.nom_fournisseur
ORDER BY montant_total_engage_ht DESC
LIMIT 5;



-- 15 | Factures sans bon de commande valide
SELECT
    fa.facture_id,
    fa.reference_facture,
    fa.bc_id,
    fa.mission_id,
    fa.fournisseur_id,
    fa.montant_facture_ht,
    fa.statut_facture
FROM factures AS fa
LEFT JOIN bons_commande AS bc
    ON fa.bc_id = bc.bc_id
WHERE bc.bc_id IS NULL
ORDER BY fa.montant_facture_ht DESC;


-- 16 | Rapprochement factures et bons de commande
WITH facturation_par_bc AS (
    SELECT
        bc_id,
        COUNT(*) AS nombre_factures,
        SUM(montant_facture_ht) AS total_facture_ht
    FROM factures
    GROUP BY bc_id
)
SELECT
    bc.bc_id,
    bc.mission_id,
    bc.montant_commande_ht,
    COALESCE(f.nombre_factures, 0) AS nombre_factures,
    ROUND(
        COALESCE(f.total_facture_ht, 0),
        2
    ) AS total_facture_ht,
    ROUND(
        bc.montant_commande_ht -
        COALESCE(f.total_facture_ht, 0),
        2
    ) AS ecart_ht
FROM bons_commande AS bc
LEFT JOIN facturation_par_bc AS f
    ON bc.bc_id = f.bc_id
ORDER BY ecart_ht ASC;


-- 17 | Analyse des motifs de rejet
SELECT
    motif_rejet,
    COUNT(*) AS nombre_rejets,
    ROUND(
        100.0 * COUNT(*) /
        NULLIF(
            (SELECT COUNT(*) FROM rejets_factures),
            0
        ),
        2
    ) AS pourcentage_rejets
FROM rejets_factures
GROUP BY motif_rejet
ORDER BY nombre_rejets DESC;


-- 18 | Taux de factures ayant au moins un rejet
SELECT
    COUNT(DISTINCT r.facture_id) AS factures_rejetees,
    (SELECT COUNT(*) FROM factures) AS total_factures,
    ROUND(
        100.0 * COUNT(DISTINCT r.facture_id) /
        NULLIF(
            (SELECT COUNT(*) FROM factures),
            0
        ),
        2
    ) AS taux_rejet_pct
FROM rejets_factures AS r
JOIN factures AS fa
    ON r.facture_id = fa.facture_id;
	
	
