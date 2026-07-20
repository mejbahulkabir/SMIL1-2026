import 'dart:ffi';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:path/path.dart' as path;

class PdfViewScreen extends StatefulWidget {
  final String url;
  final String date;
  final String chapterName;
  final String noticeForm;
  final bool isDownloade;

  const PdfViewScreen(
      {super.key,
      required this.url,
      required this.date,
      required this.chapterName,
      required this.noticeForm,
      required this.isDownloade});

  @override
  State<PdfViewScreen> createState() => _PdfViewScreenState();
}

class _PdfViewScreenState extends State<PdfViewScreen> {
  String? localPath;
  double posX = 20; // initial horizontal position
  double posY = 500; // initial vertical position
  bool isLandscape = false;

  Future<void> setPortrait() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    setState(() {
      isLandscape = false;
    });
  }

  Future<void> setLandscape() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    setState(() {
      isLandscape = true;
    });
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    setPortrait();
    downloadFile(widget.url, saveToDownloads: false); // just load for viewing
  }

  Future<void> downloadFile(String url, {bool saveToDownloads = true}) async {
    try {
      final response = await http.get(Uri.parse(url));

      Directory dir;
      String fileName = "${widget.chapterName}.pdf";

      if (saveToDownloads) {
        dir = Directory("/storage/emulated/0/Download");
        if (!dir.existsSync()) {
          dir = await getApplicationDocumentsDirectory();
        }
      } else {
        dir = await getApplicationDocumentsDirectory();
        fileName = "temp.pdf";
      }

      final file = File("${dir.path}/$fileName");
      await file.writeAsBytes(response.bodyBytes);

      if (!saveToDownloads) {
        setState(() {
          localPath = file.path;
        });
      } else {
        // Show dialog after download
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                title: const Text(
                  "Download Complete",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("File saved at:"),
                    const SizedBox(height: 8),
                    Text(
                      file.path,
                      style: const TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text("Close"),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      Get.back();
                      // Try to open the folder or file
                      try {
                        if (Platform.isAndroid) {
                          await OpenFilex.open(file.path);
                        } else {
                          // For other platforms
                          await Process.run('xdg-open', [dir.path]);
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Cannot open file: $e")),
                        );
                      }
                    },
                    icon: const Icon(Icons.folder_open, color: Colors.white),
                    label: const Text("View Now"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                    ),
                  ),
                ],
              );
            },
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error downloading PDF: $e")),
        );
      }
    }
  }

  Future<void> _downloadPdfForAndroid({required String url}) async {
    try {
      String? downloadPath = await getDownloadPath();
      if (downloadPath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Unable to access download directory.")),
        );
        return;
      }

      String fileName = path.basename(url);

      // Enqueue download task
      final taskId = await FlutterDownloader.enqueue(
        url: url,
        headers: {},
        savedDir: downloadPath,
        fileName: fileName,
        saveInPublicStorage: true,
        showNotification: true,
        openFileFromNotification: true,
      );

      // Notify user
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Download started...")),
      );

      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text(
                "Download Complete",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("File saved at:"),
                  const SizedBox(height: 8),
                  Text(
                    "$downloadPath/$fileName",
                    style: const TextStyle(
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text("Close"),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    Get.back();
                    try {
                      await OpenFilex.open("$downloadPath/$fileName");
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Cannot open file: $e")),
                      );
                    }
                  },
                  icon: const Icon(Icons.folder_open, color: Colors.white),
                  label: const Text(
                    "View Now",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                  ),
                ),
              ],
            );
          },
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error downloading file: $e")),
        );
      }
    }
  }

  Future<String?> getDownloadPath() async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      } else {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      }
    } catch (err) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error Download $err")),
      );
    }
    return directory?.path;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF4C35),
        centerTitle: true,
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
        ),
        title: Column(
          children: [
            Text(
              widget.chapterName,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Colors.white,
                fontFamily: "Kanit",
              ),
            ),
            Text(
              widget.date,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Colors.white,
                fontFamily: "Kanit",
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: "Portrait",
            onPressed: setPortrait,
            icon: Icon(
              Icons.stay_current_portrait,
              color: !isLandscape ? Colors.white : Colors.white70,
            ),
          ),
          IconButton(
            tooltip: "Landscape",
            onPressed: setLandscape,
            icon: Icon(
              Icons.stay_current_landscape,
              color: isLandscape ? Colors.white : Colors.white70,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: localPath == null
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.deepOrange, width: 4),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                              children: [
                                Container(
                                  decoration: const BoxDecoration(
                                    color: Color(0x3681BCFF),
                                  ),
                                  child: Opacity(
                                    opacity: 0.2,
                                    child: Image.asset(
                                      'assets/images/education_pattern_background.png',
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                                  ),
                                ),
                                SfPdfViewer.file(File(localPath!)),
                              ],
                            ),
                          ),
                        ),
                      ),
              ),

              // Notice Form Text at Bottom
              if (widget.noticeForm.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  color: Colors.orange.shade50,
                  child: Text(
                    widget.noticeForm,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),
            ],
          ),

          // Show Download Button only if isDownloade == true
          if (widget.isDownloade)
            Positioned(
              left: posX,
              top: posY,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    posX += details.delta.dx;
                    posY += details.delta.dy;
                  });
                },
                child: FloatingActionButton(
                  backgroundColor: Colors.deepOrange,
                  onPressed: () {
                    _downloadPdfForAndroid(url: widget.url);
                  },
                  child: const Icon(
                    Icons.download,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
