PROGRAM _CYCLIC

    // Off-delay timing after presence is no longer detected
    timer_oswietlenie(IN := czujnikObecnosci, PT := T#5s);
    timer_wentylator(IN := czujnikObecnosci, PT := T#10s);

    // =========================================================
    // Disable all actuator commands when the STOP circuit is interrupted
    // =========================================================
    IF przyciskStop = FALSE THEN

        // Disable all actuator outputs
        oswietlenie := FALSE;
        wentylatorBieg1 := FALSE;
        wentylatorBieg2 := FALSE;

        przyciskOswietlenie := FALSE;
        przyciskWentylatorBieg1 := FALSE;
        przyciskWentylatorBieg2 := FALSE;

    ELSE
        // -----------------------------------------------------
        // Normal operation (STOP released)
        // -----------------------------------------------------

        IF przyciskTrybu = FALSE THEN

            // --- Automatic mode ---
            IF NOT (czujnikObecnosci OR timer_oswietlenie.Q) THEN
                oswietlenie := FALSE;
            ELSE
                IF czujnikSwiatla < 3.0 THEN
                    oswietlenie := TRUE;
                ELSIF czujnikSwiatla > 5.0 THEN
                    oswietlenie := FALSE;
                END_IF;
            END_IF;

            // Ventilation enabled during presence or the off-delay period
            IF czujnikObecnosci OR timer_wentylator.Q THEN
            //Speed 2 from 30°C, speed 1 from 25°C
                IF temp_celsius >= 30.0 THEN
                    wentylatorBieg1 := FALSE;
                    wentylatorBieg2 := TRUE;
                ELSIF temp_celsius >= 25.0 THEN
                    wentylatorBieg1 := TRUE;
                    wentylatorBieg2 := FALSE;
                ELSE
                    wentylatorBieg1 := FALSE;
                    wentylatorBieg2 := FALSE;
                END_IF;
            ELSE
                // Switch off ventilation after the presence off-delay expires
                wentylatorBieg1 := FALSE;
                wentylatorBieg2 := FALSE;
            END_IF;

        ELSE
            // --- Manual mode ---
            oswietlenie := przyciskOswietlenie;

            // Interlock: selecting speed 2 clears the speed 1 command
            IF przyciskWentylatorBieg2 THEN
                wentylatorBieg1 := FALSE;
                wentylatorBieg2 := TRUE;
                przyciskWentylatorBieg1 := FALSE;
            ELSIF przyciskWentylatorBieg1 THEN
                wentylatorBieg1 := TRUE;
                wentylatorBieg2 := FALSE;
            ELSE
                wentylatorBieg1 := FALSE;
                wentylatorBieg2 := FALSE;
            END_IF;

        END_IF;
    END_IF;

    // =========================================================
    // Transfer system states to the HMI
    // =========================================================

    IF oswietlenie THEN oswietlenie_int := 1; ELSE oswietlenie_int := 0; END_IF;
    IF wentylatorBieg1 THEN wentylator1_int := 1; ELSE wentylator1_int := 0; END_IF;
    IF wentylatorBieg2 THEN wentylator2_int := 1; ELSE wentylator2_int := 0; END_IF;

    // Convert floating-point temperature to an integer
    temp_int := REAL_TO_INT(temp_celsius);
    IF przyciskTrybu THEN przyciskTrybu_int := 1; ELSE przyciskTrybu_int := 0; END_IF;

    // STOP status indication on the HMI
    IF przyciskStop = TRUE THEN alarmStop_int := 1; ELSE alarmStop_int := 0; END_IF;

END_PROGRAM
