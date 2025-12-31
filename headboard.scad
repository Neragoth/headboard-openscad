// =============================================================================
// TÊTE DE LIT PARAMÉTRIQUE AVEC ÉTAGÈRES ET SPOTS
// =============================================================================
// Auteur: Claude
// Description: Tête de lit modulaire avec étagères latérales et spots LED encastrés
// =============================================================================

// -----------------------------------------------------------------------------
// PARAMÈTRES PRINCIPAUX (à personnaliser)
// -----------------------------------------------------------------------------

// Dimensions du lit (pour référence)
largeur_matelas = 160;      // Largeur du matelas en cm (90, 140, 160, 180...)
hauteur_matelas = 25;       // Hauteur du matelas depuis le sol

// Panneau central (tête de lit)
panneau_largeur = largeur_matelas;
panneau_hauteur = 120;      // Hauteur totale de la tête de lit
panneau_epaisseur = 3;      // Épaisseur du panneau (MDF, contreplaqué...)

// Étagères latérales
etagere_largeur = 35;       // Largeur des étagères de chaque côté
etagere_profondeur = 25;    // Profondeur des étagères
etagere_epaisseur = 2;      // Épaisseur des planches d'étagère
nb_etageres = 3;            // Nombre d'étagères par côté

// Placard en bas des étagères
afficher_placard = true;    // Activer le placard avec porte
placard_hauteur = 40;       // Hauteur du placard
porte_epaisseur = 1.8;      // Épaisseur de la porte
porte_jeu = 0.3;            // Jeu autour de la porte
porte_poignee_diametre = 2; // Diamètre de la poignée
porte_poignee_longueur = 3; // Longueur de la poignée
porte_ouverte = false;      // Afficher la porte ouverte (90°)
porte_angle_ouverture = 90; // Angle d'ouverture de la porte

// Bandeau supérieur (avec spots)
bandeau_hauteur = 15;       // Hauteur du bandeau contenant les spots
bandeau_profondeur = 12;    // Profondeur du bandeau (saillie vers l'avant)
bandeau_epaisseur = 2;      // Épaisseur du bandeau

// Rainure pour bandeau LED (éclairage indirect)
afficher_rainure_led = true;    // Activer la rainure pour bandeau LED
rainure_largeur = 1.2;          // Largeur de la rainure
rainure_profondeur = 1;         // Profondeur de la rainure
rainure_retrait_bord = 2;       // Distance de la rainure par rapport au bord avant
afficher_bandeau_led = true;    // Afficher le bandeau LED dans la rainure

// Plaque plexiglass dépoli (diffuseur)
afficher_plexiglass = true;     // Activer la plaque de plexiglass
plexiglass_epaisseur = 0.4;     // Épaisseur du plexiglass
plexiglass_retrait = 0.5;       // Retrait par rapport aux bords

// Spots encastrés
spot_diametre = 6;          // Diamètre des spots LED
spot_profondeur = 4;        // Profondeur d'encastrement
nb_spots = 5;               // Nombre de spots
spot_retrait_bord = 8;      // Distance du centre des spots extrêmes aux bords

// Pieds/support tête de lit
pied_largeur = 8;           // Largeur des pieds
pied_profondeur = 8;        // Profondeur des pieds
afficher_pieds_etageres = true;  // Afficher les pieds sous les modules étagères
_pied_hauteur_base = 10;    // Hauteur des pieds (valeur de base)
pied_hauteur = afficher_pieds_etageres ? _pied_hauteur_base : 0;  // Hauteur effective

// Pieds du lit
pied_lit_hauteur = 15;      // Hauteur des pieds du lit
pied_lit_largeur = 6;       // Largeur des pieds du lit
pied_lit_profondeur = 6;    // Profondeur des pieds du lit
longueur_matelas = 200;     // Longueur du matelas

// Options d'affichage
afficher_matelas_ref = true;    // Afficher un matelas de référence (transparent)
afficher_spots_led = true;      // Afficher les LED dans les spots
eclate = false;                  // Vue éclatée pour mieux voir les composants
distance_eclatement = 20;        // Distance d'éclatement

