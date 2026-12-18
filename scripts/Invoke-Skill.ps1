<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-capa-8d-root-cause-analysis.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-capa-8d-root-cause-analysis'
)

$ErrorActionPreference = 'Stop'
$SkillId = '280'
$SkillSlug = 'mfg-capa-8d-root-cause-analysis'
$RepoUrl = 'https://github.com/vbc-official/mfg-capa-8d-root-cause-analysis.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin sự cố và mẫu lỗi'; Detail = 'Mô tả chi tiết lỗi theo 5W2H (Ai, Cái gì, Ở đâu, Khi nào, Bao nhiêu), hình ảnh/mẫu vật thực tế và số lô bị ảnh hưởng.' },
    @{ Field = 'Dữ liệu lịch sử sản xuất lô lỗi'; Detail = 'Nhật ký máy, thông số vận hành, lô nguyên vật liệu đầu vào, ca làm việc và người thao tác liên quan đến lô lỗi.' },
    @{ Field = 'Tài liệu quy trình hiện hành'; Detail = 'SOP hướng dẫn công việc, kế hoạch kiểm soát (Control Plan) và FMEA của công đoạn xảy ra sự cố.' },
    @{ Field = 'Thành phần nhóm xử lý sự cố'; Detail = 'Danh sách nhân sự liên phòng ban (QC, Sản xuất, Kỹ thuật, Bảo trì, Mua hàng) tham gia giải quyết.' }
)
$Checklist = @(
    'Báo cáo CAPA 8D hoàn chỉnh từ D1 đến D8 có chữ ký phê duyệt của các trưởng bộ phận liên quan.',
    'Biểu đồ Xương cá (5M1E) và chuỗi phân tích 5-Why cho cả nguyên nhân phát sinh (Occurrence) và nguyên nhân lọt lỗi (Escape).',
    'Bằng chứng sàng lọc hàng tồn (D3) và dữ liệu xác minh hiệu quả sau cải tiến (D6).',
    'Danh mục tài liệu đã cập nhật (SOP, FMEA, Control Plan) và kế hoạch nhân rộng sang chuyền khác (D7).'
)

$WorkflowSteps = @(
    @{ Step = 'D1 & D2: Thành lập nhóm đa chức năng và mô tả chính xác vấn đề'; Actions = @('Chỉ định trưởng nhóm (Champion/Leader) và thành viên từ các bộ phận liên quan có chuyên môn trực tiếp về công đoạn lỗi.', 'Mô tả vấn đề bằng dữ liệu định lượng theo 5W2H và kỹ thuật Is / Is Not (Lỗi xảy ra ở mã nào, máy nào, ca nào và KHÔNG xảy ra ở đâu).') },
    @{ Step = 'D3: Triển khai hành động ngăn chặn tạm thời (Containment Action)'; Actions = @('Khoanh vùng và sàng lọc 100% hàng tồn kho thành phẩm, hàng dở dang trên chuyền, hàng đang vận chuyển và nguyên vật liệu liên quan để bảo vệ khách hàng ngay lập tức.', 'Kiểm tra xác nhận hiệu quả của biện pháp ngăn chặn (Verify Containment) và ghi rõ số lượng hàng đạt/lỗi đã lọc ra.') },
    @{ Step = 'D4: Phân tích và xác minh nguyên nhân gốc rễ (Root Cause Analysis)'; Actions = @('Dùng biểu đồ xương cá (5M1E: Man, Machine, Material, Method, Measurement, Environment) liệt kê mọi nguyên nhân tiềm ẩn.', 'Thực hiện 5-Why trên hai nhánh: Tại sao lỗi xảy ra (Occurrence) và Tại sao hệ thống kiểm tra không phát hiện ra (Escape), sau đó tái hiện hoặc kiểm chứng thực tế để khẳng định nguyên nhân gốc.') },
    @{ Step = 'D5 & D6: Lựa chọn, triển khai và kiểm chứng hành động khắc phục (PCA)'; Actions = @('Đề xuất hành động khắc phục vĩnh viễn nhắm thẳng vào nguyên nhân gốc (ưu tiên giải pháp kỹ thuật chống sai lỗi Poka-Yoke thay vì chỉ nhắc nhở nhân viên).', 'Triển khai thực tế, theo dõi số liệu chất lượng sau cải tiến qua ít nhất 3 lô sản xuất liên tiếp để xác nhận lỗi không còn xuất hiện và gỡ bỏ biện pháp sàng lọc D3.') },
    @{ Step = 'D7 & D8: Phòng ngừa tái diễn hệ thống và ghi nhận đóng hồ sơ'; Actions = @('Cập nhật SOP, Control Plan, FMEA và nhân rộng giải pháp sang các máy/chuyền/sản phẩm tương tự khác (Horizontal Deployment).', 'Tổng kết bài học kinh nghiệm, khen thưởng nhóm thực hiện và chính thức đóng hồ sơ 8D.') }
)
$Rules = @(
    'Nguyên tắc 3 câu hỏi 5-Why: Phải đi qua đủ 2 luồng (1) Nguyên nhân tạo ra lỗi và (2) Nguyên nhân để lọt lỗi qua khâu QC.',
    'Thang ưu tiên giải pháp CAPA: Loại bỏ hoàn toàn quy trình gây lỗi > Chống sai lỗi tự động (Poka-Yoke) > Cảnh báo/cảm biến > Sửa đổi SOP & Đào tạo lại (yếu nhất).',
    'Mốc thời gian chuẩn phản hồi 8D cho khách hàng: D1-D3 trong vòng 24-48 giờ; D4-D5 trong 7 ngày; D6-D8 đóng hoàn chỉnh trong 14-30 ngày.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
