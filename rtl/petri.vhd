LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY petri IS
	PORT (
		M : IN STD_LOGIC; -- Pulsador Manual/Automatico
		Vm : IN STD_LOGIC; -- Bajar Velocidad
		Vp : IN STD_LOGIC; -- Subir Velocidad
		Pm : IN STD_LOGIC; -- Bajar Pendiente
		Pp : IN STD_LOGIC; -- Subir Pendiente
		B : IN STD_LOGIC; -- Intensidad Baja
		A : IN STD_LOGIC; -- Intensidad Alta
		I : IN STD_LOGIC; -- Inicio
		S : IN STD_LOGIC; -- Presence input (board switch in demonstration)

		Clk : IN STD_LOGIC; -- Señal de Clock
		Rst : IN STD_LOGIC; -- Señal de Reset

		C0 : OUT STD_LOGIC; -- Velocidad de Cinta
		C1 : OUT STD_LOGIC; -- Velocidad de Cinta
		P0 : OUT STD_LOGIC; -- Pendiente de Cinta
		P1 : OUT STD_LOGIC -- Pendiente de Cinta
	);
END petri;

ARCHITECTURE behavior OF petri IS

	SIGNAL Tr0, Tr1, Tr2, Tr3, Tr4, Tr5, Tr6, Tr7, Tr8, Tr9, Tr10, Tr11, Tr12, Tr13, Tr14, Tr15, Tr16, Tr17, Tr18, Tr19 : STD_LOGIC:= '0'; -- Transiciones
	SIGNAL Tr20, Tr21, Tr22, Tr23, Tr24, Tr25, Tr26, Tr27, Tr28, Tr29, Tr30, Tr31, Tr32, Tr33, Tr34, Tr35, Tr36, Tr37, Tr38, Tr39 : STD_LOGIC:= '0'; -- Transiciones
	SIGNAL Tr40, Tr41, Tr42, Tr43, Tr44, Tr45, Tr46, Tr47, Tr48, Tr49, Tr50, Tr51, Tr52, Tr53, Tr54, Tr55, Tr56, Tr57, Tr58, Tr59, Tr60 : STD_LOGIC:= '0'; -- Transiciones
	SIGNAL Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9, Q10, Q11, Q12, Q13, Q14, Q15, Q16, Q17, Q18, Q19 : STD_LOGIC:= '0'; -- Lugares 
	SIGNAL Q20, Q21, Q22 , Q23 : STD_LOGIC:= '0'; -- Lugares 
	SIGNAL T10, T15 : STD_LOGIC:= '0'; -- Temporizadores
	SIGNAL TMR : STD_LOGIC:= '0'; -- Reloj Controloado

	SIGNAL Alta : STD_LOGIC:= '0'; -- Intensidad Alta
	SIGNAL Baja : STD_LOGIC:= '0'; -- Intensidad Baja
	SIGNAL Auto : STD_LOGIC:= '0'; -- Automatico
	SIGNAL Encendido : STD_LOGIC:= '0'; -- Encendido
	SIGNAL Manual : STD_LOGIC:= '0'; -- Manual
	SIGNAL Finalizar : STD_LOGIC:= '0'; -- Finalizar


	SIGNAL Cuenta10 : INTEGER RANGE 0 TO 8:= 0; -- Temporizador 10
	SIGNAL Cuenta15 : INTEGER RANGE 0 TO 13:= 0; -- Temporizador 15

