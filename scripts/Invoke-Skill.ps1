<#
.SYNOPSIS
PowerShell runner for standalone skill repository xnk-eu-cbam-eudr-compliance.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/xnk-eu-cbam-eudr-compliance'
)

$ErrorActionPreference = 'Stop'
$SkillId = '270'
$SkillSlug = 'xnk-eu-cbam-eudr-compliance'
$RepoUrl = 'https://github.com/vbc-official/xnk-eu-cbam-eudr-compliance.git'

$RequiredInputs = @(
    @{ Field = 'Mã CN / Mã HS 6-8 số xuất sang EU'; Detail = 'Để đối chiếu xem sản phẩm có nằm trong Phụ lục I của CBAM hoặc Phụ lục I của EUDR không.' },
    @{ Field = 'Dữ liệu sản xuất & năng lượng (nếu là CBAM)'; Detail = 'Lượng điện tiêu thụ, nhiên liệu đốt (than, dầu, gas), nguyên liệu tiền chất đầu vào và sản lượng sản xuất.' },
    @{ Field = 'Dữ liệu vùng trồng & chuỗi cung ứng (nếu là EUDR)'; Detail = 'Tọa độ đa giác (Polygon) hoặc tọa độ điểm (Point) của lô đất trồng nguyên liệu, ngày thu hoạch và bằng chứng sử dụng đất hợp pháp.' },
    @{ Field = 'Thông tin nhà nhập khẩu tại EU'; Detail = 'Mã số EORI, tên pháp nhân EU và kỳ báo cáo (Quý/Năm) để đồng bộ định dạng file nộp lên hệ thống EU.' }
)
$Checklist = @(
    'Bảng sàng lọc mã HS thuộc phạm vi điều chỉnh của CBAM / EUDR.',
    'Checklist dữ liệu năng lượng, nguyên liệu tiền chất cần thu thập cho báo cáo CBAM.',
    'Checklist hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) và tính hợp pháp đất đai theo EUDR.',
    'Kế hoạch làm việc với nhà cung cấp đầu vào và đơn vị thẩm định độc lập.'
)

$WorkflowSteps = @(
    @{ Step = 'Xác định phạm vi áp dụng (CBAM hay EUDR) theo mã HS/CN'; Actions = @('Kiểm tra mã HS xuất khẩu đối chiếu với danh mục hàng hóa thuộc CBAM (nhóm sắt thép chương 72-73, nhôm chương 76, phân bón chương 31...) và EUDR (gỗ chương 44/94, cao su chương 40, cà phê 0901...).', 'Xác định nghĩa vụ áp dụng theo lộ trình thời gian (giai đoạn báo cáo chuyển tiếp hay giai đoạn bắt buộc thu phí/nộp DDS).') },
    @{ Step = 'Thu thập và tính toán phát thải CBAM (nếu thuộc CBAM)'; Actions = @('Tính phát thải trực tiếp (Scope 1 - từ quá trình sản xuất/đốt nhiên liệu) và phát thải gián tiếp (Scope 2 - từ điện tiêu thụ) theo mẫu CBAM Communication Template của Ủy ban Châu Âu.', 'Thu thập số liệu phát thải của nguyên liệu tiền chất (Precursors) từ nhà cung cấp đầu vào.') },
    @{ Step = 'Lập hồ sơ truy xuất nguồn gốc EUDR (nếu thuộc EUDR)'; Actions = @('Thu thập tọa độ địa lý (Geolocation - định dạng GeoJSON hoặc Lat/Long) của tất cả các lô đất tạo ra nguyên liệu cho lô hàng xuất khẩu (với lô đất > 4 hecta bắt buộc phải có Polygon).', 'Chứng minh lô đất không bị phá rừng hoặc suy thoái rừng sau ngày 31/12/2020 và tuân thủ pháp luật đất đai/lao động tại Việt Nam.') },
    @{ Step = 'Phối hợp với Nhà nhập khẩu EU nộp báo cáo / Tuyên bố thẩm định (DDS)'; Actions = @('Gửi bộ dữ liệu CBAM cho nhà nhập khẩu EU hàng quý (và chuẩn bị kiểm toán bên thứ 3 cho giai đoạn thu phí từ 2026).', 'Cung cấp mã tham chiếu Due Diligence Statement (DDS) và số liệu truy xuất cho đối tác EU trước khi thông quan tại cảng EU.') },
    @{ Step = 'Lưu trữ hồ sơ kiểm toán và cải tiến chuỗi cung ứng xanh'; Actions = @('Lưu trữ toàn bộ hồ sơ năng lượng, hóa đơn điện, tọa độ vùng trồng và kết quả thẩm định tối thiểu 5 năm.', 'Xây dựng lộ trình giảm phát thải tại nhà máy và số hóa vùng trồng để duy trì lợi thế cạnh tranh tại thị trường EU.') }
)
$Rules = @(
    'Mốc thời gian cắt giảm phá rừng (Cut-off date) của EUDR là ngày 31/12/2020: Mọi sản phẩm từ đất bị phá rừng sau ngày này đều bị cấm nhập vào EU.',
    'Công thức CBAM: Cường độ phát thải riêng (SEE) = Tổng phát thải gắn kết (Scope 1 + Scope 2 + Tiền chất) / Tổng sản lượng sản xuất.',
    'Nếu không cung cấp được dữ liệu thực tế cho CBAM, nhà nhập khẩu EU sẽ bị áp giá trị mặc định (Default Values) ở mức rất cao, làm mất sức cạnh tranh của hàng Việt Nam.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR'
            Category = 'Xuất Nhập Khẩu, Hải quan & Logistics'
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
