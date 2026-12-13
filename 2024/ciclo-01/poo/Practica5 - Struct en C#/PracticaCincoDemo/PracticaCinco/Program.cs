using System;

public interface IForma
{
    double CalcularArea();
    double CalcularPerimetro();
}

public struct Rectangulo : IForma
{
    public double Largo;
    public double Ancho;

    public Rectangulo(double largo, double ancho)
    {
        Largo = largo;
        Ancho = ancho;
    }

    public double CalcularArea()
    {
        return Largo * Ancho;
    }

    public double CalcularPerimetro()
    {
        return 2 * (Largo + Ancho);
    }
}

class Program
{
    static void Main()
    {
        Console.Write("Ingrese el largo del rectángulo: ");
        double largo;
        while (!double.TryParse(Console.ReadLine(), out largo) || largo <= 0)
        {
            Console.Write("Valor inválido. Ingrese un número positivo para el largo: ");
        }

        Console.Write("Ingrese el ancho del rectángulo: ");
        double ancho;
        while (!double.TryParse(Console.ReadLine(), out ancho) || ancho <= 0)
        {
            Console.Write("Valor inválido. Ingrese un número positivo para el ancho: ");
        }

        Rectangulo rectangulo = new Rectangulo(largo, ancho);

        Console.WriteLine($"Área del rectángulo: {rectangulo.CalcularArea()}");
        Console.WriteLine($"Perímetro del rectángulo: {rectangulo.CalcularPerimetro()}");
    }
}

//Clase

//using System.Diagnostics;

//namespace PracticaCinco
//{
//    public interface IGestorLibros
//    {
//        void MostrarLibro();
//    }

//    public struct Libro : IGestorLibros
//    {
//        public string Titulo;
//        public string Autor;
//        public int AnioPublicacion;

//        public Libro(string titulo, string autor, int anioPublicacion)
//        {
//            Titulo = titulo;
//            Autor = autor;
//            AnioPublicacion = anioPublicacion;
//        }
//        public void MostrarLibro()
//        {
//            Console.WriteLine($"Titulo {Titulo}, Autor {Autor}, Año de publicacion: {AnioPublicacion}");
//        }
//    }
//    internal class Program
//    {
//        static void Main(string[] args)
//        {
//            List<Libro> libros = new List<Libro>();

//            while (true)
//            {
//                Console.WriteLine("1. Agregar libro");
//                Console.WriteLine("2. Mostrar libro");
//                Console.WriteLine("3. Salir");

//                Console.Write("Ingrese una opcion: ");
//                string opcion = Console.ReadLine();

//                switch( opcion )
//                    {
//                    case "1":
//                        Console.Write("Ingrese el titulo del libro: ");
//                        string titulo = Console.ReadLine();
//                        Console.Write("Ingrese el autor del libro: ");
//                        string autor = Console.ReadLine();
//                        Console.Write("Ingrese el año de la publicacion del libro: ");
//                        int anioPublicacion;

//                        while(!int.TryParse(Console.ReadLine(), out anioPublicacion))
//                        {
//                            Console.Write("Año invalido, intete de nueco: ");
//                        }
//                        libros.Add(new Libro(titulo, autor, anioPublicacion));
//                        break;

//                    case "2":
//                        Console.WriteLine("Lista de libros");
//                        foreach (var li in libros)
//                        {
//                            li.MostrarLibro(); 
//                        }
//                        break;
//                    case "3":
//                        Console.WriteLine("Saliendo del programa..");
//                        return;
//                        break;
//                    default:
//                        Console.WriteLine("Opcion no valida porfavor intente nuevamente");
//                        break;
//                }
//            }
//        }
//    }
//}
