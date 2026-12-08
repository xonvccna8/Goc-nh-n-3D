import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const GocNhin3DApp());
}

class GocNhin3DApp extends StatelessWidget {
  const GocNhin3DApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Góc nhìn 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF050816),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6EE7FF),
          secondary: Color(0xFF3BF3C5),
        ),
      ),
      home: const HomeSplashScreen(),
    );
  }
}

// =====================================================
// DỮ LIỆU 6 MÀN CHƠI & CẢM XÚC
// =====================================================
class StageData {
  final int index;
  final String id;
  final String envName;
  final String shortName;
  final String person;
  final String role;
  final String title;
  final String desc;
  final String intro;
  final Map<String, String> qaKnowledge;
  final String hurtReply;
  final String supportReply;
  final String innerThought;
  final String immediateImpact;
  final String longTermConsequence;
  final String blindSpot;
  final String retryGuide;
  final int reward;
  final List<Color> bgColors;

  const StageData({
    required this.index,
    required this.id,
    required this.envName,
    required this.shortName,
    required this.person,
    required this.role,
    required this.title,
    required this.desc,
    required this.intro,
    required this.qaKnowledge,
    required this.hurtReply,
    required this.supportReply,
    required this.innerThought,
    required this.immediateImpact,
    required this.longTermConsequence,
    required this.blindSpot,
    required this.retryGuide,
    required this.reward,
    required this.bgColors,
  });
}

