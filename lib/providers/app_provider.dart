import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../repositories/credit_repository.dart';

class AppProvider extends ChangeNotifier {
  final CreditRepository _repository;

  AppProvider({CreditRepository? repository})
      : _repository = repository ?? const MockCreditRepository();

  InfoScoreData? _infoScore;
  List<ScorePoint> _scoreDynamics = const [];
  List<BranchItem> _branches = const [];
  List<LoanOffer> _cardOffers = const [];
  List<LoanOffer> _microLoanOffers = const [];
  List<CreditHistoryItem> _creditHistory = const [];

  bool _isFreezeEnabled = false;
  bool _isLoadingHistory = false;
  int _mockCardsCount = 2;

  InfoScoreData? get infoScore => _infoScore;
  List<ScorePoint> get scoreDynamics => _scoreDynamics;
  List<BranchItem> get branches => _branches;
  List<LoanOffer> get cardOffers => _cardOffers;
  List<LoanOffer> get microLoanOffers => _microLoanOffers;
  List<CreditHistoryItem> get creditHistory => _creditHistory;
  bool get isFreezeEnabled => _isFreezeEnabled;
  bool get isLoadingHistory => _isLoadingHistory;
  int get mockCardsCount => _mockCardsCount;

  Future<void> loadInitialData() async {
    _infoScore = await _repository.getInfoScore();
    _scoreDynamics = await _repository.getScoreDynamics();
    _branches = await _repository.getBranches();
    _cardOffers = await _repository.getOffers(creditCardsOnly: true);
    _microLoanOffers = await _repository.getOffers(creditCardsOnly: false);
    notifyListeners();
  }

  Future<List<CreditHistoryItem>> fetchCreditHistory() async {
    _isLoadingHistory = true;
    notifyListeners();
    try {
      _creditHistory = await _repository.getCreditHistory();
      return _creditHistory;
    } finally {
      _isLoadingHistory = false;
      notifyListeners();
    }
  }

  void toggleFreeze(bool value) {
    _isFreezeEnabled = value;
    notifyListeners();
  }

  void addMockCard() {
    _mockCardsCount += 1;
    notifyListeners();
  }
}
