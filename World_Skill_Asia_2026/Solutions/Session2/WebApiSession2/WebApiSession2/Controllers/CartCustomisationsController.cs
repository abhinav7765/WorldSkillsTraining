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
    public class CartCustomisationsController : ControllerBase
    {
        private readonly AppDBContext _context;

        public CartCustomisationsController(AppDBContext context)
        {
            _context = context;
        }

        // GET: api/CartCustomisations
        [HttpGet]
        public async Task<ActionResult<IEnumerable<CartCustomisation>>> GetCartCustomisations()
        {
            return await _context.CartCustomisations.ToListAsync();
        }

        // GET: api/CartCustomisations/5
        [HttpGet("{id}")]
        public async Task<ActionResult<CartCustomisation>> GetCartCustomisation(int id)
        {
            var cartCustomisation = await _context.CartCustomisations.FindAsync(id);

            if (cartCustomisation == null)
            {
                return NotFound();
            }

            return cartCustomisation;
        }

        // PUT: api/CartCustomisations/5
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPut("{id}")]
        public async Task<IActionResult> PutCartCustomisation(int id, CartCustomisation cartCustomisation)
        {
            if (id != cartCustomisation.Id)
            {
                return BadRequest();
            }

            _context.Entry(cartCustomisation).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!CartCustomisationExists(id))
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

        // POST: api/CartCustomisations
        // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
        [HttpPost]
        public async Task<ActionResult<CartCustomisation>> PostCartCustomisation(CartCustomisation cartCustomisation)
        {
            _context.CartCustomisations.Add(cartCustomisation);
            await _context.SaveChangesAsync();

            return CreatedAtAction("GetCartCustomisation", new { id = cartCustomisation.Id }, cartCustomisation);
        }

        // DELETE: api/CartCustomisations/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteCartCustomisation(int id)
        {
            var cartCustomisation = await _context.CartCustomisations.FindAsync(id);
            if (cartCustomisation == null)
            {
                return NotFound();
            }

            _context.CartCustomisations.Remove(cartCustomisation);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool CartCustomisationExists(int id)
        {
            return _context.CartCustomisations.Any(e => e.Id == id);
        }
    }
}
