(: ================================================ :)
(: 🏋️ XQUERY - Gestion Salle de Sport             :)
(: Requêtes XQuery avancées avec FLWOR             :)
(: ================================================ :)


(: ================================================ :)
(: 1. 🏆 Top coachs par rating (décroissant)       :)
(: ================================================ :)
for $c in doc("salle_de_sport.xml")//coach
order by xs:decimal($c/rating) descending
return
<topCoach>
    {$c/nom}
    {$c/specialite}
    <rating>{data($c/rating)}</rating>
</topCoach>


(: ================================================ :)
(: 2. 👥 Membres actifs avec leur abonnement       :)
(: ================================================ :)
for $m in doc("salle_de_sport.xml")//membre[statut='actif']
let $ab := doc("salle_de_sport.xml")//abonnement[membreRef/@ref = $m/@id]
return
<membreActif>
    <nom>{concat(data($m/prenom), ' ', data($m/nom))}</nom>
    <objectif>{data($m/objectif)}</objectif>
    <typeAbonnement>{data($ab/type)}</typeAbonnement>
    <prixAbonnement>{data($ab/prix)}</prixAbonnement>
</membreActif>


(: ================================================ :)
(: 3. 🔥 Activités triées par calories brûlées     :)
(: ================================================ :)
for $a in doc("salle_de_sport.xml")//activite
order by xs:integer($a/caloriesBrulees) descending
return
<activiteCalories>
    {$a/nom}
    <type>{data($a/type)}</type>
    <calories>{data($a/caloriesBrulees)} kcal</calories>
</activiteCalories>


(: ================================================ :)
(: 4. 📅 Planning complet avec noms résolus        :)
(: ================================================ :)
for $s in doc("salle_de_sport.xml")//seance
let $activite := doc("salle_de_sport.xml")//activite[@id = $s/activiteRef/@ref]
let $coach := doc("salle_de_sport.xml")//coach[@id = $s/coachRef/@ref]
let $salle := doc("salle_de_sport.xml")//salle[@id = $s/salleRef/@ref]
order by $s/jour, $s/heure
return
<seanceComplete>
    <jour>{data($s/jour)}</jour>
    <heure>{data($s/heure)}</heure>
    <activite>{data($activite/nom)}</activite>
    <coach>{data($coach/nom)}</coach>
    <salle>{data($salle/nom)}</salle>
    <places>{data($s/inscrits)}/{data($s/capaciteMax)}</places>
</seanceComplete>


