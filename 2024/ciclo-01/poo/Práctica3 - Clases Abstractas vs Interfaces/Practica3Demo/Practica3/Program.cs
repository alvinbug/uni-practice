//namespace Practica3
//{
//    public interface IComportamientoAnimal
//    {
//        void EmitirSonido();
//        void Mover(int distancia);
//    }

//    public abstract class Animal
//    {
//        public abstract string Nombre { get; }
//        public void MostrarNombre()
//        {
//            Console.WriteLine($"El nombre del animal es : {Nombre}");
//        }

//        public int CalcularEdadEnMeses(int edadEnAnyos)
//        {
//            return edadEnAnyos = 12;
//        }

//        public abstract void Dormir();

//        public abstract void Comer(string comida);

//        public void Desplazarse(int distancia)
//        {
//            Console.WriteLine($"{Nombre} se está desplazando {distancia} metros.");
//        }
//    }
//    class Gato : Animal, IComportamientoAnimal
//    {
//        public override string Nombre => "Gato";

//        public override void Comer(string comida)
//        {
//            Console.WriteLine($"El gato está comiendo {comida}");
//        }

//        public override void Dormir()
//        {
//            Console.WriteLine("El gato está durmiendo.");
//        }
//        public void EmitirSonido()
//        {
//            Console.WriteLine("¡Miau!");
//        }
//        public void Mover(int distancia)
//        {
//            Console.WriteLine("El gato se está moviendo");
//        }
//    }
//    internal class Program
//    {
//        static void Main(string[] args)
//        {
//            Gato gato = new Gato();

//            gato.MostrarNombre();
//            gato.Dormir();
//            gato.Comer("Pescado");
//            gato.Desplazarse(10);
//            gato.EmitirSonido();
//            gato.Mover(5);

//            int edadEnMeses = gato.CalcularEdadEnMeses(2);
//            Console.WriteLine($"La edad del gato en meses es: {edadEnMeses}");

//        }
//    }
//}



//Tarea 
namespace Practica3
{
    public interface IComportamientoPlanta
    {
        void RealizarPhotosynthesis();
        void Crecer(int altura);
    }

    public abstract class Planta
    {
        public abstract string Nombre { get; }
        public void MostrarNombre()
        {
            Console.WriteLine($"El nombre de la planta es: {Nombre}");
        }

        public abstract void Descansar();

        public abstract void AbsorberNutrientes(string nutrientes);

        public void Desplazarse(int distancia)
        {
            Console.WriteLine($"{Nombre} no se desplaza, pero crece {distancia} centímetros.");
        }
    }

    class Rosa : Planta, IComportamientoPlanta
    {
        public override string Nombre => "Rosa";

        public override void AbsorberNutrientes(string nutrientes)
        {
            Console.WriteLine($"La rosa está absorbiendo {nutrientes}");
        }

        public override void Descansar()
        {
            Console.WriteLine("La rosa está descansando.");
        }

        public void RealizarPhotosynthesis()
        {
            Console.WriteLine("La rosa está realizando fotosíntesis.");
        }

        public void Crecer(int altura)
        {
            Console.WriteLine($"La rosa está creciendo {altura} centímetros.");
        }
    }

    internal class Program
    {
        static void Main(string[] args)
        {
            Rosa rosa = new Rosa();

            rosa.MostrarNombre();
            rosa.Descansar();
            rosa.AbsorberNutrientes("Agua y minerales");
            rosa.Desplazarse(5);
            rosa.RealizarPhotosynthesis();
            rosa.Crecer(3);
        }
    }
}
