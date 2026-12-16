import Knowledge.Basic
namespace Knowledge.Data
open Knowledge

/-- First 18 elements. column: group A 1-2 -> same, 3-8 -> +10 (real table layout). -/
def elements : List Element := [
  ⟨1, "H", ⟨"Hiđro", "Hydrogen"⟩, 1, [1], 1, 1, 1, .hydro⟩,
  ⟨2, "He", ⟨"Heli", "Helium"⟩, 4, [2], 8, 1, 18, .khiHiem⟩,
  ⟨3, "Li", ⟨"Liti", "Lithium"⟩, 7, [2, 1], 1, 2, 1, .kiemKim⟩,
  ⟨4, "Be", ⟨"Beri", "Beryllium"⟩, 9, [2, 2], 2, 2, 2, .kiemTho⟩,
  ⟨5, "B", ⟨"Bo", "Boron"⟩, 11, [2, 3], 3, 2, 13, .aKim⟩,
  ⟨6, "C", ⟨"Cacbon", "Carbon"⟩, 12, [2, 4], 4, 2, 14, .phiKim⟩,
  ⟨7, "N", ⟨"Nitơ", "Nitrogen"⟩, 14, [2, 5], 5, 2, 15, .phiKim⟩,
  ⟨8, "O", ⟨"Oxi", "Oxygen"⟩, 16, [2, 6], 6, 2, 16, .phiKim⟩,
  ⟨9, "F", ⟨"Flo", "Fluorine"⟩, 19, [2, 7], 7, 2, 17, .halogen⟩,
  ⟨10, "Ne", ⟨"Neon", "Neon"⟩, 20, [2, 8], 8, 2, 18, .khiHiem⟩,
  ⟨11, "Na", ⟨"Natri", "Sodium"⟩, 23, [2, 8, 1], 1, 3, 1, .kiemKim⟩,
  ⟨12, "Mg", ⟨"Magie", "Magnesium"⟩, 24, [2, 8, 2], 2, 3, 2, .kiemTho⟩,
  ⟨13, "Al", ⟨"Nhôm", "Aluminium"⟩, 27, [2, 8, 3], 3, 3, 13, .kimLoai⟩,
  ⟨14, "Si", ⟨"Silic", "Silicon"⟩, 28, [2, 8, 4], 4, 3, 14, .aKim⟩,
  ⟨15, "P", ⟨"Photpho", "Phosphorus"⟩, 31, [2, 8, 5], 5, 3, 15, .phiKim⟩,
  ⟨16, "S", ⟨"Lưu huỳnh", "Sulfur"⟩, 32, [2, 8, 6], 6, 3, 16, .phiKim⟩,
  ⟨17, "Cl", ⟨"Clo", "Chlorine"⟩, 35, [2, 8, 7], 7, 3, 17, .halogen⟩,
  ⟨18, "Ar", ⟨"Agon", "Argon"⟩, 40, [2, 8, 8], 8, 3, 18, .khiHiem⟩
]

/-- Dãy hoạt động hóa học của kim loại (SGK Hóa học 9). Fields after `word`:
    isMetal, reactsColdWater, displacesH, testable (used in the reaction lab scene). -/
def activitySeries : List SeriesEntry := [
  ⟨"K", ⟨"Kali", "Potassium"⟩, "Khi", true, true, true, false⟩,
  ⟨"Na", ⟨"Natri", "Sodium"⟩, "Nào", true, true, true, false⟩,
  ⟨"Mg", ⟨"Magie", "Magnesium"⟩, "May", true, false, true, true⟩,
  ⟨"Al", ⟨"Nhôm", "Aluminium"⟩, "Áo", true, false, true, false⟩,
  ⟨"Zn", ⟨"Kẽm", "Zinc"⟩, "Giáp", true, false, true, true⟩,
  ⟨"Fe", ⟨"Sắt", "Iron"⟩, "Sắt", true, false, true, true⟩,
  ⟨"Pb", ⟨"Chì", "Lead"⟩, "Phải", true, false, true, false⟩,
  ⟨"H", ⟨"Hiđro", "Hydrogen"⟩, "Hỏi", false, false, false, false⟩,
  ⟨"Cu", ⟨"Đồng", "Copper"⟩, "Cửa", true, false, false, true⟩,
  ⟨"Ag", ⟨"Bạc", "Silver"⟩, "Á", true, false, false, true⟩,
  ⟨"Au", ⟨"Vàng", "Gold"⟩, "Âu", true, false, false, true⟩
]

