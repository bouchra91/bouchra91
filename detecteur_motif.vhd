--------------------------------------------------------------------------------
-- Détecteur de motif "101"
-- Machine à états finis de Mealy
--------------------------------------------------------------------------------
-- Description:
--   Cette machine à états détecte le motif "101" dans un flux de bits.
--   États:
--     S0: État initial (aucun bit détecté)
--     S1: "1" détecté
--     S2: "10" détecté
--   Sortie y = '1' quand le motif complet "101" est détecté
--------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity detecteur_motif is
    Port (
        clk   : in  STD_LOGIC;  -- Horloge
        reset : in  STD_LOGIC;  -- Reset asynchrone
        A     : in  STD_LOGIC;  -- Entrée de données (bit à analyser)
        y     : out STD_LOGIC   -- Sortie (1 quand motif "101" détecté)
    );
end detecteur_motif;

architecture Behavioral of detecteur_motif is
    -- Déclaration des états
    type state_type is (S0, S1, S2);
    signal current_state, next_state : state_type;
    
begin
    -- Processus séquentiel: gestion des transitions d'états
    -- Ce processus met à jour l'état actuel à chaque front montant d'horloge
    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= S0;  -- Reset asynchrone vers l'état initial
        elsif rising_edge(clk) then
            current_state <= next_state;  -- Transition vers le prochain état
        end if;
    end process;
    
    -- Processus combinatoire: logique de transition et de sortie
    -- Ce processus détermine le prochain état et la sortie en fonction
    -- de l'état actuel et de l'entrée A
    process(current_state, A)
    begin
        -- Valeurs par défaut
        y <= '0';
        next_state <= current_state;
        
        case current_state is
            -- État S0: État initial, aucun bit du motif détecté
            when S0 =>
                if A = '1' then
                    next_state <= S1;  -- Premier "1" détecté
                    y <= '0';
                else
                    next_state <= S0;  -- Reste en S0
                    y <= '0';
                end if;
            
            -- État S1: "1" détecté
            when S1 =>
                if A = '0' then
                    next_state <= S2;  -- "10" détecté
                    y <= '0';
                else
                    next_state <= S1;  -- Reste en S1 (nouveau "1")
                    y <= '0';
                end if;
            
            -- État S2: "10" détecté
            when S2 =>
                if A = '1' then
                    next_state <= S1;  -- "101" détecté! Et on commence un nouveau "1"
                    y <= '1';          -- MOTIF DÉTECTÉ!
                else
                    next_state <= S0;  -- Retour à l'état initial
                    y <= '0';
                end if;
            
            when others =>
                next_state <= S0;
                y <= '0';
        end case;
    end process;
    
end Behavioral;
