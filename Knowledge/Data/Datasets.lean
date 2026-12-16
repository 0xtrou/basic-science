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

/-- Facts generated from datasets so numbers live in exactly one place. -/
def datasetFacts : List Fact :=
  resistivity.map (fun m => {
    id := s!"rho-{m.key}", concept := "kim-loai-dan-dien",
    statement := ⟨s!"Điện trở suất của {m.name.vi.toLower} ở 20 °C", s!"Resistivity of {m.name.en.toLower} at 20 °C"⟩,
    quantity := some m.resistivity, sources := [{ subject := .ly, lop := 9 }] }) ++
  media.map (fun m => {
    id := s!"n-{m.key}", concept := "khuc-xa",
    statement := ⟨s!"Chiết suất của {m.name.vi.toLower}", s!"Refractive index of {m.name.en.toLower}"⟩,
    quantity := some m.n, sources := [{ subject := .ly, lop := 9 }] })

end Knowledge.Data