// Couleurs
couleur_bois = [0.82, 0.71, 0.55];      // Couleur bois clair
couleur_bois_fonce = [0.55, 0.4, 0.3];  // Couleur bois foncé
couleur_spot = [0.3, 0.3, 0.35];        // Couleur métal spot
couleur_led = [1, 0.95, 0.8];           // Couleur LED allumée

// -----------------------------------------------------------------------------
// PARAMÈTRES CALCULÉS
// -----------------------------------------------------------------------------

largeur_totale = panneau_largeur + 2 * etagere_largeur;
hauteur_totale = panneau_hauteur + pied_hauteur;

// -----------------------------------------------------------------------------
// MODULES
// -----------------------------------------------------------------------------

// Module pour un spot encastré
module spot(diametre, profondeur, avec_led = true) {
    // Corps du spot (cylindre creux)
    difference() {
        cylinder(h = profondeur, d = diametre, $fn = 32);
        translate([0, 0, 1])
            cylinder(h = profondeur, d = diametre - 1.5, $fn = 32);
    }
    
    // LED au fond
    if (avec_led && afficher_spots_led) {
        color(couleur_led)
            translate([0, 0, 0.5])
                cylinder(h = 0.5, d = diametre - 2, $fn = 32);
    }
}

// Module pour le panneau central
module panneau_central() {
    color(couleur_bois)
        cube([panneau_largeur, panneau_epaisseur, panneau_hauteur - bandeau_hauteur]);
}

// Module pour le bandeau supérieur avec spots et rainure LED
module bandeau_superieur() {
    difference() {
        // Forme du bandeau en L inversé (orienté vers le lit)
        color(couleur_bois_fonce)
        union() {
            // Partie verticale arrière (contre le mur)
            translate([0, bandeau_profondeur - panneau_epaisseur, 0])
                cube([panneau_largeur, panneau_epaisseur, bandeau_hauteur]);
            
            // Partie horizontale (dessous avec spots) - vers le lit
            translate([0, 0, 0])
                cube([panneau_largeur, bandeau_profondeur, bandeau_epaisseur]);
            
            // Face avant du bandeau (côté lit)
            translate([0, 0, 0])
                cube([panneau_largeur, bandeau_epaisseur, bandeau_hauteur]);
        }
        
        // Découpes pour les spots (orientés vers le bas, côté lit)
        espacement_spots = (panneau_largeur - 2 * spot_retrait_bord) / (nb_spots - 1);
        for (i = [0 : nb_spots - 1]) {
            translate([spot_retrait_bord + i * espacement_spots, 
                      bandeau_profondeur / 2, 
                      -0.1])
                cylinder(h = bandeau_epaisseur + 0.2, d = spot_diametre + 0.5, $fn = 32);
        }
        
        // Rainure pour bandeau LED (sur le dessus du bandeau, sous le plexiglass)
        if (afficher_rainure_led) {
            translate([-0.1, rainure_retrait_bord, bandeau_hauteur - rainure_profondeur])
                cube([panneau_largeur + 0.2, rainure_largeur, rainure_profondeur + 0.1]);
        }
        
        // Feuillure horizontale pour maintenir le plexiglass sur le dessus
        if (afficher_plexiglass) {
            translate([plexiglass_retrait - 0.1, plexiglass_retrait - 0.1, bandeau_hauteur - plexiglass_epaisseur])
                cube([panneau_largeur - 2 * plexiglass_retrait + 0.2, bandeau_profondeur - 2 * plexiglass_retrait + 0.2, plexiglass_epaisseur + 0.1]);
        }
    }
    
    // Ajout des spots
    espacement_spots = (panneau_largeur - 2 * spot_retrait_bord) / (nb_spots - 1);
    for (i = [0 : nb_spots - 1]) {
        color(couleur_spot)
            translate([spot_retrait_bord + i * espacement_spots, 
                      bandeau_profondeur / 2, 
                      bandeau_epaisseur - spot_profondeur])
                spot(spot_diametre, spot_profondeur);
    }
    
    // Bandeau LED dans la rainure (sur le dessus)
    if (afficher_rainure_led && afficher_bandeau_led) {
        color(couleur_led)
            translate([0, rainure_retrait_bord + 0.1, bandeau_hauteur - rainure_profondeur + 0.1])
                cube([panneau_largeur, rainure_largeur - 0.2, rainure_profondeur * 0.6]);
    }
    
