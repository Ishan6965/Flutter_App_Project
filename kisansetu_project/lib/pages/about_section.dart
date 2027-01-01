import 'package:material_ui/material_ui.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    const headingStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    const bodyStyle = TextStyle(fontSize: 16, height: 1.6);

    return Scaffold(
      appBar: AppBar(title: const Text('किसानसेतुको बारेमा')),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('किसानसेतु के हो?', style: headingStyle),
              SizedBox(height: 8),
              Text(
                'किसानसेतु नेपालका किसान र थोक खरिदकर्तालाई सिधै जोड्ने '
                'डिजिटल कृषि थोक बजार हो। यसले गाउँको उब्जनीलाई सहरको '
                'बजारसम्म पुर्‍याउन पुलको काम गर्छ।',
                style: bodyStyle,
              ),
              SizedBox(height: 24),

              Text('हाम्रो उद्देश्य', style: headingStyle),
              SizedBox(height: 8),
              Text(
                'किसानको बजार पहुँच बढाउनु, मूल्यमा पारदर्शिता ल्याउनु र '
                'अनावश्यक बिचौलिया घटाउनु हाम्रो उद्देश्य हो।',
                style: bodyStyle,
              ),
              SizedBox(height: 24),

              Text('मुख्य सुविधाहरू', style: headingStyle),
              SizedBox(height: 8),
              Text(
                '• खाता दर्ता र सुरक्षित प्रवेश\n'
                '• कृषि उपज सूचीमा राख्ने र व्यवस्थापन गर्ने\n'
                '• उपज खोज्ने र छान्ने\n'
                '• मूल्यमा मोलतोल गर्ने\n'
                '• थोकमा अर्डर गर्ने\n'
                '• अर्डरको अवस्था हेर्ने',
                style: bodyStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
