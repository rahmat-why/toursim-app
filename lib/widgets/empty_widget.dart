class EmptyWidget
    extends StatelessWidget {

  final String message;

  const EmptyWidget({
    super.key,
    required this.message,
  });

  @override
  Widget build(
      BuildContext context) {
    return Center(
      child: Text(
        message,
      ),
    );
  }
}