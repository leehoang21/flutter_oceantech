import 'package:flutter/material.dart';
import 'package:flutter_oceantech/presentation/widgets/text_filed_widget.dart';

import '../../widgets/textfield_tags/controller.dart';
import '../../widgets/textfield_tags/textfield_tags.dart';

class AttributeTextfiledWidget extends StatefulWidget {
  const AttributeTextfiledWidget({
    super.key,
    required this.onChanged,
    required this.initAttributes,
  });
  final Function(List<(TextEditingController, StringTagController)>) onChanged;
  final List<(String, List<String>)> initAttributes;

  @override
  State<AttributeTextfiledWidget> createState() =>
      _AttributeTextfiledWidgetState();
}

class _AttributeTextfiledWidgetState extends State<AttributeTextfiledWidget> {
  // ignore: prefer_final_fields
  final List<(TextEditingController, StringTagController)> attributes = [
    (TextEditingController(), StringTagController())
  ];

  int length = 1;

  @override
  void initState() {
    if (widget.initAttributes.isNotEmpty) {
      attributes.clear();
      for (var attr in widget.initAttributes) {
        attributes
            .add((TextEditingController(text: attr.$1), StringTagController()));
      }
      length = attributes.length;
    }
    widget.onChanged(attributes);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Expanded(
                    child: TextFieldWidget(
                  maxLines: 1,
                  controller: attributes[i].$1,
                  hintText: "Title",
                )),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 2,
                  child: TextfieldTags(
                    initTags: widget.initAttributes.isNotEmpty
                        ? widget.initAttributes[i].$2
                        : [],
                    controller: attributes[i].$2,
                    hintText: 'Attributes',
                  ),
                ),
                InkWell(
                    onTap: () {
                      setState(() {
                        if (length > 1) {
                          length -= 1;
                          attributes.removeAt(i);
                          widget.onChanged(attributes);
                        }
                      });
                    },
                    child: const Icon(Icons.remove)),
              ],
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
              onTap: () {
                setState(() {
                  if (length < 3) {
                    length += 1;
                    attributes
                        .add((TextEditingController(), StringTagController()));
                    widget.onChanged(attributes);
                  }
                });
              },
              child: const Icon(Icons.add)),
        )
      ],
    );
  }
}
