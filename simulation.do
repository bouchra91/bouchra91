################################################################################
# Script de simulation ModelSim/QuestaSim
# Fichier: simulation.do
# Description: Teste le détecteur de motif avec la séquence demandée
################################################################################

# Créer la bibliothèque de travail
vlib work

# Compiler le fichier VHDL
vcom -93 detecteur_motif.vhd

# Charger le design pour la simulation
vsim detecteur_motif

# Ajouter les signaux à la fenêtre Wave
add wave -position insertpoint \
    sim:/detecteur_motif/clk \
    sim:/detecteur_motif/reset \
    sim:/detecteur_motif/A \
    sim:/detecteur_motif/y \
    sim:/detecteur_motif/current_state

# Configuration de l'affichage
configure wave -namecolwidth 200
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2

# Initialisation
force -freeze sim:/detecteur_motif/clk 0 0, 1 {50 ns} -r 100ns
force -freeze sim:/detecteur_motif/reset 1
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Désactiver le reset
force -freeze sim:/detecteur_motif/reset 0
run 100 ns

################################################################################
# Test de la séquence: A = 10010010010011010110110l
# (Note: la séquence dans l'image semble être: 100100100100110101101101)
################################################################################

# Séquence de test bit par bit
# Bit 1: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 2: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 3: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 4: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 5: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 6: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 7: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 8: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 9: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 10: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 11: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 12: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 13: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 14: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 15: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 16: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 17: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 18: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 19: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 20: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 21: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 22: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Bit 23: 0
force -freeze sim:/detecteur_motif/A 0
run 100 ns

# Bit 24: 1
force -freeze sim:/detecteur_motif/A 1
run 100 ns

# Continuer la simulation un peu plus
run 200 ns

# Zoom pour voir toute la simulation
wave zoom full

# Message de fin
echo "=========================================="
echo "Simulation terminée!"
echo "=========================================="
echo "Analysez la sortie 'y' pour voir quand le motif '101' est détecté"
echo "La sortie y=1 indique la détection du motif"
echo ""
echo "Nombre de détections attendues dans la séquence:"
echo "100[101]00[101]00[101]10[101][101]10[101]"
echo "Positions: 3, 6, 9, 13, 14, 17"
echo "=========================================="