BEGIN
	------ Transiciones a disparar -----------
	Tr0 <= Q0 AND ((Manual AND Vp AND Encendido) OR (((Baja AND Auto) OR (Alta AND Auto))AND I AND S AND NOT Encendido));
	Tr1 <= Q1 AND Manual AND Vm AND Encendido;
	Tr2 <= Q1 AND Manual AND Vp AND Encendido;
	Tr3 <= Q2 AND Manual AND Vm AND Encendido;
	Tr4 <= Q2 AND Manual AND Vp AND Encendido;
	Tr5 <= Q3 AND Manual AND Vm AND Encendido;

	Tr6 <= Q0 AND Manual AND Pp AND Encendido;
	Tr7 <= Q4 AND Manual AND Pm AND Encendido;
	Tr8 <= Q1 AND Manual AND Pp AND Encendido;
	Tr9 <= Q5 AND Manual AND Pm AND Encendido;
	Tr10 <= Q2 AND Manual AND Pp AND Encendido;
	Tr11 <= Q6 AND Manual AND Pm AND Encendido;
	Tr12 <= Q3 AND Manual AND Pp AND Encendido;
	Tr13 <= Q7 AND Manual AND Pm AND Encendido;

	Tr14 <= Q4 AND Manual AND Vp AND Encendido;
	Tr15 <= Q5 AND Manual AND Vm AND Encendido;
	Tr16 <= Q5 AND Manual AND Vp AND Encendido;
	Tr17 <= Q6 AND Manual AND Vm AND Encendido;
	Tr18 <= Q6 AND Manual AND Vp AND Encendido;
	Tr19 <= Q7 AND Manual AND Vm AND Encendido;

	Tr20 <= Q4 AND Manual AND Pp AND Encendido;
	Tr21 <= Q8 AND Manual AND Pm AND Encendido;
	Tr22 <= Q5 AND Manual AND Pp AND Encendido;
	Tr23 <= Q9 AND Manual AND Pm AND Encendido;
	Tr24 <= Q6 AND Manual AND Pp AND Encendido;
	Tr25 <= Q10 AND Manual AND Pm AND Encendido;
	Tr26 <= Q7 AND Manual AND Pp AND Encendido;
	Tr27 <= Q11 AND Manual AND Pm AND Encendido;

	Tr28 <= Q8 AND Manual AND Vp AND Encendido;
	Tr29 <= Q9 AND Manual AND Vm AND Encendido;
	Tr30 <= Q9 AND Manual AND Vp AND Encendido;
	Tr31 <= Q10 AND Manual AND Vm AND Encendido;
	Tr32 <= Q10 AND Manual AND Vp AND Encendido;
	Tr33 <= Q11 AND Manual AND Vm AND Encendido;

	Tr34 <= Q8 AND Manual AND Pp AND Encendido;
	Tr35 <= Q12 AND Manual AND Pm AND Encendido;
	Tr36 <= Q9 AND Manual AND Pp AND Encendido;
	Tr37 <= Q13 AND Manual AND Pm AND Encendido;
	Tr38 <= Q10 AND Manual AND Pp AND Encendido;
	Tr39 <= Q14 AND Manual AND Pm AND Encendido;
	Tr40 <= Q11 AND Manual AND Pp AND Encendido;
	Tr41 <= Q15 AND Manual AND Pm AND Encendido;

	Tr42 <= Q12 AND Manual AND Vp AND Encendido;
	Tr43 <= Q13 AND Manual AND Vm AND Encendido;
	Tr44 <= Q13 AND Manual AND Vp AND Encendido;
	Tr45 <= Q14 AND Manual AND Vm AND Encendido;
	Tr46 <= Q14 AND Manual AND Vp AND Encendido;
	Tr47 <= Q15 AND Manual AND Vm AND Encendido;

	Tr48 <=  Q1 AND ((Baja AND Auto AND  T15) OR (Alta AND Auto AND T10)) AND S AND Encendido;
	Tr49 <= Q6 AND  T10 AND Auto AND Baja AND S AND Encendido;
	Tr50 <= Q6 AND Auto AND Alta AND  T15 AND S AND Encendido;
	Tr51 <= Q11 AND Auto AND Alta AND  T10 AND S AND Encendido;
	Tr52 <= Q15 AND Auto AND Alta AND  T15 AND S AND Encendido;

	Tr53 <= Q16 AND ((M AND Q0) OR (( Pp OR Pm OR Vp OR Vm) AND Auto AND Encendido));
	Tr54 <= Q17 AND M AND Q0;
	
	Tr55 <= Q18 AND A AND Auto;
	Tr56 <= Q19 AND B AND Auto;

	Tr57 <= Q20 AND (I AND S);
	Tr58 <= Q21 AND I AND S;
	Tr59 <= Q21 AND NOT S;
	Tr60 <= Q22 AND I;

	----- Marcado y desmarcado de Lugares ----
	PROCESS (Clk, Rst)
	BEGIN
	IF (Rst = '1') THEN
		--- Marcado Inicial
		Q0 <= '1';
		Q1 <= '0';
		Q2 <= '0';
		Q3 <= '0';
		Q4 <= '0';
		Q5 <= '0';
		Q6 <= '0';
		Q7 <= '0';
		Q8 <= '0';
		Q9 <= '0';
		Q10 <= '0';
		Q11 <= '0';
		Q12 <= '0';
		Q13 <= '0';
		Q14 <= '0';
		Q15 <= '0';
		Q16 <= '1';
		Q17 <= '0';
		Q18 <= '1';
		Q19 <= '0';
		Q20 <= '1';
		Q21 <= '0';
		Q22 <= '0';
		Q23 <= '0';
	ELSIF rising_edge(Clk) THEN
		IF (Finalizar = '1') THEN
			Q0 <= '1';
			Q1 <= '0';
			Q2 <= '0';
			Q3 <= '0';
			Q4 <= '0';
			Q5 <= '0';
			Q6 <= '0';
			Q7 <= '0';
			Q8 <= '0';
			Q9 <= '0';
			Q10 <= '0';
			Q11 <= '0';
			Q12 <= '0';
			Q13 <= '0';
			Q14 <= '0';
			Q15 <= '0';
			Q20 <= '1';
			Q21 <= '0';
			Q22 <= '0';
			Q23 <= '0';
		ELSE
			-- evolucion sincrónica
			--------------------------------------
			IF Tr0 = '1' THEN
				Q0 <= '0';
				Q1 <= '1';
			END IF;
			IF Tr1 = '1' THEN
				Q0 <= '1';
				Q1 <= '0';
			END IF;
			IF Tr2 = '1' THEN
				Q1 <= '0';
				Q2 <= '1';
			END IF;
			IF Tr3 = '1' THEN
				Q1 <= '1';
				Q2 <= '0';
			END IF;
			IF Tr4 = '1' THEN
				Q2 <= '0';
				Q3 <= '1';
			END IF;
			IF Tr5 = '1' THEN
				Q2 <= '1';
				Q3 <= '0';
			END IF;
			---------------------------------------
			IF Tr6 = '1' THEN
				Q0 <= '0';
				Q4 <= '1';
			END IF;
			IF Tr7 = '1' THEN
				Q0 <= '1';
				Q4 <= '0';
			END IF;
			IF Tr8 = '1' THEN
				Q1 <= '0';
				Q5 <= '1';
			END IF;
			IF Tr9 = '1' THEN
				Q1 <= '1';
				Q5 <= '0';
			END IF;
			IF Tr10 = '1' THEN
				Q2 <= '0';
				Q6 <= '1';
			END IF;
			IF Tr11 = '1' THEN
				Q2 <= '1';
				Q6 <= '0';
			END IF;
			IF Tr12 = '1' THEN
				Q3 <= '0';
				Q7 <= '1';
			END IF;
			IF Tr13 = '1' THEN
				Q3 <= '1';
				Q7 <= '0';
			END IF;
			---------------------------------------
			IF Tr14 = '1' THEN
				Q4 <= '0';
				Q5 <= '1';
			END IF;
			IF Tr15 = '1' THEN
				Q4 <= '1';
				Q5 <= '0';
			END IF;
			IF Tr16 = '1' THEN
				Q5 <= '0';
				Q6 <= '1';
			END IF;
			IF Tr17 = '1' THEN
				Q5 <= '1';
				Q6 <= '0';
			END IF;
			IF Tr18 = '1' THEN
				Q6 <= '0';
				Q7 <= '1';
			END IF;
			IF Tr19 = '1' THEN
				Q6 <= '1';
				Q7 <= '0';
			END IF;
			---------------------------------------
			IF Tr20 = '1' THEN
				Q4 <= '0';
				Q8 <= '1';
			END IF;
			IF Tr21 = '1' THEN
				Q4 <= '1';
				Q8 <= '0';
			END IF;
			IF Tr22 = '1' THEN
				Q5 <= '0';
				Q9 <= '1';
			END IF;
			IF Tr23 = '1' THEN
				Q5 <= '1';
				Q9 <= '0';
			END IF;
			IF Tr24 = '1' THEN
				Q6 <= '0';
				Q10 <= '1';
			END IF;
			IF Tr25 = '1' THEN
				Q6 <= '1';
				Q10 <= '0';
			END IF;
			IF Tr26 = '1' THEN
				Q7 <= '0';
				Q11 <= '1';
			END IF;
			IF Tr27 = '1' THEN
				Q7 <= '1';
				Q11 <= '0';
			END IF;
			---------------------------------------
			IF Tr28 = '1' THEN
				Q8 <= '0';
				Q9 <= '1';
			END IF;
			IF Tr29 = '1' THEN
				Q8 <= '1';
				Q9 <= '0';
			END IF;
			IF Tr30 = '1' THEN
				Q9 <= '0';
				Q10 <= '1';
			END IF;
			IF Tr31 = '1' THEN
				Q9 <= '1';
				Q10 <= '0';
			END IF;
			IF Tr32 = '1' THEN
				Q10 <= '0';
				Q11 <= '1';
			END IF;
			IF Tr33 = '1' THEN
				Q10 <= '1';
				Q11 <= '0';
			END IF;
			---------------------------------------
			IF Tr34 = '1' THEN
				Q8 <= '0';
				Q12 <= '1';
			END IF;
			IF Tr35 = '1' THEN
				Q8 <= '1';
				Q12 <= '0';
			END IF;
			IF Tr36 = '1' THEN
				Q9 <= '0';
				Q13 <= '1';
			END IF;
			IF Tr37 = '1' THEN
				Q9 <= '1';
				Q13 <= '0';
			END IF;
			IF Tr38 = '1' THEN
				Q10 <= '0';
				Q14 <= '1';
			END IF;
			IF Tr39 = '1' THEN
				Q10 <= '1';
				Q14 <= '0';
			END IF;
			IF Tr40 = '1' THEN
				Q11 <= '0';
				Q15 <= '1';
			END IF;
			IF Tr41 = '1' THEN
				Q11 <= '1';
				Q15 <= '0';
			END IF;
			---------------------------------------
			IF Tr42 = '1' THEN
				Q12 <= '0';
				Q13 <= '1';
			END IF;
			IF Tr43 = '1' THEN
				Q12 <= '1';
				Q13 <= '0';
			END IF;
			IF Tr44 = '1' THEN
				Q13 <= '0';
				Q14 <= '1';
			END IF;
			IF Tr45 = '1' THEN
				Q13 <= '1';
				Q14 <= '0';
			END IF;
			IF Tr46 = '1' THEN
				Q14 <= '0';
				Q15 <= '1';
			END IF;
			IF Tr47 = '1' THEN
				Q14 <= '1';
				Q15 <= '0';
			END IF;
			---------------------------------------
			IF Tr48 = '1' THEN
				Q1 <= '0';
				Q6 <= '1';
			END IF;
			IF Tr49 = '1' THEN
				Q6 <= '0';
				Q0 <= '1';
			END IF;
			IF Tr50 = '1' THEN
				Q6 <= '0';
				Q11 <= '1';
			END IF;
			IF Tr51 = '1' THEN
				Q11 <= '0';
				Q15 <= '1';
			END IF;
			IF Tr52 = '1' THEN
				Q15 <= '0';
				Q0 <= '1';
			END IF;
			---------------------------------------
			IF Tr53 = '1' THEN
				Q16 <= '0';
				Q17 <= '1';
			END IF;
			IF Tr54 = '1' THEN
				Q16 <= '1';
				Q17 <= '0';
			END IF;
			IF Tr55 = '1' THEN
				Q18 <= '0';
				Q19 <= '1';
			END IF;
			IF Tr56 = '1' THEN
				Q18 <= '1';
				Q19 <= '0';
			END IF;
			IF Tr57 = '1' THEN
				Q20 <= '0';
				Q21 <= '1';
			END IF;
			IF Tr58 = '1' THEN
				Q21 <= '0';
				Q23 <= '1';
			END IF;
			IF Tr59 = '1' THEN
				Q21 <= '0';
				Q22 <= '1';
			END IF;
			IF Tr60 = '1' THEN
				Q22 <= '0';
				Q23 <= '1';
			END IF;
		END IF;
		---------------------------------------
	END IF;
	END PROCESS;

	----- Salidas ----------------------------
	Auto <= Q16;
	Manual <= Q17;
	
	Baja <= Q18;
	Alta <= Q19;
	
	Encendido <= Q21;
	
	Finalizar <= Q23;
	
	C0 <= (Q1 OR Q5 OR Q9 OR Q13 OR Q3 OR Q7 OR Q11 OR Q15) AND Encendido;
	C1 <= (Q2 OR Q6 OR Q10 OR Q14 OR Q3 OR Q7 OR Q11 OR Q15) AND Encendido;
	P0 <= (Q4 OR Q5 OR Q6 OR Q7 OR Q12 OR Q13 OR Q14 OR Q15);
	P1 <= (Q8 OR Q9 OR Q10 OR Q11 OR Q12 OR Q13 OR Q14 OR Q15);

	----- Temporizador 10 -----------------------
	PROCESS (Clk, Rst)
	BEGIN
		IF (Rst = '1') THEN
			T10 <= '0';
			cuenta10 <= 0;
		ELSIF rising_edge(Clk) THEN
			IF ((Q1 AND Auto AND Alta) OR (Q6 AND Auto AND Baja) OR (Q11 AND Auto AND Alta)) = '1' THEN
				-- El pulso se consume en este flanco sin adelantar la cuenta.
				IF T10 = '1' THEN
					T10 <= '0';
					cuenta10 <= 0;
				ELSIF cuenta10 = 8 THEN
					T10 <= '1';
					cuenta10 <= 0;
				ELSE
					T10 <= '0';
					cuenta10 <= cuenta10 + 1;
				END IF;
			ELSE
				T10 <= '0';
				cuenta10 <= 0;
			END IF;
		END IF;
	END PROCESS;

	----- Temporizador 15 -----------------------
	PROCESS (Clk, Rst)
	BEGIN
		IF (Rst = '1') THEN
			T15 <= '0';
			cuenta15 <= 0;
		ELSIF rising_edge(Clk) THEN
			IF ((Q1 AND Auto AND Baja) OR (Q6 AND Auto AND Alta) OR (Q11 AND Auto AND Alta) OR (Q15 AND Auto AND Alta)) = '1' THEN
				-- El pulso se consume en este flanco sin adelantar la cuenta.
				IF T15 = '1' THEN
					T15 <= '0';
					cuenta15 <= 0;
				ELSIF cuenta15 = 13 THEN
					T15 <= '1';
					cuenta15 <= 0;
				ELSE
					T15 <= '0';
					cuenta15 <= cuenta15 + 1;
				END IF;
			ELSE
				T15 <= '0';
				cuenta15 <= 0;
			END IF;
		END IF;
	END PROCESS;


END behavior;