    // Plaque de plexiglass dépoli horizontale (diffuseur de lumière sur le dessus)
    if (afficher_plexiglass) {
        color([0.95, 0.95, 1], 0.4)  // Blanc translucide dépoli
            translate([plexiglass_retrait, plexiglass_retrait, bandeau_hauteur - plexiglass_epaisseur])
                cube([panneau_largeur - 2 * plexiglass_retrait, bandeau_profondeur - 2 * plexiglass_retrait, plexiglass_epaisseur]);
    }
}

// Module pour une étagère individuelle (entre les montants)
module etagere() {
    color(couleur_bois)
        translate([etagere_epaisseur, 0, 0])
            cube([etagere_largeur - 2 * etagere_epaisseur, etagere_profondeur, etagere_epaisseur]);
}

// Module pour une porte de placard
module porte_placard(cote = "gauche") {
    largeur_porte = etagere_largeur - 2 * etagere_epaisseur - 2 * porte_jeu;
    hauteur_porte = placard_hauteur - etagere_epaisseur - porte_jeu;
    
    // Position de la charnière (pivot)
    pivot_x = cote == "gauche" ? 
              etagere_epaisseur + porte_jeu : 
              etagere_largeur - etagere_epaisseur - porte_jeu;
    
    // Angle de rotation selon l'état de la porte
    angle = porte_ouverte ? (cote == "gauche" ? porte_angle_ouverture : -porte_angle_ouverture) : 0;
    
    // Position Y de la porte (face avant)
    pos_y = etagere_profondeur;
    
    translate([pivot_x, pos_y, etagere_epaisseur + porte_jeu]) {
        rotate([0, 0, angle]) {
            // Décalage pour que la porte pivote autour du bon bord
            decalage_x = cote == "gauche" ? 0 : -largeur_porte;
            
            translate([decalage_x, -porte_epaisseur, 0]) {
                // Porte
                color(couleur_bois_fonce)
                    cube([largeur_porte, porte_epaisseur, hauteur_porte]);
                
                // Poignée (positionnée du côté opposé à la charnière)
                pos_poignee_x = cote == "gauche" ? 
                                largeur_porte - porte_poignee_diametre * 2 :
                                porte_poignee_diametre * 2;
                
                color(couleur_spot)
                    translate([pos_poignee_x, porte_epaisseur, hauteur_porte / 2])
                        rotate([-90, 0, 0])
                            cylinder(h = porte_poignee_longueur, d = porte_poignee_diametre, $fn = 16);
            }
        }
    }
}

// Module pour un montant vertical d'étagère
module montant_etagere(hauteur) {
    color(couleur_bois_fonce)
        cube([etagere_epaisseur, etagere_profondeur, hauteur]);
}

// Module pour un module d'étagères complet (un côté)
module module_etageres(cote = "gauche") {
    // Montants verticaux
    // Montant extérieur
    translate([cote == "gauche" ? 0 : etagere_largeur - etagere_epaisseur, 0, 0])
        montant_etagere(panneau_hauteur);
    
    // Montant intérieur (contre le panneau)
    translate([cote == "gauche" ? etagere_largeur - etagere_epaisseur : 0, 0, 0])
        montant_etagere(panneau_hauteur);
    
    // Fond bas (au-dessus des pieds, base du module) - entre les montants
    color(couleur_bois)
        translate([etagere_epaisseur, 0, 0])
            cube([etagere_largeur - 2 * etagere_epaisseur, etagere_profondeur, etagere_epaisseur]);
    
    // Calcul de la hauteur disponible pour les étagères
    hauteur_base = afficher_placard ? placard_hauteur + etagere_epaisseur : etagere_epaisseur;
    hauteur_haut = panneau_hauteur - etagere_epaisseur;
    hauteur_disponible = hauteur_haut - hauteur_base;
    
    // Espacement calculé automatiquement (nb_etageres + 1 espaces)
    espacement_auto = hauteur_disponible / (nb_etageres + 1);
    
