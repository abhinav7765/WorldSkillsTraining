using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using WebApiSession2.Models;

namespace WebApiSession2.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrderCustomisationsController : ControllerBase
    {
        private readonly AppDBContext _context;

        public OrderCustomisationsController(AppDBContext context)
        {
            _context = context;
        }

        // GET: api/OrderCustomisations
        [HttpGet]
        public async Task<ActionResult<IEnumerable<OrderCustomisation>>> GetOrderCustomisations()
        {
            return await _context.OrderCustomisations.ToListAsync();
        }

        // GET: api/OrderCustomisations/5
        [HttpGet("{id}")]
        public async Task<ActionResult<OrderCustomisation>> GetOrderCustomisation(int id)
        {
            var orderCustomisation = await _context.OrderCustomisations.FindAsync(id);

            if (orderCustomisation == null)
            {
                return NotFound();
            }

            return orderCustomisation;
        }

        // PUT: api/OrderCustomisations/5
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPut("{id}")]
        public async Task<IActionResult> PutOrderCustomisation(int id, OrderCustomisation orderCustomisation)
        {
            if (id != orderCustomisation.OrderCustomisationId)
            {
                return BadRequest();
            }

            _context.Entry(orderCustomisation).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!OrderCustomisationExists(id))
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

        // POST: api/OrderCustomisations
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPost]
        public async Task<ActionResult<OrderCustomisation>> PostOrderCustomisation(OrderCustomisation orderCustomisation)
        {
            _context.OrderCustomisations.Add(orderCustomisation);
            await _context.SaveChangesAsync();

            return CreatedAtAction("GetOrderCustomisation", new { id = orderCustomisation.OrderCustomisationId }, orderCustomisation);
        }

        // DELETE: api/OrderCustomisations/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteOrderCustomisation(int id)
        {
            var orderCustomisation = await _context.OrderCustomisations.FindAsync(id);
            if (orderCustomisation == null)
            {
                return NotFound();
            }

            _context.OrderCustomisations.Remove(orderCustomisation);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool OrderCustomisationExists(int id)
        {
            return _context.OrderCustomisations.Any(e => e.OrderCustomisationId == id);
        }
    }
}
