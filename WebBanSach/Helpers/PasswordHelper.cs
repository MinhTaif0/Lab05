using System;
using System.Security.Cryptography;
using System.Text;

namespace WebBanSach.Helpers
{
    public static class PasswordHelper
    {
        private const int SaltSize = 16; // 128 bit 
        private const int KeySize = 32; // 256 bit
        private const int Iterations = 10000;

        /// <summary>
        /// Creates a salted PBKDF2 hash of the password
        /// </summary>
        /// <param name="password">The password to hash</param>
        /// <returns>The hashed password with salt</returns>
        public static string HashPassword(string password)
        {
            using (var algorithm = new Rfc2898DeriveBytes(
                password,
                SaltSize,
                Iterations,
                HashAlgorithmName.SHA256))
            {
                var key = Convert.ToBase64String(algorithm.GetBytes(KeySize));
                var salt = Convert.ToBase64String(algorithm.Salt);

                return $"{Iterations}.{salt}.{key}";
            }
        }

        /// <summary>
        /// Validates a password using a hash
        /// </summary>
        /// <param name="hash">The hash to validate against</param>
        /// <param name="password">The password to validate</param>
        /// <returns>True if the password matches the hash</returns>
        public static bool CheckPassword(string hash, string password)
        {
            try
            {
                // Split the hash to get the iterations, salt, and key
                var parts = hash.Split(new[] { '.' }, 3);

                if (parts.Length != 3)
                {
                    // For backward compatibility with plain text passwords
                    return hash == password;
                }

                var iterations = Convert.ToInt32(parts[0]);
                var salt = Convert.FromBase64String(parts[1]);
                var key = Convert.FromBase64String(parts[2]);

                using (var algorithm = new Rfc2898DeriveBytes(
                    password,
                    salt,
                    iterations,
                    HashAlgorithmName.SHA256))
                {
                    var keyToCheck = algorithm.GetBytes(KeySize);
                    var verified = keyToCheck.Length == key.Length;

                    for (int i = 0; i < keyToCheck.Length && i < key.Length; i++)
                    {
                        verified &= keyToCheck[i] == key[i];
                    }

                    return verified;
                }
            }
            catch
            {
                // For backward compatibility with plain text passwords
                return hash == password;
            }
        }

        /// <summary>
        /// Generates a random password
        /// </summary>
        /// <param name="length">The length of the password</param>
        /// <returns>A random password</returns>
        public static string GenerateRandomPassword(int length = 8)
        {
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*";
            var random = new Random();
            var password = new StringBuilder(length);

            for (int i = 0; i < length; i++)
            {
                password.Append(chars[random.Next(chars.Length)]);
            }

            return password.ToString();
        }

        /// <summary>
        /// Checks if a password meets the strength requirements
        /// </summary>
        /// <param name="password">The password to check</param>
        /// <returns>Password strength score (0-100)</returns>
        public static int GetPasswordStrength(string password)
        {
            if (string.IsNullOrEmpty(password))
                return 0;

            int strength = 0;

            // Length check
            if (password.Length >= 6) strength += 25;
            if (password.Length >= 10) strength += 25;

            // Contains lowercase
            if (password.Contains("a") || password.Contains("b") || password.Contains("c") || 
                password.Contains("d") || password.Contains("e") || password.Contains("f") ||
                password.Contains("g") || password.Contains("h") || password.Contains("i") ||
                password.Contains("j") || password.Contains("k") || password.Contains("l") ||
                password.Contains("m") || password.Contains("n") || password.Contains("o") ||
                password.Contains("p") || password.Contains("q") || password.Contains("r") ||
                password.Contains("s") || password.Contains("t") || password.Contains("u") ||
                password.Contains("v") || password.Contains("w") || password.Contains("x") ||
                password.Contains("y") || password.Contains("z"))
                strength += 12;

            // Contains uppercase
            if (password.Contains("A") || password.Contains("B") || password.Contains("C") || 
                password.Contains("D") || password.Contains("E") || password.Contains("F") ||
                password.Contains("G") || password.Contains("H") || password.Contains("I") ||
                password.Contains("J") || password.Contains("K") || password.Contains("L") ||
                password.Contains("M") || password.Contains("N") || password.Contains("O") ||
                password.Contains("P") || password.Contains("Q") || password.Contains("R") ||
                password.Contains("S") || password.Contains("T") || password.Contains("U") ||
                password.Contains("V") || password.Contains("W") || password.Contains("X") ||
                password.Contains("Y") || password.Contains("Z"))
                strength += 12;

            // Contains numbers
            if (password.Contains("0") || password.Contains("1") || password.Contains("2") || 
                password.Contains("3") || password.Contains("4") || password.Contains("5") ||
                password.Contains("6") || password.Contains("7") || password.Contains("8") ||
                password.Contains("9"))
                strength += 13;

            // Contains special characters
            if (password.Contains("!") || password.Contains("@") || password.Contains("#") || 
                password.Contains("$") || password.Contains("%") || password.Contains("^") ||
                password.Contains("&") || password.Contains("*"))
                strength += 13;

            return Math.Min(strength, 100);
        }
    }
}
