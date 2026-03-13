using System;

namespace SastoSaleNepal.Models
{
    public static class EmailHelper
    {
        public static void SendOrderConfirmation(string toEmail, int orderId)
        {
            try
            {
                // Simulation logging
                System.Diagnostics.Debug.WriteLine($"[EMAIL] To: {toEmail}, Subject: Order Confirmation, Body: Order #{orderId}");
            }
            catch (Exception)
            {
                // Handle or log error
            }
        }

        public static void SendLowStockAlert(string adminEmail, string productName, int remaining)
        {
            // Simulation
            System.Diagnostics.Debug.WriteLine($"[EMAIL] To: {adminEmail}, Subject: LOW STOCK ALERT, Body: {productName} has only {remaining} left!");
        }
    }
}
