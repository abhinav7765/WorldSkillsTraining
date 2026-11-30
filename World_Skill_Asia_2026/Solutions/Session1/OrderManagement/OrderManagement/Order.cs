using System;
using System.Collections.Generic;

namespace OrderManagement;

public  class Order
{
public Guid    id { get; set; }  
   public string? name { get; set; }
   public DateTime date  {get; set;}
     public decimal tAmount  {get; set;}
     public int status  {get; set;}
    public List<OrderItem>? orderItem { get; set; }
}
public class OrderItem
{ 
    public string? productName { get; set; }
    public int quantity { get; set; }
    public decimal  price { get; set; }
}