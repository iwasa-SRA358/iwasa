# テンプレート

成果物と記録のテンプレート、およびレビュー観点のチェックリストです。プロジェクトでは `docs/team/` に配置されます(配置の方法は [プロンプトの説明](../prompts/README.md#プロジェクトへの配置) を参照)。

テンプレートの章は削らず、該当しない章には「該当なし」と書きます。章がないのか、書き忘れたのかを、レビューで区別できるようにするためです。

## プロジェクトの記録(`project/`)

| テンプレート | 用途 | プロジェクトでの置き場所 |
|---|---|---|
| `status.md` | プロジェクト状況 | `docs/project/status.md` |
| `decisions.md` | 決定ログ | `docs/project/decisions.md` |
| `issues.md` | 課題一覧 | `docs/project/issues.md` |
| `traceability.md` | 対応表(要件 → 設計 → コード → 試験) | `docs/project/traceability.md` |
| `gate-record.md` | ゲート記録 | `docs/project/gate-records/` |
| `review-record.md` | レビュー記録 | `docs/reviews/` |

## 成果物(`deliverables/`)

Web業務系の開発を前提にしています。

| テンプレート | 工程 | プロジェクトでの置き場所 |
|---|---|---|
| `requirements.md` | 要件定義 | `docs/requirements/` |
| `basic-design.md` | 基本設計 | `docs/design/basic/` |
| `detailed-design.md` | 詳細設計 | `docs/design/detailed/` |
| `test-spec.md` | 試験設計 | `docs/test/specs/` |
| `test-report.md` | 試験実施 | `docs/test/reports/` |
| `bug-report.md` | 試験実施 | `docs/bugs/` |
| `release-note.md` | リリース | `docs/release/` |
| `release-procedure.md` | リリース | `docs/release/` |
| `change-request.md` | 変更管理 | `docs/changes/` |

## レビュー観点チェックリスト(`checklists/`)

| チェックリスト | 対象 |
|---|---|
| `review-requirements.md` | 要件定義書 |
| `review-basic-design.md` | 基本設計書 |
| `review-detailed-design.md` | 詳細設計書 |
| `review-code.md` | ソースコード、単体テストコード |
| `review-test-spec.md` | 試験仕様書 |
| `review-test-report.md` | 試験成績書、不具合票 |
| `review-release.md` | リリースノート、リリース手順書 |

チェックリストは、レビューで見落とした問題が後の工程で見つかったときに、その観点を追加して育てます。
