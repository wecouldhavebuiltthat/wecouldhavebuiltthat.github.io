// Display helpers. No data is invented here: values are shown as stored.

/** Prefix an internal path with the site base. `url('projects/x/')` -> `/we-couldve-built-that/projects/x/` */
export function url(path = ''): string {
  const base = import.meta.env.BASE_URL.replace(/\/+$/, '');
  return `${base}/${path.replace(/^\/+/, '')}`;
}

const UNITS: [number, string][] = [
  [1e9, 'B'],
  [1e6, 'M'],
  [1e3, 'K'],
];

/**
 * Whole dollars, compact when that loses nothing: 34000000 -> "$34M",
 * 2800000 -> "$2.8M". If the stored number needs more than 3 significant
 * digits (34250000), show it in full rather than round it.
 */
export function formatCost(dollars: number): string {
  for (const [size, letter] of UNITS) {
    if (dollars >= size) {
      const mantissa = parseFloat((dollars / size).toPrecision(3));
      if (mantissa < 1000 && Math.abs(mantissa * size - dollars) < 0.5) {
        return `$${mantissa}${letter}`;
      }
      break;
    }
  }
  return `$${dollars.toLocaleString('en-US', { maximumFractionDigits: 2 })}`;
}

const MONTHS = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

/** Show a YYYY / YYYY-MM / YYYY-MM-DD string at the precision it was given. */
export function formatDate(d: string): string {
  const [y, m, day] = d.split('-');
  if (!m) return y;
  const month = MONTHS[Number(m) - 1] ?? m;
  return day ? `${month} ${Number(day)}, ${y}` : `${month} ${y}`;
}
