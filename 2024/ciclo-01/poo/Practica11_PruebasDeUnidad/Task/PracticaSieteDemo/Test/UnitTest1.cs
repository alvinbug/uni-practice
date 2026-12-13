using Microsoft.VisualStudio.TestPlatform.TestHost;

namespace Test
{
    [TestClass]
    public class UnitTest1
    {
        [TestMethod]
        public void AddEmployee_ValidInput_AddsEmployee()
        {
            var employees = new Dictionary<int, Employee>();
            var id = 1;
            var name = "John Doe";
            var department = Departamento.IT;

            Program.AddEmployee(employees);

            Assert.IsTrue(employees.ContainsKey(id));
            Assert.AreEqual(name, employees[id].Name);
            Assert.AreEqual(department, employees[id].Department);
        }
    }
}
