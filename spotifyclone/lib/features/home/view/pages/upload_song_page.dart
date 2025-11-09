import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spotifyclone/core/theme/app_pallete.dart';
import 'package:spotifyclone/core/utils.dart';
import 'package:spotifyclone/core/widgets/custom_field.dart';
import 'package:spotifyclone/features/home/view/widgets/audio_wavforms.dart';
import 'package:spotifyclone/features/home/viewmodel/home_viewmodel.dart';

class UploadSongPage extends ConsumerStatefulWidget {
  const UploadSongPage({super.key});

  @override
  ConsumerState<UploadSongPage> createState() => _UploadSongPageState();
}

class _UploadSongPageState extends ConsumerState<UploadSongPage> {
  final TextEditingController songNameController = TextEditingController();
  final TextEditingController artistController = TextEditingController();
  Color selectedColor = Pallete.cardColor;
  File? selectedImage;
  File? selectedAudio;
  final formkey = GlobalKey();

  void selectAudio() async {
    final pickedAudio = await pickAudio();
    if (pickedAudio != null) {
      setState(() {
        selectedAudio = pickedAudio;
      });
    }
  }

  void selectImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage;
      });
    }
  }

  @override
  void dispose() {
    artistController.dispose();
    songNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Upload song"),
        actions: [
          IconButton(
            onPressed: () async {
              try {
                if (selectedAudio != null && selectedImage != null) {
                  ref
                      .read(homeViewmodelProvider.notifier)
                      .uploadSong(
                        selectedAudio: selectedAudio!,
                        selectedThumbnail: selectedImage!,
                        songName: songNameController.text,
                        artist: artistController.text,
                        selectedColor: selectedColor,
                      );
                  Navigator.pop(context);
                } else {
                  showSnackBar(context, "Missinfg Fields");
                }
              } catch (e) {
                debugPrint(e.toString());
              }
            },
            icon: Icon(Icons.check),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                GestureDetector(
                  onTap: selectImage,
                  child: selectedImage != null
                      ? SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : DottedBorder(
                          options: RectDottedBorderOptions(
                            color: Pallete.borderColor,
                            dashPattern: [10, 4],
                            strokeCap: StrokeCap.square,
                          ),
                          child: SizedBox(
                            height: 150,
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.folder_open, size: 40),
                                Text(
                                  "Select the Thumnail",
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 40),
                selectedAudio != null
                    ? AudioWavforms(path: selectedAudio!.path)
                    : CustomField(
                        hintText: "pick Song",
                        controller: null,
                        readOnly: true,
                        onTap: selectAudio,
                      ),
                const SizedBox(height: 20),

                CustomField(hintText: 'Artist', controller: artistController),
                SizedBox(height: 15),
                CustomField(
                  hintText: "song Name",
                  controller: songNameController,
                ),
                SizedBox(height: 25),
                ColorPicker(
                  pickersEnabled: {ColorPickerType.wheel: true},
                  color: selectedColor,
                  onColorChanged: (Color color) {
                    setState(() {
                      selectedColor = color;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
