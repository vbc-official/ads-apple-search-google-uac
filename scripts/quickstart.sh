#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="139"
SKILL_SLUG="ads-apple-search-google-uac"
REPO_URL="https://github.com/vbc-official/ads-apple-search-google-uac.git"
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
  printf '  - %s: %s\n' "Thông tin App & Nền tảng" "App Store ID (iOS), Google Play Package Name (Android) và danh mục ứng dụng."
  printf '  - %s: %s\n' "Hệ thống đo lường (MMP / SDK)" "Firebase, AppsFlyer hoặc Adjust; danh sách sự kiện chuẩn (install, sign_up, tutorial_complete, purchase)."
  printf '  - %s: %s\n' "Ngân sách & Mục tiêu CPI/CPA" "Ngân sách tháng cho iOS và Android; mức CPI tối đa và Cost per First Purchase / Day-7 ROAS mục tiêu."
  printf '  - %s: %s\n' "Tài sản Store & Creative" "App Store Screenshots, Custom Product Pages (CPP), video dọc/ngang và ảnh HTML5 cho Google UAC."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ cấu trúc 4 chiến dịch Apple Search Ads (Brand, Category, Competitor, Discovery + Negative List)."
  printf '%s\n' "2. [ ] Kế hoạch triển khai Google App Campaigns (tCPI -> tCPA/tROAS) kèm bộ Asset Pack đa định dạng."
  printf '%s\n' "3. [ ] Bảng ánh xạ sự kiện MMP/Firebase và SKAdNetwork Conversion Value."
  printf '%s\n' "4. [ ] Báo cáo theo dõi phễu App: Impressions -> TTR -> CR -> CPI -> Cost/Registration -> Cost/Purchase -> D7 Retention."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra tích hợp SDK/MMP và SKAdNetwork trước khi chạy Ads"
  printf '   - %s\n' "Đảm bảo sự kiện `first_open` và các In-App Events (đăng ký, mua hàng) từ Firebase/MMP đã đồng bộ hai chiều với Google Ads và Apple Search Ads."
  printf '   - %s\n' "Thiết lập SKAdNetwork Conversion Values trên iOS để ghi nhận đúng hành vi tạo doanh thu trong 24-72 giờ đầu sau cài đặt."
  printf '%s\n' "2. Cấu trúc Apple Search Ads (ASA) theo 4 nhóm chiến dịch chuẩn"
  printf '   - %s\n' "Brand Campaign (Exact Match tên App): bảo vệ từ khóa thương hiệu. Category Campaign (Exact Match từ khóa tính năng chính): ăn nhu cầu trực tiếp."
  printf '   - %s\n' "Competitor Campaign (Exact Match tên đối thủ) và Discovery Campaign (Broad Match + Search Match ON, nhớ thêm Exact Match từ 3 nhóm trên vào Negative Keywords của Discovery)."
  printf '%s\n' "3. Thiết lập Google App Campaigns (UAC) tối ưu theo In-App Actions"
  printf '   - %s\n' "Giai đoạn đầu (0-2 tuần): chạy chiến dịch App Installs (tCPI) để thu thập đủ dữ liệu; khi đã có >= 10 sự kiện chuyển đổi/ngày, chuyển sang chiến dịch tối ưu In-App Actions (tCPA) hoặc tROAS."
  printf '   - %s\n' "Nạp tối đa số lượng tài sản cho mỗi Ad Group (tối đa 5 Headlines, 5 Descriptions, 20 Images, 20 Videos đa tỷ lệ 16:9, 1:1, 9:16)."
  printf '%s\n' "4. Tối ưu Custom Product Pages (CPP) và ASO đồng bộ"
  printf '   - %s\n' "Trên ASA, tạo Custom Product Pages trên App Store Connect khớp từng nhóm từ khóa (ví dụ nhóm từ khóa 'Vay tiêu dùng' hiện bộ ảnh màn hình về lãi suất, nhóm 'Thanh toán hóa đơn' hiện bộ ảnh tiện ích)."
  printf '   - %s\n' "Theo dõi chỉ số Tap-Through Rate (TTR) và Conversion Rate (CR) trên trang Store để cải thiện icon và 3 ảnh screenshot đầu tiên."
  printf '%s\n' "5. Đánh giá Cohort Retention và Payback theo kênh"
  printf '   - %s\n' "Kiểm tra chất lượng user từ ASA vs Google UAC qua chỉ số Day-1 / Day-7 Retention Rate và tỷ lệ gỡ cài đặt (Uninstall Rate)."
  printf '   - %s\n' "Cắt các nhóm từ khóa ASA hoặc Ad Group Google UAC có CPI rẻ nhưng Day-7 Retention < 5% và không phát sinh doanh thu."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "eCPI (Effective Cost Per Install) = Tổng chi phí Ads / Tổng lượt cài đặt (bao gồm Organic Lift nếu đo Blended)."
  printf '  * %s\n' "Quy tắc cấu trúc ASA bắt buộc: Phủ định toàn bộ Exact Keywords của Brand/Category/Competitor bên trong chiến dịch Discovery để tránh tự cạnh tranh."
  printf '  * %s\n' "Ngân sách tối thiểu Google UAC tCPA: >= 10x-15x Target CPA/ngày để máy học hội tụ ổn định."
    ;;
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
