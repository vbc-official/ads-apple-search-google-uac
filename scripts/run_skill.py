#!/usr/bin/env python3
"""Python runner and input validator for ads-apple-search-google-uac."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "139",
  "slug": "ads-apple-search-google-uac",
  "title": "Tối ưu Apple Search Ads và Google App Campaigns tăng cài đặt",
  "description": "Hướng dẫn thiết lập và tối ưu chiến dịch quảng cáo ứng dụng di động trên Apple Search Ads (ASA) và Google App Campaigns (UAC/AC) theo phễu từ lượt cài đặt (CPI) đến sự kiện trong ứng dụng (CPA/ROAS).",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin App & Nền tảng",
      "detail": "App Store ID (iOS), Google Play Package Name (Android) và danh mục ứng dụng."
    },
    {
      "field": "Hệ thống đo lường (MMP / SDK)",
      "detail": "Firebase, AppsFlyer hoặc Adjust; danh sách sự kiện chuẩn (install, sign_up, tutorial_complete, purchase)."
    },
    {
      "field": "Ngân sách & Mục tiêu CPI/CPA",
      "detail": "Ngân sách tháng cho iOS và Android; mức CPI tối đa và Cost per First Purchase / Day-7 ROAS mục tiêu."
    },
    {
      "field": "Tài sản Store & Creative",
      "detail": "App Store Screenshots, Custom Product Pages (CPP), video dọc/ngang và ảnh HTML5 cho Google UAC."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra tích hợp SDK/MMP và SKAdNetwork trước khi chạy Ads",
      "actions": [
        "Đảm bảo sự kiện `first_open` và các In-App Events (đăng ký, mua hàng) từ Firebase/MMP đã đồng bộ hai chiều với Google Ads và Apple Search Ads.",
        "Thiết lập SKAdNetwork Conversion Values trên iOS để ghi nhận đúng hành vi tạo doanh thu trong 24-72 giờ đầu sau cài đặt."
      ]
    },
    {
      "stepTitle": "Cấu trúc Apple Search Ads (ASA) theo 4 nhóm chiến dịch chuẩn",
      "actions": [
        "Brand Campaign (Exact Match tên App): bảo vệ từ khóa thương hiệu. Category Campaign (Exact Match từ khóa tính năng chính): ăn nhu cầu trực tiếp.",
        "Competitor Campaign (Exact Match tên đối thủ) và Discovery Campaign (Broad Match + Search Match ON, nhớ thêm Exact Match từ 3 nhóm trên vào Negative Keywords của Discovery)."
      ]
    },
    {
      "stepTitle": "Thiết lập Google App Campaigns (UAC) tối ưu theo In-App Actions",
      "actions": [
        "Giai đoạn đầu (0-2 tuần): chạy chiến dịch App Installs (tCPI) để thu thập đủ dữ liệu; khi đã có >= 10 sự kiện chuyển đổi/ngày, chuyển sang chiến dịch tối ưu In-App Actions (tCPA) hoặc tROAS.",
        "Nạp tối đa số lượng tài sản cho mỗi Ad Group (tối đa 5 Headlines, 5 Descriptions, 20 Images, 20 Videos đa tỷ lệ 16:9, 1:1, 9:16)."
      ]
    },
    {
      "stepTitle": "Tối ưu Custom Product Pages (CPP) và ASO đồng bộ",
      "actions": [
        "Trên ASA, tạo Custom Product Pages trên App Store Connect khớp từng nhóm từ khóa (ví dụ nhóm từ khóa 'Vay tiêu dùng' hiện bộ ảnh màn hình về lãi suất, nhóm 'Thanh toán hóa đơn' hiện bộ ảnh tiện ích).",
        "Theo dõi chỉ số Tap-Through Rate (TTR) và Conversion Rate (CR) trên trang Store để cải thiện icon và 3 ảnh screenshot đầu tiên."
      ]
    },
    {
      "stepTitle": "Đánh giá Cohort Retention và Payback theo kênh",
      "actions": [
        "Kiểm tra chất lượng user từ ASA vs Google UAC qua chỉ số Day-1 / Day-7 Retention Rate và tỷ lệ gỡ cài đặt (Uninstall Rate).",
        "Cắt các nhóm từ khóa ASA hoặc Ad Group Google UAC có CPI rẻ nhưng Day-7 Retention < 5% và không phát sinh doanh thu."
      ]
    }
  ],
  "rules": [
    "eCPI (Effective Cost Per Install) = Tổng chi phí Ads / Tổng lượt cài đặt (bao gồm Organic Lift nếu đo Blended).",
    "Quy tắc cấu trúc ASA bắt buộc: Phủ định toàn bộ Exact Keywords của Brand/Category/Competitor bên trong chiến dịch Discovery để tránh tự cạnh tranh.",
    "Ngân sách tối thiểu Google UAC tCPA: >= 10x-15x Target CPA/ngày để máy học hội tụ ổn định."
  ],
  "pitfalls": [
    "Chạy Google UAC chỉ tối ưu Install (tCPI) mà không chuyển sang tối ưu In-App Action, mang về toàn user cài xong xóa hoặc từ tệp click rác.",
    "Bật Search Match trên ASA nhưng không thêm Negative Keywords, khiến quảng cáo hiển thị sang các từ khóa không liên quan và ngốn ngân sách.",
    "Bỏ qua Custom Product Pages (CPP) trên App Store dù đây là đòn bẩy mạnh nhất tăng Conversion Rate của Apple Search Ads."
  ],
  "checklist": [
    "Sơ đồ cấu trúc 4 chiến dịch Apple Search Ads (Brand, Category, Competitor, Discovery + Negative List).",
    "Kế hoạch triển khai Google App Campaigns (tCPI -> tCPA/tROAS) kèm bộ Asset Pack đa định dạng.",
    "Bảng ánh xạ sự kiện MMP/Firebase và SKAdNetwork Conversion Value.",
    "Báo cáo theo dõi phễu App: Impressions -> TTR -> CR -> CPI -> Cost/Registration -> Cost/Purchase -> D7 Retention."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
