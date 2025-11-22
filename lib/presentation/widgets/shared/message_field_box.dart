import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  const MessageFieldBox({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    final focusNode = FocusNode();

    final colors = Theme.of(context).colorScheme;

    final outlineInput = OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(30),
    );

    final inputDecoration = InputDecoration(
      hintText: 'End your message with a "??"',
      hintStyle: TextStyle(color: Colors.grey.shade600),

      filled: true,
      fillColor: colors.surface.withOpacity(0.9),

      enabledBorder: outlineInput,
      focusedBorder: outlineInput,

      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),

      // Botón de enviar más bonito
      suffixIcon: Container(
        margin: const EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          color: colors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 4,
              offset: const Offset(1, 2),
            ),
          ],
        ),
        child: IconButton(
          padding: EdgeInsets.zero,
          icon: const Icon(Icons.send_rounded, color: Colors.white),
          onPressed: () {
            final textValue = textController.value.text;
            print('button: $textValue');
            textController.clear();
          },
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: TextFormField(
        controller: textController,
        focusNode: focusNode,

        onTapOutside: (_) => focusNode.unfocus(),

        decoration: inputDecoration,

        onFieldSubmitted: (value) {
          print('Submit value $value');
          textController.clear();
          focusNode.requestFocus();
        },
      ),
    );
  }
}
