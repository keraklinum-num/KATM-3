import '../data/mock_data.dart';
import '../models/models.dart';

abstract class CreditRepository {
  Future<InfoScoreData> getInfoScore();
  Future<List<CreditHistoryItem>> getCreditHistory();
  Future<List<LoanOffer>> getOffers({required bool creditCardsOnly});
  Future<List<ScorePoint>> getScoreDynamics();
  Future<List<BranchItem>> getBranches();
}

class MockCreditRepository implements CreditRepository {
  const MockCreditRepository();

  @override
  Future<InfoScoreData> getInfoScore() async {
    return MockData.infoScore;
  }

  @override
  Future<List<CreditHistoryItem>> getCreditHistory() async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    return MockData.creditHistory;
  }

  @override
  Future<List<LoanOffer>> getOffers({required bool creditCardsOnly}) async {
    return MockData.offers
        .where((offer) => offer.isCreditCard == creditCardsOnly)
        .toList();
  }

  @override
  Future<List<ScorePoint>> getScoreDynamics() async {
    return MockData.scoreDynamics;
  }

  @override
  Future<List<BranchItem>> getBranches() async {
    return MockData.branches;
  }
}
