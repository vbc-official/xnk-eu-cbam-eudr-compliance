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
  "id": "270",
  "slug": "xnk-eu-cbam-eudr-compliance",
  "title": "Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR",
  "description": "Hướng dẫn doanh nghiệp xuất khẩu sang Liên minh Châu Âu (EU) chuẩn bị dữ liệu phát thải khí nhà kính (Embedded Emissions) theo cơ chế CBAM và hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) theo quy định EUDR.",
  "category": "Xuất Nhập Khẩu, Hải quan & Logistics",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Mã CN / Mã HS 6-8 số xuất sang EU",
      "detail": "Để đối chiếu xem sản phẩm có nằm trong Phụ lục I của CBAM hoặc Phụ lục I của EUDR không."
    },
    {
      "field": "Dữ liệu sản xuất & năng lượng (nếu là CBAM)",
      "detail": "Lượng điện tiêu thụ, nhiên liệu đốt (than, dầu, gas), nguyên liệu tiền chất đầu vào và sản lượng sản xuất."
    },
    {
      "field": "Dữ liệu vùng trồng & chuỗi cung ứng (nếu là EUDR)",
      "detail": "Tọa độ đa giác (Polygon) hoặc tọa độ điểm (Point) của lô đất trồng nguyên liệu, ngày thu hoạch và bằng chứng sử dụng đất hợp pháp."
    },
    {
      "field": "Thông tin nhà nhập khẩu tại EU",
      "detail": "Mã số EORI, tên pháp nhân EU và kỳ báo cáo (Quý/Năm) để đồng bộ định dạng file nộp lên hệ thống EU."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định phạm vi áp dụng (CBAM hay EUDR) theo mã HS/CN",
      "actions": [
        "Kiểm tra mã HS xuất khẩu đối chiếu với danh mục hàng hóa thuộc CBAM (nhóm sắt thép chương 72-73, nhôm chương 76, phân bón chương 31...) và EUDR (gỗ chương 44/94, cao su chương 40, cà phê 0901...).",
        "Xác định nghĩa vụ áp dụng theo lộ trình thời gian (giai đoạn báo cáo chuyển tiếp hay giai đoạn bắt buộc thu phí/nộp DDS)."
      ]
    },
    {
      "stepTitle": "Thu thập và tính toán phát thải CBAM (nếu thuộc CBAM)",
      "actions": [
        "Tính phát thải trực tiếp (Scope 1 - từ quá trình sản xuất/đốt nhiên liệu) và phát thải gián tiếp (Scope 2 - từ điện tiêu thụ) theo mẫu CBAM Communication Template của Ủy ban Châu Âu.",
        "Thu thập số liệu phát thải của nguyên liệu tiền chất (Precursors) từ nhà cung cấp đầu vào."
      ]
    },
    {
      "stepTitle": "Lập hồ sơ truy xuất nguồn gốc EUDR (nếu thuộc EUDR)",
      "actions": [
        "Thu thập tọa độ địa lý (Geolocation - định dạng GeoJSON hoặc Lat/Long) của tất cả các lô đất tạo ra nguyên liệu cho lô hàng xuất khẩu (với lô đất > 4 hecta bắt buộc phải có Polygon).",
        "Chứng minh lô đất không bị phá rừng hoặc suy thoái rừng sau ngày 31/12/2020 và tuân thủ pháp luật đất đai/lao động tại Việt Nam."
      ]
    },
    {
      "stepTitle": "Phối hợp với Nhà nhập khẩu EU nộp báo cáo / Tuyên bố thẩm định (DDS)",
      "actions": [
        "Gửi bộ dữ liệu CBAM cho nhà nhập khẩu EU hàng quý (và chuẩn bị kiểm toán bên thứ 3 cho giai đoạn thu phí từ 2026).",
        "Cung cấp mã tham chiếu Due Diligence Statement (DDS) và số liệu truy xuất cho đối tác EU trước khi thông quan tại cảng EU."
      ]
    },
    {
      "stepTitle": "Lưu trữ hồ sơ kiểm toán và cải tiến chuỗi cung ứng xanh",
      "actions": [
        "Lưu trữ toàn bộ hồ sơ năng lượng, hóa đơn điện, tọa độ vùng trồng và kết quả thẩm định tối thiểu 5 năm.",
        "Xây dựng lộ trình giảm phát thải tại nhà máy và số hóa vùng trồng để duy trì lợi thế cạnh tranh tại thị trường EU."
      ]
    }
  ],
  "rules": [
    "Mốc thời gian cắt giảm phá rừng (Cut-off date) của EUDR là ngày 31/12/2020: Mọi sản phẩm từ đất bị phá rừng sau ngày này đều bị cấm nhập vào EU.",
    "Công thức CBAM: Cường độ phát thải riêng (SEE) = Tổng phát thải gắn kết (Scope 1 + Scope 2 + Tiền chất) / Tổng sản lượng sản xuất.",
    "Nếu không cung cấp được dữ liệu thực tế cho CBAM, nhà nhập khẩu EU sẽ bị áp giá trị mặc định (Default Values) ở mức rất cao, làm mất sức cạnh tranh của hàng Việt Nam."
  ],
  "pitfalls": [
    "Thu mua nguyên liệu (gỗ, cà phê, cao su) trôi nổi qua nhiều thương lái mà không ghi nhận tọa độ vùng trồng, dẫn đến không thể xuất khẩu vào EU.",
    "Nhầm lẫn giữa kiểm kê khí nhà kính cấp độ toàn công ty (ISO 14064) với tính phát thải gắn kết trên từng tấn sản phẩm (Embedded Emissions) theo yêu cầu của CBAM.",
    "Chờ đến khi hàng cập cảng EU mới thu thập dữ liệu khiến hàng bị giữ tại cửa khẩu."
  ],
  "checklist": [
    "Bảng sàng lọc mã HS thuộc phạm vi điều chỉnh của CBAM / EUDR.",
    "Checklist dữ liệu năng lượng, nguyên liệu tiền chất cần thu thập cho báo cáo CBAM.",
    "Checklist hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) và tính hợp pháp đất đai theo EUDR.",
    "Kế hoạch làm việc với nhà cung cấp đầu vào và đơn vị thẩm định độc lập."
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