def mnemonicPhrase : String := "Khi Nào May Áo Giáp Sắt Phải Hỏi Cửa Á Âu"

/-- Câu nhớ of the series, generated so it can never disagree with the series. Vietnamese only. -/
def activityMnemonic : Mnemonic := ⟨mnemonicPhrase, activitySeries.map fun e => (e.word, e.symbol)⟩

/-- Điện trở suất ở 20 °C, ascending (best conductor first). Unit Ω·m. -/
def resistivity : List Material := [
  ⟨"ag", "Ag", ⟨"Bạc", "Silver"⟩, ⟨159, -10, "Ω·m"⟩⟩,
  ⟨"cu", "Cu", ⟨"Đồng", "Copper"⟩, ⟨168, -10, "Ω·m"⟩⟩,
  ⟨"au", "Au", ⟨"Vàng", "Gold"⟩, ⟨244, -10, "Ω·m"⟩⟩,
  ⟨"al", "Al", ⟨"Nhôm", "Aluminium"⟩, ⟨265, -10, "Ω·m"⟩⟩,
  ⟨"fe", "Fe", ⟨"Sắt", "Iron"⟩, ⟨97, -9, "Ω·m"⟩⟩
]

/-- Chiết suất, ascending. -/
def media : List Medium := [
  ⟨"khong-khi", ⟨"Không khí", "Air"⟩, ⟨10003, -4, ""⟩⟩,
  ⟨"nuoc", ⟨"Nước", "Water"⟩, ⟨133, -2, ""⟩⟩,
  ⟨"thuy-tinh", ⟨"Thủy tinh", "Glass"⟩, ⟨15, -1, ""⟩⟩,
  ⟨"kim-cuong", ⟨"Kim cương", "Diamond"⟩, ⟨242, -2, ""⟩⟩
]

def solutions : List Solution := [
  ⟨"hcl", ⟨"Axit HCl loãng", "Dilute HCl (acid)"⟩, "H"⟩,
  ⟨"feso4", Text.both "FeSO₄", "Fe"⟩,
  ⟨"cuso4", Text.both "CuSO₄", "Cu"⟩,
  ⟨"agno3", Text.both "AgNO₃", "Ag"⟩
]

def reactions : List Reaction := [
  ⟨"Mg", "hcl", "Mg + 2HCl → MgCl₂ + H₂↑"⟩,
  ⟨"Zn", "hcl", "Zn + 2HCl → ZnCl₂ + H₂↑"⟩,
  ⟨"Fe", "hcl", "Fe + 2HCl → FeCl₂ + H₂↑"⟩,
  ⟨"Mg", "feso4", "Mg + FeSO₄ → MgSO₄ + Fe↓"⟩,
  ⟨"Zn", "feso4", "Zn + FeSO₄ → ZnSO₄ + Fe↓"⟩,
  ⟨"Mg", "cuso4", "Mg + CuSO₄ → MgSO₄ + Cu↓"⟩,
  ⟨"Zn", "cuso4", "Zn + CuSO₄ → ZnSO₄ + Cu↓"⟩,
  ⟨"Fe", "cuso4", "Fe + CuSO₄ → FeSO₄ + Cu↓"⟩,
  ⟨"Mg", "agno3", "Mg + 2AgNO₃ → Mg(NO₃)₂ + 2Ag↓"⟩,
  ⟨"Zn", "agno3", "Zn + 2AgNO₃ → Zn(NO₃)₂ + 2Ag↓"⟩,
  ⟨"Fe", "agno3", "Fe + 2AgNO₃ → Fe(NO₃)₂ + 2Ag↓"⟩,
  ⟨"Cu", "agno3", "Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag↓"⟩
]

