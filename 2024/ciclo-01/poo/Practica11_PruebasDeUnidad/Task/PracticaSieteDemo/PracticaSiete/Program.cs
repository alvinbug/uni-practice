using Spectre.Console;
using System.Diagnostics;

public enum Departamento
{
    IT,
    HR,
    SALES,
    MARKETING
}

public class Employee
{
    public string Name { get; set; }
    public Departamento Department { get; set; }



}

public class Program
{
    public static void Main(string[] args)
    {
        var employees = new Dictionary<int, Employee>();

        while (true)
        {
            AnsiConsole.WriteLine();
            AnsiConsole.WriteLine("1.Agg empleado.");
            AnsiConsole.WriteLine("2.Mostrar todos los empleados.");
            AnsiConsole.WriteLine("3.Eliminar un elemento del diccionario.");
            AnsiConsole.WriteLine("4.Salir");
            AnsiConsole.WriteLine("");

            var choice = AnsiConsole.Ask<int>("Seleccione una opción: ");

            switch (choice)
            {
                case 1:
                    AddEmployee(employees);
                    break;
                case 2:
                    ShowEmployees(employees);
                    break;
                case 3:
                    DeleteEmployees(employees);
                    break;
                case 4:
                    AnsiConsole.WriteLine("Hasta luego........");
                    return;
                default:
                    AnsiConsole.WriteLine("Opción no valida, intente de nuevo");
                    break;
            }
        }
    }
    public static void AddEmployee(Dictionary<int, Employee> employees)
    {
        var id = AnsiConsole.Ask<int>("Ingresa el ID del empleado: ");
        var name = AnsiConsole.Ask<string>("Ingresa el nombre del empleado: ");
        var Department = AnsiConsole.Prompt(
                new SelectionPrompt<Departamento>()
                .Title("Selecciona el departamento del empleado:")
                .AddChoices(Departamento.IT, Departamento.HR, Departamento.SALES, Departamento.MARKETING)
                .PageSize(4)
            );

        employees[id] = new Employee { Name = name, Department = Department };

        AnsiConsole.WriteLine("Empleado agregado con éxito.");
    }
    public static void ShowEmployees(Dictionary<int, Employee> employees)
    {
        if (employees.Count == 0)
        {
            AnsiConsole.WriteLine("No hay empleados para mostrar.");
            return;
        }

        var table = new Table().Border(TableBorder.DoubleEdge);
        table.AddColumn("ID").Centered();
        table.AddColumn("Nombre");
        table.AddColumn("Departamento");

        foreach (var employee in employees)
        {
            table.AddRow(employee.Key.ToString(), employee.Value.Name, employee.Value.Department.ToString());
        }

        AnsiConsole.Render(table);
    }
    public static void DeleteEmployees(Dictionary<int, Employee> employees)
    {
        var Delete = AnsiConsole.Ask<int>("ingrese el id que quiere eliminar");
        if (employees.ContainsKey(Delete))
        {
            employees.Remove(Delete);
            AnsiConsole.WriteLine($"Empleado con id {Delete} se elimino correctamente");
        }
        else
        {
            AnsiConsole.WriteLine($"No se encontro ningun empleado con id {Delete}");
        }
    }
}
