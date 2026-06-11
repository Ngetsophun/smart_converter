// import 'dart:html' as html;
// import 'dart:ui_web' as ui;
// import 'package:flutter/material.dart';
//
// class AdSenseWidget extends StatelessWidget {
//   final String adSlot;
//
//   const AdSenseWidget({
//     super.key,
//     required this.adSlot,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final viewId = 'adsense-$adSlot';
//
//     ui.platformViewRegistry.registerViewFactory(
//       viewId,
//           (int id) {
//         final html.DivElement element = html.DivElement();
//
//         element.setInnerHtml(
//           '''
//           <ins class="adsbygoogle"
//                style="display:block"
//                data-ad-client="ca-pub-3868017385158132"
//                data-ad-slot="$adSlot"
//                data-ad-format="auto"
//                data-full-width-responsive="true"></ins>
//           <script>
//                (adsbygoogle = window.adsbygoogle || []).push({});
//           </script>
//           ''',
//           validator: html.NodeValidatorBuilder()
//             ..allowHtml5()
//             ..allowElement('ins', attributes: ['class', 'style'])
//             ..allowElement('script'),
//         );
//
//         return element;
//       },
//     );
//
//     return SizedBox(
//       height: 100,
//       child: HtmlElementView(
//         viewType: viewId,
//       ),
//     );
//   }
// }
import 'dart:html' as html;
import 'dart:ui_web' as ui;
import 'package:flutter/material.dart';

class AdSenseWidget extends StatefulWidget {
  final String adSlot;

  const AdSenseWidget({
    super.key,
    required this.adSlot,
  });

  @override
  State<AdSenseWidget> createState() => _AdSenseWidgetState();
}

class _AdSenseWidgetState extends State<AdSenseWidget> {
  late final String viewId;

  @override
  void initState() {
    super.initState();

    viewId = 'adsense-${widget.adSlot}';

    // register only once
    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      viewId,
          (int id) {
        final container = html.DivElement()
          ..style.width = '100%'
          ..style.height = '90px'
          ..style.display = 'block';

        final ad = html.Element.tag('ins')
          ..className = 'adsbygoogle'
          ..style.display = 'block'
          ..setAttribute('data-ad-client', 'ca-pub-3868017385158132') // your publisher id
          ..setAttribute('data-ad-slot', widget.adSlot)
          ..setAttribute('data-ad-format', 'auto')
          ..setAttribute('data-full-width-responsive', 'true');

        container.children.add(ad);

        // run ads script AFTER render
        Future.delayed(const Duration(milliseconds: 500), () {
          try {
            html.ScriptElement script = html.ScriptElement()
              ..text = "(adsbygoogle = window.adsbygoogle || []).push({});";
            html.document.body?.append(script);
          } catch (e) {}
        });

        return container;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      width: double.infinity,
      child: HtmlElementView(
        viewType: viewId,
      ),
    );
  }
}