/-- The standard genetic code (RNA). Row order: first base U C A G, then second, then third. -/
def codons : List Codon := [
  ⟨"UUU", "Phe", ⟨"Phêninalanin", "Phenylalanine"⟩, .coding⟩,
  ⟨"UUC", "Phe", ⟨"Phêninalanin", "Phenylalanine"⟩, .coding⟩,
  ⟨"UUA", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"UUG", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"UCU", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"UCC", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"UCA", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"UCG", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"UAU", "Tyr", ⟨"Tirôzin", "Tyrosine"⟩, .coding⟩,
  ⟨"UAC", "Tyr", ⟨"Tirôzin", "Tyrosine"⟩, .coding⟩,
  ⟨"UAA", "Stop", ⟨"Kết thúc", "Stop"⟩, .stop⟩,
  ⟨"UAG", "Stop", ⟨"Kết thúc", "Stop"⟩, .stop⟩,
  ⟨"UGU", "Cys", ⟨"Xistêin", "Cysteine"⟩, .coding⟩,
  ⟨"UGC", "Cys", ⟨"Xistêin", "Cysteine"⟩, .coding⟩,
  ⟨"UGA", "Stop", ⟨"Kết thúc", "Stop"⟩, .stop⟩,
  ⟨"UGG", "Trp", ⟨"Triptôphan", "Tryptophan"⟩, .coding⟩,
  ⟨"CUU", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"CUC", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"CUA", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"CUG", "Leu", ⟨"Lơxin", "Leucine"⟩, .coding⟩,
  ⟨"CCU", "Pro", ⟨"Prôlin", "Proline"⟩, .coding⟩,
  ⟨"CCC", "Pro", ⟨"Prôlin", "Proline"⟩, .coding⟩,
  ⟨"CCA", "Pro", ⟨"Prôlin", "Proline"⟩, .coding⟩,
  ⟨"CCG", "Pro", ⟨"Prôlin", "Proline"⟩, .coding⟩,
  ⟨"CAU", "His", ⟨"Hixtiđin", "Histidine"⟩, .coding⟩,
  ⟨"CAC", "His", ⟨"Hixtiđin", "Histidine"⟩, .coding⟩,
  ⟨"CAA", "Gln", ⟨"Glutamin", "Glutamine"⟩, .coding⟩,
  ⟨"CAG", "Gln", ⟨"Glutamin", "Glutamine"⟩, .coding⟩,
  ⟨"CGU", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"CGC", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"CGA", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"CGG", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"AUU", "Ile", ⟨"Izôlơxin", "Isoleucine"⟩, .coding⟩,
  ⟨"AUC", "Ile", ⟨"Izôlơxin", "Isoleucine"⟩, .coding⟩,
  ⟨"AUA", "Ile", ⟨"Izôlơxin", "Isoleucine"⟩, .coding⟩,
  ⟨"AUG", "Met", ⟨"Mêtiônin", "Methionine"⟩, .start⟩,
  ⟨"ACU", "Thr", ⟨"Trêônin", "Threonine"⟩, .coding⟩,
  ⟨"ACC", "Thr", ⟨"Trêônin", "Threonine"⟩, .coding⟩,
  ⟨"ACA", "Thr", ⟨"Trêônin", "Threonine"⟩, .coding⟩,
  ⟨"ACG", "Thr", ⟨"Trêônin", "Threonine"⟩, .coding⟩,
  ⟨"AAU", "Asn", ⟨"Asparagin", "Asparagine"⟩, .coding⟩,
  ⟨"AAC", "Asn", ⟨"Asparagin", "Asparagine"⟩, .coding⟩,
  ⟨"AAA", "Lys", ⟨"Lizin", "Lysine"⟩, .coding⟩,
  ⟨"AAG", "Lys", ⟨"Lizin", "Lysine"⟩, .coding⟩,
  ⟨"AGU", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"AGC", "Ser", ⟨"Xêrin", "Serine"⟩, .coding⟩,
  ⟨"AGA", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"AGG", "Arg", ⟨"Acginin", "Arginine"⟩, .coding⟩,
  ⟨"GUU", "Val", ⟨"Valin", "Valine"⟩, .coding⟩,
  ⟨"GUC", "Val", ⟨"Valin", "Valine"⟩, .coding⟩,
  ⟨"GUA", "Val", ⟨"Valin", "Valine"⟩, .coding⟩,
  ⟨"GUG", "Val", ⟨"Valin", "Valine"⟩, .coding⟩,
  ⟨"GCU", "Ala", ⟨"Alanin", "Alanine"⟩, .coding⟩,
  ⟨"GCC", "Ala", ⟨"Alanin", "Alanine"⟩, .coding⟩,
  ⟨"GCA", "Ala", ⟨"Alanin", "Alanine"⟩, .coding⟩,
  ⟨"GCG", "Ala", ⟨"Alanin", "Alanine"⟩, .coding⟩,
  ⟨"GAU", "Asp", ⟨"Axit aspartic", "Aspartic acid"⟩, .coding⟩,
  ⟨"GAC", "Asp", ⟨"Axit aspartic", "Aspartic acid"⟩, .coding⟩,
  ⟨"GAA", "Glu", ⟨"Axit glutamic", "Glutamic acid"⟩, .coding⟩,
  ⟨"GAG", "Glu", ⟨"Axit glutamic", "Glutamic acid"⟩, .coding⟩,
  ⟨"GGU", "Gly", ⟨"Glixin", "Glycine"⟩, .coding⟩,
  ⟨"GGC", "Gly", ⟨"Glixin", "Glycine"⟩, .coding⟩,
  ⟨"GGA", "Gly", ⟨"Glixin", "Glycine"⟩, .coding⟩,
  ⟨"GGG", "Gly", ⟨"Glixin", "Glycine"⟩, .coding⟩
]

