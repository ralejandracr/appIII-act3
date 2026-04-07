import Foundation

// Funciones para realizar el calculo

func areaCuadrado() {
    print("\n--- Area del Cuadrado ---")
    print("Ingresa la medida del lado:")
    if let lado = Double(readLine() ?? "") {
        let resultado = lado * lado
        print(">> El área es: \(resultado)")
    } else {
        print("Error: Entrada no válida.")
    }
}

func areaRectangulo() {
    print("\n--- Area del Rectángulo ---")
    print("Ingresa la base:")
    let b = Double(readLine() ?? "") ?? 0
    print("Ingresa la altura:")
    let h = Double(readLine() ?? "") ?? 0
    
    let resultado = b * h
    print(">> El área es: \(resultado)")
}

func areaTriangulo() {
    print("\n--- Area del Triángulo ---")
    print("Ingresa la base:")
    let b = Double(readLine() ?? "") ?? 0
    print("Ingresa la altura:")
    let h = Double(readLine() ?? "") ?? 0
    
    let resultado = (b * h) / 2
    print(">> El área es: \(resultado)")
}

func areaCirculo() {
    print("\n--- Area del Círculo ---")
    print("Ingresa el radio:")
    if let radio = Double(readLine() ?? "") {
        let resultado = Double.pi * pow(radio, 2)
        print(">> El área es: \(String(format: "%.2f", resultado))")
    } else {
        print("Error: Entrada no válida.")
    }
}

// Menu 

var ejecutar = true

print("¡Bienvenido a la Calculadora de Áreas!")

while ejecutar {
    print("\n---------------------------")
    print("      MENÚ DE OPCIONES")
    print("---------------------------")
    print("1. Area del Cuadrado")
    print("2. Area del Rectángulo")
    print("3. Area del Triángulo")
    print("4. Area del Círculo")
    print("5. Salir")
    print("Selecciona una opción (1-5): ", terminator: "")
    
    if let opcion = readLine() {
        switch opcion {
        case "1":
            areaCuadrado()
        case "2":
            areaRectangulo()
        case "3":
            areaTriangulo()
        case "4":
            areaCirculo()
        case "5":
            print("Saliendo del programa... ")
            ejecutar = false
        default:
            print("Opción no válida, intenta de nuevo.")
        }
    }
}
