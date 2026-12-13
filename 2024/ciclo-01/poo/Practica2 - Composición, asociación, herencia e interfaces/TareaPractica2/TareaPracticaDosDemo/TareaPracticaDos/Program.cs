// Definición de la interfaz para representar una dirección
public interface IDireccion
{
    string Calle { get; set; }
    string Ciudad { get; set; }
    string Pais { get; set; }
}

// Clase Persona que contiene una lista de direcciones (composición)
public class Persona
{
    public string Nombre { get; set; }
    public int Edad { get; set; }
    public List<IDireccion> Direcciones { get; set; } // Composición usando la interfaz

    // Constructor que inicializa la lista de direcciones
    public Persona()
    {
        Direcciones = new List<IDireccion>();
    }
}

// Clase Direccion que implementa la interfaz IDireccion
public class Direccion : IDireccion
{
    public string Calle { get; set; }
    public string Ciudad { get; set; }
    public string Pais { get; set; }
}

internal class Program
{
    private static void Main(string[] args)
    {
        // Creación de una instancia de Persona
        Persona persona = new Persona
        {
            Nombre = "Ana",
            Edad = 30,
            Direcciones =
            {
                // Agregar dos direcciones a la lista durante la inicialización
                new Direccion { Calle = "Calle Principal", Ciudad = "Ciudad A", Pais = "País X" },
                new Direccion { Calle = "Avenida Secundaria", Ciudad = "Ciudad B", Pais = "País Y" }
            }
        };

        // Acceder a las direcciones de la persona y mostrar la información
        foreach (var direccion in persona.Direcciones)
        {
            Console.WriteLine($"Dirección: {direccion.Calle}, {direccion.Ciudad}, {direccion.Pais}");
        }
    }
}
