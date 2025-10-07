import 'package:flutter/material.dart';
import 'package:ultralytics_yolo/yolo.dart';
import 'package:ultralytics_yolo/yolo_view.dart';

void main() => runApp(YOLODemo());

class YOLODemo extends StatefulWidget {
  @override
  _YOLODemoState createState() => _YOLODemoState();
}

class _YOLODemoState extends State<YOLODemo> {
  int detectionCount = 0;
  bool isModelLoaded = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Custom YOLO Live Detection'),
          backgroundColor: Colors.deepPurple,
        ),
        body: Column(
          children: [
            // Real-time camera detection with your custom model
            Expanded(
              child: Stack(
                children: [
                  YOLOView(
                    modelPath: 'custom_model',
                    task: YOLOTask.segment,
                    confidenceThreshold: 0.3,
                    iouThreshold: 0.5,
                    onResult: (results) {
                      if (!isModelLoaded) {
                        setState(() => isModelLoaded = true);
                      }
                      setState(() {
                        detectionCount = results.length;
                      });

                      // Print detailed results
                      if (results.isNotEmpty) {
                        for (var result in results) {
                          print(
                            'Detected: ${result.className} - ${(result.confidence * 100).toStringAsFixed(1)}%',
                          );
                          if (result.mask != null) {
                            print('  • Has segmentation mask');
                          }
                        }
                      }
                    },
                  ),

                  // Loading indicator
                  if (!isModelLoaded)
                    Center(
                      child: Container(
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 16),
                            Text(
                              'Initializing Camera...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Detection counter overlay
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.black87,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.visibility, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Detecting $detectionCount objects',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