/-- Half-lives of five isotopes (chu kì bán rã). -/
def isotopes : List Isotope := [
  ⟨"c14", "C-14", ⟨"Cacbon-14", "Carbon-14"⟩, 6, 14, ⟨5730, 0, "y"⟩, "β⁻"⟩,
  ⟨"i131", "I-131", ⟨"Iot-131", "Iodine-131"⟩, 53, 131, ⟨802, -2, "d"⟩, "β⁻, γ"⟩,
  ⟨"co60", "Co-60", ⟨"Coban-60", "Cobalt-60"⟩, 27, 60, ⟨527, -2, "y"⟩, "β⁻, γ"⟩,
  ⟨"po210", "Po-210", ⟨"Poloni-210", "Polonium-210"⟩, 84, 210, ⟨138, 0, "d"⟩, "α"⟩,
  ⟨"u238", "U-238", ⟨"Urani-238", "Uranium-238"⟩, 92, 238, ⟨447, 7, "y"⟩, "α"⟩
]

/-- Nhiệt dung riêng, descending. Unit J/(kg·K). -/
def specificHeats : List SpecificHeat := [
  ⟨"nuoc", ⟨"Nước", "Water"⟩, ⟨42, 2, "J/(kg·K)"⟩⟩,
  ⟨"ruou", ⟨"Rượu", "Alcohol"⟩, ⟨25, 2, "J/(kg·K)"⟩⟩,
  ⟨"nuoc-da", ⟨"Nước đá", "Ice"⟩, ⟨18, 2, "J/(kg·K)"⟩⟩,
  ⟨"nhom", ⟨"Nhôm", "Aluminium"⟩, ⟨88, 1, "J/(kg·K)"⟩⟩,
  ⟨"thep", ⟨"Thép", "Steel"⟩, ⟨46, 1, "J/(kg·K)"⟩⟩,
  ⟨"dong", ⟨"Đồng", "Copper"⟩, ⟨38, 1, "J/(kg·K)"⟩⟩,
  ⟨"chi", ⟨"Chì", "Lead"⟩, ⟨13, 1, "J/(kg·K)"⟩⟩
]

/-- Thế điện cực chuẩn, in the order of the activity series (names copied from it). -/
def potentials : List Potential :=
  let nm (s : String) : Text := ((activitySeries.find? (·.symbol == s)).map (·.name)).getD ⟨"", ""⟩
  [("K", "K⁺/K", -293, 39, 1), ("Na", "Na⁺/Na", -271, 23, 1), ("Mg", "Mg²⁺/Mg", -237, 24, 2), ("Al", "Al³⁺/Al", -166, 27, 3),
   ("Zn", "Zn²⁺/Zn", -76, 65, 2), ("Fe", "Fe²⁺/Fe", -44, 56, 2), ("Pb", "Pb²⁺/Pb", -13, 207, 2), ("H", "2H⁺/H₂", 0, 1, 1),
   ("Cu", "Cu²⁺/Cu", 34, 64, 2), ("Ag", "Ag⁺/Ag", 80, 108, 1), ("Au", "Au³⁺/Au", 150, 197, 3)].map fun (sym, couple, e, m, ch) =>
    { symbol := sym, name := nm sym, couple := couple, e0 := ⟨e, -2, "V"⟩, atomicMass := m, ionCharge := ch }

