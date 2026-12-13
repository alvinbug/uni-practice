using PracticaOcho;

namespace Test
{
    [TestClass]
    public class cuentaBancariaTests
    {
        [TestMethod]
        public void Depositar_AumentoElSaldo()
        {
            double saldoInicial = 100;
            double montoDeposito = 50;
            CuentaBancaria cuentaBancaria = new CuentaBancaria(saldoInicial);

            cuentaBancaria.Depositar(montoDeposito);

            //Prueba
            ////Assert.AreEqual(151 + montoDeposito, cuentaBancaria.saldo);
            Assert.AreEqual(saldoInicial + montoDeposito, cuentaBancaria.saldo);
        }


        [TestMethod]
        public void Retirar_DisminuyeElSaldo()
        {
            double saldoInicial = 100;
            double montoRetiro = 50;
            CuentaBancaria cuentaBancaria = new CuentaBancaria(saldoInicial);

            cuentaBancaria.Depositar(montoRetiro);

            Assert.AreEqual(saldoInicial - montoRetiro, cuentaBancaria.saldo);
        }

        [TestMethod]
        [ExpectedException(typeof(ArgumentException))]
        public void Depositar_ConMontoNegativo_LanzaArgumentoException()
        {
            double saldoInicial = 100;
            double montoDeposito = -50;
            CuentaBancaria cuentaBancaria = new CuentaBancaria(saldoInicial);

            cuentaBancaria.Depositar(montoDeposito);

            //Assert.AreEqual(150, montoDeposito, cuentaBancaria.saldo);
        }
        [TestMethod]
        [ExpectedException(typeof(SaldoNegativoException))]
        public void Constructor_ConSaldo_LanzaSaldoNegativoException()
        {
            double saldoInicial = -100;
            CuentaBancaria cuenta = new CuentaBancaria(saldoInicial);

        }

    }
}