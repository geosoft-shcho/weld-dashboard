# 시계열 차트 readoutLabel 표시 제거

## 목표
펼친 시계열 차트 상단의 `_readoutLabel`(시각·I·V·v·rpm 텍스트) UI를 없앤다.

## 먼저 읽을 것
- `lib/src/presentation/features/video_multimodal/widgets/timeseries_clip_chart.dart`

## 현재 상태
- `selectedTimeMs != null`일 때 상단에 `_readoutLabel(...)` Text를 그린다.

## 바꿀 것
- `timeseries_clip_chart.dart`에서 readout Text 위젯 블록을 제거한다.
- 쓰이지 않게 된 `_readoutLabel`·`_nearestPoint`·`_formatValue`와 그에 따른 import를 제거한다.
- `WaveformChannelCharts`에 넘기는 `selectedTimeMs`/`selectedTimeLabel`은 유지한다.

## 복잡한 코드 제거 및 금지
- 새 추상 계층·헬퍼를 만들지 않는다.
- 요청 밖 리팩터·이름 정리·스타일 통일을 하지 않는다.
- ViewModel·차트 콜백·코멘트 마커는 건드리지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과
- 차트 상단에 I/V/v/rpm readout 문구가 없다
