import Knowledge.Basic
namespace Knowledge.Data.VongTuanHoanNuoc
open Knowledge

def facts : List Fact := [
  { id := "vong-tuan-hoan-nuoc-model-0", concept := "vong-tuan-hoan-nuoc", statement := ⟨"Quy mọi dòng nước về độ sâu tương đương trên cùng diện tích lưu vực trong cùng tháng. Trữ lượng tăng khi dòng vào vượt tổng dòng ra.", "Express all fluxes as equivalent depths over the same basin and month. Storage grows when inflow exceeds total outflow."⟩ },
  { id := "vong-tuan-hoan-nuoc-model-1", concept := "dai-duong", statement := ⟨"Trừ bốc thoát hơi và dòng chảy ra khỏi lượng mưa. Mô hình bỏ qua trao đổi nước ngầm qua ranh giới. Biến thiên âm nghĩa là nước dự trữ đang bị rút đi.", "Subtract evapotranspiration and outflow from precipitation. The model neglects groundwater exchange across the boundary. Negative change draws down stored water."⟩ }]

def lesson : Option Lesson := some {
  slug := "vong-tuan-hoan-nuoc"
  description := ⟨"Xét cân bằng nước lưu vực. Đại lượng ΔS (mm) biến đổi ra sao theo P (mm)?", "Explore catchment water balance. How does ΔS (mm) vary with P (mm)?"⟩
  lead := ⟨"Trên lưu vực hai kilômét vuông, mức tăng hai mươi lăm milimét tương ứng bao nhiêu nước?", "What volume does a 25 mm gain represent over two square kilometres?"⟩
  concepts := ["vong-tuan-hoan-nuoc", "dai-duong"]
  core := [
    ⟨"Quy mọi dòng nước về độ sâu tương đương trên cùng diện tích lưu vực trong cùng tháng. Trữ lượng tăng khi dòng vào vượt tổng dòng ra.", "Express all fluxes as equivalent depths over the same basin and month. Storage grows when inflow exceeds total outflow."⟩,
    ⟨"$\\Delta S=P-ET-Q$", "$\\Delta S=P-ET-Q$"⟩,
    ⟨"$ET=60\\,\\mathrm{mm},\\quad Q=35\\,\\mathrm{mm}$", "$ET=60\\,\\mathrm{mm},\\quad Q=35\\,\\mathrm{mm}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Bảo toàn khối lượng", "**Prerequisites** · Mass conservation"⟩, ⟨"Nước rời lưu vực qua cả dòng chảy lẫn bốc thoát hơi.", "Water leaves a basin through runoff and evapotranspiration."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$ET$ là tổng bốc hơi và thoát hơi. $Q$ là lớp dòng chảy ra.", "$ET$ denotes evapotranspiration depth. $Q$ denotes equivalent outflow depth."⟩,
      ⟨"$S_{\\rm end}=S_{\\rm start}+P-ET-Q$", "$S_{\\rm end}=S_{\\rm start}+P-ET-Q$"⟩,
      ⟨"Trừ bốc thoát hơi và dòng chảy ra khỏi lượng mưa. Mô hình bỏ qua trao đổi nước ngầm qua ranh giới. Biến thiên âm nghĩa là nước dự trữ đang bị rút đi.", "Subtract evapotranspiration and outflow from precipitation. The model neglects groundwater exchange across the boundary. Negative change draws down stored water."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$P=120\\,\\mathrm{mm}$", "$P=120\\,\\mathrm{mm}$"⟩,
      ⟨"$\\Delta S=(120-60-35)\\,\\mathrm{mm}=25\\,\\mathrm{mm}$", "$\\Delta S=(120-60-35)\\,\\mathrm{mm}=25\\,\\mathrm{mm}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Mưa 10 mm trên mái nhà 50 mét vuông cho tối đa 500 lít nước. Lượng vào bồn thấp hơn vì một phần bám mái, rò rỉ hoặc tràn máng.", "Ten millimetres of rain on a 50 square metre roof supplies at most 500 litres. Wetting, leaks and gutter overflow reduce the amount reaching a tank."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát thay đổi cân bằng nước năm ở lưu vực có bốc thoát hơi phụ thuộc nước ngầm.", "Studies annual water balance shifts in catchments with groundwater-dependent evapotranspiration."⟩] }]
  confusions := [⟨"Lượng mưa và lưu lượng ở cửa ra phải quy về cùng diện tích và khoảng thời gian.", "Convert outlet discharge and rainfall to the same area and time interval."⟩]
  selfCheck := [
    { q := ⟨"Trên lưu vực hai kilômét vuông, mức tăng hai mươi lăm milimét tương ứng bao nhiêu nước?", "What volume does a 25 mm gain represent over two square kilometres?"⟩, a := ⟨"$\\Delta V=0.025(2\\times10^6)\\,\\mathrm{m^3}=50000\\,\\mathrm{m^3}$", "$\\Delta V=0.025(2\\times10^6)\\,\\mathrm{m^3}=50000\\,\\mathrm{m^3}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$P=ET+Q=(60+35)\\,\\mathrm{mm}$", "$P=ET+Q=(60+35)\\,\\mathrm{mm}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị ΔS (mm) theo P (mm) trên miền từ 0 tới 200.", "Graph of ΔS (mm) against P (mm) over the interval from 0 to 200."⟩
    altLong := ⟨"Quy mọi dòng nước về độ sâu tương đương trên cùng diện tích lưu vực trong cùng tháng. Trữ lượng tăng khi dòng vào vượt tổng dòng ra.", "Express all fluxes as equivalent depths over the same basin and month. Storage grows when inflow exceeds total outflow."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $P=120\\,\\mathrm{mm}$.", "Vary the input and check your prediction at $P=120\\,\\mathrm{mm}$."⟩
    labels := [⟨"first", ⟨"P (mm)", "P (mm)"⟩⟩, ⟨"result", ⟨"ΔS (mm)", "ΔS (mm)"⟩⟩]
  }
}
end Knowledge.Data.VongTuanHoanNuoc
