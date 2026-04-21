import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherWorldApp());
}

class WeatherWorldApp extends StatelessWidget {
  const WeatherWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WeatherWorld',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4DA8FF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F7FB),
        useMaterial3: true,
      ),
      home: const WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatelessWidget {
  const WeatherHomePage({super.key});

  static const List<HourlyForecast> hourlyForecast = [
    HourlyForecast(time: 'Now', icon: Icons.wb_sunny_rounded, temperature: '32'),
    HourlyForecast(time: '1 PM', icon: Icons.wb_sunny_outlined, temperature: '33'),
    HourlyForecast(time: '2 PM', icon: Icons.cloud_outlined, temperature: '31'),
    HourlyForecast(time: '3 PM', icon: Icons.thunderstorm_outlined, temperature: '29'),
    HourlyForecast(time: '4 PM', icon: Icons.water_drop_outlined, temperature: '28'),
  ];

  static const List<DailyForecast> weeklyForecast = [
    DailyForecast(day: 'Mon', icon: Icons.wb_sunny_outlined, high: '33', low: '24'),
    DailyForecast(day: 'Tue', icon: Icons.cloud_outlined, high: '30', low: '23'),
    DailyForecast(day: 'Wed', icon: Icons.grain_outlined, high: '27', low: '21'),
    DailyForecast(day: 'Thu', icon: Icons.thunderstorm_outlined, high: '26', low: '20'),
    DailyForecast(day: 'Fri', icon: Icons.wb_cloudy_outlined, high: '29', low: '22'),
  ];

  static const List<WeatherHighlight> highlights = [
    WeatherHighlight(
      title: 'Humidity',
      value: '68%',
      subtitle: 'Comfortable for most of the day',
      icon: Icons.water_drop_outlined,
    ),
    WeatherHighlight(
      title: 'Wind',
      value: '14 km/h',
      subtitle: 'Breeze from the south-west',
      icon: Icons.air_rounded,
    ),
    WeatherHighlight(
      title: 'Rain Chance',
      value: '40%',
      subtitle: 'Keep an umbrella for late afternoon',
      icon: Icons.umbrella_outlined,
    ),
    WeatherHighlight(
      title: 'UV Index',
      value: '6',
      subtitle: 'Moderate, sunscreen is a good idea',
      icon: Icons.wb_sunny_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF8ED0FF),
              Color(0xFFDFF1FF),
              Color(0xFFF6FBFF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'WeatherWorld',
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF11324D),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Lahore, Pakistan',
                          style: textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF486581),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        color: Color(0xFF11324D),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: const Color(0xFF0F4C81),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x220F4C81),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.wb_sunny_rounded,
                              color: Colors.amberAccent,
                              size: 42,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '32',
                            style: textTheme.displayMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              'C',
                              style: textTheme.headlineMedium?.copyWith(
                                color: Colors.white70,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Sunny with light clouds',
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Feels like 35 C  |  H: 33 C  L: 24 C',
                        style: textTheme.bodyLarge?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _SectionTitle(
                  title: 'Today',
                  actionLabel: 'Updated 11:45 AM',
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 130,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: hourlyForecast.length,
                    separatorBuilder: (context, index) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final item = hourlyForecast[index];
                      return _HourlyForecastCard(item: item);
                    },
                  ),
                ),
                const SizedBox(height: 24),
                const _SectionTitle(title: 'Highlights'),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: highlights.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.18,
                  ),
                  itemBuilder: (context, index) {
                    final item = highlights[index];
                    return _HighlightCard(item: item);
                  },
                ),
                const SizedBox(height: 24),
                const _SectionTitle(title: '5-Day Forecast'),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: weeklyForecast
                        .map((item) => _DailyForecastRow(item: item))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    this.actionLabel,
  });

  final String title;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF11324D),
              ),
        ),
        const Spacer(),
        if (actionLabel != null)
          Text(
            actionLabel!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF486581),
                ),
          ),
      ],
    );
  }
}

class _HourlyForecastCard extends StatelessWidget {
  const _HourlyForecastCard({required this.item});

  final HourlyForecast item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            item.time,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF486581),
                  fontWeight: FontWeight.w600,
                ),
          ),
          Icon(
            item.icon,
            color: const Color(0xFF0F4C81),
            size: 28,
          ),
          Text(
            '${item.temperature} C',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF11324D),
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({required this.item});

  final WeatherHighlight item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, color: const Color(0xFF0F4C81)),
          const Spacer(),
          Text(
            item.title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF486581),
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            item.value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF11324D),
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            item.subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF6B7C93),
                ),
          ),
        ],
      ),
    );
  }
}

class _DailyForecastRow extends StatelessWidget {
  const _DailyForecastRow({required this.item});

  final DailyForecast item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              item.day,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF11324D),
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          Icon(item.icon, color: const Color(0xFF0F4C81)),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: const Color(0xFFD6EAF8),
                borderRadius: BorderRadius.circular(999),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: (int.parse(item.high) - int.parse(item.low)) / 20,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF4DA8FF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${item.high} / ${item.low} C',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF486581),
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class HourlyForecast {
  const HourlyForecast({
    required this.time,
    required this.icon,
    required this.temperature,
  });

  final String time;
  final IconData icon;
  final String temperature;
}

class DailyForecast {
  const DailyForecast({
    required this.day,
    required this.icon,
    required this.high,
    required this.low,
  });

  final String day;
  final IconData icon;
  final String high;
  final String low;
}

class WeatherHighlight {
  const WeatherHighlight({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
}
