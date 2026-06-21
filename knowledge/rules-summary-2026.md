# 2026ルール要約

このメモは公開情報から作る非公式要約。正確な内容は必ず公式ドキュメントと大会運営の案内で確認する。

## 一次情報

- JSAE 2026公式トップ: https://www.jsae.or.jp/jaaic/index/
- JSAE 2026開催概要: https://www.jsae.or.jp/jaaic/index/overview/
- 2026公式ドキュメント: https://automotiveaichallenge.github.io/aichallenge-documentation-racingkart/index.html
- SW部門ルール: https://automotiveaichallenge.github.io/aichallenge-documentation-racingkart/competition/sw-class.html
- AI部門ルール: https://automotiveaichallenge.github.io/aichallenge-documentation-racingkart/competition/ai-class.html
- 2026開発環境: https://github.com/AutomotiveAIChallenge/aichallenge-racingkart

## 概要

- 2026年はSim to Real SW部門とEnd to End AI部門の2部門。
- SW部門はAutoware / ROS 2ベースで、複数台同時走行、V2X、完走順、実車両決勝が重要。
- AI部門はCamera / LiDAR / Wheel Odometryを中心に扱い、実車両決勝はない。
- コミュニティ貢献賞、メディアクリエイティブ賞、OSS貢献賞など、競技順位以外の評価軸もある。
- 公式ドキュメントは更新される可能性があるため、作業前に差分確認する。

## 2026年らしい注目点

- 単独タイムアタックから、複数台同時走行を含むレース形式へ比重が移っている。
- V2X情報により、他車やNPCの状態をどう解釈して戦略に使うかが重要になる。
- AI部門では、走行性能だけでなく、データ、モデル、評価、説明の設計が見られる。
- 勝つ実装だけでなく、環境構築、ログ解析、可視化、解説、OSS貢献も公開価値がある。

## 最初に読む順番

1. 公式トップと開催概要
2. 2026公式ドキュメントのトップ、FAQ、コミュニティ
3. SW部門ルールとAI部門ルール
4. 推奨環境と環境構築手順
5. インターフェース仕様、シミュレーター仕様
6. 開発ガイド、コマンド一覧、サンプルやAI教材

## 未確認・注意

- ルール、提出方法、評価方法は大会中に更新される可能性がある。
- 2025以前のノウハウは参考になるが、2026年のルール・環境とは差分がある。
- 競技で使う提出物、チーム固有戦略、認証情報、ログの生データは公開ナレッジに含めない。