    // Placard avec porte (optionnel)
    if (afficher_placard) {
        // Séparation horizontale au-dessus du placard - entre les montants
        color(couleur_bois)
            translate([etagere_epaisseur, 0, placard_hauteur])
                cube([etagere_largeur - 2 * etagere_epaisseur, etagere_profondeur, etagere_epaisseur]);
        
        // Porte du placard
        porte_placard(cote);
    }
    
    // Étagères intermédiaires réparties uniformément
    for (i = [1 : nb_etageres]) {
        translate([0, 0, hauteur_base + i * espacement_auto - etagere_epaisseur/2])
            etagere();
    }
    
    // Fond haut (dessus du module) - entre les montants
    color(couleur_bois)
        translate([etagere_epaisseur, 0, panneau_hauteur - etagere_epaisseur])
            cube([etagere_largeur - 2 * etagere_epaisseur, etagere_profondeur, etagere_epaisseur]);
    
    // Fond arrière (contre le mur, Y=0)
    color(couleur_bois)
        translate([0, 0, 0])
            cube([etagere_largeur, etagere_epaisseur/2, panneau_hauteur]);
}

// Module pour un pied
module pied() {
    color(couleur_bois_fonce)
        cube([pied_largeur, pied_profondeur, pied_hauteur]);
}

// Module pour un pied de lit (transparent comme le matelas de référence)
module pied_lit() {
    color([0.9, 0.9, 0.95], 0.3)
        cube([pied_lit_largeur, pied_lit_profondeur, pied_lit_hauteur]);
}

// Module pour le matelas de référence
module matelas_reference() {
    color([0.9, 0.9, 0.95], 0.3)
        translate([etagere_largeur, panneau_epaisseur, pied_lit_hauteur])
            cube([largeur_matelas, longueur_matelas, hauteur_matelas]);
}

// -----------------------------------------------------------------------------
// ASSEMBLAGE PRINCIPAL
// -----------------------------------------------------------------------------

module tete_de_lit() {
    decalage_eclate = eclate ? distance_eclatement : 0;
    
    // Pieds des modules étagères (4 par module, un à chaque coin)
    if (afficher_pieds_etageres) {
        // Module étagère gauche - 4 pieds
        // Avant gauche
        translate([0, etagere_profondeur - pied_profondeur, 0])
            pied();
        // Avant droit
        translate([etagere_largeur - pied_largeur, etagere_profondeur - pied_profondeur, 0])
            pied();
        // Arrière gauche
        translate([0, 0, 0])
            pied();
        // Arrière droit
        translate([etagere_largeur - pied_largeur, 0, 0])
            pied();
        
        // Module étagère droit - 4 pieds
        // Avant gauche
        translate([etagere_largeur + panneau_largeur, etagere_profondeur - pied_profondeur, 0])
            pied();
        // Avant droit
        translate([largeur_totale - pied_largeur, etagere_profondeur - pied_profondeur, 0])
            pied();
        // Arrière gauche
        translate([etagere_largeur + panneau_largeur, 0, 0])
            pied();
        // Arrière droit
        translate([largeur_totale - pied_largeur, 0, 0])
            pied();
    }
    
    // Module étagères gauche
    translate([0 - decalage_eclate, 0, pied_hauteur])
        module_etageres("gauche");
    
    // Panneau central (contre le mur, face au lit)
    translate([etagere_largeur, 
              0, 
              pied_hauteur + decalage_eclate])
        panneau_central();
    
    // Bandeau supérieur avec spots (en saillie vers le lit)
    translate([etagere_largeur, 
              0, 
              pied_hauteur + panneau_hauteur - bandeau_hauteur + decalage_eclate * 2])
        bandeau_superieur();
    
    // Module étagères droit
    translate([etagere_largeur + panneau_largeur + decalage_eclate, 0, pied_hauteur])
        module_etageres("droite");
    
    // Pieds du lit (aux 4 coins du matelas)
    position_matelas_y = panneau_epaisseur;
    
    // Pied avant gauche
    translate([etagere_largeur, position_matelas_y, 0])
        pied_lit();
    
    // Pied avant droit
    translate([etagere_largeur + largeur_matelas - pied_lit_largeur, position_matelas_y, 0])
        pied_lit();
    
