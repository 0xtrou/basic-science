import Knowledge.Basic
import Knowledge.Data.Datasets
import Knowledge.Data.Concepts
import Knowledge.Data.Plan
import Knowledge.Data.Lessons.NguyenTuElectron
import Knowledge.Data.Lessons.BangTuanHoan
import Knowledge.Data.Lessons.LienKetHoaHoc
import Knowledge.Data.Lessons.KimLoaiDanDienVaChatTro
import Knowledge.Data.Lessons.ChuyenDongVaLuc
import Knowledge.Data.Lessons.NangLuong
import Knowledge.Data.Lessons.DongDienVaDienTro
import Knowledge.Data.Lessons.AxitBazoMuoi
import Knowledge.Data.Lessons.DayHoatDongHoaHoc
import Knowledge.Data.Lessons.AnhSangKhucXa
import Knowledge.Data.Lessons.DienTu
import Knowledge.Data.Lessons.TeBao
import Knowledge.Data.Lessons.AdnDiTruyen
import Knowledge.Data.Lessons.ChatBanDanVaChip

namespace Knowledge

def allConcepts : List Concept := Data.concepts
def plan : List PlanEntry := Data.plan

/-- Lesson facts plus facts generated from datasets. -/
def allFacts : List Fact :=
  Data.NguyenTuElectron.facts ++
  Data.BangTuanHoan.facts ++
  Data.LienKetHoaHoc.facts ++
  Data.KimLoaiDanDienVaChatTro.facts ++
  Data.ChuyenDongVaLuc.facts ++
  Data.NangLuong.facts ++
  Data.DongDienVaDienTro.facts ++
  Data.AxitBazoMuoi.facts ++
  Data.DayHoatDongHoaHoc.facts ++
  Data.AnhSangKhucXa.facts ++
  Data.DienTu.facts ++
  Data.TeBao.facts ++
  Data.AdnDiTruyen.facts ++
  Data.ChatBanDanVaChip.facts ++
  Data.datasetFacts

/-- Only lessons whose SOW has filled in the data. -/
def allLessons : List Lesson :=
  [Data.NguyenTuElectron.lesson,
  Data.BangTuanHoan.lesson,
  Data.LienKetHoaHoc.lesson,
  Data.KimLoaiDanDienVaChatTro.lesson,
  Data.ChuyenDongVaLuc.lesson,
  Data.NangLuong.lesson,
  Data.DongDienVaDienTro.lesson,
  Data.AxitBazoMuoi.lesson,
  Data.DayHoatDongHoaHoc.lesson,
  Data.AnhSangKhucXa.lesson,
  Data.DienTu.lesson,
  Data.TeBao.lesson,
  Data.AdnDiTruyen.lesson,
  Data.ChatBanDanVaChip.lesson].filterMap id

end Knowledge
