// Suggested reading for the model used in each lesson.
const books = {
  calculus: ['Calculus 1', 'calculus-volume-1'],
  algebra: ['College Algebra 2e', 'college-algebra-2e'],
  mechanics: ['University Physics 1', 'university-physics-volume-1'],
  fields: ['University Physics 2', 'university-physics-volume-2'],
  modern: ['University Physics 3', 'university-physics-volume-3'],
  chem: ['Chemistry 2e', 'chemistry-2e'],
  biology: ['Biology 2e', 'biology-2e'],
  astronomy: ['Astronomy 2e', 'astronomy-2e'],
};
const chapters = {
  'dao-ham': ['calculus','3-1-defining-the-derivative'],
  'tich-phan': ['calculus','5-1-approximating-areas'],
  'dai-so-tuyen-tinh': ['algebra','7-8-solving-systems-with-cramers-rule'],
  'chuyen-dong-va-luc': ['mechanics','9-2-impulse-and-collisions'],
  'nang-luong': ['mechanics','15-4-pendulums'],
  'dong-dien-va-dien-tro': ['fields','9-3-resistivity-and-resistance'],
  'anh-sang-khuc-xa': ['modern','1-4-total-internal-reflection'],
  'dien-tu': ['fields','13-1-faradays-law'],
  'chat-ban-dan-va-chip': ['modern','9-6-semiconductors-and-doping'],
  'nguyen-tu-electron': ['modern','8-1-the-hydrogen-atom'],
  'bang-tuan-hoan': ['chem','6-5-periodic-variations-in-element-properties'],
  'lien-ket-hoa-hoc': ['chem','8-4-molecular-orbital-theory'],
  'kim-loai-dan-dien-va-chat-tro': ['fields','9-3-resistivity-and-resistance'],
  'axit-bazo-muoi': ['chem','14-3-relative-strengths-of-acids-and-bases'],
  'day-hoat-dong-hoa-hoc': ['chem','17-4-potential-free-energy-and-equilibrium'],
  'te-bao': ['biology','5-2-passive-transport'],
  'adn-di-truyen': ['biology','19-1-population-evolution'],
  'he-mat-troi': ['astronomy','3-1-the-laws-of-planetary-motion'],
  'ban-do-va-toa-do': ['astronomy','4-1-earth-and-sky'],
  'trai-dat-tu-quay': ['astronomy','4-3-keeping-time'],
  'trai-dat-quay-mat-troi-mua': ['astronomy','4-2-the-seasons'],
  'khi-quyen': ['mechanics','14-1-fluids-density-and-pressure'],
  'khi-hau-va-dai-khi-hau': ['astronomy','4-2-the-seasons'],
  'dan-so-va-do-thi': ['biology','45-3-environmental-limits-to-population-growth'],
  'gio-mua': ['fields','1-4-heat-transfer-specific-heat-and-calorimetry'],
  'giao-thoa-anh-sang': ['modern','3-2-mathematics-of-interference'],
  'quang-dien-va-photon': ['modern','6-2-photoelectric-effect'],
  'nguyen-tu-bo-quang-pho': ['modern','6-4-bohrs-model-of-the-hydrogen-atom'],
  'luong-tinh-song-hat': ['modern','6-5-de-broglies-matter-waves'],
  'nguyen-ly-bat-dinh': ['modern','7-2-the-heisenberg-uncertainty-principle'],
  'hat-trong-hop': ['modern','7-4-the-quantum-particle-in-a-box'],
  'obitan-va-bang-tuan-hoan': ['modern','8-3-electron-spin'],
  'hieu-ung-duong-ham': ['modern','7-6-the-quantum-tunneling-of-particles-through-potential-barriers'],
  'dai-nang-luong-va-led': ['modern','9-7-semiconductor-devices'],
  'laze': ['modern','8-6-lasers'],
};
export const readings = {
  'bat-dinh-do': ['NIST Technical Note 1297 · Appendix A', 'https://physics.nist.gov/cuu/pdf/tn1297.pdf'],
  'kien-tao-mang': ['USGS · Understanding plate motions', 'https://pubs.usgs.gov/gip/dynamic/understanding.html'],
  'dong-dat-va-nui-lua': ['OpenStax Physics · 13.2', 'https://openstax.org/books/physics/pages/13-2-wave-properties-speed-amplitude-frequency-and-period'],
  'vong-tuan-hoan-nuoc': ['Geosciences LibreTexts · The Water Balance', 'https://geo.libretexts.org/%40api/deki/pages/40060/pdf/4.8%253A%2BThe%2BWater%2BBalance.pdf?stylesheet=default#page=1'],
  'thuy-trieu-va-dong-bien': ['NOAA · Tidal Datums and Their Applications', 'https://www.tidesandcurrents.noaa.gov/publications/tidal_datums_and_their_applications.pdf'],
  'dat-va-sinh-quyen': ['Soils Laboratory Manual · 3.3', 'https://geo.libretexts.org/Bookshelves/Soil_Science/Soils_Laboratory_Manual_%28Moorberg_and_Crouse%29/03%3A_Soil_Physics/03.3%3A_Soil_and_Water_Relationships'],
  'bien-doi-khi-hau': ['NASA · Climate and Earth’s Energy Budget', 'https://science.nasa.gov/earth/earth-observatory/climate-and-earths-energy-budget/'],
  'may-tinh-luong-tu': ['MIT · Quantum Computation, Lecture 2', 'https://ocw.mit.edu/courses/18-435j-quantum-computation-fall-2003/c1095b496b364b56aaa0cbb2d725234a_qc_lec02.pdf'],
};
for (const [slug, [book, chapter]] of Object.entries(chapters)) {
  const [title, id] = books[book];
  const section = chapter.split('-').slice(0, 2).join('.');
  readings[slug] = [title + ' · ' + section, 'https://openstax.org/books/' + id + '/pages/' + chapter];
}