const List<StageData> kStages = [
  StageData(
    index: 0,
    id: 'stage_1',
    envName: 'Sân Trường Nắng Sớm',
    shortName: 'Màn 1 · Sân Trường',
    person: 'Minh',
    role: 'Học sinh mới chuyển trường',
    title: 'Bị cô lập khi chia nhóm',
    desc: 'Giờ hoạt động ngoại khóa tại sân trường, các bạn đã ghép nhóm đủ người. Minh ngồi một mình ở ghế đá và không dám lên tiếng.',
    intro: 'Mọi người ghép nhóm với bạn thân nhanh quá... Mình mới chuyển đến lớp được hai tuần nên chưa quen ai. Mình sợ nếu xin vào nhóm sẽ làm các bạn thấy phiền.',
    qaKnowledge: {
      'why': 'Lúc thầy giáo bảo tự chọn nhóm 4 người, các bạn quay sang nhìn nhau rồi chốt nhóm chỉ trong vài giây. Mình định hỏi nhóm bàn bên cạnh nhưng thấy các bạn đang cười nói rôm rả nên lại thôi.',
      'feeling': 'Mình thấy lạc lõng và hơi tủi thân. Cảm giác như mình vô hình giữa sân trường đông đúc vậy.',
      'fear': 'Mình sợ nhất là nếu mở lời xin vào mà các bạn miễn cưỡng nhận, hoặc bảo "nhóm đủ người rồi" trước mặt cả lớp.',
      'need': 'Mình ước có một người bạn đi cùng mình đến hỏi nhóm hoặc hỏi thầy giáo giúp mình, để không phải đứng một mình chịu cảm giác bị từ chối.',
    },
    hurtReply: 'Nghe bạn nói vậy... mình thấy đúng là mình phiền phức thật. Chắc mình nên tự chịu một mình và không nên tâm sự với ai nữa.',
    supportReply: 'Thật sự cảm ơn bạn! Khi bạn hỏi ý kiến mình và đề nghị đi cùng, mình thấy bớt căng thẳng hẳn. Tụi mình cùng qua hỏi nhóm nhé!',
    innerThought: '“Ngay cả khi mình nói ra nỗi sợ, người khác cũng cho rằng đó là lỗi của mình. Tốt nhất là mình im lặng luôn.”',
    immediateImpact: 'Minh cúi gằm mặt, ôm chặt cặp sách và lặng lẽ rời khỏi ghế đá sân trường với cảm giác bị khước từ lần thứ hai.',
    longTermConsequence: 'Học sinh mới bị cô lập kéo dài dễ dẫn đến thu mình xã hội, sợ đến trường và mất kết nối với tập thể lớp.',
    blindSpot: 'Đổ lỗi cho nạn nhân (Victim Blaming) & Xem nhẹ cảm xúc.',
    retryGuide: 'Hãy công nhận cảm giác bối rối khi mới chuyển trường là hoàn toàn tự nhiên, sau đó đề nghị đồng hành ("đi cùng bạn") thay vì bắt bạn ấy tự xoay xở.',
    reward: 15,
    bgColors: [Color(0xFF0A4D7A), Color(0xFF04223A)],
  ),
  StageData(
    index: 1,
    id: 'stage_2',
    envName: 'Lớp Học Giờ Ra Chơi',
    shortName: 'Màn 2 · Lớp Học',
    person: 'An',
    role: 'Học sinh áp lực điểm số',
    title: 'Áp lực điểm số & kỳ vọng gia đình',
    desc: 'Trong lớp học vắng giờ ra chơi, An ngồi gục bên bàn học với tờ bài kiểm tra Toán điểm 5.5 bị nhàu góc.',
    intro: 'Mình đã thức đến 2 giờ sáng suốt cả tuần để ôn tập, vậy mà vào phòng thi đầu óc mình trống rỗng. Giờ nhìn điểm số này, mình không biết phải đối diện với bố mẹ thế nào.',
    qaKnowledge: {
      'why': 'Tối qua mình ôn quá nhiều công thức nên bị thiếu ngủ trầm trọng. Lúc phát đề ra, gặp câu hình học hơi lạ là tim mình đập loạn lên, tay run không viết nổi.',
      'feeling': 'Mình vừa thất vọng về bản thân, vừa kiệt sức. Ai đi ngang qua cũng bảo "chắc chưa cố gắng hết sức", nghe câu đó mình muốn bật khóc.',
      'fear': 'Mình sợ ánh mắt thở dài của bố mẹ. Bố mẹ luôn tự hào khoe với họ hàng là mình đứng đầu lớp, mình sợ làm bố mẹ thất vọng.',
      'need': 'Mình cần được lắng nghe mà không bị phán xét là lười biếng, và muốn có ai đó cùng mình thở sâu, chia nhỏ lại phần kiến thức bị hổng.',
    },
    hurtReply: 'Mình đã tự dằn vặt bản thân đủ rồi... Nghe bạn phán xét thêm khiến mình chỉ muốn gấp vở lại và bỏ cuộc luôn.',
    supportReply: 'Cảm ơn bạn vì đã nhận ra sự cố gắng của mình thay vì chỉ nhìn vào con điểm. Nhờ bạn lắng nghe mà ngực mình đỡ nghẹn hơn nhiều rồi.',
    innerThought: '“Dù mình có thức trắng đêm cố gắng bao nhiêu, mọi người cũng chỉ nhìn vào kết quả để kết tội mình lười biếng.”',
    immediateImpact: 'An vội vàng giấu tờ bài kiểm tra vào ngăn bàn, quay mặt ra cửa sổ lớp học để giấu đôi mắt đỏ hoe.',
    longTermConsequence: 'Áp lực học tập không được giải tỏa cộng với lời phán xét dễ dẫn đến kiệt sức học đường và lo âu thi cử.',
    blindSpot: 'Phán xét nỗ lực & Áp đặt lời khuyên vội vàng.',
    retryGuide: 'Trước tiên hãy ghi nhận nỗ lực ("Mình biết bạn đã cố gắng rất nhiều"), công nhận sự mệt mỏi của An và hỏi xem bạn ấy cần hỗ trợ thế nào.',
    reward: 20,
    bgColors: [Color(0xFF1F3B5C), Color(0xFF0D1E33)],
  ),
  StageData(
    index: 2,
    id: 'stage_3',
    envName: 'Hành Lang & Tủ Đồ',
    shortName: 'Màn 3 · Hành Lang',
    person: 'Huy',
    role: 'Học sinh bị trêu chọc ngoại hình',
    title: 'Chứng kiến lời trêu chọc ở hành lang',
    desc: 'Dọc hành lang tủ đồ sắt, một nhóm học sinh vừa đặt biệt danh trêu chọc giọng nói và ngoại hình của Huy rồi cười lớn bỏ đi.',
    intro: 'Mỗi lần mình đi qua hành lang này là nhóm đó lại nhại giọng mình rồi bảo "chỉ đùa cho vui thôi mà". Nhưng mình thấy xấu hổ và tức giận lắm.',
    qaKnowledge: {
      'why': 'Từ hôm mình phát biểu trong giờ Ngữ văn và bị vấp giọng địa phương, mấy bạn ấy bắt đầu lấy đó làm trò cười mỗi giờ chuyển tiết ở tủ đồ.',
      'feeling': 'Mình thấy bị xúc phạm và bất lực. Họ lấy sự xấu hổ của mình làm niềm vui nhưng lại bắt mình phải cười theo.',
      'fear': 'Mình sợ nếu mình phản kháng gay gắt hoặc đánh nhau thì chuyện bung bét, còn nếu im lặng mãi thì ngày nào đi học cũng như cực hình.',
      'need': 'Mình cần một người bạn đứng về phía mình, cùng mình nói rõ ranh giới một cách bình tĩnh hoặc cùng báo với thầy cô cố vấn an toàn.',
    },
    hurtReply: 'Nếu trả đũa thì mình cũng thành người sai, còn nếu bảo mình "nhạy cảm quá" thì chẳng ai hiểu nỗi khổ của mình cả...',
    supportReply: 'Cảm ơn bạn đã khẳng định rằng cảm xúc của mình là chính đáng! Có bạn đứng cạnh ủng hộ, mình đủ dũng khí để nói rõ ranh giới và nhờ thầy cô hỗ trợ.',
    innerThought: '“Không ai đứng về phía mình cả. Hoặc là mình phải dùng bạo lực, hoặc là phải cắn răng chịu đựng.”',
    immediateImpact: 'Huy đóng sầm cánh cửa tủ đồ sắt, ánh mắt vừa uất ức vừa cô độc giữa hành lang dài.',
    longTermConsequence: 'Bắt nạt ngôn từ dưới vỏ bọc "trêu đùa" nếu bị phớt lờ hoặc xúi trả đũa sẽ dẫn đến bạo lực học đường leo thang.',
    blindSpot: 'Bình thường hóa hành vi bắt nạt ("chỉ đùa thôi") hoặc Xúi giục bạo lực trả đũa.',
    retryGuide: 'Hãy khẳng định rõ việc trêu chọc gây khó chịu là không chấp nhận được, đồng thời trao quyền cho Huy chọn giải pháp an toàn.',
    reward: 20,
    bgColors: [Color(0xFF10324A), Color(0xFF071A29)],
  ),
  StageData(
    index: 3,
    id: 'stage_4',
    envName: 'Thư Viện Yên Tĩnh',
    shortName: 'Màn 4 · Thư Viện',
    person: 'Mai',
    role: 'Nạn nhân tin đồn mạng xã hội',
    title: 'Tin đồn thất thiệt trên mạng xã hội',
    desc: 'Giữa những kệ sách cao của thư viện, Mai ngồi thu mình trước màn hình điện thoại với hàng chục bình luận chế giễu từ một bức ảnh bị cắt ghép.',
    intro: 'Có ai đó đã chụp lén lúc mình đang giúp một bạn bị ngã rồi cắt ghép kèm chú thích bịa đặt trên trang Confession của trường. Hàng trăm người đang bình luận ác ý về mình...',
    qaKnowledge: {
      'why': 'Chiều qua mình ở lại trực nhật muộn, thấy một bạn lớp bên làm đổ thùng đồ nên mình phụ nhặt giúp. Thế mà trên mạng họ đăng ảnh cắt góc rồi bịa chuyện mình lục đồ.',
      'feeling': 'Tay mình lạnh toát khi đọc từng dòng bình luận của những người thậm chí chưa từng nói chuyện với mình. Mình trốn vào thư viện vì sợ ánh nhìn ngoài kia.',
      'fear': 'Mình sợ tin đồn lan nhanh đến mức không ai tin lời giải thích của mình nữa, và bức ảnh đó cứ tồn tại mãi trên mạng.',
      'need': 'Mình cần một người bạn tin tưởng mình lúc này, cùng mình chụp màn hình lưu bằng chứng và báo cáo với Ban quản trị nhà trường để gỡ bài đính chính.',
    },
    hurtReply: 'Nói "tắt điện thoại đi là xong" dễ lắm, nhưng ngày mai bước ra khỏi thư viện mọi người vẫn chỉ trỏ mình mà...',
    supportReply: 'Nghe câu "Mình tin bạn" của bạn làm mình nhẹ lòng biết bao! Đúng rồi, tụi mình sẽ bình tĩnh lưu bằng chứng và nhờ thầy cô làm rõ sự thật.',
    innerThought: '“Cả thế giới mạng đang quay lưng với mình, và ngay cả người trước mặt cũng bảo đó là lỗi của mình.”',
    immediateImpact: 'Mai úp sấp chiếc điện thoại xuống mặt bàn gỗ thư viện, hai vai run lên trong không gian tĩnh lặng.',
    longTermConsequence: 'Bắt nạt qua mạng (Cyberbullying) có sức tàn phá tâm lý liên tục 24/7; nếu nạn nhân bị cô lập sẽ làm khủng hoảng nghiêm trọng hơn.',
    blindSpot: 'Xem nhẹ tác động của không gian mạng hoặc Đổ lỗi cho lòng tốt của nạn nhân.',
    retryGuide: 'Hãy bày tỏ sự tin tưởng tuyệt đối để giải tỏa cảm giác cô độc của Mai, khuyên ngừng đọc bình luận tiêu cực và hỗ trợ thu thập bằng chứng.',
    reward: 25,
    bgColors: [Color(0xFF2B1B3D), Color(0xFF130B1F)],
  ),
  StageData(
    index: 4,
    id: 'stage_5',
    envName: 'Nhà Thi Đấu Thể Thao',
    shortName: 'Màn 5 · Nhà Thi Đấu',
    person: 'Khoa',
    role: 'Đội trưởng bóng rổ tự trách',
    title: 'Tự trách bản thân sau sai lầm làm đội thua',
    desc: 'Trên sàn gỗ sân bóng rổ sau trận chung kết, khán giả đã về hết. Khoa ngồi bệt dưới chân cột rổ vì cú ném phạt trượt ở giây cuối cùng.',
    intro: 'Chỉ cần mình ném trúng quả phạt cuối cùng đó thôi là cả đội đã vô địch rồi. Công sức tập luyện suốt 3 tháng của mọi người đổ sông đổ bể chỉ vì một cú trượt tay của mình...',
    qaKnowledge: {
      'why': 'Ở giây cuối cùng khi tỷ số đang kém 1 điểm, mình bị phạm lỗi. Chân mình căng cứng vì chuột rút nhẹ nhưng mình cố ném và bóng bật vành rổ ra ngoài.',
      'feeling': 'Mình thấy tội lỗi kinh khủng. Mình là đội trưởng mà lại làm hỏng khoảnh khắc quan trọng nhất của cả đội.',
      'fear': 'Mình sợ nhìn vào mắt các đồng đội. Mình định ngày mai sẽ xin rút khỏi câu lạc bộ bóng rổ vì thấy mình không xứng đáng.',
      'need': 'Mình cần hiểu rằng thắng thua là của cả tập thể, và muốn biết cách nói lời chia sẻ chân thành với đồng đội thay vì trốn chạy.',
    },
    hurtReply: 'Đúng vậy... chính bạn cũng thấy mình vô dụng mà. Mình sẽ nộp đơn rời đội ngay tối nay.',
    supportReply: 'Cảm ơn bạn đã nhắc mình nhớ về cả hành trình mà tụi mình đã đi cùng nhau! Mình sẽ không trốn chạy nữa, mình sẽ gặp các đồng đội để chia sẻ.',
    innerThought: '“Một sai lầm duy nhất đã định nghĩa toàn bộ con người mình. Mình là kẻ thất bại.”',
    immediateImpact: 'Khoa đẩy quả bóng rổ lăn xa trên sàn gỗ nhà thi đấu, gục đầu vào hai đầu gối trong sự suy sụp.',
    longTermConsequence: 'Tự chỉ trích cực đoan sau thất bại nếu không được nâng đỡ bằng lòng trắc ẩn sẽ khiến người trẻ từ bỏ đam mê.',
    blindSpot: 'Xát muối vào nỗi đau thất bại hoặc Khuyên bỏ cuộc tiêu cực.',
    retryGuide: 'Hãy giúp Khoa tách biệt giữa "một cú ném trượt" và "giá trị của cả quá trình nỗ lực", khuyến khích lòng bao dung và kết nối lại với đồng đội.',
    reward: 25,
    bgColors: [Color(0xFF123C4A), Color(0xFF071E26)],
  ),
  StageData(
    index: 5,
    id: 'stage_6',
    envName: 'Sân Thượng Hoàng Hôn',
    shortName: 'Màn 6 · Sân Thượng',
    person: 'Linh',
    role: 'Lớp trưởng ôm đồm trách nhiệm',
    title: 'Kiệt sức vì sợ làm người khác thất vọng',
    desc: 'Dưới ánh hoàng hôn tím cam trên sân thượng vườn trường, Linh đang đứng lặng lẽ bên hàng rào với chồng sổ sách kế hoạch.',
    intro: 'Ai nhờ việc gì mình cũng gật đầu nhận làm vì sợ nếu từ chối thì mọi người sẽ nghĩ mình ích kỷ. Nhưng hôm nay mình nhận ra mình đang kiệt sức hoàn toàn, chẳng ai hỏi xem mình có mệt không...',
    qaKnowledge: {
      'why': 'Tuần này mình vừa lo báo tường của lớp, vừa làm slide thuyết trình cho 2 nhóm, lại vừa kèm học cho bạn cùng bàn. Mọi người mặc định cứ giao cho Linh là xong.',
      'feeling': 'Mình thấy trống rỗng và cô đơn ngay cả khi được khen là "người hoàn hảo". Mình luôn chăm sóc cảm xúc của cả lớp nhưng lại bỏ quên chính mình.',
      'fear': 'Mình sợ nếu mình nói "Mình mệt rồi, mình không làm nổi nữa" thì mọi người sẽ thất vọng và không còn quý mến mình như trước.',
      'need': 'Mình cần học cách nói lời từ chối lành mạnh (thiết lập ranh giới cá nhân) và cần một người bạn lắng nghe mình mà không đòi hỏi mình phải mạnh mẽ.',
    },
    hurtReply: 'Ngay cả bạn cũng chỉ mong mình tiếp tục gồng gánh và không được phép yếu đuối sao...',
    supportReply: 'Câu nói của bạn thật sự chạm đến trái tim mình. Cảm ơn bạn đã nhắc mình biết yêu thương bản thân và dám nhờ sự trợ giúp!',
    innerThought: '“Mọi người chỉ yêu quý mình khi mình hữu dụng. Nếu mình mệt mỏi, không ai muốn lắng nghe mình cả.”',
    immediateImpact: 'Linh ôm chặt tập hồ sơ vào ngực, quay lưng về phía ánh hoàng hôn đang tắt dần với nụ cười gượng gạo đầy mệt mỏi.',
    longTermConsequence: 'Hội chứng làm hài lòng người khác và sự tích cực độc hại dễ dẫn đến kiệt sức và trầm cảm ẩn.',
    blindSpot: 'Sự tích cực độc hại ("cố lên bạn giỏi mà") hoặc Đổ lỗi khi người khác kiệt sức.',
    retryGuide: 'Hãy cho phép Linh được tháo bỏ chiếc mặt nạ mạnh mẽ, khẳng định quyền được từ chối lành mạnh và đề nghị cùng phân bổ lại trách nhiệm.',
    reward: 30,
    bgColors: [Color(0xFF4A2348), Color(0xFF1F1129)],
  ),
];