/-- Chemical equations, ASCII formulas, `(coefficient, formula)`. -/
def equations : List Equation := [
  ⟨"h2-o2", ⟨"Hiđro cháy trong oxi", "Hydrogen burning in oxygen"⟩, [(2, "H2"), (1, "O2")], [(2, "H2O")]⟩,
  ⟨"ch4-o2", ⟨"Metan cháy", "Methane burning"⟩, [(1, "CH4"), (2, "O2")], [(1, "CO2"), (2, "H2O")]⟩,
  ⟨"mg-o2", ⟨"Magie cháy", "Magnesium burning"⟩, [(2, "Mg"), (1, "O2")], [(2, "MgO")]⟩,
  ⟨"n2-h2", ⟨"Tổng hợp amoniac", "Making ammonia"⟩, [(1, "N2"), (3, "H2")], [(2, "NH3")]⟩,
  ⟨"al-o2", ⟨"Nhôm cháy", "Aluminium burning"⟩, [(4, "Al"), (3, "O2")], [(2, "Al2O3")]⟩,
  ⟨"p-o2", ⟨"Photpho cháy", "Phosphorus burning"⟩, [(4, "P"), (5, "O2")], [(2, "P2O5")]⟩,
  ⟨"c-o2", ⟨"Cacbon cháy", "Carbon burning"⟩, [(1, "C"), (1, "O2")], [(1, "CO2")]⟩,
  ⟨"c2h4-o2", ⟨"Etilen cháy", "Ethylene burning"⟩, [(1, "C2H4"), (3, "O2")], [(2, "CO2"), (2, "H2O")]⟩,
  ⟨"c2h5oh-o2", ⟨"Etanol cháy", "Ethanol burning"⟩, [(1, "C2H5OH"), (3, "O2")], [(2, "CO2"), (3, "H2O")]⟩,
  ⟨"c8h18-o2", ⟨"Octan cháy", "Octane burning"⟩, [(2, "C8H18"), (25, "O2")], [(16, "CO2"), (18, "H2O")]⟩,
  ⟨"quang-hop", ⟨"Quang hợp", "Photosynthesis"⟩, [(6, "CO2"), (6, "H2O")], [(1, "C6H12O6"), (6, "O2")]⟩,
  ⟨"ho-hap", ⟨"Hô hấp tế bào", "Cellular respiration"⟩, [(1, "C6H12O6"), (6, "O2")], [(6, "CO2"), (6, "H2O")]⟩,
  ⟨"len-men", ⟨"Lên men etilic", "Ethanol fermentation"⟩, [(1, "C6H12O6")], [(2, "C2H5OH"), (2, "CO2")]⟩
]

/-- Named places (lat/lon in degrees, exp10 = -2; utcOffset in hours). -/
def places : List Place := [
  ⟨"ha-noi", ⟨"Hà Nội", "Hanoi"⟩, ⟨2103, -2, "°"⟩, ⟨10585, -2, "°"⟩, 7⟩,
  ⟨"hue", ⟨"Huế", "Hue"⟩, ⟨1646, -2, "°"⟩, ⟨10757, -2, "°"⟩, 7⟩,
  ⟨"da-nang", ⟨"Đà Nẵng", "Da Nang"⟩, ⟨1607, -2, "°"⟩, ⟨10822, -2, "°"⟩, 7⟩,
  ⟨"ho-chi-minh", ⟨"TP. Hồ Chí Minh", "Ho Chi Minh City"⟩, ⟨1082, -2, "°"⟩, ⟨10663, -2, "°"⟩, 7⟩,
  ⟨"fansipan", ⟨"Đỉnh Phan Xi Păng", "Fansipan"⟩, ⟨2230, -2, "°"⟩, ⟨10375, -2, "°"⟩, 7⟩,
  ⟨"quito", ⟨"Quito", "Quito"⟩, ⟨-22, -2, "°"⟩, ⟨-7850, -2, "°"⟩, -5⟩,
  ⟨"singapore", ⟨"Xin-ga-po", "Singapore"⟩, ⟨135, -2, "°"⟩, ⟨10382, -2, "°"⟩, 8⟩,
  ⟨"london", ⟨"Luân Đôn", "London"⟩, ⟨5151, -2, "°"⟩, ⟨-13, -2, "°"⟩, 0⟩,
  ⟨"tokyo", ⟨"Tô-ki-ô", "Tokyo"⟩, ⟨3568, -2, "°"⟩, ⟨13969, -2, "°"⟩, 9⟩,
  ⟨"new-york", ⟨"Niu Ước", "New York"⟩, ⟨4071, -2, "°"⟩, ⟨-7401, -2, "°"⟩, -5⟩,
  ⟨"sydney", ⟨"Xít-ni", "Sydney"⟩, ⟨-3387, -2, "°"⟩, ⟨15121, -2, "°"⟩, 10⟩,
  ⟨"reykjavik", ⟨"Rây-ki-a-vích", "Reykjavik"⟩, ⟨6415, -2, "°"⟩, ⟨-2194, -2, "°"⟩, 0⟩,
  ⟨"mc-murdo", ⟨"Trạm McMurdo (Nam Cực)", "McMurdo Station (Antarctica)"⟩, ⟨-7785, -2, "°"⟩, ⟨16665, -2, "°"⟩, 12⟩,
  ⟨"cape-town", ⟨"Ke-p Tao-nơ", "Cape Town"⟩, ⟨-3392, -2, "°"⟩, ⟨1842, -2, "°"⟩, 2⟩
]

