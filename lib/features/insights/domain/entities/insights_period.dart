/// Time range selectable at the top of the Insights screen.
enum InsightsPeriod {
  yesterday('Yesterday'),
  today('Today'),
  tomorrow('Tomorrow'),
  week('Week'),
  month('Month'),
  year('Year');

  const InsightsPeriod(this.label);

  final String label;
}
