#!/usr/bin/env python3
"""Python runner and input validator for mfg-capa-8d-root-cause-analysis."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "280",
  "slug": "mfg-capa-8d-root-cause-analysis",
  "title": "Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D",
  "description": "Áp dụng phương pháp 8 bước (8D - Eight Disciplines) kết hợp công cụ 5-Why, biểu đồ xương cá Ishikawa để khoanh vùng sự cố, tìm nguyên nhân gốc rễ và triển khai hành động khắc phục phòng ngừa (CAPA) triệt để.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin sự cố và mẫu lỗi",
      "detail": "Mô tả chi tiết lỗi theo 5W2H (Ai, Cái gì, Ở đâu, Khi nào, Bao nhiêu), hình ảnh/mẫu vật thực tế và số lô bị ảnh hưởng."
    },
    {
      "field": "Dữ liệu lịch sử sản xuất lô lỗi",
      "detail": "Nhật ký máy, thông số vận hành, lô nguyên vật liệu đầu vào, ca làm việc và người thao tác liên quan đến lô lỗi."
    },
    {
      "field": "Tài liệu quy trình hiện hành",
      "detail": "SOP hướng dẫn công việc, kế hoạch kiểm soát (Control Plan) và FMEA của công đoạn xảy ra sự cố."
    },
    {
      "field": "Thành phần nhóm xử lý sự cố",
      "detail": "Danh sách nhân sự liên phòng ban (QC, Sản xuất, Kỹ thuật, Bảo trì, Mua hàng) tham gia giải quyết."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "D1 & D2: Thành lập nhóm đa chức năng và mô tả chính xác vấn đề",
      "actions": [
        "Chỉ định trưởng nhóm (Champion/Leader) và thành viên từ các bộ phận liên quan có chuyên môn trực tiếp về công đoạn lỗi.",
        "Mô tả vấn đề bằng dữ liệu định lượng theo 5W2H và kỹ thuật Is / Is Not (Lỗi xảy ra ở mã nào, máy nào, ca nào và KHÔNG xảy ra ở đâu)."
      ]
    },
    {
      "stepTitle": "D3: Triển khai hành động ngăn chặn tạm thời (Containment Action)",
      "actions": [
        "Khoanh vùng và sàng lọc 100% hàng tồn kho thành phẩm, hàng dở dang trên chuyền, hàng đang vận chuyển và nguyên vật liệu liên quan để bảo vệ khách hàng ngay lập tức.",
        "Kiểm tra xác nhận hiệu quả của biện pháp ngăn chặn (Verify Containment) và ghi rõ số lượng hàng đạt/lỗi đã lọc ra."
      ]
    },
    {
      "stepTitle": "D4: Phân tích và xác minh nguyên nhân gốc rễ (Root Cause Analysis)",
      "actions": [
        "Dùng biểu đồ xương cá (5M1E: Man, Machine, Material, Method, Measurement, Environment) liệt kê mọi nguyên nhân tiềm ẩn.",
        "Thực hiện 5-Why trên hai nhánh: Tại sao lỗi xảy ra (Occurrence) và Tại sao hệ thống kiểm tra không phát hiện ra (Escape), sau đó tái hiện hoặc kiểm chứng thực tế để khẳng định nguyên nhân gốc."
      ]
    },
    {
      "stepTitle": "D5 & D6: Lựa chọn, triển khai và kiểm chứng hành động khắc phục (PCA)",
      "actions": [
        "Đề xuất hành động khắc phục vĩnh viễn nhắm thẳng vào nguyên nhân gốc (ưu tiên giải pháp kỹ thuật chống sai lỗi Poka-Yoke thay vì chỉ nhắc nhở nhân viên).",
        "Triển khai thực tế, theo dõi số liệu chất lượng sau cải tiến qua ít nhất 3 lô sản xuất liên tiếp để xác nhận lỗi không còn xuất hiện và gỡ bỏ biện pháp sàng lọc D3."
      ]
    },
    {
      "stepTitle": "D7 & D8: Phòng ngừa tái diễn hệ thống và ghi nhận đóng hồ sơ",
      "actions": [
        "Cập nhật SOP, Control Plan, FMEA và nhân rộng giải pháp sang các máy/chuyền/sản phẩm tương tự khác (Horizontal Deployment).",
        "Tổng kết bài học kinh nghiệm, khen thưởng nhóm thực hiện và chính thức đóng hồ sơ 8D."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 3 câu hỏi 5-Why: Phải đi qua đủ 2 luồng (1) Nguyên nhân tạo ra lỗi và (2) Nguyên nhân để lọt lỗi qua khâu QC.",
    "Thang ưu tiên giải pháp CAPA: Loại bỏ hoàn toàn quy trình gây lỗi > Chống sai lỗi tự động (Poka-Yoke) > Cảnh báo/cảm biến > Sửa đổi SOP & Đào tạo lại (yếu nhất).",
    "Mốc thời gian chuẩn phản hồi 8D cho khách hàng: D1-D3 trong vòng 24-48 giờ; D4-D5 trong 7 ngày; D6-D8 đóng hoàn chỉnh trong 14-30 ngày."
  ],
  "pitfalls": [
    "Kết luận nguyên nhân gốc là 'do công nhân bất cẩn' và chỉ đưa ra giải pháp 'nhắc nhở, đào tạo lại', khiến lỗi chắc chắn lặp lại.",
    "Nhầm lẫn hành động ngăn chặn tạm thời (lọc hàng, sửa hàng) là hành động khắc phục gốc rễ.",
    "Không kiểm tra lại xem hành động khắc phục mới có tạo ra rủi ro phụ nào khác cho công đoạn kế tiếp hay không."
  ],
  "checklist": [
    "Báo cáo CAPA 8D hoàn chỉnh từ D1 đến D8 có chữ ký phê duyệt của các trưởng bộ phận liên quan.",
    "Biểu đồ Xương cá (5M1E) và chuỗi phân tích 5-Why cho cả nguyên nhân phát sinh (Occurrence) và nguyên nhân lọt lỗi (Escape).",
    "Bằng chứng sàng lọc hàng tồn (D3) và dữ liệu xác minh hiệu quả sau cải tiến (D6).",
    "Danh mục tài liệu đã cập nhật (SOP, FMEA, Control Plan) và kế hoạch nhân rộng sang chuyền khác (D7)."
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
