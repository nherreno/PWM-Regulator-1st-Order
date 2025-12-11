import re
import os
import pandas as pd
import matplotlib.pyplot as plt

def main():

    ruta = r"C:\Users\PERSONAL\Downloads\datos_U80.txt"

    if not os.path.exists(ruta):
        print("ERROR: Archivo no encontrado.")
        return

    tiempos = []
    temperaturas = []
    pwm_vals = []

    with open(ruta, "r") as f:
        for i, linea in enumerate(f):

            # Buscar PWM (U)
            match_u = re.search(r"U:([0-9]+\.[0-9]+)", linea)

            # Buscar temperatura
            match_temp = re.search(r"tempF:([0-9]+\.[0-9]+)", linea)

            if match_u and match_temp:
                U = float(match_u.group(1))
                temp = float(match_temp.group(1))

                pwm_vals.append(U)
                temperaturas.append(temp)
                tiempos.append(i)  # tiempo en segundos

    # Verificación
    if len(tiempos) == 0:
        print("No se encontraron datos válidos.")
        return

    # Crear dataframe para MATLAB
    df = pd.DataFrame({
        "t": tiempos,
        "U": pwm_vals,
        "Temp": temperaturas
    })

    # Guardar CSV
    salida = "datos_procesados_para_MATLAB.csv"
    df.to_csv(salida, index=False)

    print(f"Archivo CSV generado: {salida}")
    print(df.head())

    # ---------------------------------------------------
    #                  G R Á F I C A S
    # ---------------------------------------------------

    # --- Gráfica de temperatura ---
    plt.figure(figsize=(10,5))
    plt.plot(tiempos, temperaturas, marker='o')
    plt.xlabel("Tiempo [s]")
    plt.ylabel("Temperatura [°C]")
    plt.title("Temperatura vs Tiempo")
    plt.grid(True)
    plt.savefig("grafica_temperatura.png", dpi=300)
    print("Gráfica de temperatura creada: grafica_temperatura.png")

    # --- Gráfica opcional del PWM ---
    plt.figure(figsize=(10,5))
    plt.step(tiempos, pwm_vals, where='mid')
    plt.xlabel("Tiempo [s]")
    plt.ylabel("PWM U [%]")
    plt.title("PWM vs Tiempo")
    plt.grid(True)
    plt.savefig("grafica_pwm.png", dpi=300)
    print("Gráfica PWM creada: grafica_pwm.png")

    plt.show()


if __name__ == "__main__":
    main()
