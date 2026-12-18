#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="280"
SKILL_SLUG="mfg-capa-8d-root-cause-analysis"
REPO_URL="https://github.com/vbc-official/mfg-capa-8d-root-cause-analysis.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin sự cố và mẫu lỗi" "Mô tả chi tiết lỗi theo 5W2H (Ai, Cái gì, Ở đâu, Khi nào, Bao nhiêu), hình ảnh/mẫu vật thực tế và số lô bị ảnh hưởng."
  printf '  - %s: %s\n' "Dữ liệu lịch sử sản xuất lô lỗi" "Nhật ký máy, thông số vận hành, lô nguyên vật liệu đầu vào, ca làm việc và người thao tác liên quan đến lô lỗi."
  printf '  - %s: %s\n' "Tài liệu quy trình hiện hành" "SOP hướng dẫn công việc, kế hoạch kiểm soát (Control Plan) và FMEA của công đoạn xảy ra sự cố."
  printf '  - %s: %s\n' "Thành phần nhóm xử lý sự cố" "Danh sách nhân sự liên phòng ban (QC, Sản xuất, Kỹ thuật, Bảo trì, Mua hàng) tham gia giải quyết."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo CAPA 8D hoàn chỉnh từ D1 đến D8 có chữ ký phê duyệt của các trưởng bộ phận liên quan."
  printf '%s\n' "2. [ ] Biểu đồ Xương cá (5M1E) và chuỗi phân tích 5-Why cho cả nguyên nhân phát sinh (Occurrence) và nguyên nhân lọt lỗi (Escape)."
  printf '%s\n' "3. [ ] Bằng chứng sàng lọc hàng tồn (D3) và dữ liệu xác minh hiệu quả sau cải tiến (D6)."
  printf '%s\n' "4. [ ] Danh mục tài liệu đã cập nhật (SOP, FMEA, Control Plan) và kế hoạch nhân rộng sang chuyền khác (D7)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
