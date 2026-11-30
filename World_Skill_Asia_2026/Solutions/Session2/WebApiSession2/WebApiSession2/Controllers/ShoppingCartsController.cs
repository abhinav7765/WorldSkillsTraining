using Humanizer;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.CodeAnalysis;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using WebApiSession2.Models;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace WebApiSession2.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ShoppingCartsController : ControllerBase
    {
        private readonly AppDBContext _context;

        public ShoppingCartsController(AppDBContext context)
        {
            _context = context;
        }

        // GET: api/ShoppingCarts
        [HttpGet]
        public async Task<ActionResult<IEnumerable<ShoppingCart>>> GetShoppingCarts()
        {
            return await _context.ShoppingCarts.ToListAsync();
        }

        [HttpGet("/count/{userId}")]
        public async Task<int> CountByUser(Guid userId) {
            var count = _context.ShoppingCarts.Where(u => u.UserId == userId && (u.IsCheckedOutDone == false || u.IsCheckedOutDone == null)).Count();
            return count;
        }

        [HttpGet("orderHistory/{userId}")]
        public async Task<IActionResult> GetOrderHistory(Guid userId)
        {
            var history = await _context.Orders.Where(u => u.AccountId == userId).Select(u => new
            {
                u.OrderId,
                u.OrderNumber,
                u.Status,
                itemCount = u.ShoppingCarts.Count(),
                u.PaymentMethod,
                orderDate = DateOnly.FromDateTime(u.OrderDateTime.DateTime),
                u.OrderDateTime,
                u.TotalAmount
            }).OrderByDescending(i=> i.OrderDateTime).ToListAsync();
            return Ok(history);
        }
        // GET: api/ShoppingCarts/5
        [HttpGet("{userId}")]
        public async Task<IActionResult> GetShoppingCart(Guid userId)
        {
            var shoppingCart = await _context.ShoppingCarts.Include(u => u.Product).Include(u => u.CartCustomisations).ThenInclude(u => u.Customisation).Where(u => u.UserId == userId && ( u.IsCheckedOutDone == false || u.IsCheckedOutDone == null)).Select(u => new
            {
                u.Id,
                u.UserId,
                u.Quantity,
                u.Price,
                u.Product,
                u.ProductId,
                CartCustomisations = u.CartCustomisations.Select(i => new
                {
                    i.Id,
                    i.CartId,
                    i.Quantity,
                    i.Price,
                    i.Customisation
                })


            }).ToListAsync();

            if (shoppingCart == null)
            {
                return NotFound();
            }

            return Ok(shoppingCart);
        }
        [HttpGet("orderDetails/{orderId}")]
        public async Task<IActionResult> GetOrderDetails(  Guid orderId)
        {
            var details = await _context.Orders.Include(u => u.ShoppingCarts).ThenInclude(u => u.Product).Where(u => u.OrderId == orderId).Select(u => new
            {
                u.OrderId,
                u.OrderNumber,
                u.Status,
                itemCount = _context.ShoppingCarts.Where(i => i.OrderId == u.OrderId).Count(),
                u.PaymentMethod,
                orderDate = u.OrderDateTime,
                u.TotalAmount,
                products = u.ShoppingCarts.Select(i => new { i.Product, i.Price, i.Quantity })
            }).FirstOrDefaultAsync();
            if (details == null) return NotFound("No Products Found");
            return Ok(details);
        }
        [HttpPut("Checkout")]
        public async Task<IActionResult> Checkout([FromBody] List<CheckOutReqDTO> items)
        {
            if (items == null || !items.Any())
                return BadRequest("Cart is empty");

            var cartIds = items.Select(x => x.id).ToList();

            var carts = await _context.ShoppingCarts
                .Where(x => cartIds.Contains(x.Id))
                .ToListAsync();

            if (carts.Count != items.Count)
                return NotFound("Some cart items not found");

            decimal total = 0;

            foreach (var cart in carts)
            {
                var req = items.First(x => x.id == cart.Id);

                cart.Quantity = req.quantity;

               
                cart.Price = cart.Price * req.quantity;

                total += (decimal)cart.Price;
            }

            var order = new Order
            {
                OrderId = Guid.NewGuid(),
                AccountId = carts.First().UserId,
                OrderDateTime = DateTime.UtcNow,
                OrderNumber = Guid.NewGuid().ToString("N")[..10].ToUpper(),
                TotalAmount = total,
                Status = 1,
                StoreId = Guid.Parse("2CD63ACA-28F4-52A5-D27D-0B2557B8ADF0"),
                PaymentMethod = "Mobile Pay"
            };

            _context.Orders.Add(order);

            await _context.SaveChangesAsync();

            foreach (var cart in carts)
            {
                cart.OrderId = order.OrderId;
                cart.IsCheckedOutDone = true;
            }

            await _context.SaveChangesAsync();

            return Ok("Cart Updated");
        } 
        [HttpPost("addToCart")]
        public async Task<IActionResult> AddToCart([FromBody] AddCartReq req)
        {
            var shoppingCart = req.cart;
            var customiasation = req.customisations;

            var cart = await _context.ShoppingCarts.Include(i => i.CartCustomisations)
                .Where(u => u.ProductId == shoppingCart.ProductId && u.UserId == shoppingCart.UserId
                && (u.IsCheckedOutDone == false || u.IsCheckedOutDone == null)).FirstOrDefaultAsync();

            if (cart == null)
            {


                List<CartCustomisation> c = new List<CartCustomisation>();
                foreach (var item in customiasation)
                {
                    c.Add(new CartCustomisation { CustomisationId = item.CustomisationId, Quantity = item.Quantity });
                }
                var s = new ShoppingCart
                {
                    ProductId = shoppingCart.ProductId,
                    UserId = shoppingCart.UserId,
                    Quantity = shoppingCart.Quantity,
                    CartCustomisations = c,
                    Price = shoppingCart.Price
                };
                _context.ShoppingCarts.Add(s);
                await _context.SaveChangesAsync();
                return Created("GetShoppingCart", new { id = s.Id });
            }
            else
            {
                foreach (var item in customiasation)
                {
                    bool exists = cart.CartCustomisations.Any(c =>
                        c.CustomisationId == item.CustomisationId);

                    if (!exists)
                    {
                        var cartCustom = new CartCustomisation
                        {
                            CartId = cart.Id,
                            CustomisationId = item.CustomisationId,
                            Quantity = item.Quantity,
                            Price = item.Price
                        };

                        _context.CartCustomisations.Add(cartCustom);
                    }
                }
                await _context.SaveChangesAsync();
                return Ok("Cart Updated");
            }
        }
        // PUT: api/ShoppingCarts/5
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPut("{id}")]
        public async Task<IActionResult> PutShoppingCart(int id, ShoppingCart shoppingCart)
        {
            if (id != shoppingCart.Id)
            {
                return BadRequest();
            }

            _context.Entry(shoppingCart).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!ShoppingCartExists(id))
                {
                    return NotFound();
                }
                else
                {
                    throw;
                }
            }

            return NoContent();
        }

        // POST: api/ShoppingCarts
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPost]
        public async Task<ActionResult<ShoppingCart>> PostShoppingCart(ShoppingCart shoppingCart)
        {
            _context.ShoppingCarts.Add(shoppingCart);
            await _context.SaveChangesAsync();

            return CreatedAtAction("GetShoppingCart", new { id = shoppingCart.Id }, shoppingCart);
        }

        // DELETE: api/ShoppingCarts/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteShoppingCart(int id)
        {
            var shoppingCart = await _context.ShoppingCarts.FindAsync(id);
            if (shoppingCart == null)
            {
                return NotFound();
            }
            var customisations = _context.CartCustomisations.Where(u => u.CartId == id);
            _context.CartCustomisations.RemoveRange(customisations);
            _context.ShoppingCarts.Remove(shoppingCart);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool ShoppingCartExists(int id)
        {
            return _context.ShoppingCarts.Any(e => e.Id == id);
        }
    }
}

public class AddCartReq {
        public List<CartCustomisation> customisations { get; set; }
        public ShoppingCart cart  { get; set; }
    }

public class CheckOutReqDTO
{
  
    public int id { get; set; }
    public int quantity { get; set; }
}