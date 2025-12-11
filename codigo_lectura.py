import re
import matplotlib.pyplot as plt
import os

def main():
    # Ruta del archivo
    ruta = r"C:\Users\PERSONAL\Downloads\prueba U30V1_pruebacodigo.txt"

    # Verificación preventiva
    if not os.path.exists(ruta):
        print("ERROR: El archivo no existe en la ruta especificada.")
        return

    tiempos = []
    temperaturas = []

    with open(ruta, "r") as f:
        for i, linea in enumerate(f):
            # Buscar la temperatura usando Regex
            match = re.search(r"tempF:([0-9]+\.[0-9]+)", linea)
            if match:
                temp = float(match.group(1))
                temperaturas.append(temp)
                tiempos.append(i)  # cada muestra es 1 segundo

    if len(temperaturas) == 0:
        print("No se encontraron datos tempF en el archivo.")
        return

    # Mostrar datos cargados
    print(f"Datos cargados: {len(temperaturas)} muestras")

    # --- Graficar ---
    plt.figure(figsize=(10,5))
    plt.plot(tiempos, temperaturas, marker='o')
    plt.xlabel("Tiempo [s]")
    plt.ylabel("Temperatura [°C]")
    plt.title("Temperatura vs Tiempo")
    plt.grid(True)

    # Guardar imagen
    plt.savefig("grafica_temperatura.png", dpi=300)

    print("Gráfica generada como 'grafica_temperatura.png'")

    plt.show()


if __name__ == "__main__":
    main()
