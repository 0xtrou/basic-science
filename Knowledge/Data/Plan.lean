import Knowledge.Basic
namespace Knowledge.Data
open Knowledge

/-- The 14 lessons of release 1, fixed. Order = learning path = prev/next chain. -/
def plan : List PlanEntry := [
  ⟨1, "nguyen-tu-electron", ⟨"Nguyên tử và electron", "Atoms and electrons"⟩, .hoa, .s1, ⟨"Hạt nhân ở giữa, electron xếp thành lớp quanh nó.", "A nucleus in the middle, electrons arranged in shells around it."⟩⟩,
  ⟨2, "bang-tuan-hoan", ⟨"Bảng tuần hoàn các nguyên tố", "The periodic table"⟩, .hoa, .s1, ⟨"Chu kì là hàng ngang, nhóm là cột dọc; cùng nhóm thì tính chất giống nhau.", "Periods are rows, groups are columns; elements in a group behave alike."⟩⟩,
  ⟨3, "lien-ket-hoa-hoc", ⟨"Liên kết hóa học", "Chemical bonds"⟩, .hoa, .s1, ⟨"Nguyên tử cho nhận hoặc dùng chung electron để bền hơn.", "Atoms give, take or share electrons to become stable."⟩⟩,
  ⟨4, "kim-loai-dan-dien-va-chat-tro", ⟨"Kim loại dẫn điện & chất trơ", "Conductive metals & inert substances"⟩, .hoa, .s1, ⟨"Vàng dẫn điện tốt, \"trơ\" chỉ là khó phản ứng hóa học.", "Gold conducts very well; \"inert\" only means hard to react chemically."⟩⟩,
  ⟨5, "chuyen-dong-va-luc", ⟨"Chuyển động và lực", "Motion and force"⟩, .ly, .s1, ⟨"Lực làm thay đổi vận tốc; F = m·a.", "A force changes velocity; F = m·a."⟩⟩,
  ⟨6, "nang-luong", ⟨"Năng lượng và sự chuyển hóa", "Energy and its transformations"⟩, .ly, .s1, ⟨"Năng lượng không mất đi, chỉ đổi dạng.", "Energy is never lost, it only changes form."⟩⟩,
  ⟨7, "dong-dien-va-dien-tro", ⟨"Dòng điện và điện trở", "Electric current and resistance"⟩, .ly, .s1, ⟨"Dòng electron chuyển dời có hướng; I = U / R.", "A directed flow of electrons; I = U / R."⟩⟩,
  ⟨8, "axit-bazo-muoi", ⟨"Axit, bazơ và muối", "Acids, bases and salts"⟩, .hoa, .s2, ⟨"H⁺, OH⁻, thang pH và phản ứng trung hòa.", "H⁺, OH⁻, the pH scale and neutralisation."⟩⟩,
  ⟨9, "day-hoat-dong-hoa-hoc", ⟨"Dãy hoạt động hóa học", "The reactivity series"⟩, .hoa, .s2, ⟨"Kim loại nào đẩy được kim loại nào; vì sao vàng đứng cuối.", "Which metal displaces which; why gold comes last."⟩⟩,
  ⟨10, "anh-sang-khuc-xa", ⟨"Ánh sáng và sự khúc xạ", "Light and refraction"⟩, .ly, .s2, ⟨"Tia sáng gập lại khi đổi môi trường; phản xạ toàn phần.", "Light bends at a boundary; total internal reflection."⟩⟩,
  ⟨11, "dien-tu", ⟨"Điện và từ", "Electricity and magnetism"⟩, .ly, .s2, ⟨"Nam châm, từ trường và cảm ứng điện từ.", "Magnets, magnetic fields and electromagnetic induction."⟩⟩,
  ⟨12, "te-bao", ⟨"Tế bào", "The cell"⟩, .sinh, .s2, ⟨"Đơn vị nhỏ nhất của sự sống và các bào quan.", "The smallest unit of life and its organelles."⟩⟩,
  ⟨13, "adn-di-truyen", ⟨"ADN và di truyền", "DNA and heredity"⟩, .sinh, .s2, ⟨"Xoắn kép, cặp bazơ A–T, G–X và quy luật Menđen.", "The double helix, base pairs A–T, G–C and Mendel's laws."⟩⟩,
  ⟨14, "chat-ban-dan-va-chip", ⟨"Chất bán dẫn và chip", "Semiconductors and chips"⟩, .ly, .s3, ⟨"Silic pha tạp, transistor và vì sao dây nối chip dùng vàng.", "Doped silicon, transistors and why chips use gold bonding wires."⟩⟩
]

end Knowledge.Data
