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
