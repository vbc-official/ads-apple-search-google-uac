import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