/-- The eight planets (NASA Planetary Fact Sheet): semi-major axis in AU, period in years. -/
def planets : List Planet := [
  ⟨"thuy-tinh", ⟨"Sao Thủy", "Mercury"⟩, ⟨387, -3, "AU"⟩, ⟨241, -3, "y"⟩⟩,
  ⟨"kim-tinh", ⟨"Sao Kim", "Venus"⟩, ⟨723, -3, "AU"⟩, ⟨615, -3, "y"⟩⟩,
  ⟨"trai-dat", ⟨"Trái Đất", "Earth"⟩, ⟨1000, -3, "AU"⟩, ⟨1000, -3, "y"⟩⟩,
  ⟨"hoa-tinh", ⟨"Sao Hỏa", "Mars"⟩, ⟨1524, -3, "AU"⟩, ⟨1881, -3, "y"⟩⟩,
  ⟨"moc-tinh", ⟨"Sao Mộc", "Jupiter"⟩, ⟨5203, -3, "AU"⟩, ⟨11860, -3, "y"⟩⟩,
  ⟨"tho-tinh", ⟨"Sao Thổ", "Saturn"⟩, ⟨9537, -3, "AU"⟩, ⟨29460, -3, "y"⟩⟩,
  ⟨"thien-vuong-tinh", ⟨"Sao Thiên Vương", "Uranus"⟩, ⟨19190, -3, "AU"⟩, ⟨84010, -3, "y"⟩⟩,
  ⟨"hai-vuong-tinh", ⟨"Sao Hải Vương", "Neptune"⟩, ⟨30070, -3, "AU"⟩, ⟨164800, -3, "y"⟩⟩
]

/-- Facts generated from datasets so numbers live in exactly one place. -/
def datasetFacts : List Fact :=
  resistivity.map (fun m => {
    id := s!"rho-{m.key}", concept := "kim-loai-dan-dien",
    statement := ⟨s!"Điện trở suất của {m.name.vi.toLower} ở 20 °C", s!"Resistivity of {m.name.en.toLower} at 20 °C"⟩,
    quantity := some m.resistivity, sources := [{ subject := .ly, lop := 9 }] }) ++
  media.map (fun m => {
    id := s!"n-{m.key}", concept := "khuc-xa",
    statement := ⟨s!"Chiết suất của {m.name.vi.toLower}", s!"Refractive index of {m.name.en.toLower}"⟩,
    quantity := some m.n, sources := [{ subject := .ly, lop := 9 }] }) ++
  specificHeats.map (fun m => {
    id := s!"c-{m.key}", concept := "nhiet-luong",
    statement := ⟨s!"Nhiệt dung riêng của {m.name.vi.toLower}", s!"Specific heat capacity of {m.name.en.toLower}"⟩,
    quantity := some m.c, sources := [{ subject := .ly, lop := 8 }] }) ++
  potentials.map (fun m => {
    id := s!"e0-{m.symbol.toLower}", concept := "pin-dien-hoa",
    statement := ⟨s!"Thế điện cực chuẩn của cặp {m.couple}", s!"Standard electrode potential of the {m.couple} couple"⟩,
    quantity := some m.e0, sources := [{ subject := .hoa, lop := 12 }] }) ++
  isotopes.map fun m => {
    id := s!"t12-{m.key}", concept := "phong-xa",
    statement := ⟨s!"Chu kì bán rã của {m.name.vi}", s!"Half-life of {m.name.en}"⟩,
    quantity := some m.halfLife, sources := [{ subject := .ly, lop := 12 }] }

end Knowledge.Data
