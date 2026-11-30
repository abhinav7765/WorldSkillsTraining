using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Reflection;
using System.Text;
using System.Timers;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace OrderInvenory
{
    internal class Order
    {
     public int OrderId { get; set; } 
       public string OrderNumber { get; set; } 
        public DateTime OrderDateTime { get; set; } 
       public decimal TotalAmount { get; set; }
        public string Status { get; set; }
        public string PaymentMethod { get; set; }
        public string StoreName { get; set; }
        public decimal DiscountAmount { get; set; }
        public List<OrderItem> Items { get; set; }
//  IsTotalAmountValid: Determines whether the total amount of the order is correct.

        public bool IsTotalAmountValid()
        {
            decimal x = 0;
            foreach (var item in Items)
            {
                x += item.Quantity * item.Price;
            }
            return x == TotalAmount;
        }

//▪ IsOrderNumberPrefixValid: Determines whether the first two characters of the order
//number are correct.
public bool IsOrderNumberPrefixValid()
        {
            string prefix = OrderNumber.Substring(0, 2);
            if(StoreName  == "online store")
            {
                return prefix == "OC";
            }
            else
            {
                return prefix == "SC";
            }
        }

//▪ IsOrderNumberDateValid: Determines whether the date portion of the order number is
//correct.

        public bool IsOrderNumberDateValid()
        {
            var date = OrderNumber.Substring(2, 12);
            var yyyy = OrderDateTime.Year.ToString();
            var MM = OrderDateTime.Month.ToString();
            var dd = OrderDateTime.Date.ToString();
            var hh = OrderDateTime.Hour.ToString();
            var mm = OrderDateTime.Minute.ToString();
            var str = yyyy + MM + dd + hh + mm;
            return date == str;
        }

//▪ IsOrderNumberSuffixValid: Determines whether the random characters in the order number
//are correct.

        public bool IsOrderNumberSuffixValid()
        {
            var suffix = OrderNumber.Substring(15, 5);
            foreach (var item in suffix)
            {
                if(item )
            }
        }

        //▪ IsPaymentMethodValid: For online orders, accepts Credit Card or Mobile Pay; for in-store
        //transactions, accepts Credit Card, Mobile Pay, or Cash.

        //▪ IsItemsValid: Determines whether the order contains any items.

        //▪ IsOrderDateTimeValid: If the order is associated with a member, verifies that the creation
        //time is earlier than the member’s join time.

    }
}