    // Pied arrière gauche (au bout du lit)
    translate([etagere_largeur, position_matelas_y + longueur_matelas - pied_lit_profondeur, 0])
        pied_lit();
    
    // Pied arrière droit (au bout du lit)
    translate([etagere_largeur + largeur_matelas - pied_lit_largeur, position_matelas_y + longueur_matelas - pied_lit_profondeur, 0])
        pied_lit();
}

// -----------------------------------------------------------------------------
// RENDU
// -----------------------------------------------------------------------------

// Affichage de la tête de lit
tete_de_lit();

// Affichage du matelas de référence (optionnel)
if (afficher_matelas_ref) {
    matelas_reference();
}

// -----------------------------------------------------------------------------
// INFORMATIONS DE DÉBOGAGE
// -----------------------------------------------------------------------------

echo("=== DIMENSIONS FINALES ===");
echo(str("Largeur totale: ", largeur_totale, " cm"));
echo(str("Hauteur totale: ", hauteur_totale, " cm"));
echo(str("Profondeur max: ", max(etagere_profondeur, bandeau_profondeur), " cm"));
echo(str("Nombre de spots: ", nb_spots));

// Calcul de l'espacement des étagères pour affichage
_hauteur_base = afficher_placard ? placard_hauteur + etagere_epaisseur : etagere_epaisseur;
_hauteur_haut = panneau_hauteur - etagere_epaisseur;
_hauteur_disponible = _hauteur_haut - _hauteur_base;
_espacement_auto = _hauteur_disponible / (nb_etageres + 1);
echo(str("Espacement étagères (auto): ", _espacement_auto, " cm"));

// -----------------------------------------------------------------------------
// LISTE DES PIÈCES (pour découpe)
// -----------------------------------------------------------------------------

echo("=== LISTE DES PIÈCES ===");
echo(str("1x Panneau central: ", panneau_largeur, " x ", panneau_hauteur - bandeau_hauteur, " x ", panneau_epaisseur, " cm"));
echo(str("1x Bandeau supérieur: ", panneau_largeur, " x ", bandeau_hauteur, " x ", bandeau_profondeur, " cm (avec ", nb_spots, " perçages Ø", spot_diametre, ")"));
echo(str("4x Montants étagères: ", etagere_epaisseur, " x ", etagere_profondeur, " x ", panneau_hauteur, " cm"));
echo(str(nb_etageres * 2, "x Étagères intermédiaires: ", etagere_largeur - 2 * etagere_epaisseur, " x ", etagere_profondeur, " x ", etagere_epaisseur, " cm"));
echo(str("4x Fonds bas/haut étagères: ", etagere_largeur - 2 * etagere_epaisseur, " x ", etagere_profondeur, " x ", etagere_epaisseur, " cm"));
if (afficher_placard) {
    echo(str("2x Séparation placard: ", etagere_largeur - 2 * etagere_epaisseur, " x ", etagere_profondeur, " x ", etagere_epaisseur, " cm"));
    echo(str("2x Portes placard: ", etagere_largeur - 2 * etagere_epaisseur - 2 * porte_jeu, " x ", placard_hauteur - etagere_epaisseur - porte_jeu, " x ", porte_epaisseur, " cm"));
}
echo(str("2x Fonds arrière étagères: ", etagere_largeur, " x ", panneau_hauteur, " x ", etagere_epaisseur/2, " cm"));
echo(str("8x Pieds étagères (optionnel): ", pied_largeur, " x ", pied_profondeur, " x ", pied_hauteur, " cm"));
echo(str("4x Pieds lit (référence): ", pied_lit_largeur, " x ", pied_lit_profondeur, " x ", pied_lit_hauteur, " cm"));
echo(str(nb_spots, "x Spots LED Ø", spot_diametre, " cm"));
if (afficher_rainure_led) {
    echo(str("1x Bandeau LED: ", panneau_largeur, " cm (rainure ", rainure_largeur, " x ", rainure_profondeur, " cm)"));
}
if (afficher_plexiglass) {
    echo(str("1x Plaque plexiglass dépoli: ", panneau_largeur - 2 * plexiglass_retrait, " x ", bandeau_profondeur - 2 * plexiglass_retrait, " x ", plexiglass_epaisseur, " cm"));
}