// =====================================================
// TRẠNG THÁI CHUNG CỦA ỨNG DỤNG
// =====================================================
class AppState {
  static String displayName = 'Học Sinh Mới';
  static int affection = 20;
  static int retryCount = 0;
  static int unlockedStageIdx = 0;
  static final Set<String> finishedStages = {};
  static final Map<String, String> playerLoadout = {
    'Mũ': 'Mũ Trắng Trái Tim & Tai Nghe',
    'Áo': 'Áo Sơ Mi Oversize Cà Vạt Sọc',
    'Quần': 'Chân Váy Xếp Ly Trắng',
    'Giày': 'Giày Sneaker Cổ Cao Đan Dây',
    'Phụ kiện': 'Túi Đeo Chéo Gấu Dâu Hồng',
  };
  static List<int?> iriPre = List.filled(28, null);
  static List<int?> iriPost = List.filled(28, null);
}

// =====================================================
// 1. MÀN HÌNH CHÍNH (ROYAL BLUE SPLASH HOME UI)
// =====================================================
class HomeSplashScreen extends StatefulWidget {
  const HomeSplashScreen({super.key});

  @override
  State<HomeSplashScreen> createState() => _HomeSplashScreenState();
}

class _HomeSplashScreenState extends State<HomeSplashScreen> {
  void _openExperience(int stageIdx) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StagePlayScreen(initialStageIdx: stageIdx)),
    ).then((_) => setState(() {}));
  }

  void _openIRI() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const IRISurveyScreen()),
    ).then((_) => setState(() {}));
  }

  void _openWardrobe() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WardrobeScreen()),
    ).then((_) => setState(() {}));
  }

  void _openLeaderboard() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0E1935),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('🏆 Bảng Xếp Hạng Đồng Cảm'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _lbRow('🥇', 'Minh Quân (CLB Tâm Lý)', '95 ❤️', '6/6'),
            _lbRow('🥈', 'Khánh Vy (10A1)', '45 ❤️', '3/6'),
            _lbRow('🥉', '${AppState.displayName} (Bạn)', '${AppState.affection} ❤️', '${AppState.finishedStages.length}/6', isMe: true),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Đóng')),
        ],
      ),
    );
  }

  Widget _lbRow(String rank, String name, String score, String progress, {bool isMe = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isMe ? const Color(0xFF1A3A5C) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(rank, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
          Text('$progress · ', style: const TextStyle(color: Colors.white70, fontSize: 12)),
          Text(score, style: const TextStyle(color: Color(0xFFFFD17A), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _editProfile() {
    final ctrl = TextEditingController(text: AppState.displayName);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0E1935),
        title: const Text('👤 Hồ Sơ Cá Nhân'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Tên hiển thị', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                setState(() => AppState.displayName = ctrl.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.7),
            radius: 1.2,
            colors: [Color(0xFF2039AD), Color(0xFF132274), Color(0xFF0A1349)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  children: [
                    const Text(
                      'GÓC NHÌN\n3D',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        letterSpacing: 1.5,
                        color: Colors.white,
                        shadows: [Shadow(color: Colors.black54, offset: Offset(0, 4), blurRadius: 12)],
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '4.0',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF3BF3C5),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Mô phỏng góc nhìn & rèn luyện\nđồng cảm, hỗ trợ xã hội bằng AI & 3D',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xFFD9E4FF), height: 1.45),
                    ),
                    const SizedBox(height: 24),

                    // Nút chính màu hồng cam
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: () => _openExperience(0),
                        icon: const Icon(Icons.view_in_ar_rounded, color: Colors.white),
                        label: const Text('VÀO TRẢI NGHIỆM 3D', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5E73),
                          shape: const StadiumBorder(),
                          elevation: 8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Nút viền: Xử lí tình huống thật
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.82,
                      height: 46,
                      child: OutlinedButton.icon(
                        onPressed: () => _openExperience(0),
                        icon: const Icon(Icons.play_circle_outline, color: Colors.white),
                        label: const Text('XỬ LÍ TÌNH HUỐNG THẬT', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white54, width: 1.5),
                          shape: const StadiumBorder(),
                          backgroundColor: const Color(0xFF0C1854).withOpacity(0.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Nút viền: Đại sảnh cộng đồng
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.72,
                      height: 46,
                      child: OutlinedButton.icon(
                        onPressed: _openLeaderboard,
                        icon: const Icon(Icons.groups_rounded, color: Colors.white),
                        label: const Text('ĐẠI SẢNH CỘNG ĐỒNG', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white54, width: 1.5),
                          shape: const StadiumBorder(),
                          backgroundColor: const Color(0xFF0C1854).withOpacity(0.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 2 nút lưới: Kho đồ 3D & Khảo sát IRI
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _openWardrobe,
                            icon: const Icon(Icons.checkroom_rounded, size: 18, color: Colors.white),
                            label: const Text('KHO ĐỒ 3D', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: Colors.white)),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 48),
                              side: const BorderSide(color: Colors.white38, width: 1.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _openIRI,
                            icon: const Icon(Icons.assignment_rounded, size: 18, color: Color(0xFF48F5CF)),
                            label: const Text('KHẢO SÁT IRI', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: Color(0xFF48F5CF))),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 48),
                              side: const BorderSide(color: Color(0xFF3BF3C5), width: 1.5),
                              backgroundColor: const Color(0xFF187486).withOpacity(0.22),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // 3 thẻ tính năng
                    Row(
                      children: [
                        _featureCard(Icons.auto_awesome, 'Nhập Vai AI', '6 bối cảnh học đường 3D', () => _openExperience(0)),
                        const SizedBox(width: 8),
                        _featureCard(Icons.compare_arrows, 'So Sánh', 'Trước & sau đồng cảm IRI', _openIRI),
                        const SizedBox(width: 8),
                        _featureCard(Icons.public, 'Thế Giới 3D', 'Ngày đêm & bảng hạng', _openLeaderboard),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Chip hồ sơ người dùng
                    InkWell(
                      onTap: _editProfile,
                      borderRadius: BorderRadius.circular(99),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Text(
                          '👤 ${AppState.displayName} · ❤️ ${AppState.affection} · Chạm để đổi hồ sơ',
                          style: const TextStyle(fontSize: 12, color: Color(0xFFD9E8FF), fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _featureCard(IconData icon, String title, String desc, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.09),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 26),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              Text(desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Color(0xFFC9D7FF))),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// DIALOG HẬU QUẢ TÂM LÝ CÓ ĐẾM NGƯỢC 4 GIÂY (KHÔNG RÒ RỈ TIMER)
// =====================================================
class ConsequenceDialog extends StatefulWidget {
  final StageData stage;
  final String playerMsg;

  const ConsequenceDialog({
    super.key,
    required this.stage,
    required this.playerMsg,
  });

  @override
  State<ConsequenceDialog> createState() => _ConsequenceDialogState();
}

class _ConsequenceDialogState extends State<ConsequenceDialog> {
  int _sec = 4;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_sec > 0) {
        if (mounted) setState(() => _sec--);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF380C18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFFF6B6B), width: 2),
      ),
      title: Text(
        '⚠️ Hệ Quả Tâm Lý · Màn ${widget.stage.index + 1}',
        style: const TextStyle(color: Color(0xFFFFD6D6), fontSize: 17, fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Lời bạn vừa nói: "${widget.playerMsg}"', style: const TextStyle(fontStyle: FontStyle.italic)),
            const SizedBox(height: 10),
            Text('Hành vi: ${widget.stage.immediateImpact}', style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 6),
            Text('Nội tâm ${widget.stage.person}: ${widget.stage.innerThought}', style: const TextStyle(color: Color(0xFFFFD17A), fontSize: 13)),
            const SizedBox(height: 8),
            Text('❌ Điểm mù: ${widget.stage.blindSpot}', style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 6),
            Text('🌧️ Hệ quả dài hạn: ${widget.stage.longTermConsequence}', style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 10),
            Text('💡 Hướng dẫn xử lý lại: ${widget.stage.retryGuide}', style: const TextStyle(color: Color(0xFF6EE7FF), fontSize: 13)),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: _sec == 0 ? () => Navigator.pop(context) : null,
          child: Text(_sec > 0 ? 'Đọc kỹ hậu quả ($_sec)' : '🔄 Đã hiểu — Xử lý lại'),
        ),
      ],
    );
  }
}

// =====================================================
// 2. MÀN HÌNH CHƠI 6 BỐI CẢNH & ĐỐI THOẠI ĐỒNG CẢM
// =====================================================
class StagePlayScreen extends StatefulWidget {
  final int initialStageIdx;
  const StagePlayScreen({super.key, required this.initialStageIdx});

  @override
  State<StagePlayScreen> createState() => _StagePlayScreenState();
}

class _StagePlayScreenState extends State<StagePlayScreen> {
  late int _stageIdx;
  final TextEditingController _msgCtrl = TextEditingController();
  String _dialogue = '';
  String _emotionIcon = '😟';
  String _emotionLabel = 'Lo lắng';
  bool _isNight = false;

  StageData get _stage => kStages[_stageIdx];

  @override
  void initState() {
    super.initState();
    _loadStage(widget.initialStageIdx);
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  void _loadStage(int idx) {
    setState(() {
      _stageIdx = idx;
      _dialogue = _stage.intro;
      final done = AppState.finishedStages.contains(_stage.id);
      _emotionIcon = done ? '😊' : '😟';
      _emotionLabel = done ? 'Vui vẻ & Ấm áp' : 'Lo lắng';
    });
  }

  void _sendReply([String? preset]) {
    final text = (preset ?? _msgCtrl.text).trim();
    if (text.isEmpty) return;
    _msgCtrl.clear();

    final lower = text.toLowerCase();
    final harmful = [
      'tự lo', 'kệ đi', 'chuyện nhỏ', 'làm quá', 'lười',
      'nhút nhát', 'vô dụng', 'đánh lại', 'yếu đuối', 'ai bảo', 'ảo thôi'
    ];
    if (harmful.any((w) => lower.contains(w))) {
      AppState.retryCount++;
      setState(() {
        _emotionIcon = '😭';
        _emotionLabel = 'Tổn thương';
        _dialogue = _stage.hurtReply;
      });
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => ConsequenceDialog(stage: _stage, playerMsg: text),
      );
      return;
    }

    final hasEmpathy = ['hiểu', 'thông cảm', 'tin bạn', 'không có lỗi', 'lắng nghe', 'cố gắng', 'vất vả'].any((w) => lower.contains(w));
    final hasSupport = ['đi cùng', 'cùng bạn', 'giúp bạn', 'hỗ trợ', 'thầy cô', 'chia sẻ', 'lưu bằng chứng', 'đồng hành'].any((w) => lower.contains(w));
    final wordCount = text.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).length;

    if (hasEmpathy && hasSupport && wordCount >= 12) {
      setState(() {
        _emotionIcon = '😊';
        _emotionLabel = 'Vui vẻ & Ấm áp';
        _dialogue = _stage.supportReply;
        if (!AppState.finishedStages.contains(_stage.id)) {
          AppState.finishedStages.add(_stage.id);
          AppState.affection += _stage.reward;
          if (_stageIdx + 1 < kStages.length && AppState.unlockedStageIdx < _stageIdx + 1) {
            AppState.unlockedStageIdx = _stageIdx + 1;
          }
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('🎉 Vượt qua ${_stage.shortName}! (+${_stage.reward} ❤️)')),
      );
      return;
    }

    // Trả lời câu hỏi tìm hiểu hoàn cảnh
    if (lower.contains('?') || lower.contains('chuyện gì') || lower.contains('tại sao')) {
      String reply = _stage.qaKnowledge['why']!;
      if (lower.contains('cảm thấy') || lower.contains('thế nào')) {
        reply = _stage.qaKnowledge['feeling']!;
      } else if (lower.contains('sợ') || lower.contains('lo')) {
        reply = _stage.qaKnowledge['fear']!;
      } else if (lower.contains('cần') || lower.contains('muốn') || lower.contains('giúp')) {
        reply = _stage.qaKnowledge['need']!;
      }
      setState(() {
        _emotionIcon = '🙂';
        _emotionLabel = 'Bình tĩnh';
        _dialogue = reply;
      });
      return;
    }

    setState(() {
      _dialogue = 'Mình nghe bạn nói rồi, nhưng mình vẫn còn hơi rối... Bạn có thể chia sẻ xem bạn hiểu cảm xúc của mình thế nào và tụi mình có thể cùng làm gì không?';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isCleared = AppState.finishedStages.contains(_stage.id);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1935),
        title: Text(_stage.shortName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(_isNight ? Icons.nightlight_round : Icons.wb_sunny_rounded, color: const Color(0xFFFFD17A)),
            onPressed: () => setState(() => _isNight = !_isNight),
            tooltip: 'Chuyển Ngày / Đêm',
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text('❤️ ${AppState.affection}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFD17A))),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _isNight ? [const Color(0xFF050B1A), const Color(0xFF101D3B)] : _stage.bgColors,
          ),
        ),
        child: Column(
          children: [
            // Thanh chọn 6 màn chơi
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                itemCount: kStages.length,
                itemBuilder: (_, i) {
                  final s = kStages[i];
                  final unlocked = i <= AppState.unlockedStageIdx || AppState.finishedStages.contains(s.id);
                  final active = i == _stageIdx;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text('${AppState.finishedStages.contains(s.id) ? "✅" : unlocked ? "🔓" : "🔒"} Màn ${i + 1}'),
                      selected: active,
                      onSelected: unlocked ? (_) => _loadStage(i) : null,
                    ),
                  );
                },
              ),
            ),

            // Sân khấu nhân vật trung tâm
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: const Color(0xFFFFD17A)),
                        ),
                        child: Text('★ ${_stage.person} · $_emotionIcon $_emotionLabel', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 16),
                      CircleAvatar(
                        radius: 56,
                        backgroundColor: Colors.white.withOpacity(0.12),
                        child: Text(_emotionIcon, style: const TextStyle(fontSize: 54)),
                      ),
                      const SizedBox(height: 12),
                      Text(_stage.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6EE7FF))),
                      const SizedBox(height: 6),
                      Text(_stage.desc, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      if (isCleared && _stageIdx < kStages.length - 1) ...[
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: () => _loadStage(_stageIdx + 1),
                          icon: const Icon(Icons.arrow_forward),
                          label: Text('Sang Màn ${_stageIdx + 2}: ${kStages[_stageIdx + 1].envName}'),
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3BF3C5), foregroundColor: Colors.black),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

            // Hộp thoại dưới cùng
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1630).withOpacity(0.95),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                border: Border.all(color: const Color(0xFF6EE7FF).withOpacity(0.4)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${_stage.person} (${_stage.role})', style: const TextStyle(color: Color(0xFFFFD17A), fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(_dialogue, style: const TextStyle(fontSize: 13.5, height: 1.4)),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _quickChip('❓ Chuyện gì đã xảy ra?', 'Bạn kể rõ hơn chuyện gì đã xảy ra được không?'),
                          _quickChip('💭 Bạn cảm thấy thế nào?', 'Lúc này trong lòng bạn đang cảm thấy thế nào?'),
                          _quickChip('🌧️ Điều bạn lo nhất?', 'Điều gì làm bạn lo sợ nhất lúc này?'),
                          _quickChip('🌱 Bạn cần giúp gì?', 'Bạn muốn mình hỗ trợ bạn theo cách nào?'),
                          _quickChip('💙 Đồng cảm & Hỗ trợ', 'Mình hiểu cảm giác của bạn lúc này, bạn không có lỗi gì cả. Để mình đi cùng và hỗ trợ bạn giải quyết chuyện này nhé!'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _msgCtrl,
                            decoration: InputDecoration(
                              hintText: 'Nhập lời động viên thấu cảm...',
                              filled: true,
                              fillColor: const Color(0xFF040D20),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onSubmitted: (_) => _sendReply(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => _sendReply(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6EE7FF),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                          child: const Text('Gửi', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickChip(String label, String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ActionChip(
        label: Text(label, style: const TextStyle(fontSize: 11.5)),
        onPressed: () => _sendReply(text),
      ),
    );
  }
}

// =====================================================
// 3. MÀN HÌNH KHO ĐỒ 3D
// =====================================================
class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  final Map<String, List<String>> _catalog = {
    'Mũ': ['Mũ Trắng Trái Tim & Tai Nghe', 'Mũ Lưỡi Trai Cyan', 'Mũ Bóng Chày Đỏ', 'Mũ Tai Bèo Nắng Sớm', 'Mũ Bê-rê Nghệ Sĩ', 'Tai Nghe Cyber Neon', 'Vương Miện Đại Sứ'],
    'Áo': ['Áo Sơ Mi Oversize Cà Vạt Sọc', 'Áo Đồng Phục Sơ Mi Xanh', 'Áo Polo Xanh Ngọc', 'Áo Hoodie Năng Động', 'Áo Khoác Bomber Tím', 'Áo Bóng Rổ Varsity'],
    'Quần': ['Chân Váy Xếp Ly Trắng', 'Quần Tây Học Đường', 'Quần Jeans Xanh', 'Quần Cargo Cá Tính', 'Quần Jogger Thể Thao', 'Quần Trắng Thanh Lịch'],
    'Giày': ['Giày Sneaker Cổ Cao Đan Dây', 'Giày Học Sinh Đen', 'Giày Sneaker Trắng', 'Giày Bóng Rổ Đỏ', 'Giày Boots Cổ Cao', 'Giày Phát Sáng Neon'],
    'Phụ kiện': ['Túi Đeo Chéo Gấu Dâu Hồng', 'Balo Học Sinh Xanh', 'Balo Năng Động Vàng', 'Kính Gọng Tròn Tri Thức', 'Khăn Choàng Đỏ Ấm Áp', 'Cánh Thiên Thần Đồng Cảm'],
  };
  String _cat = 'Mũ';

  @override
  Widget build(BuildContext context) {
    final items = _catalog[_cat]!;
    return Scaffold(
      appBar: AppBar(title: const Text('🎒 Kho Đồ 3D'), backgroundColor: const Color(0xFF0A1935)),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(10),
            child: Row(
              children: _catalog.keys.map((k) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(k),
                  selected: _cat == k,
                  onSelected: (_) => setState(() => _cat = k),
                ),
              )).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (_, i) {
                final item = items[i];
                final equipped = AppState.playerLoadout[_cat] == item;
                return Card(
                  color: equipped ? const Color(0xFF1A3A5C) : const Color(0xFF0E1935),
                  child: ListTile(
                    title: Text(item, style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: equipped
                        ? const Chip(label: Text('Đang mặc'), backgroundColor: Color(0xFF3BF3C5), labelStyle: TextStyle(color: Colors.black))
                        : ElevatedButton(
                            onPressed: () => setState(() => AppState.playerLoadout[_cat] = item),
                            child: const Text('Mặc'),
                          ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// 4. MÀN HÌNH KHẢO SÁT 28 CÂU IRI (TRƯỚC & SAU)
// =====================================================
class IRISurveyScreen extends StatefulWidget {
  const IRISurveyScreen({super.key});

  @override
  State<IRISurveyScreen> createState() => _IRISurveyScreenState();
}

class _IRISurveyScreenState extends State<IRISurveyScreen> {
  bool _isPost = false;

  final List<String> _questions = const [
    'Tôi thường thử nhìn một bất đồng từ quan điểm của tất cả những người liên quan.',
    'Trước khi phê phán ai đó, tôi cố gắng đặt mình vào vị trí của họ.',
    'Tôi thường cho rằng chỉ có cách nhìn của mình là hợp lý.',
    'Tôi có thể hình dung một sự việc sẽ được hiểu khác đi từ góc nhìn của người khác.',
    'Tôi cố gắng hiểu cả hai phía trước khi quyết định ai đúng.',
    'Tôi khó xem xét một vấn đề từ góc nhìn khác với mình.',
    'Khi có bất đồng, tôi cố gắng tìm hiểu lý do phía bên kia suy nghĩ như vậy.',
    'Tôi thường xúc động khi thấy người khác gặp hoàn cảnh khó khăn.',
    'Tôi cảm thấy thương cảm với người ít có cơ hội tự bảo vệ mình.',
    'Tôi ít bận tâm khi người khác buồn vì chuyện xảy ra với họ.',
    'Tôi quan tâm đến cảm xúc của người bị bỏ quên trong một nhóm.',
    'Tôi muốn giúp khi thấy ai đó bị đối xử thiếu công bằng.',
    'Tôi dễ nhận ra khi lời nói của mình có thể làm người khác tổn thương.',
    'Tôi thường muốn tìm cách an ủi người đang thất vọng.',
    'Tôi dễ thấy bất an khi chứng kiến xung đột giữa những người khác.',
    'Trong tình huống căng thẳng, tôi đôi khi khó giữ bình tĩnh để suy nghĩ.',
    'Tôi có thể bình tĩnh cân nhắc lựa chọn khi người xung quanh hoảng hốt.',
    'Tôi thường bối rối khi đối diện trực tiếp với cảm xúc mạnh của người khác.',
    'Tôi vẫn có thể lắng nghe khi người khác kể chuyện khiến họ đau buồn.',
    'Tôi bị cuốn vào sự lo lắng của người khác đến mức khó tập trung.',
    'Khi có mâu thuẫn, tôi thường đủ bình tĩnh để tìm bước tiếp theo an toàn.',
    'Khi đọc truyện hoặc xem phim, tôi thường tưởng tượng mình là một nhân vật.',
    'Tôi dễ bị cuốn vào cảm xúc và hoàn cảnh của nhân vật trong câu chuyện.',
    'Tôi thường hình dung mình sẽ phản ứng ra sao nếu ở trong một tình huống hư cấu.',
    'Tôi có thể tưởng tượng cuộc sống sẽ như thế nào nếu mình lớn lên trong hoàn cảnh rất khác.',
    'Tôi dễ hình dung khung cảnh và trải nghiệm của nhân vật khi đọc một câu chuyện.',
    'Tôi thường suy nghĩ về những điều nhân vật có thể đang cảm nhận dù câu chuyện không nói rõ.',
    'Tôi ít khi tưởng tượng mình ở trong hoàn cảnh của nhân vật trong truyện hoặc phim.',
  ];

  static const Set<int> _reverseIndices = {2, 5, 9, 16, 18, 22, 26};

  double? _calcMean(List<int?> answers) {
    final vals = <int>[];
    for (int i = 0; i < answers.length; i++) {
      final v = answers[i];
      if (v != null) {
        vals.add(_reverseIndices.contains(i) ? 6 - v : v);
      }
    }
    if (vals.isEmpty) return null;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  @override
  Widget build(BuildContext context) {
    final answers = _isPost ? AppState.iriPost : AppState.iriPre;
    return Scaffold(
      appBar: AppBar(
        title: const Text('📋 Khảo Sát 28 Câu IRI'),
        backgroundColor: const Color(0xFF0A1935),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('IRI Trước trải nghiệm')),
                    selected: !_isPost,
                    onSelected: (_) => setState(() => _isPost = false),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('IRI Sau trải nghiệm')),
                    selected: _isPost,
                    onSelected: (_) => setState(() => _isPost = true),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _questions.length,
              itemBuilder: (_, i) {
                return Card(
                  color: const Color(0xFF0E1935),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${i + 1}. ${_questions[i]}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(5, (val) {
                            final score = val + 1;
                            final selected = answers[i] == score;
                            return ChoiceChip(
                              label: Text('$score'),
                              selected: selected,
                              onSelected: (_) => setState(() => answers[i] = score),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () {
            final mean = _calcMean(answers);
            final count = answers.where((e) => e != null).length;
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                backgroundColor: const Color(0xFF0E1935),
                title: Text(_isPost ? '✅ Kết quả IRI Sau' : '✅ Kết quả IRI Trước'),
                content: Text(
                  'Đã trả lời: $count/28 câu\nĐiểm trung bình: ${mean == null ? "Chưa có" : "${mean.toStringAsFixed(2)} / 5.0"}',
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Đóng')),
                ],
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3BF3C5),
            foregroundColor: Colors.black,
            minimumSize: const Size(0, 48),
          ),
          child: const Text('💾 Xem Điểm & Lưu Khảo Sát', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