(: ================================================ :)
(: 5. 💰 Revenus par méthode de paiement           :)
(: ================================================ :)
for $methode in distinct-values(doc("salle_de_sport.xml")//paiement/methode)
let $total := sum(doc("salle_de_sport.xml")//paiement[methode=$methode]/montant)
order by $total descending
return
<revenuParMethode>
    <methode>{$methode}</methode>
    <total>{$total} DT</total>
    <nbTransactions>{count(doc("salle_de_sport.xml")//paiement[methode=$methode])}</nbTransactions>
</revenuParMethode>


(: ================================================ :)
(: 6. 📊 Statistiques globales du système          :)
(: ================================================ :)
<statistiquesGlobales>
    <nbSalles>{count(doc("salle_de_sport.xml")//salle)}</nbSalles>
    <nbActivites>{count(doc("salle_de_sport.xml")//activite)}</nbActivites>
    <nbCoachs>{count(doc("salle_de_sport.xml")//coach)}</nbCoachs>
    <nbMembres>{count(doc("salle_de_sport.xml")//membre)}</nbMembres>
    <nbMembresActifs>{count(doc("salle_de_sport.xml")//membre[statut='actif'])}</nbMembresActifs>
    <nbSeances>{count(doc("salle_de_sport.xml")//seance)}</nbSeances>
    <revenuTotal>{sum(doc("salle_de_sport.xml")//paiement/montant)} DT</revenuTotal>
    <ratingMoyenCoachs>{avg(doc("salle_de_sport.xml")//coach/rating)}</ratingMoyenCoachs>
    <noteMoyenneAvis>{avg(doc("salle_de_sport.xml")//avisCoach/note)}</noteMoyenneAvis>
</statistiquesGlobales>


(: ================================================ :)
(: 7. ⭐ Avis détaillés avec noms                  :)
(: ================================================ :)
for $av in doc("salle_de_sport.xml")//avisCoach
let $membre := doc("salle_de_sport.xml")//membre[@id = $av/membreRef/@ref]
let $coach := doc("salle_de_sport.xml")//coach[@id = $av/coachRef/@ref]
order by xs:integer($av/note) descending
return
<avisComplet>
    <membre>{concat(data($membre/prenom), ' ', data($membre/nom))}</membre>
    <coach>{data($coach/nom)}</coach>
    <note>{data($av/note)}/5</note>
    {$av/commentaire}
    {$av/date}
</avisComplet>


(: ================================================ :)
(: 8. 🏢 Résumé par salle (membres + revenus)      :)
(: ================================================ :)
for $salle in doc("salle_de_sport.xml")//salle
let $abonnements := doc("salle_de_sport.xml")//abonnement[salleRef/@ref = $salle/@id]
let $nbMembres := count($abonnements)
let $revenus := sum($abonnements/prix)
return
<resumeSalle>
    <nom>{data($salle/nom)}</nom>
    <ville>{data($salle/ville)}</ville>
    <capacite>{data($salle/capacite)}</capacite>
    <nbAbonnements>{$nbMembres}</nbAbonnements>
    <revenusAbonnements>{$revenus} DT</revenusAbonnements>
</resumeSalle>


(: ================================================ :)
(: 9. 🥇 Séances complètes (remplies à 100%)       :)
(: ================================================ :)
for $s in doc("salle_de_sport.xml")//seance
where xs:integer($s/inscrits) = xs:integer($s/capaciteMax)
let $act := doc("salle_de_sport.xml")//activite[@id = $s/activiteRef/@ref]
return
<seanceComplete>
    <activite>{data($act/nom)}</activite>
    <jour>{data($s/jour)}</jour>
    <heure>{data($s/heure)}</heure>
    <message>COMPLET - {data($s/capaciteMax)} places remplies</message>
</seanceComplete>


(: ================================================ :)
(: 10. 💳 Historique paiements par membre           :)
(: ================================================ :)
for $m in doc("salle_de_sport.xml")//membre
let $paiements := doc("salle_de_sport.xml")//paiement[membreRef/@ref = $m/@id]
where count($paiements) > 0
order by sum($paiements/montant) descending
return
<historiqueMembre>
    <nom>{concat(data($m/prenom), ' ', data($m/nom))}</nom>
    <nbPaiements>{count($paiements)}</nbPaiements>
    <totalPaye>{sum($paiements/montant)} DT</totalPaye>
</historiqueMembre>


(: ================================================ :)
(: 11. 🏃 Activités par type avec comptage         :)
(: ================================================ :)
for $type in distinct-values(doc("salle_de_sport.xml")//activite/type)
let $acts := doc("salle_de_sport.xml")//activite[type=$type]
return
<categorieActivite>
    <type>{$type}</type>
    <nombre>{count($acts)}</nombre>
    <activites>{string-join($acts/nom, ', ')}</activites>
    <caloriesMoyennes>{avg($acts/caloriesBrulees)}</caloriesMoyennes>
</categorieActivite>


(: ================================================ :)
(: 12. 🔎 Recherche membres par objectif            :)
(: ================================================ :)
for $obj in distinct-values(doc("salle_de_sport.xml")//membre/objectif)
let $membres := doc("salle_de_sport.xml")//membre[objectif=$obj]
return
<objectifGroupe>
    <objectif>{$obj}</objectif>
    <nbMembres>{count($membres)}</nbMembres>
    <membres>{string-join(for $m in $membres return concat(data($m/prenom), ' ', data($m/nom)), ', ')}</membres>
</objectifGroupe>
