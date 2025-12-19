import '../common_imports.dart';

class VoteProgressBar extends StatelessWidget {
  final int agreeVotes;
  final int disagreeVotes;

  const VoteProgressBar({
    super.key,
    required this.agreeVotes,
    required this.disagreeVotes,
  });

  @override
  Widget build(BuildContext context) {
    final totalVotes = agreeVotes + disagreeVotes;
    final agreeFraction = totalVotes == 0 ? 0.0 : agreeVotes / totalVotes;
    final disagreeFraction = totalVotes == 0 ? 0.0 : disagreeVotes / totalVotes;

    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      child: Container(
        height: 20,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(6),
        ),
        child: totalVotes == 0
            ? null
            : Stack(
          children: [
            // Red from LEFT
            Align(
              alignment: Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: disagreeFraction,
                alignment: Alignment.centerRight,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.red,
                  ),
                ),
              ),
            ),

            // Green from RIGHT
            Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: agreeFraction,
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.green,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

