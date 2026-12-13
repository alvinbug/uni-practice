using Spectre.Console;

record Person(string Name, string LastName, int Age, string PhoneNumber);

namespace TareaPractica10
{
    internal class Program
    {
        static void Main(string[] args)
        {
            string csvFilePath = PromptFilePath();

            DataRetriever dataRetriever = new DataRetriever(csvFilePath);

            List<Person> people = dataRetriever.LoadPeople();

            var adults = people.Where(p => p.Age >= 18);

            RenderResults(adults);
        }

        static string PromptFilePath()
        {
            AnsiConsole.MarkupLine("[yellow]Ingrese la ruta del archivo CVS:[/]");
            return AnsiConsole.Ask<string>("Ruta del archivo:");
        }

        static void RenderResults(IEnumerable<Person> people)
        {
            var table = new Table();

            table.AddColumn("Nombre");
            table.AddColumn("Apellido");
            table.AddColumn("Edad");
            table.AddColumn("Teléfono");

            foreach (var person in people)
            {
                table.AddRow(person.Name, person.LastName, person.Age.ToString(), person.PhoneNumber);
            }

            AnsiConsole.Render(table);
        }
    }

    class DataRetriever
    {
        private string _csvFilePath;

        public DataRetriever(string csvFilePath)
        {
            _csvFilePath = csvFilePath;
        }

        public List<Person> LoadPeople()
        {
            List<Person> people = new List<Person>();

            string[] lines = File.ReadAllLines(_csvFilePath);

            foreach (var line in lines)
            {
                string[] parts = line.Split(',');

                Person person = new Person(parts[0], parts[1], Convert.ToInt32(parts[2]), parts[3]);
                people.Add(person);
            }

            return people;
        }
    }
}
