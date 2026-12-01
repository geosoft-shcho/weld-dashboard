import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/pipeline_trace_graph.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/entities/upload_trace.dart';

void main() {
  test('traceQueueBottlenecks counts running and waiting by queue', () {
    final bottlenecks = traceQueueBottlenecks(const [
      TraceSnapshot(
        traceId: '1',
        fileName: 'a.mp4',
        lastEvent: 'postprocess.run',
        status: UploadTraceStatus.running,
        errorMessage: '',
        run: ToolRunSnapshot(
          runId: '10',
          toolId: '',
          status: ToolRunStatus.running,
          errorMessage: '',
          stage: 'postprocess',
          queue: 'postprocess',
          progressPercent: 40,
        ),
      ),
      TraceSnapshot(
        traceId: '2',
        fileName: 'b.mp4',
        lastEvent: 'postprocess.run',
        status: UploadTraceStatus.running,
        errorMessage: '',
        run: ToolRunSnapshot(
          runId: '11',
          toolId: '',
          status: ToolRunStatus.queued,
          errorMessage: '',
          stage: 'postprocess',
          queue: 'postprocess',
          waitReason: ToolRunWaitReason.queueAhead,
          waitAhead: 1,
        ),
      ),
      TraceSnapshot(
        traceId: '3',
        fileName: 'c.bin',
        lastEvent: 'done.searchable',
        status: UploadTraceStatus.done,
        errorMessage: '',
      ),
    ]);

    expect(bottlenecks, hasLength(1));
    expect(bottlenecks.single.queue, 'postprocess');
    expect(bottlenecks.single.running, 1);
    expect(bottlenecks.single.waiting, 1);
  });

  test('tracesInSameQueueOldestFirst orders by run.createdAt', () {
    final older = DateTime.utc(2026, 11, 19, 2, 0);
    final newer = DateTime.utc(2026, 11, 19, 3, 0);
    final ordered = tracesInSameQueueOldestFirst(
      [
        TraceSnapshot(
          traceId: '104',
          fileName: 'new.mp4',
          lastEvent: 'postprocess.run',
          status: UploadTraceStatus.running,
          errorMessage: '',
          run: ToolRunSnapshot(
            runId: '2395',
            toolId: '',
            status: ToolRunStatus.running,
            errorMessage: '',
            stage: 'postprocess',
            queue: 'postprocess',
            createdAt: newer,
          ),
        ),
        TraceSnapshot(
          traceId: '100',
          fileName: 'old.mp4',
          lastEvent: 'postprocess.run',
          status: UploadTraceStatus.running,
          errorMessage: '',
          run: ToolRunSnapshot(
            runId: '2390',
            toolId: '',
            status: ToolRunStatus.running,
            errorMessage: '',
            stage: 'postprocess',
            queue: 'postprocess',
            progressPercent: 55,
            createdAt: older,
          ),
        ),
      ],
      'postprocess',
    );

    expect(ordered.map((t) => t.traceId), ['100', '104']);
  });
}
