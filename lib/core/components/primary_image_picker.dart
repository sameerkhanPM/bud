import 'package:key_change_entertainment/core/components/dotted_border/dotted_border.dart';
import 'package:key_change_entertainment/core/components/dotted_border/dotted_border_options.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PrimaryImagePicker extends StatefulWidget {
  final String? currentImageUrl;
  final void Function(PlatformFile?)? onChanged;
  final List<String>? allowedExtensions;
  final double size;

  const PrimaryImagePicker({
    super.key,
    this.currentImageUrl,
    this.onChanged,
    this.allowedExtensions = const ['png', 'jpg', 'jpeg'],
    this.size = 100,
  });

  @override
  State<PrimaryImagePicker> createState() => _PrimaryImagePickerState();
}

class _PrimaryImagePickerState extends State<PrimaryImagePicker> {
  PlatformFile? _selectedFile;

  double get iconSize => widget.size * 0.1;

  void pickWorkspaceLogo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: widget.allowedExtensions,
      withData: true,
      allowMultiple: false,
    );
    if (result != null) {
      setState(() {
        _selectedFile = result.files.first;
      });
      widget.onChanged?.call(_selectedFile!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: widget.size,
      width: widget.size,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
            ),
            clipBehavior: Clip.hardEdge,
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: const Radius.circular(30),
                color: colorScheme.outline.withValues(alpha: 0.5),
                strokeWidth: 1.5,
                dashPattern: const [6, 3],
              ),
              child: _selectedFile != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.memory(
                        _selectedFile!.bytes!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : widget.currentImageUrl != null &&
                          widget.currentImageUrl!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: CachedNetworkImage(
                            imageUrl: widget.currentImageUrl!,
                            width: widget.size,
                            height: widget.size,
                            fit: BoxFit.cover,
                            progressIndicatorBuilder:
                                (context, url, progress) => Skeletonizer(
                              enabled: true,
                              child: SizedBox(
                                width: widget.size,
                                height: widget.size,
                              ),
                            ),
                          ),
                        )
                      : InkWell(
                          onTap: pickWorkspaceLogo,
                          child: Center(
                            child: Icon(
                              Icons.add,
                              color: colorScheme.outline,
                              size: widget.size * 0.3,
                            ),
                          ),
                        ),
            ),
          )

          // 🔲 Outer dotted border
          ,

          // 🖋 Edit button (if existing image)
          if (widget.currentImageUrl != null &&
                  widget.currentImageUrl!.isNotEmpty ||
              _selectedFile != null)
            Positioned(
              top: 5,
              right: 5,
              child: GestureDetector(
                onTap: () {
                  if (_selectedFile != null) {
                    setState(() => _selectedFile = null);
                    widget.onChanged?.call(null);
                  } else {
                    pickWorkspaceLogo();
                  }
                },
                child: CircleAvatar(
                  backgroundColor:
                      _selectedFile != null ? Colors.red : colorScheme.primary,
                  radius: iconSize,
                  child: Icon(
                    _selectedFile != null ? Icons.close : Icons.edit,
                    color: Colors.white,
                    size: iconSize,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
