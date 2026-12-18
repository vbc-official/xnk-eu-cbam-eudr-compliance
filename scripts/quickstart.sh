#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="270"
SKILL_SLUG="xnk-eu-cbam-eudr-compliance"
REPO_URL="https://github.com/vbc-official/xnk-eu-cbam-eudr-compliance.git"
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
  printf '  - %s: %s\n' "Mã CN / Mã HS 6-8 số xuất sang EU" "Để đối chiếu xem sản phẩm có nằm trong Phụ lục I của CBAM hoặc Phụ lục I của EUDR không."
  printf '  - %s: %s\n' "Dữ liệu sản xuất & năng lượng (nếu là CBAM)" "Lượng điện tiêu thụ, nhiên liệu đốt (than, dầu, gas), nguyên liệu tiền chất đầu vào và sản lượng sản xuất."
  printf '  - %s: %s\n' "Dữ liệu vùng trồng & chuỗi cung ứng (nếu là EUDR)" "Tọa độ đa giác (Polygon) hoặc tọa độ điểm (Point) của lô đất trồng nguyên liệu, ngày thu hoạch và bằng chứng sử dụng đất hợp pháp."
  printf '  - %s: %s\n' "Thông tin nhà nhập khẩu tại EU" "Mã số EORI, tên pháp nhân EU và kỳ báo cáo (Quý/Năm) để đồng bộ định dạng file nộp lên hệ thống EU."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng sàng lọc mã HS thuộc phạm vi điều chỉnh của CBAM / EUDR."
  printf '%s\n' "2. [ ] Checklist dữ liệu năng lượng, nguyên liệu tiền chất cần thu thập cho báo cáo CBAM."
  printf '%s\n' "3. [ ] Checklist hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) và tính hợp pháp đất đai theo EUDR."
  printf '%s\n' "4. [ ] Kế hoạch làm việc với nhà cung cấp đầu vào và đơn vị thẩm định độc lập."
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
