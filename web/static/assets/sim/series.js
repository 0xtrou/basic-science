// Rules of the activity series (dãy hoạt động). Pure module: no three, no DOM.
// series: the activitySeries dataset, strongest metal first.
// True when the metal stands before the ion's element in the series (the ion may be 'H').
export function reacts(series, metalSymbol, ionSymbol) {
  const m = series.findIndex((e) => e.symbol === metalSymbol);
  const i = series.findIndex((e) => e.symbol === ionSymbol);
  return m >= 0 && i >= 0 && m < i;
}
// The reaction equation for a metal in a solution, or null when the dataset has none.
export function reactionFor(reactions, metalSymbol, solutionKey) {
  return reactions.find((r) => r.metal === metalSymbol && r.solution === solutionKey)?.equation ?? null;
}
