namespace TareaOcho
{
    internal class Program
    {
        static void Main(string[] args)
        {
            try
            {
                Console.WriteLine("Porfa ingrese el precio del producto:");
                double precio = double.Parse(Console.ReadLine());

                if (precio < 0)
                {
                    throw new ArgumentException("El precio del producto no puede ser negativo.");
                }

                Console.WriteLine("Porfa ingrese el porcentaje de descuento:");
                double descuento = double.Parse(Console.ReadLine());

                if (descuento < 0 || descuento > 100)
                {
                    throw new ArgumentException("El porcentaje de descuento debe estar en el rango de 0 a 100.");
                }

                double precioFinal = CalcularPrecioFinal(precio, descuento);
                Console.WriteLine($"El precio final del producto despues de aplicar un descuento del {descuento}% es: {precioFinal}");
            }
            catch (FormatException)
            {
                Console.WriteLine("Por favor ingrese un número válido.");
            }
            catch (ArgumentException ex)
            {
                Console.WriteLine($"Error: {ex.Message}");
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error 2: {ex.Message}");
            }
        }

        static double CalcularPrecioFinal(double precio, double descuento)
        {
            return precio - (precio * (descuento / 100));
        }
    }
}

