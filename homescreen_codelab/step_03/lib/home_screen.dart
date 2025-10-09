import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

import 'article_screen.dart';
import 'news_data.dart';

// Para Android, el App Group ID no es necesario, lo dejamos vacío.
const String appGroupId = '';
const String iOSWidgetName = 'NewsWidgets';
// MUY IMPORTANTE: Usa el nombre de tu clase de Kotlin que creamos antes.
const String androidWidgetName = 'NewAppWidget';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

void updateHeadline(NewsArticle newHeadline) {
  // Guarda los datos para que el widget los pueda leer
  HomeWidget.saveWidgetData<String>('headline_title', newHeadline.title);
  HomeWidget.saveWidgetData<String>(
    'headline_description',
    newHeadline.description,
  );
  HomeWidget.updateWidget(
    iOSName: iOSWidgetName,
    androidName: androidWidgetName,
  );
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    HomeWidget.setAppGroupId(appGroupId);
    // Carga el primer artículo en el widget al iniciar la app
    final newHeadline = getNewsStories()[0];
    updateHeadline(newHeadline);
  }

  @override
  Widget build(BuildContext context) {
    // El resto del código de tu pantalla principal...
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Stories'),
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, idx) {
          return const Divider();
        },
        itemCount: getNewsStories().length,
        itemBuilder: (context, idx) {
          final article = getNewsStories()[idx];
          return ListTile(
            title: Text(article.title),
            subtitle: Text(article.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return ArticleScreen(article: article);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
