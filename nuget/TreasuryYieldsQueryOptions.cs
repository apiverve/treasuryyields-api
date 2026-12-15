using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.TreasuryYields
{
    /// <summary>
    /// Query options for the Treasury Yields API
    /// </summary>
    public class TreasuryYieldsQueryOptions
    {
        /// <summary>
        /// Optional date. YYYY-MM (back to 1990-01) returns that month's closing curve; YYYY-MM-DD returns that trading day's curve, or the nearest trading day before it, with requestedDate echoing the ask. Omit for the latest daily curve.
        /// </summary>
        [JsonProperty("date")]
        public string Date { get; set; }

        /// <summary>
        /// Optional filter for a single point. Legacy security types: bills, notes, bonds, tips, frn. Or a maturity: 1mo, 3mo, 6mo, 1yr, 2yr, 3yr, 5yr, 7yr, 10yr, 20yr, 30yr (10Y, 10-year and 3M style spellings are accepted). tips and frn are paid-plan values; on the free plan they return a null rate with a note
        /// </summary>
        [JsonProperty("type")]
        public string Type { get; set; }
    }
}
