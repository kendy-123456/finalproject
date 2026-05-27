using System;
using System.Data;
using System.Data.SqlClient;

namespace datahelper
{
    // =========================================================================
    // 1. CORE DATABASE CONNECTION UTILITIES
    // =========================================================================
    public class DatabaseHelper
    {
        private static string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=""C:\final exam\finals\finals\App_Data\database.mdf"";Integrated Security=True";

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        public static DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }

        public static int ExecuteNonQuery(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        public static object ExecuteScalar(string query, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteScalar();
            }
        }

        public static DataTable ExecuteStoredProcedure(string spName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(spName, conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }

        public static int ExecuteStoredProcedureNonQuery(string spName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(spName, conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        public static object ExecuteStoredProcedureScalar(string spName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(spName, conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                conn.Open();
                return cmd.ExecuteScalar();
            }
        }
    }

    // =========================================================================
    // 2. BUSINESS COGNITIVE COMPUTATION MATRIX
    // =========================================================================
    public class SalesCalculator
    {
        private const decimal VAT_RATE = 0.10m; // 10% VAT

        public decimal CalculateVAT(decimal subtotal)
        {
            return subtotal * VAT_RATE; // VAT = 10% of Total Amount
        }

        public decimal CalculateDiscount(string membershipType, decimal subtotal)
        {
            // Discount is applicable of those with 10,000.00 and above Total amount purchase
            if (subtotal < 10000.00m)
            {
                return 0.00m;
            }

            switch (membershipType.ToLower())
            {
                case "silver": return subtotal * 0.05m;   // Silver: 5%
                case "gold": return subtotal * 0.10m;     // Gold: 10%
                case "platinum": return subtotal * 0.15m; // Platinum: 15%
                default: return 0.00m;
            }
        }

        public decimal CalculateGrandTotal(decimal subtotal, string membershipType)
        {
            decimal vat = CalculateVAT(subtotal);
            decimal discount = CalculateDiscount(membershipType, subtotal);
            return (subtotal + vat) - discount; // Total Amount Purchase = (Total Amount + VAT) - Discount
        }

        public decimal ComputeSRP(decimal price)
        {
            return price * 1.15m; // SRP = 15% of Price markup
        }
    }

    // =========================================================================
    // 3. CRYPTOGRAPHIC DATA SECURITY
    // =========================================================================
    public class Encryption
    {
        public static string HashPassword(string password)
        {
            using (System.Security.Cryptography.SHA256 sha256 = System.Security.Cryptography.SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                System.Text.StringBuilder builder = new System.Text.StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }
    }

    // =========================================================================
    // 4. USER ACCESS MANAGEMENT AND AUTHENTICATION
    // =========================================================================
    public class Authentication
    {
        public static bool Login(string email, string password, out int userId, out string role, out string membershipType, out string fullName)
        {
            userId = 0; role = ""; membershipType = ""; fullName = "";
            string hashedPassword = Encryption.HashPassword(password);

            SqlParameter[] parameters = {
                new SqlParameter("@Email", email),
                new SqlParameter("@PasswordHash", hashedPassword)
            };

            DataTable dt = DatabaseHelper.ExecuteStoredProcedure("sp_Login", parameters);
            if (dt.Rows.Count > 0)
            {
                userId = Convert.ToInt32(dt.Rows[0]["UserId"]);
                role = dt.Rows[0]["Role"].ToString();
                membershipType = dt.Rows[0]["MembershipType"].ToString();
                fullName = dt.Rows[0]["FullName"].ToString();
                return true;
            }
            return false;
        }

        public static int Register(string fullName, string email, string password, string membershipType)
        {
            string hashedPassword = Encryption.HashPassword(password);

            SqlParameter[] parameters = {
                new SqlParameter("@FullName", fullName),
                new SqlParameter("@Email", email),
                new SqlParameter("@PasswordHash", hashedPassword),
                new SqlParameter("@MembershipType", membershipType)
            };

            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_Register", parameters);
            return Convert.ToInt32(result);
        }

        public static bool ChangePassword(int userId, string oldPassword, string newPassword)
        {
            string oldHashed = Encryption.HashPassword(oldPassword);
            string newHashed = Encryption.HashPassword(newPassword);

            SqlParameter[] parameters = {
                new SqlParameter("@UserId", userId),
                new SqlParameter("@OldPasswordHash", oldHashed),
                new SqlParameter("@NewPasswordHash", newHashed)
            };

            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_ChangePassword", parameters);
            return Convert.ToInt32(result) == 1;
        }

        public static DataTable GetAllMembers()
        {
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetAllMembers");
        }
    }

    // =========================================================================
    // 5. INVENTORY & WAREHOUSE CONTROL MANAGEMENT
    // =========================================================================
    public class InventoryManager
    {
        public static DataTable GetAllProducts() { return DatabaseHelper.ExecuteStoredProcedure("sp_GetAllProducts"); }
        public static DataTable GetAvailableProducts() { return DatabaseHelper.ExecuteStoredProcedure("sp_GetAvailableProducts"); }

        public static int AddProduct(string productCode, string productName, decimal price, int stocks)
        {
            SalesCalculator calc = new SalesCalculator();
            decimal srp = calc.ComputeSRP(price);

            SqlParameter[] parameters = {
                new SqlParameter("@ProductCode", productCode),
                new SqlParameter("@ProductName", productName),
                new SqlParameter("@Price", price),
                new SqlParameter("@Stocks", stocks),
                new SqlParameter("@SRP", srp)
            };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_AddProduct", parameters);
            return Convert.ToInt32(result);
        }

        public static bool UpdateProduct(int productId, string productCode, string productName, decimal price, int stocks)
        {
            SalesCalculator calc = new SalesCalculator();
            decimal srp = calc.ComputeSRP(price);

            SqlParameter[] parameters = {
                new SqlParameter("@ProductId", productId),
                new SqlParameter("@ProductCode", productCode),
                new SqlParameter("@ProductName", productName),
                new SqlParameter("@Price", price),
                new SqlParameter("@Stocks", stocks),
                new SqlParameter("@SRP", srp)
            };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_UpdateProduct", parameters);
            return Convert.ToInt32(result) > 0;
        }

        public static bool DeleteProduct(int productId)
        {
            SqlParameter[] parameters = { new SqlParameter("@ProductId", productId) };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_DeleteProduct", parameters);
            return Convert.ToInt32(result) > 0;
        }

        public static DataTable SearchProducts(string keyword)
        {
            SqlParameter[] parameters = { new SqlParameter("@Keyword", keyword) };
            return DatabaseHelper.ExecuteStoredProcedure("sp_SearchProducts", parameters);
        }

        public static DataTable GetLowStockProducts(int threshold = 20)
        {
            SqlParameter[] parameters = { new SqlParameter("@Threshold", threshold) };
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetLowStockProducts", parameters);
        }
    }

    // =========================================================================
    // 6. TERMINAL SHOPPING CART UTILITIES
    // =========================================================================
    public class CartManager
    {
        public static int AddToCart(int userId, int productId, int quantity)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@UserId", userId),
                new SqlParameter("@ProductId", productId),
                new SqlParameter("@Quantity", quantity)
            };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_AddToCart", parameters);
            return Convert.ToInt32(result);
        }

        public static DataTable GetUserCart(int userId)
        {
            SqlParameter[] parameters = { new SqlParameter("@UserId", userId) };
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetUserCart", parameters);
        }

        public static bool UpdateCartQuantity(int cartId, int quantity)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@CartId", cartId),
                new SqlParameter("@Quantity", quantity)
            };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_UpdateCartQuantity", parameters);
            return Convert.ToInt32(result) > 0;
        }

