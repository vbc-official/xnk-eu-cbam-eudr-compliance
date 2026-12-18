#!/usr/bin/env python3
"""Python runner and input validator for xnk-eu-cbam-eudr-compliance."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