        public static bool RemoveFromCart(int cartId)
        {
            SqlParameter[] parameters = { new SqlParameter("@CartId", cartId) };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_RemoveFromCart", parameters);
            return Convert.ToInt32(result) > 0;
        }

        public static bool ClearCart(int userId)
        {
            SqlParameter[] parameters = { new SqlParameter("@UserId", userId) };
            object result = DatabaseHelper.ExecuteStoredProcedureScalar("sp_ClearCart", parameters);
            return Convert.ToInt32(result) > 0;
        }

        public static decimal GetCartTotal(int userId)
        {
            DataTable dt = GetUserCart(userId);
            decimal total = 0;
            foreach (DataRow row in dt.Rows)
            {
                total += Convert.ToDecimal(row["Subtotal"]);
            }
            return total;
        }
    }

    // =========================================================================
    // 7. SECURE TRANSACTION PROCESSING & SYSTEM LOGS
    // =========================================================================
    public class ReceiptResult
    {
        public int TransactionId { get; set; }
        public decimal GrandTotal { get; set; }
    }

    public class TransactionManager
    {
        public static ReceiptResult Checkout(int userId, string membershipType)
        {
            SqlParameter[] parameters = {
                new SqlParameter("@UserId", userId),
                new SqlParameter("@MembershipType", membershipType)
            };

            DataTable dt = DatabaseHelper.ExecuteStoredProcedure("sp_Checkout", parameters);
            if (dt.Rows.Count > 0)
            {
                return new ReceiptResult
                {
                    TransactionId = Convert.ToInt32(dt.Rows[0]["TransactionId"]),
                    GrandTotal = Convert.ToDecimal(dt.Rows[0]["GrandTotal"])
                };
            }
            return null;
        }

        public static DataTable GetUserTransactions(int userId)
        {
            SqlParameter[] parameters = { new SqlParameter("@UserId", userId) };
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetUserTransactions", parameters);
        }

        public static DataTable GetTransactionDetails(int transactionId)
        {
            SqlParameter[] parameters = { new SqlParameter("@TransactionId", transactionId) };
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetTransactionDetails", parameters);
        }

        public static DataTable GetAllTransactions() { return DatabaseHelper.ExecuteStoredProcedure("sp_GetAllTransactions"); }
    }

    // =========================================================================
    // 8. ADMINISTRATIVE ANALYTICS ENGINE REPORT MANAGEMENT
    // =========================================================================
    public class ReportGenerator
    {
        public static DataTable GetProductStocks()
        {
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetProductStocksForReport");
        }

        public static DataTable GetMembersByType()
        {
            return DatabaseHelper.ExecuteStoredProcedure("sp_GetMembersByTypeForReport");
        }

        public static decimal GetTotalSales()
        {
            DataTable dt = DatabaseHelper.ExecuteStoredProcedure("sp_GetTotalSales");
            if (dt != null && dt.Rows.Count > 0 && dt.Rows[0]["TotalSales"] != DBNull.Value)
            {
                return Convert.ToDecimal(dt.Rows[0]["TotalSales"]);
            }
            return 0.00m;
        }
    }
}