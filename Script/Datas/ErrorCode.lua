local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("ErrorCode", {
  [-1] = {
    ContentDE = "Error desconocido",
    ContentEN = "Unknown error",
    ContentFR = "Erreur inconnue",
    ContentJP = "原因不明のエラー",
    ContentKR = "알 수 없는 오류가 발생했습니다.",
    ContentTC = "未知錯誤",
    ErrorCodeContent = "未知错误",
    ErrorCodeId = -1
  },
  [0] = {
    ContentEN = "No errors",
    ContentFR = "Aucune erreur",
    ContentJP = "エラーなし",
    ContentKR = "오류가 없습니다.",
    ContentTC = "無錯誤",
    ErrorCodeContent = "无错误",
    ErrorCodeId = 0
  },
  [1] = {
    ContentDE = "德语文本测试",
    ContentEN = "System error occurs",
    ContentES = "西语文本测试",
    ContentFR = "Erreur système",
    ContentJP = "システムエラー",
    ContentKR = "시스템 오류",
    ContentTC = "係統錯誤",
    ErrorCodeContent = "系统错误",
    ErrorCodeId = 1
  },
  [2] = {
    ContentEN = "Parameter error occurs. Please check the RPC params",
    ContentFR = "Paramètres incorrects. Veuillez vérifier les paramètres d’appel RPC",
    ContentJP = "パラメータエラー。RPCパラメータを確認してください",
    ContentKR = "파라미터 오류, RPC 호출 파라미터를 확인하세요.",
    ContentTC = "參數錯誤，請檢查RPC調用參數",
    ErrorCodeContent = "参数错误, 请检查RPC调用参数",
    ErrorCodeId = 2
  },
  [4] = {
    ContentEN = "UID offline or does not exist",
    ContentES = "El UID no está en línea o no existe",
    ContentFR = "UID hors ligne ou inexistant",
    ContentJP = "該当するUIDのプレイヤーが見つからない、またはオフラインになっています",
    ContentKR = "유저가 오프라인이거나 존재하지 않습니다.",
    ContentTC = "UID不線上或不存在",
    ErrorCodeContent = "玩家不在线或不存在",
    ErrorCodeId = 4
  },
  [5] = {
    ContentEN = "Asynchronous operation still pending",
    ContentES = "Operación asíncrona pendiente",
    ContentFR = "Opération asynchrone en attente",
    ContentJP = "非同期処理を待つ",
    ContentKR = "비동기 조작, 기다려 주세요.",
    ContentTC = "異步操作需要等待",
    ErrorCodeContent = "异步操作需要等待",
    ErrorCodeId = 5
  },
  [6] = {
    ContentEN = "UID not found",
    ContentES = "UID no encontrado",
    ContentFR = "UID introuvable",
    ContentJP = "このUIDが見つかりません",
    ContentKR = "UID가 존재하지 않습니다.",
    ContentTC = "UID不存在",
    ErrorCodeContent = "UID不存在",
    ErrorCodeId = 6
  },
  [7] = {
    ContentEN = "AccountMgr service not found in cluster",
    ContentES = "No se encontró el servicio AccountMgr en el clúster",
    ContentFR = "Service AccountMgr introuvable dans le cluster",
    ContentJP = "クラスターにAccountMgrがない",
    ContentKR = "클러스터에 AccountMgr가 없습니다.",
    ContentTC = "集群中沒有AccountMgr",
    ErrorCodeContent = "集群中没有AccountMgr",
    ErrorCodeId = 7
  },
  [8] = {
    ContentEN = "RegionOnlineMgr service not found in cluster",
    ContentES = "No se encontró el servicio RegionOnlineMgr en el clúster",
    ContentFR = "Service RegionOnlineMgr introuvable dans le cluster",
    ContentJP = "クラスターに RegionOnlineMgr がありません",
    ContentKR = "클러스터에 RegionOnlineMgr가 없습니다.",
    ContentTC = "集群中沒有RegionOnlineMgr",
    ErrorCodeContent = "集群中没有RegionOnlineMgr",
    ErrorCodeId = 8
  },
  [9] = {
    ContentEN = "Database request timed out",
    ContentES = "Se superó el tiempo de espera de la base de datos",
    ContentFR = "Délai d’attente de la base de données dépassé",
    ContentJP = "データベースタイムアウト",
    ContentKR = "데이터베이스 시간을 초과했습니다.",
    ContentTC = "資料庫超時",
    ErrorCodeContent = "数据库超时",
    ErrorCodeId = 9
  },
  [10] = {
    ContentEN = "ChatChannelMgr service not found in cluster",
    ContentES = "No se encontró el servicio ChatChannelMgr en el clúster",
    ContentFR = "Service ChatChannelMgr introuvable dans le cluster",
    ContentJP = "クラスターにchatchannelmgrがない",
    ContentKR = "클러스터에 chatchannelmgr가 없습니다.",
    ContentTC = "集群中沒有chatchannelmgr",
    ErrorCodeContent = "集群中没有chatchannelmgr",
    ErrorCodeId = 10
  },
  [11] = {
    ContentEN = "OperationHttpMgr service not found in cluster",
    ContentES = "No se encontró el servicio OperationHttpMgr en el clúster",
    ContentFR = "Service OperationHttpMgr introuvable dans le cluster",
    ContentJP = "クラスターに OperationHttpMgr がありません",
    ContentKR = "클러스터에 OperationHttpMgr가 없습니다.",
    ContentTC = "集群中沒有OperationHttpMgr",
    ErrorCodeContent = "集群中没有OperationHttpMgr",
    ErrorCodeId = 11
  },
  [101] = {
    ContentEN = "Area yet to unlock",
    ContentFR = "Zone non débloquée",
    ContentJP = "エリア未解放",
    ContentKR = "해당 지역이 해제되지 않았습니다.",
    ContentTC = "區域未解鎖",
    ErrorCodeContent = "区域未解锁",
    ErrorCodeId = 101
  },
  [102] = {
    ContentEN = "Commission yet to unlock",
    ContentFR = "Niveau non débloqué",
    ContentJP = "依頼未開放",
    ContentKR = "스테이지가 해제되지 않았습니다.",
    ContentTC = "委託未解鎖",
    ErrorCodeContent = "关卡未解锁",
    ErrorCodeId = 102
  },
  [103] = {
    ContentEN = "Chapter yet to unlock",
    ContentFR = "Chapitre non débloqué",
    ContentJP = "ストーリー未解放",
    ContentKR = "챕터가 해제되지 않았습니다.",
    ContentTC = "章節未解鎖",
    ErrorCodeContent = "章节未解锁",
    ErrorCodeId = 103
  },
  [104] = {
    ContentEN = "Currently occupied in a special quest. Complete it to proceed",
    ContentFR = "Histoire en cours. Veuillez d’abord la terminer.",
    ContentJP = "特殊ストーリーが進行中です。先にストーリーを完了しましょう",
    ContentKR = "현재 스페셜 스토리 진행 중입니다. 먼저 스토리를 완료해 주세요.",
    ContentTC = "當前在特殊劇情中，請先完成劇情",
    ErrorCodeContent = "当前在特殊剧情中，请先完成剧情。",
    ErrorCodeId = 104
  },
  [404] = {
    ErrorCodeContent = "404 not found! Please check your network!",
    ErrorCodeId = 404
  },
  [1001] = {
    ContentEN = "This account does not exist, please try again",
    ContentFR = "Ce compte n’existe pas. Veuillez réessayer.",
    ContentJP = "アカウントが存在しないため、再度ログインしてください",
    ContentKR = "존재하지 않는 계정입니다. 다시 로그인하세요",
    ContentTC = "當前帳號不存在，請重新登入",
    ErrorCodeContent = "当前账号不存在，请重新登录",
    ErrorCodeId = 1001
  },
  [1002] = {
    ContentEN = "User verification failed",
    ContentFR = "Échec de la vérification de l’utilisateur",
    ContentJP = "ユーザー認証に失敗しました",
    ContentKR = "사용자 인증 실패",
    ContentTC = "用戶驗證失敗",
    ErrorCodeContent = "用户验证失败",
    ErrorCodeId = 1002
  },
  [1003] = {
    ContentEN = "Session verification failed, please log in again",
    ContentFR = "Échec de la vérification de session. Veuillez vous reconnecter.",
    ContentJP = "セッション認証に失敗しました。再度ログインしてください",
    ContentKR = "대화 인증 실패. 다시 로그인하세요",
    ContentTC = "會話驗證失敗，請重新登入",
    ErrorCodeContent = "会话验证失败，请重新登录",
    ErrorCodeId = 1003
  },
  [1004] = {
    ContentEN = "Failed to create character",
    ContentES = "Error al crear el personaje",
    ContentFR = "Échec de la création du personnage",
    ContentJP = "キャラクター作成エラー",
    ContentKR = "캐릭터 생성 실패",
    ContentTC = "創建角色失敗",
    ErrorCodeContent = "创建角色失败",
    ErrorCodeId = 1004
  },
  [1005] = {
    ContentEN = "Failed to load role data",
    ContentFR = "Échec du chargement du personnage",
    ContentJP = "キャラクターの読み込みに失敗しました",
    ContentKR = "캐릭터 로드 실패",
    ContentTC = "角色載入失敗",
    ErrorCodeContent = "角色加载失败",
    ErrorCodeId = 1005
  },
  [1006] = {
    ContentEN = "Version outdated. Please update to continue.",
    ContentES = "Versión desactualizada. Actualiza para continuar.",
    ContentFR = "Version trop ancienne. Veuillez effectuer la mise à jour.",
    ContentJP = "バージョンが古すぎます。アップデートしてください",
    ContentKR = "새로운 버전이 발견되었습니다. 업데이트를 진행해 주세요.",
    ContentTC = "版本太低,請更新升級",
    ErrorCodeContent = "版本太低,请更新升级",
    ErrorCodeId = 1006
  },
  [1007] = {
    ContentEN = "Please log in again",
    ContentES = "Inicia sesión nuevamente",
    ContentFR = "Veuillez vous reconnecter",
    ContentJP = "再度ログインしてください",
    ContentKR = "다시 로그인하세요.",
    ContentTC = "請重新登入",
    ErrorCodeContent = "请重新登录",
    ErrorCodeId = 1007
  },
  [1008] = {
    ContentEN = "Your role has been suspended due to [%s]. Should you have any questions, please contact Customer Service",
    ContentFR = "Votre personnage a été suspendu pour la raison suivante : [%s]. Pour toute question, contactez le service client.",
    ContentJP = "このキャラクターは[%s]により停止されました。質問があればカスタマーサービスにご連絡ください",
    ContentKR = "안녕하세요. 사용 중이신 캐릭터가 [%s] 사유로 정지되었습니다. 자세한 내용은 고객 센터에 문의하세요",
    ContentTC = "您好，您的角色由於[%s]已被封停，如有疑問，請聯繫客服",
    ErrorCodeContent = "您好，您的角色由于[%s]已被封停，如有疑问，请联系客服",
    ErrorCodeId = 1008
  },
  [1009] = {
    ContentEN = "Your role has been suspended due to [%s]. Should you have any questions, please contact Customer Service",
    ContentFR = "Votre personnage a été suspendu pour la raison suivante : [%s]. Pour toute question, contactez le service client.",
    ContentJP = "このキャラクターは[%s]により停止されました。質問があればカスタマーサービスにご連絡ください",
    ContentKR = "안녕하세요. 사용 중이신 캐릭터가 [%s] 사유로 정지되었습니다. 자세한 내용은 고객 센터에 문의하세요",
    ContentTC = "您好，您的角色由於[%s]已被封停，如有疑問，請聯繫客服",
    ErrorCodeContent = "您好，您的角色由于[%s]已被封停，如有疑问，请联系客服",
    ErrorCodeId = 1009
  },
  [1010] = {
    ContentEN = "Your role has been suspended due to [%s]. Should you have any questions, please contact Customer Service",
    ContentFR = "Votre personnage a été suspendu pour la raison suivante : [%s]. Pour toute question, contactez le service client.",
    ContentJP = "このキャラクターは[%s]により停止されました。質問があればカスタマーサービスにご連絡ください",
    ContentKR = "안녕하세요. 사용 중이신 캐릭터가 [%s] 사유로 정지되었습니다. 자세한 내용은 고객 센터에 문의하세요",
    ContentTC = "您好，您的角色由於[%s]已被封停，如有疑問，請聯繫客服",
    ErrorCodeContent = "您好，您的角色由于[%s]已被封停，如有疑问，请联系客服",
    ErrorCodeId = 1010
  },
  [1011] = {
    ContentEN = "Server unavailable, please log in again",
    ContentFR = "Serveur indisponible. Veuillez vous reconnecter.",
    ContentJP = "このサーバーは利用できません。再度ログインしてください",
    ContentKR = "현재 서버를 이용할 수 없습니다. 다시 로그인하세요",
    ContentTC = "當前伺服器不可用，請重新登入",
    ErrorCodeContent = "当前服务器不可用，请重新登录",
    ErrorCodeId = 1011
  },
  [1012] = {
    ContentEN = "Account mismatch detected, please log in again",
    ContentFR = "Le compte ne correspond pas. Veuillez vous reconnecter.",
    ContentJP = "アカウントと一致していません。再度ログインしてください",
    ContentKR = "계정이 일치하지 않습니다. 다시 로그인하세요",
    ContentTC = "帳號不一致，請重新登入",
    ErrorCodeContent = "账号不一致，请重新登录",
    ErrorCodeId = 1012
  },
  [1013] = {
    ContentEN = "The login queue is full, please try again later",
    ContentFR = "La file d’attente de connexion est pleine. Veuillez réessayer plus tard.",
    ContentJP = "ログイン待機列が満員です。しばらくしてから再度お試しください",
    ContentKR = "접속 대기열이 가득 찼습니다. 잠시 후 다시 시도하세요",
    ContentTC = "登入佇列已滿，請稍候嘗試登入",
    ErrorCodeContent = "登录队列已满，请稍后尝试登录",
    ErrorCodeId = 1013
  },
  [1014] = {
    ContentEN = "The server is experiencing heavy traffic, please try again later",
    ContentFR = "Serveur saturé. Veuillez réessayer plus tard.",
    ContentJP = "サーバーが混雑しています。しばらくしてから再度お試しください",
    ContentKR = "서버가 혼잡합니다. 잠시 후 다시 시도하세요",
    ContentTC = "伺服器繁忙，請稍候嘗試登入",
    ErrorCodeContent = "服务器繁忙，请稍后尝试登录",
    ErrorCodeId = 1014
  },
  [1015] = {
    ContentEN = "You have quit the login queue",
    ContentFR = "Vous avez quitté la file d’attente de connexion",
    ContentJP = "ログイン待機列から抜けました",
    ContentKR = "접속 대기열을 떠났습니다",
    ContentTC = "您已退出登入佇列",
    ErrorCodeContent = "您已退出登录队列",
    ErrorCodeId = 1015
  },
  [1016] = {
    ContentEN = "There's an issue with your account data that's preventing login. Should you have any questions, please contact Customer Service",
    ContentFR = "Données de compte anormales. Connexion impossible. Pour toute question, contactez le service client.",
    ContentJP = "データに異常が発生したため、ログインできませんでした。質問があればカスタマーサービスにご連絡ください",
    ContentKR = "계정 데이터에 오류가 발생해 접속할 수 없습니다. 자세한 내용은 고객 센터에 문의하세요",
    ContentTC = "您的帳號資料異常，無法登入，如有疑問，請聯繫客服",
    ErrorCodeContent = "您的账号数据异常，无法登录，如有疑问，请联系客服",
    ErrorCodeId = 1016
  },
  [1017] = {
    ContentEN = "You've reached the maximum permitted online time",
    ContentES = "Has alcanzado el tiempo máximo de conexión permitido",
    ContentFR = "Temps de jeu maximal atteint",
    ContentJP = "-- オンライン可能時間の上限に達しました",
    ContentKR = "- 접속 제한 시간을 초과했습니다.",
    ContentTC = "-- 您的線上時長已達上限",
    ErrorCodeContent = "-- 您的在线时长已达上限",
    ErrorCodeId = 1017
  },
  [1018] = {
    ContentEN = "Real-name verification failed",
    ContentES = "Falló la verificación de identidad",
    ContentFR = "Échec de la vérification d’identité",
    ContentJP = "-- 実名認証に失敗しました",
    ContentKR = "- 실명 인증 실패",
    ContentTC = "-- 實名認證失敗",
    ErrorCodeContent = "-- 实名认证失败",
    ErrorCodeId = 1018
  },
  [1019] = {
    ContentEN = "New account registration currently closed",
    ContentES = "El registro de nuevas cuentas está cerrado",
    ContentFR = "L’enregistrement de nouveaux comptes est actuellement désactivé",
    ContentJP = "-- 新規アカウント作成が停止しました",
    ContentKR = "- 신규 회원가입이 종료되었습니다.",
    ContentTC = "-- 新帳號註冊已關閉",
    ErrorCodeContent = "-- 新账号注册已关闭",
    ErrorCodeId = 1019
  },
  [1020] = {
    ContentEN = "The real-name information you've submitted failed verification",
    ContentES = "La información de verificación de identidad enviada no fue aprobada",
    ContentFR = "Les informations d’identité que vous avez fournies n’ont pas été validées",
    ContentJP = "-- 提出された実名情報が審査に通りませんでした",
    ContentKR = "- 제출한 실명 정보를 사용할 수 없습니다.",
    ContentTC = "-- 您提交的實名資訊不通過",
    ErrorCodeContent = "-- 您提交的实名信息不通过",
    ErrorCodeId = 1020
  },
  [1021] = {
    ContentEN = "This product is not available in your current region",
    ContentES = "Este producto no está disponible en tu región actual",
    ContentFR = "Ce jeu n’est pas disponible dans votre région actuelle",
    ContentJP = "現在お住まいの地域ではご利用できません",
    ContentKR = "해당 버전은 현재 지역에서 사용할 수 없습니다.",
    ContentTC = "本產品在您當前所在區域不可用",
    ErrorCodeContent = "本产品在您当前所在区域不可用",
    ErrorCodeId = 1021
  },
  [1022] = {
    ContentEN = "Account names cannot include Chinese characters",
    ContentES = "El nombre de cuenta no puede incluir caracteres chinos",
    ContentFR = "Le nom de compte ne peut pas contenir de caractères chinois.",
    ContentJP = "アカウントには中国語を使用できません",
    ContentKR = "계정에 중국어를 입력할 수 없습니다.",
    ContentTC = "帳號不可輸入中文",
    ErrorCodeContent = "账号不可输入中文",
    ErrorCodeId = 1022
  },
  [1023] = {
    ContentEN = "Failed to fetch the server list. Please check your internet connection.",
    ContentES = "Error al obtener la lista de servidores. Verifica tu conexión a internet.",
    ContentFR = "Impossible d’obtenir la liste des serveurs. Veuillez vérifier votre connexion Internet",
    ContentJP = "サーバーリスト取得エラー。ネットワーク接続をご確認ください",
    ContentKR = "서버 리스트 불러오기 실패. 기기의 네트워크 연결 상태를 확인해 주세요.",
    ContentTC = "獲取伺服器清單失敗，請檢查設備的網路連接",
    ErrorCodeContent = "获取服务器列表失败，请检查设备的网络连接",
    ErrorCodeId = 1023
  },
  [1024] = {
    ContentEN = "Fetching server list, please wait...",
    ContentES = "Obteniendo lista de servidores, espera…",
    ContentFR = "Récupération de la liste des serveurs... Veuillez patienter",
    ContentJP = "サーバーリストを取得中です。しばらくお待ちください",
    ContentKR = "서버 리스트를 불러오는 중입니다. 잠시만 기다려 주세요.",
    ContentTC = "正在獲取伺服器列表，請稍候",
    ErrorCodeContent = "正在获取服务器列表，请稍后",
    ErrorCodeId = 1024
  },
  [1025] = {
    ContentEN = "Account name should not be left blank",
    ContentES = "El nombre de cuenta no puede estar vacío",
    ContentFR = "Le nom de compte ne peut pas être vide",
    ContentJP = "アカウント名は入力必須項目です",
    ContentKR = "계정 이름을 비울 수 없습니다.",
    ContentTC = "帳號名不能為空",
    ErrorCodeContent = "账号名不能为空",
    ErrorCodeId = 1025
  },
  [1026] = {
    ContentEN = "Please select a server",
    ContentES = "Selecciona un servidor",
    ContentFR = "Veuillez sélectionner un serveur",
    ContentJP = "サーバーを選択してください",
    ContentKR = "서버를 선택하세요.",
    ContentTC = "請選擇伺服器",
    ErrorCodeContent = "请选择服务器",
    ErrorCodeId = 1026
  },
  [1027] = {
    ContentEN = "You've already completed real-name verification (%s). No further registration is required.",
    ContentES = "Ya completaste la verificación de identidad (%s). No es necesario registrarte nuevamente.",
    ContentFR = "Vous avez déjà complété la vérification d’identité (%s)",
    ContentJP = "すでに実名認証済みです(%s)。再登録する必要はありません",
    ContentKR = "이미 실명 인증(%s)이 완료되었습니다.",
    ContentTC = "你已實名(%s)，無須再次登記",
    ErrorCodeContent = "你已实名(%s)，无须再次登记",
    ErrorCodeId = 1027
  },
  [1028] = {
    ContentEN = "Your account is logged in elsewhere",
    ContentES = "Tu cuenta ya está iniciada en otro lugar",
    ContentFR = "Votre compte est connecté depuis un autre appareil",
    ContentJP = "別の端末からログイン中です",
    ContentKR = "다른 환경에서 로그인했습니다.",
    ContentTC = "您已在別處登入",
    ErrorCodeContent = "您已在别处登录",
    ErrorCodeId = 1028
  },
  [1029] = {
    ContentEN = "Your allotted game time has ended",
    ContentES = "Tu tiempo de juego se ha agotado",
    ContentFR = "Temps de jeu autorisé atteint",
    ContentJP = "ゲーム時間が終了しました",
    ContentKR = "게임 이용 가능 시간이 모두 소진되었습니다.",
    ContentTC = "遊戲時間耗盡",
    ErrorCodeContent = "游戏时间耗尽",
    ErrorCodeId = 1029
  },
  [1030] = {
    ContentEN = "Your trial period has ended. You can continue after completing real-name verification.",
    ContentES = "El periodo de prueba ha terminado. Completa la verificación de identidad para continuar.",
    ContentFR = "Votre période d’essai est terminée. Complétez la vérification d’identité",
    ContentJP = "体験時間が終了しました。実名認証を行ってください",
    ContentKR = "체험 시간이 종료되었습니다. 실명 인증을 진행해 주세요",
    ContentTC = "體驗時間已過，請進行實名認證",
    ErrorCodeContent = "体验时间已过，请进行实名认证",
    ErrorCodeId = 1030
  },
  [1031] = {
    ContentEN = "Verification successful! Please log in again.",
    ContentES = "Verificación completada. Inicia sesión nuevamente.",
    ContentFR = "Vérification réussie. Veuillez vous reconnecter",
    ContentJP = "認証完了です。再度ログインしてください",
    ContentKR = "인증 완료. 다시 로그인하세요.",
    ContentTC = "認證成功，請重新登入",
    ErrorCodeContent = "认证成功，请重新登录",
    ErrorCodeId = 1031
  },
  [1032] = {
    ContentEN = "Invalid ID number format. Please enter a valid 18-digit ID number.",
    ContentES = "Formato de ID inválido. Ingresa un número de identificación válido de 18 dígitos.",
    ContentFR = "Format du numéro d’identification incorrect. Veuillez saisir un numéro valide de 18 chiffres",
    ContentJP = "ご入力の身分証明書番号が間違っています。有効な身分証明書番号を入力してください",
    ContentKR = "신분증 번호 양식이 올바르지 않습니다. 18자리의 실제로 유효한 신분증 번호를 입력해 주세요.",
    ContentTC = "證件號格式不對，請填寫18位真實有效的身份證號",
    ErrorCodeContent = "证件号格式不对，请填写18位真实有效的身份证号",
    ErrorCodeId = 1032
  },
  [1033] = {
    ContentEN = "Please log in again",
    ContentES = "Inicia sesión nuevamente",
    ContentFR = "Veuillez vous reconnecter",
    ContentJP = "再度ログインしてください",
    ContentKR = "다시 로그인하세요.",
    ContentTC = "請重新登入",
    ErrorCodeContent = "请重新登录",
    ErrorCodeId = 1033
  },
  [1034] = {
    ContentEN = "Please log in to the platform SDK first",
    ContentES = "Inicia sesión primero en el SDK de la plataforma",
    ContentFR = "Veuillez d’abord vous connecter au SDK de la plateforme",
    ContentJP = "まずプラットフォームSDKにログインしてください",
    ContentKR = "먼저 채널 SDK에 로그인하세요.",
    ContentTC = "請先登入管道SDK",
    ErrorCodeContent = "请先登录渠道SDK",
    ErrorCodeId = 1034
  },
  [1035] = {
    ContentEN = "Cannot log into the same account from multiple devices",
    ContentES = "No se puede iniciar sesión en la misma cuenta desde varios dispositivos",
    ContentFR = "Connexion au même compte interdite depuis plusieurs appareils",
    ContentJP = "異なるデバイスで同じアカウントにログインはできません",
    ContentKR = "동일 계정을 다른 기기에서 로그인할 수 없습니다.",
    ContentTC = "不允許在不同設備登入同一帳號",
    ErrorCodeContent = "不允许在不同设备登陆同一账号",
    ErrorCodeId = 1035
  },
  [1036] = {
    ContentEN = "Device binding is not permitted",
    ContentES = "No se permite la vinculación de dispositivos",
    ContentFR = "Association de l’appareil refusée",
    ContentJP = "デバイスをバインドできません",
    ContentKR = "디바이스 연동을 거부했습니다.",
    ContentTC = "拒絕綁定設備",
    ErrorCodeContent = "拒绝绑定设备",
    ErrorCodeId = 1036
  },
  [1037] = {
    ContentEN = "Whitelist validation failed",
    ContentES = "Error en la validación de la lista blanca",
    ContentFR = "Échec de la vérification de la liste d’autorisation",
    ContentJP = "ホワイトリストのチェックに失敗しました",
    ContentKR = "화이트리스트 검사에 실패했습니다.",
    ContentTC = "白名單檢查失敗",
    ErrorCodeContent = "白名单检查失败",
    ErrorCodeId = 1037
  },
  [1038] = {
    ContentEN = "Not on the internal whitelist",
    ContentES = "No se encuentra en la lista blanca interna",
    ContentFR = "Non présent dans la liste d’autorisation interne",
    ContentJP = "社内のホワイトリストに登録されていません",
    ContentKR = "내부 화이트리스트에 없습니다.",
    ContentTC = "不在內部白名單",
    ErrorCodeContent = "不在内部白名单",
    ErrorCodeId = 1038
  },
  [1039] = {
    ContentEN = "Patch version too low. Please update to the latest version.",
    ContentES = "Tu versión está desactualizada. Actualiza tu juego a la versión más reciente",
    ContentFR = "Version du correctif trop ancienne. Veuillez mettre à jour",
    ContentJP = "パッチバージョンが古すぎますアップデートしてください",
    ContentKR = "패치 버전이 너무 낮습니다. 업데이트해 주세요.",
    ContentTC = "patchversion太低，請更新升級",
    ErrorCodeContent = "patchversion太低，请更新升级",
    ErrorCodeId = 1039
  },
  [1040] = {
    ContentEN = "Logging in to the target server...",
    ContentES = "Iniciando sesión en el servidor seleccionado",
    ContentFR = "Connexion au serveur cible...",
    ContentJP = "対象サーバーにログイン",
    ContentKR = "목표 서버 로그인",
    ContentTC = "登入目標伺服器",
    ErrorCodeContent = "登录目标服务器",
    ErrorCodeId = 1040
  },
  [2001] = {
    ContentEN = "The character does not exist",
    ContentFR = "Ce personnage n’existe pas",
    ContentJP = "キャラが見つかりません",
    ContentKR = "캐릭터가 존재하지 않습니다",
    ContentTC = "角色不存在",
    ErrorCodeContent = "角色不存在",
    ErrorCodeId = 2001
  },
  [2007] = {
    ContentEN = "Insufficient EXP for character upgrade",
    ContentFR = "Matériaux d’EXP insuffisants pour améliorer le personnage",
    ContentJP = "キャラのレベルアップに必要な経験値が不足しています",
    ContentKR = "캐릭터 레벨업에 필요한 경험치가 부족합니다",
    ContentTC = "角色升級所需經驗不足",
    ErrorCodeContent = "角色升级所需经验材料不足",
    ErrorCodeId = 2007
  },
  [2008] = {
    ContentEN = "Insufficient Coins for character upgrade",
    ContentFR = "Pièces insuffisantes pour améliorer le personnage",
    ContentJP = "キャラのレベルアップに必要な銀貨が不足しています",
    ContentKR = "캐릭터 레벨업에 필요한 은화가 부족합니다",
    ContentTC = "角色升級所需銀幣不足",
    ErrorCodeContent = "角色升级所需铜币不足",
    ErrorCodeId = 2008
  },
  [2009] = {
    ContentEN = "The character has reached the maximum level",
    ContentFR = "Le personnage a atteint le niveau maximum",
    ContentJP = "このキャラクターが最大レベルを超えています",
    ContentKR = "현재 캐릭터의 레벨이 최대 레벨보다 높습니다",
    ContentTC = "當前角色等級大於最大等級",
    ErrorCodeContent = "当前角色等级大于最大等级",
    ErrorCodeId = 2009
  },
  [2010] = {
    ContentEN = "Insufficient Resonance level to Ascend",
    ContentFR = "Niveau d’Aventure insuffisant pour l’ascension du personnage",
    ContentJP = "現在のレゾナンスレベルが限界突破に必要な条件を満たしていません",
    ContentKR = "현재 레조넌스 레벨이 돌파 조건을 충족하지 않습니다",
    ContentTC = "當前和鳴等級不滿足突破需求",
    ErrorCodeContent = "当前历练等级不满足角色突破需求",
    ErrorCodeId = 2010
  },
  [2011] = {
    ContentEN = "Ascending the current character does not require this material",
    ContentFR = "Ce matériau n’est pas requis pour l’ascension de ce personnage",
    ContentJP = "このキャラの限界突破にはこの材料は必要ではありません",
    ContentKR = "현재 캐릭터 돌파는 해당 재료를 필요하지 않습니다",
    ContentTC = "當前角色突破不需要該材料",
    ErrorCodeContent = "当前角色突破不需要该材料",
    ErrorCodeId = 2011
  },
  [2012] = {
    ContentEN = "Insufficient materials to Ascend the character",
    ContentFR = "Matériaux insuffisants pour l’ascension du personnage",
    ContentJP = "キャラの限界突破に必要な材料が不足しています",
    ContentKR = "캐릭터 돌파에 필요한 재료가 부족합니다",
    ContentTC = "角色突破所需要的材料不足",
    ErrorCodeContent = "角色突破所需要的材料不足",
    ErrorCodeId = 2012
  },
  [2013] = {
    ContentEN = "Incorrect character level",
    ContentFR = "Niveau du personnage incorrect",
    ContentJP = "キャラレベルのパラメータが正しくありません",
    ContentKR = "캐릭터 레벨 파라미터가 잘못되었습니다",
    ContentTC = "角色等級參數不正確",
    ErrorCodeContent = "角色等级参数不正确",
    ErrorCodeId = 2013
  },
  [2014] = {
    ContentEN = "Incorrect number of attempts for character Ascension",
    ContentFR = "Nombre d’ascensions du personnage incorrect",
    ContentJP = "キャラの限界突破回数が正しくありません",
    ContentKR = "캐릭터 돌파 횟수가 잘못되었습니다",
    ContentTC = "角色突破次數不正確",
    ErrorCodeContent = "角色突破次数不正确",
    ErrorCodeId = 2014
  },
  [2015] = {
    ContentEN = "The character has reached the maximum Ascension limit",
    ContentFR = "Le personnage a atteint la limite maximale d’ascension",
    ContentJP = "キャラの限界突破レベルは最大まで到達しています",
    ContentKR = "캐릭터가 최대 돌파 한도에 도달했습니다",
    ContentTC = "角色已達最大突破限度",
    ErrorCodeContent = "角色已达最大突破限度",
    ErrorCodeId = 2015
  },
  [2016] = {
    ContentEN = "Insufficient materials to unlock",
    ContentFR = "Matériaux insuffisants pour le déblocage",
    ContentJP = "素材が不足しているため解放できんません",
    ContentKR = "재료가 부족하여 해제할 수 없습니다.",
    ContentTC = "材料不足，無法解鎖",
    ErrorCodeContent = "材料不足，无法解锁",
    ErrorCodeId = 2016
  },
  [2017] = {
    ContentEN = "Name change currently unavailable",
    ContentES = "Cambio de nombre no disponible actualmente",
    ContentFR = "Changement de nom actuellement indisponible",
    ContentJP = "現在はニックネームを変更できません",
    ContentKR = "현재 이름 변경을 할 수 없습니다.",
    ContentTC = "改名時間不允許",
    ErrorCodeContent = "改名时间不允许",
    ErrorCodeId = 2017
  },
  [2018] = {
    ContentEN = "No name change required",
    ContentES = "No es necesario cambiar el nombre",
    ContentFR = "Aucun changement de nom requis",
    ContentJP = "ニックネーム変更の必要はありません",
    ContentKR = "이름 변경이 필요하지 않습니다.",
    ContentTC = "無需改名",
    ErrorCodeContent = "无需改名",
    ErrorCodeId = 2018
  },
  [2019] = {
    ContentEN = "Name length limit exceeded",
    ContentES = "El nombre es demasiado largo",
    ContentFR = "Nom trop long",
    ContentJP = "ニックネームが長すぎます",
    ContentKR = "이름이 너무 깁니다.",
    ContentTC = "名字太長",
    ErrorCodeContent = "名字太长",
    ErrorCodeId = 2019
  },
  [2020] = {
    ContentEN = "Incorrect horn visibility parameters",
    ContentES = "Parámetros de visibilidad de los cuernos incorrectos",
    ContentFR = "Paramètres de visibilité des cornes invalides",
    ContentJP = "キャラクターの角の可視性パラメーターが正しくありません",
    ContentKR = "캐릭터의 각 부분 가시성 파라미터가 올바르지 않습니다.",
    ContentTC = "角色角部可視性參數不正確",
    ErrorCodeContent = "角色角部可视性参数不正确",
    ErrorCodeId = 2020
  },
  [2021] = {
    ContentEN = "Horn visibility conflict detected",
    ContentES = "Conflicto en la visibilidad de los cuernos",
    ContentFR = "Conflit de paramètres de visibilité des cornes",
    ContentJP = "キャラクターの角の可視性に競合が発生しました",
    ContentKR = "캐릭터의 각 부분 가시성에 충돌이 발생했습니다.",
    ContentTC = "角色角部可視性衝突",
    ErrorCodeContent = "角色角部可视性冲突",
    ErrorCodeId = 2021
  },
  [2022] = {
    ContentEN = "Name cannot be empty",
    ContentES = "El nombre no puede estar vacío",
    ContentFR = "Le nom ne peut pas être vide",
    ContentJP = "名前が空です",
    ContentKR = "이름을 입력하세요.",
    ContentTC = "名字為空",
    ErrorCodeContent = "名字为空",
    ErrorCodeId = 2022
  },
  [2023] = {
    ContentEN = "Shared character data not found",
    ContentES = "Información pública del personaje no encontrada",
    ContentFR = "Données communes du personnage introuvables",
    ContentJP = "キャラ共通データが存在しません",
    ContentKR = "캐릭터 공용 데이터가 존재하지 않습니다.",
    ContentTC = "角色公共數據不存在",
    ErrorCodeContent = "角色公共数据不存在",
    ErrorCodeId = 2023
  },
  [2024] = {
    ContentEN = "Invalid colouring configuration: duplicate slot detected",
    ContentES = "Configuración de coloración inválida: se detectó un espacio duplicado",
    ContentFR = "Configuration de teinture invalide : emplacement en doublon",
    ContentJP = "武器の染色部位が正しくありません重複部位が存在します",
    ContentKR = "무기 염색 부위가 올바르지 않습니다. 중복된 위치가 존재합니다.",
    ContentTC = "武器染色部位不正確存在部位重複",
    ErrorCodeContent = "武器染色部位不正确存在部位重复",
    ErrorCodeId = 2024
  },
  [2025] = {
    ContentEN = "Invalid colouring configuration: non-integer value",
    ContentES = "Configuración de coloración inválida: valor no entero",
    ContentFR = "Configuration de teinture invalide : valeur non entière",
    ContentJP = "武器の染色部位が正しくありません数は整数ではありません",
    ContentKR = "무기 염색 부위가 올바르지 않습니다. 정수가 아닙니다.",
    ContentTC = "武器染色部位不正確非整數",
    ErrorCodeContent = "武器染色部位不正确非整数",
    ErrorCodeId = 2025
  },
  [2026] = {
    ContentEN = "Invalid colouring configuration",
    ContentES = "Configuración de coloración inválida",
    ContentFR = "Configuration de teinture invalide",
    ContentJP = "武器の染色部位が正しくありません",
    ContentKR = "무기 염색 부위가 올바르지 않습니다.",
    ContentTC = "武器染色部位不正確",
    ErrorCodeContent = "武器染色部位不正确",
    ErrorCodeId = 2026
  },
  [2027] = {
    ContentEN = "This colour is already applied",
    ContentES = "Este color ya está aplicado",
    ContentFR = "Cette couleur est déjà appliquée",
    ContentJP = "武器現在の色と目標の色が同じです",
    ContentKR = "현재 무기 염색 색상과 신규 색상이 동일합니다.",
    ContentTC = "武器染色當前顏色與新顏色一致",
    ErrorCodeContent = "武器染色当前颜色与新颜色一致",
    ErrorCodeId = 2027
  },
  [2028] = {
    ContentEN = "Character skin not found",
    ContentES = "Aspecto del personaje no encontrado",
    ContentFR = "Apparence de personnage inexistante",
    ContentJP = "該当キャラクタースキンが見つかりません",
    ContentKR = "캐릭터 코스튬이 존재하지 않습니다.",
    ContentTC = "角色皮膚不存在",
    ErrorCodeContent = "角色皮肤不存在",
    ErrorCodeId = 2028
  },
  [2029] = {
    ContentEN = "Character skin not defined in data table",
    ContentES = "El aspecto del personaje no está configurado en la lista de datos",
    ContentFR = "Apparence de personnage non définie dans les données",
    ContentJP = "該当キャラクタースキンがデータリストに存在しません",
    ContentKR = "캐릭터 코스튬 테이블 미설정.",
    ContentTC = "角色皮膚未配表",
    ErrorCodeContent = "角色皮肤未配表",
    ErrorCodeId = 2029
  },
  [2030] = {
    ContentEN = "Invalid skin index",
    ContentES = "Índice de aspecto inválido",
    ContentFR = "Index d’apparence invalide",
    ContentJP = "外見のインデックスが正しくありません",
    ContentKR = "외형 인덱스에 오류가 발생했습니다.",
    ContentTC = "外觀索引錯誤",
    ErrorCodeContent = "外观索引错误",
    ErrorCodeId = 2030
  },
  [2031] = {
    ContentEN = "Maximum number of skins for this character exceeded",
    ContentES = "Se ha excedido el número máximo de aspectos para este personaje",
    ContentFR = "Nombre maximal d’apparences atteint pour ce personnage",
    ContentJP = "キャラクターの外見所持数が上限に達しました",
    ContentKR = "캐릭터가 보유한 외형이 최대 수량을 초과했습니다.",
    ContentTC = "角色擁有的外觀超過最大數量",
    ErrorCodeContent = "角色拥有的外观超过最大数量",
    ErrorCodeId = 2031
  },
  [2032] = {
    ContentEN = "Failed to switch character skin",
    ContentES = "Error al cambiar el aspecto del personaje",
    ContentFR = "Échec du changement d’apparence du personnage",
    ContentJP = "キャラクタースキンの切り替えに失敗しました",
    ContentKR = "캐릭터 코스튬 전환에 실패했습니다.",
    ContentTC = "角色切換皮膚失敗",
    ErrorCodeContent = "角色切换皮肤失败",
    ErrorCodeId = 2032
  },
  [2033] = {
    ContentEN = "Character not acquired. Unable to set skin.",
    ContentES = "Personaje no obtenido. No se puede aplicar el aspecto.",
    ContentFR = "Personnage non obtenu. Impossible de définir une apparence",
    ContentJP = "未所持の共通キャラはスキンを設定できません",
    ContentKR = "CommonChar 캐릭터 미획득, 코스튬을 설정할 수 없습니다.",
    ContentTC = "CommonChar角色未獲取不能設置皮膚",
    ErrorCodeContent = "CommonChar角色未获取不能设置皮肤",
    ErrorCodeId = 2033
  },
  [2034] = {
    ContentEN = "Character skin not found",
    ContentES = "Aspecto del personaje no encontrado",
    ContentFR = "Apparence de personnage inexistante",
    ContentJP = "該当キャラクタースキンが見つかりません",
    ContentKR = "캐릭터 코스튬이 존재하지 않습니다.",
    ContentTC = "角色皮膚不存在",
    ErrorCodeContent = "角色皮肤不存在",
    ErrorCodeId = 2034
  },
  [2035] = {
    ContentEN = "Character already unlocked",
    ContentES = "Personaje ya desbloqueado",
    ContentFR = "Personnage déjà débloqué",
    ContentJP = "このキャラクターは解放されました",
    ContentKR = "캐릭터가 이미 해제되었습니다.",
    ContentTC = "角色已解鎖",
    ErrorCodeContent = "角色已解锁",
    ErrorCodeId = 2035
  },
  [2057] = {
    ContentEN = "No more Additional Weapon Proficiencies can be activated",
    ContentFR = "Nombre maximal d’armes de prédilection supplémentaires actives atteint",
    ContentJP = "現在有効な追加熟練武器が上限を超えています",
    ContentKR = "현재 활성화된 추가 마스터리 무기 최대치를 초과하였습니다.",
    ContentTC = "當前激活的額外精通武器超過上限",
    ErrorCodeContent = "当前激活的额外精通武器超过上限",
    ErrorCodeId = 2057
  },
  [2058] = {
    ContentEN = "This Additional Weapon Proficiency has not been unlocked",
    ContentFR = "Cette arme de prédilection supplémentaire n’est pas débloquée",
    ContentJP = "現在の追加熟練武器は未解放です",
    ContentKR = "현재 추가 마스터리 무기가 해제되지 않았습니다.",
    ContentTC = "當前額外精通武器未解鎖",
    ErrorCodeContent = "当前额外精通武器未解锁",
    ErrorCodeId = 2058
  },
  [2059] = {
    ContentEN = "This Additional Weapon Proficiency does not exist",
    ContentFR = "Cette arme de prédilection supplémentaire n’existe pas",
    ContentJP = "現在の追加熟練武器が存在しません",
    ContentKR = "현재 추가 마스터리 무기가 존재하지 않습니다.",
    ContentTC = "當前額外精通武器不存在",
    ErrorCodeContent = "当前额外精通武器不存在",
    ErrorCodeId = 2059
  },
  [2060] = {
    ContentEN = "Not enough resources to unlock this Additional Weapon Proficiency",
    ContentFR = "Ressources insuffisantes pour le déblocage",
    ContentJP = "現在の追加熟練武器を解放するための素材が不足しています",
    ContentKR = "현재 추가 마스터리 무기 해제에 필요한 자원이 부족합니다.",
    ContentTC = "解鎖當前額外精通武器所需資源不足",
    ErrorCodeContent = "解锁当前额外精通武器所需资源不足",
    ErrorCodeId = 2060
  },
  [2061] = {
    ContentEN = "This Additional Weapon Proficiency is already unlocked",
    ContentFR = "Cette arme de prédilection supplémentaire est déjà débloquée",
    ContentJP = "現在の追加熟練武器はすでに解放済みです",
    ContentKR = "현재 추가 마스터리 무기가 이미 해제되었습니다.",
    ContentTC = "當前額外精通武器已解鎖",
    ErrorCodeContent = "当前额外精通武器已解锁",
    ErrorCodeId = 2061
  },
  [3001] = {
    ContentEN = "The weapon does not exist",
    ContentFR = "Cette arme n’existe pas",
    ContentJP = "この武器が見つかりません",
    ContentKR = "해당 무기가 존재하지 않습니다",
    ContentTC = "該武器不存在",
    ErrorCodeContent = "该武器不存在",
    ErrorCodeId = 3001
  },
  [3002] = {
    ContentEN = "Insufficient Weapon EXP for upgrade",
    ContentFR = "Matériaux d’EXP insuffisants pour améliorer l’arme",
    ContentJP = "武器のレベルアップに必要な経験値が不足しています",
    ContentKR = "무기 레벨업에 필요한 숙련도가 부족합니다",
    ContentTC = "武器升級所需熟練值不足",
    ErrorCodeContent = "武器升级所需经验材料不足",
    ErrorCodeId = 3002
  },
  [3003] = {
    ContentEN = "Insufficient Coins for weapon upgrade",
    ContentFR = "Pièces insuffisantes pour améliorer l’arme",
    ContentJP = "武器のレベルアップに必要な銀貨が不足しています",
    ContentKR = "무기 레벨업에 필요한 은화가 부족합니다",
    ContentTC = "武器升級所需銀幣不足",
    ErrorCodeContent = "武器升级所需铜币不足",
    ErrorCodeId = 3003
  },
  [3004] = {
    ContentEN = "The weapon has reached the maximum level",
    ContentFR = "L’arme a atteint le niveau maximum",
    ContentJP = "この武器は最大レベルに到達しています",
    ContentKR = "현재 무기가 이미 최고 레벨에 도달했습니다",
    ContentTC = "當前武器已達最高等級",
    ErrorCodeContent = "当前武器已达最高等级",
    ErrorCodeId = 3004
  },
  [3005] = {
    ContentEN = "Insufficient Resonance level to Ascend",
    ContentFR = "Niveau d’Aventure insuffisant pour l’ascension de l’arme",
    ContentJP = "現在のレゾナンスレベルが限界突破に必要な条件を満たしていません",
    ContentKR = "현재 레조넌스 레벨이 돌파 조건을 충족하지 않습니다",
    ContentTC = "當前和鳴等級不滿足突破需求",
    ErrorCodeContent = "当前历练等级不满足武器突破需求",
    ErrorCodeId = 3005
  },
  [3006] = {
    ContentEN = "Ascending the current weapon does not require this material",
    ContentFR = "Ce matériau n’est pas requis pour l’ascension de cette arme",
    ContentJP = "この武器の限界突破にはこの材料は必要ではありません",
    ContentKR = "현재 무기 돌파는 해당 재료를 필요하지 않습니다",
    ContentTC = "當前武器突破不需要該材料",
    ErrorCodeContent = "当前武器突破不需要该材料",
    ErrorCodeId = 3006
  },
  [3007] = {
    ContentEN = "Insufficient materials to Ascend the weapon",
    ContentFR = "Matériaux insuffisants pour l’ascension de l’arme",
    ContentJP = "武器の限界突破に必要な材料が不足しています",
    ContentKR = "무기 돌파에 필요한 재료가 부족합니다",
    ContentTC = "武器突破所需要的材料不足",
    ErrorCodeContent = "武器突破所需要的材料不足",
    ErrorCodeId = 3007
  },
  [3008] = {
    ContentEN = "Incorrect weapon level",
    ContentFR = "Niveau de l’arme incorrect",
    ContentJP = "武器レベルのパラメータが正しくありません",
    ContentKR = "무기 레벨 파라미터가 잘못되었습니다",
    ContentTC = "武器等級參數不正確",
    ErrorCodeContent = "武器等级参数不正确",
    ErrorCodeId = 3008
  },
  [3009] = {
    ContentEN = "Weapon type does not exist",
    ContentFR = "Type d’arme inexistant",
    ContentJP = "武器タイプが存在しません",
    ContentKR = "존재하지 않는 무기 유형입니다.",
    ContentTC = "武器類型不存在",
    ErrorCodeContent = "武器类型不存在",
    ErrorCodeId = 3009
  },
  [3010] = {
    ContentEN = "Weapon type does not match",
    ContentES = "El tipo de arma no coincide",
    ContentFR = "Type d’arme incompatible",
    ContentJP = "武器タイプがマッチしません",
    ContentKR = "무기와 유형이 서로 맞지 않습니다.",
    ContentTC = "武器類型不匹配",
    ErrorCodeContent = "武器类型不匹配",
    ErrorCodeId = 3010
  },
  [3011] = {
    ContentEN = "Invalid weapon for enhancement",
    ContentES = "Esta arma no se puede mejorar",
    ContentFR = "Cette arme ne peut pas être améliorée",
    ContentJP = "この武器は強化できません",
    ContentKR = "현재 무기는 강화할 수 없습니다.",
    ContentTC = "當前武器無法進行強化",
    ErrorCodeContent = "当前武器无法进行强化",
    ErrorCodeId = 3011
  },
  [3012] = {
    ContentEN = "Cannot use a non-existent weapon for enhancement",
    ContentES = "No se puede usar un arma inexistente para mejorar",
    ContentFR = "Impossible d’utiliser une arme inexistante pour l’amélioration",
    ContentJP = "存在しない武器は強化に使用できません",
    ContentKR = "존재하지 않는 무기로는 강화할 수 없습니다.",
    ContentTC = "無法使用不存在的武器進行強化",
    ErrorCodeContent = "无法使用不存在的武器进行强化",
    ErrorCodeId = 3012
  },
  [3013] = {
    ContentEN = "Cannot use an equipped weapon for enhancement",
    ContentES = "No se puede usar un arma equipada para mejorar",
    ContentFR = "Impossible d’utiliser une arme équipée pour l’amélioration",
    ContentJP = "装着中の武器は強化に使用できません",
    ContentKR = "장착 중인 무기로는 강화할 수 없습니다.",
    ContentTC = "無法使用正在裝備中的武器進行強化",
    ErrorCodeContent = "无法使用正在装备中的武器进行强化",
    ErrorCodeId = 3013
  },
  [3014] = {
    ContentEN = "Cannot use a locked weapon for enhancement",
    ContentES = "No se puede usar un arma bloqueada para mejorar",
    ContentFR = "Impossible d’utiliser une arme verrouillée pour l’amélioration",
    ContentJP = "ロックされた武器は強化に使用できません",
    ContentKR = "잠긴 무기로는 강화할 수 없습니다.",
    ContentTC = "無法使用鎖定中的武器進行強化",
    ErrorCodeContent = "无法使用锁定中的武器进行强化",
    ErrorCodeId = 3014
  },
  [3015] = {
    ContentEN = "Can only use the same type of weapon for enhancement",
    ContentES = "Solo se pueden usar armas del mismo tipo para mejorar",
    ContentFR = "Vous ne pouvez utiliser que la même arme pour l’amélioration",
    ContentJP = "同じタイプの武器でないとは強化に使用できません",
    ContentKR = "다른 무기로는 강화할 수 없습니다.",
    ContentTC = "無法使用其他武器進行強化",
    ErrorCodeContent = "无法使用其他武器进行强化",
    ErrorCodeId = 3015
  },
  [3017] = {
    ContentEN = "Weapon type does not match",
    ContentES = "El arma no coincide con las etiquetas",
    ContentFR = "Type d’arme incompatible",
    ContentJP = "武器タイプがマッチしません",
    ContentKR = "무기와 유형이 서로 맞지 않습니다.",
    ContentTC = "武器類型不匹配",
    ErrorCodeContent = "武器与tag不匹配",
    ErrorCodeId = 3017
  },
  [3018] = {
    ContentEN = "Invalid part for colouring",
    ContentES = "Parte de coloración inválida",
    ContentFR = "Emplacement de teinture invalide",
    ContentJP = "カラーリングパーツが存在しません",
    ContentKR = "염색할 부위가 존재하지 않습니다.",
    ContentTC = "染色部位不存在",
    ErrorCodeContent = "染色部位不存在",
    ErrorCodeId = 3018
  },
  [3019] = {
    ContentEN = "Invalid Dyes",
    ContentES = "Tinte inválido",
    ContentFR = "Teinture invalide",
    ContentJP = "染料が見つかりません",
    ContentKR = "염료가 존재하지 않습니다.",
    ContentTC = "染劑不存在",
    ErrorCodeContent = "染剂不存在",
    ErrorCodeId = 3019
  },
  [3020] = {
    ContentEN = "Insufficient Dyes",
    ContentES = "Tintes insuficientes",
    ContentFR = "Teinture insuffisante",
    ContentJP = "染料が不足しています",
    ContentKR = "염료가 부족합니다.",
    ContentTC = "染劑不足",
    ErrorCodeContent = "染剂不足",
    ErrorCodeId = 3020
  },
  [3021] = {
    ContentEN = "Current and target colours are the same",
    ContentES = "El color seleccionado es igual al actual",
    ContentFR = "La couleur appliquée est identique à la couleur actuelle",
    ContentJP = "現在と同じ色には染色できません",
    ContentKR = "염색 색상이 현재 색상과 동일합니다.",
    ContentTC = "染色與使用中色彩一致",
    ErrorCodeContent = "染色与当前颜色一致",
    ErrorCodeId = 3021
  },
  [3022] = {
    ContentEN = "Weapon skin not found",
    ContentES = "Aspecto del arma no encontrada",
    ContentFR = "Apparence d’arme inexistante",
    ContentJP = "該当武器スキンが見つかりません",
    ContentKR = "무기 외형이 존재하지 않습니다.",
    ContentTC = "武器外觀不存在",
    ErrorCodeContent = "武器外观不存在",
    ErrorCodeId = 3022
  },
  [3023] = {
    ContentEN = "Weapon ornament not owned",
    ContentES = "Ornamento de arma no obtenido",
    ContentFR = "Ornement d’arme non possédé",
    ContentJP = "武器アクセサリーを所持していません",
    ContentKR = "무기 장식을 보유하고 있지 않습니다.",
    ContentTC = "武器掛飾未擁有",
    ErrorCodeContent = "武器挂饰未拥有",
    ErrorCodeId = 3023
  },
  [3024] = {
    ContentEN = "This ornament is already applied",
    ContentES = "Este Ornamento ya está aplicado",
    ContentFR = "Cet ornement est déjà appliqué",
    ContentJP = "武器現在のアクセサリーと新アクセサリーが同じです",
    ContentKR = "현재 무기 장식이 신규 장식과 동일합니다.",
    ContentTC = "武器當前掛飾與新掛飾一致",
    ErrorCodeContent = "武器当前挂饰与新挂饰一致",
    ErrorCodeId = 3024
  },
  [3025] = {
    ContentEN = "Weapon skin not owned",
    ContentES = "Aspecto de arma no obtenido",
    ContentFR = "Apparence d’arme non possédée",
    ContentJP = "武器スキンを所持していません",
    ContentKR = "무기 코스튬을 보유하고 있지 않습니다.",
    ContentTC = "武器皮膚未擁有",
    ErrorCodeContent = "武器皮肤未拥有",
    ErrorCodeId = 3025
  },
  [3026] = {
    ContentEN = "This skin is already applied",
    ContentES = "Este aspecto ya está aplicado",
    ContentFR = "Cette apparence est déjà appliquée",
    ContentJP = "武器現在のスキンと新スキンが同じです",
    ContentKR = "현재 무기 코스튬이 신규 코스튬과 동일합니다.",
    ContentTC = "武器當前皮膚與新皮膚一致",
    ErrorCodeContent = "武器当前皮肤与新皮肤一致",
    ErrorCodeId = 3026
  },
  [3027] = {
    ContentEN = "Weapon skin data not found",
    ContentES = "Datos de aspecto de arma no encontrados",
    ContentFR = "Données d’apparence d’arme introuvables",
    ContentJP = "武器のスキン情報が存在しません",
    ContentKR = "무기 코스튬 정보가 존재하지 않습니다.",
    ContentTC = "武器皮膚信息不存在",
    ErrorCodeContent = "武器皮肤信息不存在",
    ErrorCodeId = 3027
  },
  [3028] = {
    ContentEN = "The selected skin is not applicable to this weapon",
    ContentES = "El aspecto seleccionado no es compatible con el arma",
    ContentFR = "Cette apparence ne peut pas être appliquée à cette arme",
    ContentJP = "武器スキンには適用されません",
    ContentKR = "무기 코스튬을 적용할 수 없습니다.",
    ContentTC = "武器皮膚不適用",
    ErrorCodeContent = "武器皮肤不适用",
    ErrorCodeId = 3028
  },
  [3029] = {
    ContentEN = "Bulk disassembly failed",
    ContentES = "Error al desensamblar en lote",
    ContentFR = "Échec du recyclage multiple",
    ContentJP = "武器の一括分解に失敗しました",
    ContentKR = "무기 일괄 분해에 실패했습니다.",
    ContentTC = "批量分解武器失敗",
    ErrorCodeContent = "批量分解武器失败",
    ErrorCodeId = 3029
  },
  [3030] = {
    ContentEN = "This weapon is selected as smelting material",
    ContentES = "Esta arma está seleccionada como material de fusión",
    ContentFR = "Cette arme est sélectionnée comme matériau de fusion",
    ContentJP = "該当武器は製錬に使用されてます",
    ContentKR = "무기 용해 시 소모되는 무기에 현재 무기가 포함되어 있습니다.",
    ContentTC = "武器熔煉所消耗的武器包含當前武器",
    ErrorCodeContent = "武器熔炼所消耗的武器包含当前武器",
    ErrorCodeId = 3030
  },
  [3031] = {
    ContentEN = "This weapon is already being forged",
    ContentES = "Esta arma ya está siendo forjada",
    ContentFR = "Cette arme est déjà en cours de forge",
    ContentJP = "該当武器はすでに製造されてます",
    ContentKR = "해당 무기는 이미 주조 중입니다.",
    ContentTC = "該武器已經在鑄造中",
    ErrorCodeContent = "该武器已经在铸造中",
    ErrorCodeId = 3031
  },
  [3032] = {
    ContentEN = "Failed to disassemble weapon",
    ContentES = "Error al desensamblar el arma",
    ContentFR = "Échec du recyclage de l’arme",
    ContentJP = "武器の分解に失敗しました",
    ContentKR = "무기 분해에 실패했습니다.",
    ContentTC = "武器分解失敗",
    ErrorCodeContent = "武器分解失败",
    ErrorCodeId = 3032
  },
  [3033] = {
    ContentEN = "Invalid weapon colouring scheme",
    ContentES = "Conjunto de coloración de arma inválido",
    ContentFR = "Schéma de teinture d’arme invalide",
    ContentJP = "武器のカラーリングプランが正しくありません",
    ContentKR = "무기 염색 플랜이 올바르지 않습니다.",
    ContentTC = "武器染色顏色方案不正確",
    ErrorCodeContent = "武器染色颜色方案不正确",
    ErrorCodeId = 3033
  },
  [3034] = {
    ContentEN = "This Colouring Preset is already applied",
    ContentES = "El arma ya tiene aplicado este conjunto de coloración",
    ContentFR = "Ce schéma de teinture est déjà appliqué",
    ContentJP = "武器現在のカラーリングプランと新カラーリングプランが同じです",
    ContentKR = "현재 무기 염색 플랜이 신규 플랜과 동일합니다.",
    ContentTC = "武器當前染色方案與新方案一致",
    ErrorCodeContent = "武器当前染色方案与新方案一致",
    ErrorCodeId = 3034
  },
  [3037] = {
    ContentEN = "Selected weapon is not a Calamity Weapon",
    ContentES = "El arma actual no es un arma de calamidad",
    ContentFR = "Cette arme n’est pas une Arme de calamité",
    ContentJP = "カラミティアームズではありません",
    ContentKR = "재앙 무기가 아닙니다.",
    ContentTC = "當前武器不是災厄武器",
    ErrorCodeContent = "当前武器不是灾厄武器",
    ErrorCodeId = 3037
  },
  [3038] = {
    ContentEN = "Calamity Smelting is already at max level",
    ContentES = "Se alcanzó el nivel máximo de fundición de calamidad",
    ContentFR = "Niveau maximal de Fusion de calamité atteint",
    ContentJP = "災厄製錬最大レベルまで達しています",
    ContentKR = "재앙 용해가 최대 레벨입니다.",
    ContentTC = "達到災厄熔煉最大等級",
    ErrorCodeContent = "达到灾厄熔炼最大等级",
    ErrorCodeId = 3038
  },
  [3039] = {
    ContentEN = "This Calamity Smelting level has not been unlocked",
    ContentES = "El nivel actual de fundición de calamidad aún no está desbloqueado",
    ContentFR = "Niveau actuel de Fusion de calamité non débloqué",
    ContentJP = "災厄製錬レベル未解放",
    ContentKR = "재앙 용해 레벨이 해제되지 않았습니다.",
    ContentTC = "當前災厄熔煉等級未解鎖",
    ErrorCodeContent = "当前灾厄熔炼等级未解锁",
    ErrorCodeId = 3039
  },
  [3040] = {
    ContentEN = "Insufficient materials to activate this Smelting level",
    ContentES = "No hay materiales suficientes para activar el nivel de fundición",
    ContentFR = "Matériaux insuffisants pour activer le niveau de Fusion de calamité",
    ContentJP = "製錬レベル解放に必要な素材が不足しています",
    ContentKR = "용해 레벨 활성화에 필요한 재료가 부족합니다.",
    ContentTC = "激活熔煉等級所需素材不足",
    ErrorCodeContent = "激活熔炼等级所需素材不足",
    ErrorCodeId = 3040
  },
  [3041] = {
    ContentEN = "Calamity Furnace is already at max level",
    ContentES = "Se alcanzó el nivel máximo del Horno de calamidad",
    ContentFR = "Niveau maximal du Fourneau de calamité atteint",
    ContentJP = "災厄の炉最大レベルまで達しています",
    ContentKR = "재앙의 용광로가 최대 레벨입니다.",
    ContentTC = "達到災厄熔爐最大等級",
    ErrorCodeContent = "达到灾厄熔炉最大等级",
    ErrorCodeId = 3041
  },
  [3042] = {
    ContentEN = "The Calamity Furnace quest for this level is not complete",
    ContentES = "Aún no se completan las misiones del nivel actual del Horno de calamidad",
    ContentFR = "Missions du Fourneau de calamité non complétées",
    ContentJP = "災厄の炉クエスト未完了",
    ContentKR = "현재 레벨의 재앙의 용광로 퀘스트가 완료되지 않았습니다.",
    ContentTC = "當前等級災厄熔爐任務未完成",
    ErrorCodeContent = "当前等级灾厄熔炉任务未完成",
    ErrorCodeId = 3042
  },
  [3043] = {
    ContentEN = "Invalid Potential",
    ContentES = "Potencial no válido",
    ContentFR = "Potentiel invalide",
    ContentJP = "無効な潜在能力です",
    ContentKR = "유효하지 않은 잠재력입니다.",
    ContentTC = "無效的潛能",
    ErrorCodeContent = "无效的潜能",
    ErrorCodeId = 3043
  },
  [3044] = {
    ContentEN = "Calamity Weapon does not match",
    ContentES = "El arma de calamidad no coincide",
    ContentFR = "Arme de calamité incompatible",
    ContentJP = "カラミティアームズが一致しません",
    ContentKR = "일치하지 않는 재앙 무기입니다.",
    ContentTC = "災厄武器不匹配",
    ErrorCodeContent = "灾厄武器不匹配",
    ErrorCodeId = 3044
  },
  [3045] = {
    ContentEN = "This Potential has not been unlocked",
    ContentES = "Potencial no desbloqueado",
    ContentFR = "Potentiel non débloqué",
    ContentJP = "潜在能力がまだ解放されていません",
    ContentKR = "잠재력이 해제되지 않았습니다.",
    ContentTC = "潛能未解鎖",
    ErrorCodeContent = "潜能未解锁",
    ErrorCodeId = 3045
  },
  [3046] = {
    ContentEN = "Calamity Furnace level is too low",
    ContentES = "Nivel insuficiente del Horno de calamidad",
    ContentFR = "Niveau du Fourneau de calamité insuffisant",
    ContentJP = "災厄の炉レベルがたりません",
    ContentKR = "재앙의 용광로 레벨이 부족합니다.",
    ContentTC = "災厄熔爐等級不足",
    ErrorCodeContent = "灾厄熔炉等级不足",
    ErrorCodeId = 3046
  },
  [3047] = {
    ContentEN = "Insufficient materials to activate this Potential",
    ContentES = "No hay materiales suficientes para activar el potencial",
    ContentFR = "Matériaux insuffisants pour activer le Potentiel",
    ContentJP = "潜在能力解放に必要な素材が不足しています",
    ContentKR = "잠재력 활성화에 필요한 재료가 부족합니다.",
    ContentTC = "激活潛能所需素材不足",
    ErrorCodeContent = "激活潜能所需素材不足",
    ErrorCodeId = 3047
  },
  [3048] = {
    ContentEN = "Invalid skin upgrade level",
    ContentES = "El nivel de mejora de aspecto es incorrecto",
    ContentFR = "Niveau d’amélioration d’apparence invalide",
    ContentJP = "スキンのレベルが正しくありません",
    ContentKR = "코스튬 업그레이드 레벨에 오류가 있습니다.",
    ContentTC = "形象升級等級有誤",
    ErrorCodeContent = "形象升级等级有误",
    ErrorCodeId = 3048
  },
  [3049] = {
    ContentEN = "Invalid skin upgrade data",
    ContentES = "La información de mejora de aspecto es incorrecta",
    ContentFR = "Données d’amélioration d’apparence invalides",
    ContentJP = "レベル情報に異常があります",
    ContentKR = "코스튬 업그레이드 정보에 오류가 있습니다.",
    ContentTC = "形象升級資訊有誤",
    ErrorCodeContent = "形象升级信息有误",
    ErrorCodeId = 3049
  },
  [3050] = {
    ContentEN = "Skin upgrade requirements have not been met",
    ContentES = "No se cumplen los requisitos para mejorar el aspecto",
    ContentFR = "Conditions requises pour l’amélioration d’apparence non remplies",
    ContentJP = "スキンのレベルアップ条件を満たしていません",
    ContentKR = "코스튬 업그레이드 조건을 충족하지 않습니다.",
    ContentTC = "不滿足形象升級條件",
    ErrorCodeContent = "不满足形象升级条件",
    ErrorCodeId = 3050
  },
  [3051] = {
    ContentEN = "Insufficient materials for skin upgrade",
    ContentES = "No hay materiales suficientes para la mejora de aspecto",
    ContentFR = "Matériaux insuffisants pour l’amélioration d’apparence",
    ContentJP = "スキンのレベルアップに必要な素材が不足しています",
    ContentKR = "코스튬 업그레이드에 필요한 재료가 부족합니다.",
    ContentTC = "形象升級所需素材不足",
    ErrorCodeContent = "形象升级所需素材不足",
    ErrorCodeId = 3051
  },
  [3052] = {
    ContentEN = "Calamity Weapon limit reached",
    ContentES = "La cantidad de armas de calamidad equipadas supera el límite",
    ContentFR = "Nombre maximal d’Armes de calamité équipées dépassé",
    ContentJP = "カラミティアームズの編成数が上限を超えています",
    ContentKR = "현재 장비의 재앙 무기 수량이 상한에 도달했습니다.",
    ContentTC = "當前裝備災厄武器數量超過上限",
    ErrorCodeContent = "当前装备灾厄武器数量超过上限",
    ErrorCodeId = 3052
  },
  [3053] = {
    ContentEN = "Calamity Smelting level not found",
    ContentES = "No se encontró el nivel de fundición de calamidad",
    ContentFR = "Niveau de Fusion de calamité introuvable",
    ContentJP = "災厄製錬レベルが見つかりません",
    ContentKR = "재앙 용해 레벨 정보가 없습니다.",
    ContentTC = "災厄熔煉等級為空",
    ErrorCodeContent = "灾厄熔炼等级为空",
    ErrorCodeId = 3053
  },
  [3054] = {
    ContentEN = "This Calamity Weapon Potential has already been unlocked",
    ContentES = "El potencial del arma de calamidad ya estaba desbloqueado",
    ContentFR = "Potentiel de l’Arme de calamité déjà débloqué",
    ContentJP = "すでに解放済みのカラミティアームズです",
    ContentKR = "이미 해제된 재앙 무기 잠재력입니다.",
    ContentTC = "災厄武器潛能重複解鎖",
    ErrorCodeContent = "灾厄武器潜能重复解锁",
    ErrorCodeId = 3054
  },
  [3055] = {
    ContentEN = "Invalid Calamity Furnace quest",
    ContentES = "Misión del Horno de calamidad no válida",
    ContentFR = "Mission du Fourneau de calamité invalide",
    ContentJP = "無効な災厄の炉クエストです",
    ContentKR = "재앙의 용광로 퀘스트가 유효하지 않습니다.",
    ContentTC = "無效的災厄熔爐任務",
    ErrorCodeContent = "无效的灾厄熔炉任务",
    ErrorCodeId = 3055
  },
  [3056] = {
    ContentEN = "Calamity Furnace quest not completed",
    ContentES = "Misión del Horno de calamidad sin completar",
    ContentFR = "Mission du Fourneau de calamité non complétée",
    ContentJP = "災厄の炉クエスト未完了",
    ContentKR = "재앙의 용광로 퀘스트가 완료되지 않았습니다.",
    ContentTC = "災厄熔爐任務未完成",
    ErrorCodeContent = "灾厄熔炉任务未完成",
    ErrorCodeId = 3056
  },
  [3057] = {
    ContentEN = "Calamity Furnace quest reward already claimed",
    ContentES = "La recompensa de misión del Horno de calamidad ya fue reclamada",
    ContentFR = "Récompense de mission du Fourneau déjà réclamée",
    ContentJP = "災厄の炉クエストの報酬は受取済みです",
    ContentKR = "재앙의 용광로 퀘스트 보상을 이미 수령했습니다.",
    ContentTC = "災厄熔爐任務獎勵已領取",
    ErrorCodeContent = "灾厄熔炉任务奖励已领取",
    ErrorCodeId = 3057
  },
  [3058] = {
    ContentEN = "Invalid Calamity Furnace level reward",
    ContentES = "Recompensas de nivel del Horno de calamidad no válidas",
    ContentFR = "Récompense de niveau du Fourneau invalide",
    ContentJP = "無効な災厄の炉クエスト報酬です",
    ContentKR = "재앙의 용광로 레벨 보상이 유효하지 않습니다.",
    ContentTC = "無效的災厄熔爐等級獎勵",
    ErrorCodeContent = "无效的灾厄熔炉等级奖励",
    ErrorCodeId = 3058
  },
  [3059] = {
    ContentEN = "Calamity Furnace level reward not unlocked",
    ContentES = "Recompensas de nivel del Horno de calamidad no desbloqueadas",
    ContentFR = "Récompense de niveau du Fourneau non débloquée",
    ContentJP = "災厄の炉のレベル報酬未解放",
    ContentKR = "재앙의 용광로 레벨 보상이 해제되지 않았습니다.",
    ContentTC = "災厄熔爐等級獎勵未解鎖",
    ErrorCodeContent = "灾厄熔炉等级奖励未解锁",
    ErrorCodeId = 3059
  },
  [3060] = {
    ContentEN = "Calamity Furnace level reward already claimed",
    ContentES = "Recompensas de nivel del Horno de calamidad ya reclamadas",
    ContentFR = "Récompense de niveau du Fourneau déjà réclamée",
    ContentJP = "災厄の炉のレベル報酬は受取済みです",
    ContentKR = "재앙의 용광로 레벨 보상을 이미 수령했습니다.",
    ContentTC = "災厄熔爐等級獎勵已領取",
    ErrorCodeContent = "灾厄熔炉等级奖励已领取",
    ErrorCodeId = 3060
  },
  [4001] = {
    ContentEN = "The Demon Wedge does not exist",
    ContentFR = "Ce Sceau démoniaque n’existe pas",
    ContentJP = "魔の楔が見つかりません",
    ContentKR = "악마의 쐐기가 존재하지 않습니다",
    ContentTC = "魔之楔不存在",
    ErrorCodeContent = "魔之楔不存在",
    ErrorCodeId = 4001
  },
  [4002] = {
    ContentEN = "The Demon Wedge slot does not exist",
    ContentFR = "Cet emplacement de Sceau démoniaque n’existe pas",
    ContentJP = "魔の楔スロットが見つかりません",
    ContentKR = "악마의 쐐기 슬롯이 존재하지 않습니다",
    ContentTC = "魔之楔槽位不存在",
    ErrorCodeContent = "魔之楔槽位不存在",
    ErrorCodeId = 4002
  },
  [4003] = {
    ContentEN = "Duplicate setting for the Demon Wedge slot",
    ContentFR = "Impossible d’attribuer plusieurs Sceaux démoniaques au même emplacement",
    ContentJP = "魔の楔スロットが既に配置されています",
    ContentKR = "악마의 쐐기 슬롯 중복 설정",
    ContentTC = "魔之楔槽位重複設置",
    ErrorCodeContent = "魔之楔槽位重复设置",
    ErrorCodeId = 4003
  },
  [4004] = {
    ContentEN = "The Demon Wedge does not apply",
    ContentFR = "Ce Sceau démoniaque n’est pas compatible",
    ContentJP = "この魔の楔を装着できません",
    ContentKR = "악마의 쐐기가 적합하지 않습니다",
    ContentTC = "魔之楔不適用",
    ErrorCodeContent = "魔之楔不适用",
    ErrorCodeId = 4004
  },
  [4005] = {
    ContentEN = "Demon Wedge Tolerance exceeded",
    ContentFR = "Tolérance maximale du Sceau démoniaque dépassée",
    ContentJP = "魔の楔コストの上限を超えています",
    ContentKR = "악마의 쐐기 허용도를 초과했습니다",
    ContentTC = "超過魔之楔耐受值",
    ErrorCodeContent = "超过魔之楔耐受值",
    ErrorCodeId = 4005
  },
  [4006] = {
    ContentEN = "The Demon Wedge config does not exist",
    ContentES = "La configuración de Cuña Demoníaca no existe",
    ContentFR = "Ensemble de Sceaux démoniaques inexistant",
    ContentJP = "魔の楔の設定が存在しません",
    ContentKR = "악마의 쐐기 구성이 존재하지 않습니다.",
    ContentTC = "魔之楔配置不存在",
    ErrorCodeContent = "魔之楔配置不存在",
    ErrorCodeId = 4006
  },
  [4007] = {
    ContentEN = "Clashing with the already equipped Demon Wedge %s",
    ContentFR = "Conflit avec le Sceau démoniaque %s déjà équipé",
    ContentJP = "装着済みの魔の楔 %s と同時に装着できません",
    ContentKR = "장착 중인 %s 악마의 쐐기와 충돌",
    ContentTC = "與已裝備的魔之楔 %s 衝突",
    ErrorCodeContent = "与已装备的魔之楔 %s 冲突",
    ErrorCodeId = 4007
  },
  [4008] = {
    ContentEN = "The Demon Wedge has reached the maximum level",
    ContentFR = "Le Sceau démoniaque a atteint le niveau maximum",
    ContentJP = "この魔の楔が最大レベルを超えています",
    ContentKR = "현재 악마의 쐐기 레벨이 최대 레벨보다 높습니다",
    ContentTC = "當前魔之楔等級大於最大等級",
    ErrorCodeContent = "当前魔之楔等级大于最大等级",
    ErrorCodeId = 4008
  },
  [4009] = {
    ContentEN = "The Demon Wedge info does not exist",
    ContentFR = "Informations sur le Sceau démoniaque introuvables",
    ContentJP = "魔の楔情報が見つかりません",
    ContentKR = "악마의 쐐기 정보가 존재하지 않습니다",
    ContentTC = "魔之楔資訊不存在",
    ErrorCodeContent = "魔之楔信息不存在",
    ErrorCodeId = 4009
  },
  [4010] = {
    ContentEN = "The Demon Wedge has been disassembled",
    ContentFR = "Sceau démoniaque vendu",
    ContentJP = "魔の楔を分解しました",
    ContentKR = "악마의 쐐기를 분해했습니다",
    ContentTC = "魔之楔分解成功",
    ErrorCodeContent = "魔之楔售卖成功",
    ErrorCodeId = 4010
  },
  [4011] = {
    ContentEN = "This Demon Wedge cannot be secured",
    ContentFR = "Ce Sceau démoniaque ne peut pas être verrouillé",
    ContentJP = "この魔の楔はロックできません",
    ContentKR = "해당 악마의 쐐기를 잠금할 수 없습니다",
    ContentTC = "該魔之楔無法鎖定",
    ErrorCodeContent = "该魔之楔无法锁定",
    ErrorCodeId = 4011
  },
  [4012] = {
    ContentEN = "The Demon Wedge slot yet to be unlocked",
    ContentFR = "Emplacement de Sceau démoniaque non débloqué",
    ContentJP = "魔の楔スロットが解放されていません",
    ContentKR = "악마의 쐐기 슬롯을 해제하지 않았습니다.",
    ContentTC = "魔之楔槽位未解鎖",
    ErrorCodeContent = "魔之楔槽位未解锁",
    ErrorCodeId = 4012
  },
  [4013] = {
    ContentEN = "The Track does not exist",
    ContentFR = "Cette affinité n’existe pas",
    ContentJP = "このルーンは存在しません",
    ContentKR = "해당 성향이 존재하지 않습니다",
    ContentTC = "該趨向不存在",
    ErrorCodeContent = "该趋向不存在",
    ErrorCodeId = 4013
  },
  [4014] = {
    ContentEN = "The Demon Wedge config does not exist",
    ContentES = "La configuración de Cuña Demoníaca no existe",
    ContentFR = "Ensemble de Sceaux démoniaques inexistant",
    ContentJP = "魔の楔の設定が存在しません",
    ContentKR = "악마의 쐐기 구성이 존재하지 않습니다.",
    ContentTC = "魔之楔配置不存在",
    ErrorCodeContent = "魔之楔配置不存在",
    ErrorCodeId = 4014
  },
  [4015] = {
    ContentEN = "Demon Wedge unchanged",
    ContentES = "La Cuña Demoníaca no ha cambiado",
    ContentFR = "Ce Sceau démoniaque est dans son état initial",
    ContentJP = "元の魔の楔と同じ魔の楔には変更できません",
    ContentKR = "해당 악마의 쐐기는 초기 상태의 악마의 쐐기입니다.",
    ContentTC = "魔之楔是原始魔之楔",
    ErrorCodeContent = "魔之楔是原始魔之楔",
    ErrorCodeId = 4015
  },
  [4016] = {
    ContentEN = "This Demon Wedge has not reached the maximum level",
    ContentES = "Esta Cuña Demoníaca no ha alcanzado el nivel máximo",
    ContentFR = "Ce Sceau démoniaque n’a pas atteint le niveau maximal",
    ContentJP = "魔の楔が最大レベルに達していません",
    ContentKR = "악마의 쐐기 레벨이 최대 레벨에 도달하지 않았습니다.",
    ContentTC = "魔之楔等級沒有達到最大等級",
    ErrorCodeContent = "魔之楔等级没有达到最大等级",
    ErrorCodeId = 4016
  },
  [4017] = {
    ContentEN = "Maximum Ascend level already achieved",
    ContentES = "Ya alcanzaste el nivel máximo de ascenso",
    ContentFR = "La phase d’ascension maximale est déjà atteinte",
    ContentJP = "限界突破レベルの上限に達しました",
    ContentKR = "현재 돌파 레벨이 최대치에 도달했습니다.",
    ContentTC = "當前的突破等級已達最大",
    ErrorCodeContent = "当前的突破等级已达最大",
    ErrorCodeId = 4017
  },
  [4018] = {
    ContentEN = "This Demon Wedge cannot be Ascended further",
    ContentES = "Esta Cuña Demoníaca no puede ascender más",
    ContentFR = "Ce Sceau démoniaque ne peut pas effectuer d’ascension",
    ContentJP = "この魔の楔は限界突破できません",
    ContentKR = "이 악마의 쐐기는 돌파할 수 없습니다.",
    ContentTC = "該魔之楔不能進行突破",
    ErrorCodeContent = "该魔之楔不能进行突破",
    ErrorCodeId = 4018
  },
  [4019] = {
    ContentEN = "Incorrect parameters for Demon Wedge Ascension",
    ContentES = "Parámetros incorrectos para el ascenso de la Cuña Demoníaca",
    ContentFR = "Paramètres requis pour l’ascension du Sceau démoniaque incorrects",
    ContentJP = "魔の楔の限界突破に必要なパラメータが正しくありません",
    ContentKR = "악마의 쐐기 돌파에 필요한 파라미터가 잘못되었습니다.",
    ContentTC = "魔之楔突破所需要的參數錯誤",
    ErrorCodeContent = "魔之楔突破所需要的参数错误",
    ErrorCodeId = 4019
  },
  [4020] = {
    ContentEN = "Mismatch between Demon Wedge SelectParam from client and the table",
    ContentES = "Inconsistencia entre el SelectParam de Cuñas Demoníacas del cliente y la tabla",
    ContentFR = "La quantité d’un Sceau démoniaque dans les SelectParam envoyés par le client ne correspond pas aux données de la table",
    ContentJP = "クライアントから受信したSelectParamの魔の楔の数が正しくありません",
    ContentKR = "클라이언트에서 전달된 SelectParam의 일부 악마의 쐐기 수량이 테이블과 일치하지 않습니다.",
    ContentTC = "用戶端傳來的SelectParam中某一魔之楔數量錯誤與表不一致",
    ErrorCodeContent = "客户端传来的SelectParam中某一魔之楔数量错误与表对不上",
    ErrorCodeId = 4020
  },
  [4021] = {
    ContentEN = "Insufficient Demon Wedges selected",
    ContentES = "No hay suficientes Cuñas Demoníacas seleccionadas",
    ContentFR = "Nombre insuffisant de Sceaux démoniaques requis",
    ContentJP = "必要な魔の楔の数が足りません",
    ContentKR = "소모해야 할 악마의 쐐기 수량이 부족합니다.",
    ContentTC = "所需要消耗的魔之楔數量不足",
    ErrorCodeContent = "所需要消耗的魔之楔数量不足",
    ErrorCodeId = 4021
  },
  [4022] = {
    ContentEN = "Incorrect number of upgraded Demon Wedges",
    ContentES = "Cantidad incorrecta de Cuñas Demoníacas mejoradas",
    ContentFR = "Le nombre de Sceaux démoniaques améliorés doit être égal à 2",
    ContentJP = "レベルアップ済みの魔の楔の数は2個のみが可能です",
    ContentKR = "업그레이드 후 악마의 쐐기 수량은 2개만 가능합니다.",
    ContentTC = "對於升級後的魔之楔數量只能為2",
    ErrorCodeContent = "对于升级后的魔之楔数量只能为2",
    ErrorCodeId = 4022
  },
  [4023] = {
    ContentEN = "Duplicate Demon Wedges consumption detected",
    ContentES = "Se detectó consumo duplicado de Cuñas Demoníacas",
    ContentFR = "Sceaux démoniaques en doublon dans la consommation",
    ContentJP = "削除された重複した魔の楔",
    ContentKR = "중복된 악마의 쐐기가 차감되었습니다.",
    ContentTC = "扣除的魔之楔重複",
    ErrorCodeContent = "扣除的魔之楔重复",
    ErrorCodeId = 4023
  },
  [4024] = {
    ContentEN = "Cannot use the original item for the upgrade",
    ContentES = "No se puede usar el objeto original como material",
    ContentFR = "Impossible d’utiliser cet objet comme matériau",
    ContentJP = "元のアイテムは素材として消費できません",
    ContentKR = "자신은 소모 재료로 사용할 수 없습니다.",
    ContentTC = "自身不能作為消耗材料",
    ErrorCodeContent = "自身不能作为消耗材料",
    ErrorCodeId = 4024
  },
  [4025] = {
    ContentEN = "The client count mismatches the server count",
    ContentES = "La cantidad del cliente no coincide con la del servidor",
    ContentFR = "Incohérence entre les données du client et celles du serveur",
    ContentJP = "クライアントでの所持数が、サーバーのデータと一致しません",
    ContentKR = "클라이언트의 현재 보유 수량이 서버와 맞지 않습니다.",
    ContentTC = "客戶端當前擁有的數量與伺服器對應不上",
    ErrorCodeContent = "客户端当前拥有的数量与服务器对应不上",
    ErrorCodeId = 4025
  },
  [4026] = {
    ContentEN = "This Demon Wedge has reached the maximum level",
    ContentES = "Este Cuña Demoníaca ya alcanzó el nivel máximo",
    ContentFR = "Ce Sceau démoniaque a atteint son niveau maximal",
    ContentJP = "魔の楔が最大レベルに達しました",
    ContentKR = "악마의 쐐기가 이미 최대 레벨입니다.",
    ContentTC = "魔之楔已經升級到最大等級",
    ErrorCodeContent = "魔之楔已经升级到最大等级",
    ErrorCodeId = 4026
  },
  [4027] = {
    ContentEN = "This Demon Wedge's level mismatches the target's level",
    ContentES = "El nivel actual y el nivel objetivo del Cuña Demoníaca no coinciden",
    ContentFR = "Niveau actuel et niveau ciblé du Sceau démoniaque incohérents",
    ContentJP = "魔の楔のレベルアップでは、現在レベルと目標レベルが混乱しています",
    ContentKR = "악마의 쐐기 레벨업의 현 레벨과 목표 레벨에 오류가 있습니다.",
    ContentTC = "魔之楔升級當前與目標等級混亂",
    ErrorCodeContent = "魔之楔升级当前与目标等级混乱",
    ErrorCodeId = 4027
  },
  [4028] = {
    ContentEN = "Invalid Demon Wedge slot",
    ContentES = "Espacio de Cuña Demoníaca inválido",
    ContentFR = "Emplacement de Sceau démoniaque invalide",
    ContentJP = "魔の楔スロットが正しくありません",
    ContentKR = "악마의 쐐기 적용 슬롯에 오류가 발생했습니다.",
    ContentTC = "魔之楔應用槽位錯誤",
    ErrorCodeContent = "魔之楔应用槽位错误",
    ErrorCodeId = 4028
  },
  [4029] = {
    ContentEN = "Configuration name cannot be empty",
    ContentES = "El nombre de la configuración no puede estar vacío",
    ContentFR = "Le nom de la configuration ne peut pas être vide",
    ContentJP = "プリセット名が入力されていません",
    ContentKR = "테이블 명칭을 입력해 주세요.",
    ContentTC = "配置名不能為空",
    ErrorCodeContent = "配置名不能为空",
    ErrorCodeId = 4029
  },
  [4030] = {
    ContentEN = "Duplicate Demon Wedge slots detected",
    ContentES = "Se detectaron espacios duplicados de Cuña Demoníaca.",
    ContentFR = "Emplacements de Sceau démoniaque en doublon",
    ContentJP = "魔の楔スロットが重複しています",
    ContentKR = "중복된 악마의 쐐기 슬롯입니다.",
    ContentTC = "魔之楔槽位存在重複",
    ErrorCodeContent = "魔之楔槽位存在重复",
    ErrorCodeId = 4030
  },
  [4031] = {
    ContentEN = "Codex entry not found",
    ContentES = "Entrada de códice no encontrada",
    ContentFR = "Entrée d’archives introuvable",
    ContentJP = "図鑑が見つかりません",
    ContentKR = "도감이 존재하지 않습니다.",
    ContentTC = "圖鑒不存在",
    ErrorCodeContent = "图鉴不存在",
    ErrorCodeId = 4031
  },
  [4032] = {
    ContentEN = "Codex entry table not found",
    ContentES = "Tabla de entrada del códice no encontrada",
    ContentFR = "Table des archives inexistante",
    ContentJP = "図鑑データが見つかりません",
    ContentKR = "도감 목록이 존재하지 않습니다.",
    ContentTC = "圖鑒表不存在",
    ErrorCodeContent = "图鉴表不存在",
    ErrorCodeId = 4032
  },
  [4033] = {
    ContentEN = "Codex reward already claimed",
    ContentES = "Recompensa del códice ya reclamada",
    ContentFR = "Récompense d’archives déjà réclamée",
    ContentJP = "図鑑の報酬重複受取",
    ContentKR = "도감 보상을 중복 수령 했습니다.",
    ContentTC = "圖鑒獎勵重複領取",
    ErrorCodeContent = "图鉴奖励重复领取",
    ErrorCodeId = 4033
  },
  [4034] = {
    ContentEN = "Invalid Demon Wedge list in codex table",
    ContentES = "Lista de Cuña Demoníaca inválida en la tabla del códice",
    ContentFR = "Liste de Sceaux démoniaques invalide dans les archives",
    ContentJP = "図鑑の魔の楔リストが正しくありません",
    ContentKR = "도감 목록의 악마의 쐐기 목록이 올바르지 않습니다.",
    ContentTC = "圖鑒列表中魔之楔列表不正確",
    ErrorCodeContent = "图鉴列表中魔之楔列表不正确",
    ErrorCodeId = 4034
  },
  [4035] = {
    ContentEN = "Codex entry table not yet unlocked",
    ContentES = "La tabla de entradas del códice aún no está desbloqueada",
    ContentFR = "Table des archives non débloquée",
    ContentJP = "図鑑リスト未解放",
    ContentKR = "도감 목록이 해제되지 않았습니다.",
    ContentTC = "圖鑒表未解鎖",
    ErrorCodeContent = "图鉴表未解锁",
    ErrorCodeId = 4035
  },
  [4036] = {
    ContentEN = "Some Demon Wedges are not owned",
    ContentES = "Algunas Cuñas Demoníacas no están poseídas",
    ContentFR = "Certains Sceaux démoniaques ne sont pas possédés",
    ContentJP = "未入手の魔の楔が存在します",
    ContentKR = "획득하지 않은 악마의 쐐기가 존재합니다.",
    ContentTC = "存在未獲取的魔之楔",
    ErrorCodeContent = "存在未获取的魔之楔",
    ErrorCodeId = 4036
  },
  [4037] = {
    ContentEN = "No Demon Wedges available to remove",
    ContentES = "No hay Cuñas Demoníacas que se puedan retirar",
    ContentFR = "Aucun Sceau démoniaque à retirer",
    ContentJP = "解除可能な魔の楔がありません",
    ContentKR = "제거할 수 있는 악마의 쐐기가 없습니다",
    ContentTC = "沒有可卸載的魔之楔",
    ErrorCodeContent = "没有可卸载的魔之楔",
    ErrorCodeId = 4037
  },
  [4038] = {
    ContentEN = "This Demon Wedge cannot be sold",
    ContentES = "Esta Cuña Demoníaca no puede venderse",
    ContentFR = "Ce Sceau démoniaque ne peut pas être vendu",
    ContentJP = "この魔の楔は売却できません",
    ContentKR = "현재 악마의 쐐기를 판매할 수 없습니다.",
    ContentTC = "當前魔之楔不能出售",
    ErrorCodeContent = "当前魔之楔不能出售",
    ErrorCodeId = 4038
  },
  [4039] = {
    ContentEN = "Demon Wedge amplification level exceeds the target value",
    ContentES = "El nivel de amplificación de la Cuña Demoníaca excede el valor objetivo",
    ContentFR = "Le niveau d’amplification du Sceau démoniaque dépasse la valeur cible",
    ContentJP = "魔の楔の増幅数が目標値を超えました",
    ContentKR = "악마의 쐐기 증폭 수량이 목표 수치를 초과했습니다.",
    ContentTC = "魔之楔增幅數量超過目標值",
    ErrorCodeContent = "魔之楔增幅数量超过目标值",
    ErrorCodeId = 4039
  },
  [4040] = {
    ContentEN = "Insufficient common materials",
    ContentES = "No hay suficientes materiales comunes",
    ContentFR = "Matériaux communs insuffisants",
    ContentJP = "汎用素材が足りません",
    ContentKR = "일반 재료가 부족합니다.",
    ContentTC = "通用材料不足",
    ErrorCodeContent = "通用材料不足",
    ErrorCodeId = 4040
  },
  [4041] = {
    ContentEN = "Invalid amplification resource for this Demon Wedge",
    ContentES = "El recurso de amplificación es inválido para esta Cuña Demoníaca",
    ContentFR = "Ressource d’amplification invalide pour ce Sceau démoniaque",
    ContentJP = "魔の楔の増幅アイテムが正しくありません",
    ContentKR = "해당 악마의 쐐기 증폭 리소스에 오류가 발생했습니다.",
    ContentTC = "該魔之楔增幅資源錯誤",
    ErrorCodeContent = "该魔之楔增幅资源错误",
    ErrorCodeId = 4041
  },
  [4042] = {
    ContentEN = "Resource not configured",
    ContentES = "El recurso no ha sido asignado",
    ContentFR = "Ressource non configurée",
    ContentJP = "配置されていません",
    ContentKR = "해당 리소스를 설정하지 않았습니다.",
    ContentTC = "該資源未配置",
    ErrorCodeContent = "该资源未配置",
    ErrorCodeId = 4042
  },
  [4043] = {
    ContentEN = "Selected resources do not match the required amount",
    ContentES = "Los recursos seleccionados no coinciden con la cantidad requerida",
    ContentFR = "Les ressources sélectionnées ne correspondent pas à la quantité requise",
    ContentJP = "数は必要以上、または必要以下になっています",
    ContentKR = "선택한 리소스가 필요한 수량을 초과했거나 필요한 수량 이하입니다.",
    ContentTC = "選擇的資源超過或者小於所需數量",
    ErrorCodeContent = "选择的资源超过或者小于所需数量",
    ErrorCodeId = 4043
  },
  [5001] = {
    ContentEN = "Failed to Invite",
    ContentFR = "Échec de l’invitation du personnage",
    ContentJP = "キャラ招待失敗",
    ContentKR = "캐릭터 초대 실패",
    ContentTC = "角色邀請失敗",
    ErrorCodeContent = "角色邀请失败",
    ErrorCodeId = 5001
  },
  [5002] = {
    ContentEN = "Selected character already invited",
    ContentFR = "Le personnage sélectionné a déjà été invité",
    ContentJP = "選択したキャラはすでに招待されています",
    ContentKR = "이미 초대한 캐릭터를 선택했습니다.",
    ContentTC = "所選角色已邀請",
    ErrorCodeContent = "所选角色已邀请",
    ErrorCodeId = 5002
  },
  [5003] = {
    ContentEN = "Selected character not owned",
    ContentFR = "Vous ne possédez pas le personnage sélectionné",
    ContentJP = "選択したキャラは所持していません",
    ContentKR = "선택한 캐릭터가 없습니다.",
    ContentTC = "所選角色未擁有",
    ErrorCodeContent = "所选角色未拥有",
    ErrorCodeId = 5003
  },
  [5004] = {
    ContentEN = "Select the character you wish to invite",
    ContentFR = "Veuillez sélectionner le personnage à inviter",
    ContentJP = "招待するキャラを選んでください",
    ContentKR = "초대할 캐릭터를 선택하세요.",
    ContentTC = "請選擇想要邀請的角色",
    ErrorCodeContent = "请选择想要邀请的角色",
    ErrorCodeId = 5004
  },
  [5005] = {
    ContentEN = "Daily topic limit reached",
    ContentES = "Límite diario de temas alcanzado",
    ContentFR = "Limite quotidienne de discussions atteinte",
    ContentJP = "現在のデイリートピックは上限に達しました",
    ContentKR = "현재 일일 테마가 상한에 도달했습니다.",
    ContentTC = "當前每日話題已達上限",
    ErrorCodeContent = "当前每日话题已达上限",
    ErrorCodeId = 5005
  },
  [5006] = {
    ContentEN = "All daily topic limits have been used",
    ContentES = "Límite diario total de temas alcanzado",
    ContentFR = "Limite quotidienne totale de discussions atteinte",
    ContentJP = "累積デイリートピック数が上限に達した",
    ContentKR = "모든 일일 누적 테마가 상한에 도달했습니다.",
    ContentTC = "所有每日累計話題已達上限",
    ErrorCodeContent = "所有每日累计话题已达上限",
    ErrorCodeId = 5006
  },
  [5007] = {
    ContentEN = "Character not found",
    ContentES = "Personaje no encontrado",
    ContentFR = "Personnage inexistant",
    ContentJP = "招待中のキャラクターが見つかりません",
    ContentKR = "초대 캐릭터가 존재하지 않습니다.",
    ContentTC = "入駐角色不存在",
    ErrorCodeContent = "看板娘不存在",
    ErrorCodeId = 5007
  },
  [5008] = {
    ContentEN = "Invalid dialogue for the character",
    ContentES = "Diálogo de personaje inválido",
    ContentFR = "Dialogue du personnage invalide",
    ContentJP = "招待中のキャラクターとの会話は正しくありません",
    ContentKR = "초대 캐릭터 대화에 오류가 발생했습니다.",
    ContentTC = "入駐角色對話有誤",
    ErrorCodeContent = "看板娘对话有误",
    ErrorCodeId = 5008
  },
  [5009] = {
    ContentEN = "This dialogue has already been completed",
    ContentES = "El diálogo del personaje ya se completó",
    ContentFR = "Ce dialogue a déjà été enregistré",
    ContentJP = "招待中のキャラクターとの会話は記録済です",
    ContentKR = "초대 캐릭터 대화가 기록되었습니다.",
    ContentTC = "入駐角色對話已記錄",
    ErrorCodeContent = "看板娘对话已记录",
    ErrorCodeId = 5009
  },
  [6001] = {
    ContentEN = "Quest chain does not exist",
    ContentFR = "Cette chaîne de quêtes n’existe pas",
    ContentJP = "このシリーズのクエストが見つかりません",
    ContentKR = "연속 퀘스트가 존재하지 않습니다",
    ContentTC = "任務鏈不存在",
    ErrorCodeContent = "任务链不存在",
    ErrorCodeId = 6001
  },
  [6002] = {
    ContentEN = "Quest chain is not activated",
    ContentFR = "Cette chaîne de quêtes n’est pas active",
    ContentJP = "このシリーズのクエストは解放されていません",
    ContentKR = "연속 퀘스트가 활성화되지 않았습니다",
    ContentTC = "任務鏈未啟動",
    ErrorCodeContent = "任务链未激活",
    ErrorCodeId = 6002
  },
  [6003] = {
    ContentEN = "Quest chain already completed",
    ContentFR = "Cette chaîne de quêtes est déjà terminée",
    ContentJP = "このシリーズのクエストは完了しています",
    ContentKR = "연속 퀘스트가 완료되었습니다",
    ContentTC = "任務鏈已經完成",
    ErrorCodeContent = "任务链已经完成",
    ErrorCodeId = 6003
  },
  [6004] = {
    ContentEN = "Quest chain does not meet activation conditions. Check for auto-start",
    ContentFR = "Conditions d’activation non remplies. Démarrage automatique impossible.",
    ContentJP = "このシリーズのクエストの解放条件を満たしていません、即時解放しますか",
    ContentKR = "연속 퀘스트 활성화 조건을 충족하지 않았습니다. 자동 시작 여부를 확인하세요",
    ContentTC = "任務鏈不滿足啟動條件 確保是否自動開始",
    ErrorCodeContent = "任务链不满足激活条件 确保是否自动开始",
    ErrorCodeId = 6004
  },
  [6005] = {
    ContentEN = "Target map for the quest does not exist",
    ContentFR = "La carte de l’objectif de quête est introuvable",
    ContentJP = "クエスト目標のマップが見つかりません",
    ContentKR = "퀘스트 목표 지도가 존재하지 않습니다.",
    ContentTC = "任務目標地圖不存在",
    ErrorCodeContent = "任务目标地图不存在",
    ErrorCodeId = 6005
  },
  [6006] = {
    ContentEN = "Target quest ID is not active",
    ContentES = "El ID de misión objetivo no está activo",
    ContentFR = "L’ID de la quête ciblée n’est pas active",
    ContentJP = "目標クエストIDが進行中ではありません",
    ContentKR = "목표 퀘스트 ID가 진행 중이지 않습니다.",
    ContentTC = "目標任務ID未在執行中",
    ErrorCodeContent = "目标任务ID未在执行中",
    ErrorCodeId = 6006
  },
  [6007] = {
    ContentEN = "Melee weapon ID not set",
    ContentES = "ID de Arma Cuerpo a Cuerpo no establecido",
    ContentFR = "Aucun ID d’arme de mêlée défini",
    ContentJP = "近接武器IDが設定されていません",
    ContentKR = "근접 무기 ID가 설정되지 않았습니다.",
    ContentTC = "未設置近戰武器ID",
    ErrorCodeContent = "未设置近战武器ID",
    ErrorCodeId = 6007
  },
  [6008] = {
    ContentEN = "Ranged weapon ID not set",
    ContentES = "ID de Arma a Distancia no establecido",
    ContentFR = "Aucun ID d’arme à distance défini",
    ContentJP = "遠隔武器IDが設定されていません",
    ContentKR = "원거리 무기 ID가 설정되지 않았습니다.",
    ContentTC = "未設置遠端武器ID",
    ErrorCodeContent = "未设置远程武器ID",
    ErrorCodeId = 6008
  },
  [6009] = {
    ContentEN = "Melee weapon already acquired",
    ContentES = "Ya posees el Arma Cuerpo a Cuerpo",
    ContentFR = "Arme de mêlée déjà obtenue",
    ContentJP = "近接武器を所持しています",
    ContentKR = "이미 근접 무기를 보유 중입니다.",
    ContentTC = "已擁有近戰武器",
    ErrorCodeContent = "已拥有近战武器",
    ErrorCodeId = 6009
  },
  [6010] = {
    ContentEN = "Ranged weapon already acquired",
    ContentES = "Ya posees el Arma a Distancia",
    ContentFR = "Arme à distance déjà obtenue",
    ContentJP = "遠隔武器を所持しています",
    ContentKR = "이미 원거리 무기를 보유 중입니다.",
    ContentTC = "已擁有遠端武器",
    ErrorCodeContent = "已拥有远程武器",
    ErrorCodeId = 6010
  },
  [6011] = {
    ContentEN = "Invalid weapon ID",
    ContentES = "ID de arma inválido",
    ContentFR = "ID d’arme invalide",
    ContentJP = "武器IDが無効です",
    ContentKR = "무기 ID가 유효하지 않습니다.",
    ContentTC = "武器ID無效",
    ErrorCodeContent = "武器ID无效",
    ErrorCodeId = 6011
  },
  [6012] = {
    ContentEN = "Please ensure all quest chain requirements are met",
    ContentES = "Verifica que se cumplan las condiciones de la cadena de misiones",
    ContentFR = "Veuillez vérifier que toutes les conditions de la chaîne de quêtes sont remplies",
    ContentJP = "関連クエストの完了条件を満たしているか確認してください",
    ContentKR = "현재 퀘스트 체인 완료 조건을 충족하는지 확인해 주세요.",
    ContentTC = "請檢查當前是否滿足任務鏈完成條件",
    ErrorCodeContent = "请检查当前是否满足任务链完成条件",
    ErrorCodeId = 6012
  },
  [6013] = {
    ContentEN = "Quest ID not found",
    ContentES = "ID de misión no encontrado",
    ContentFR = "ID de quête inexistant",
    ContentJP = "クエストIDが見つかりません",
    ContentKR = "존재하지 않는 퀘스트 ID입니다.",
    ContentTC = "不存在任務ID",
    ErrorCodeContent = "不存在任务ID",
    ErrorCodeId = 6013
  },
  [6014] = {
    ContentEN = "Target quest already completed",
    ContentES = "La misión objetivo ya fue completada",
    ContentFR = "La quête ciblée est déjà accomplie",
    ContentJP = "目標クエストは完了しました",
    ContentKR = "목표 퀘스트가 이미 완료되었습니다.",
    ContentTC = "目標任務已經完成",
    ErrorCodeContent = "目标任务已经完成",
    ErrorCodeId = 6014
  },
  [6015] = {
    ContentEN = "QuestPickId not found",
    ContentES = "QuestPickId no encontrado",
    ContentFR = "QuestPickID inexistant",
    ContentJP = "QuestPickIdが見つかりません",
    ContentKR = "QuestPickId가 존재하지 않습니다.",
    ContentTC = "QuestPickId不存在",
    ErrorCodeContent = "QuestPickId不存在",
    ErrorCodeId = 6015
  },
  [6016] = {
    ContentEN = "Quest chain inactive",
    ContentES = "La cadena de misiones no está activa",
    ContentFR = "Chaîne de quêtes inactive",
    ContentJP = "関連クエストは進行中ではありません",
    ContentKR = "퀘스트 체인이 진행 중이지 않습니다.",
    ContentTC = "任務鏈未在執行中",
    ErrorCodeContent = "任务链未在执行中",
    ErrorCodeId = 6016
  },
  [6017] = {
    ContentEN = "Current QuestPickId already completed. Please configure a new one.",
    ContentES = "El QuestPickId actual ya fue completado. Configura uno nuevo.",
    ContentFR = "Ce QuestPickID est déjà accompli. Veuillez en configurer un nouveau",
    ContentJP = "現在のQuestPickIdは完了しました。新しいQuestPickIdを設定してください",
    ContentKR = "현재 QuestPickId가 이미 완료되었습니다. 새로운 QuestPickId를 설정해 주세요.",
    ContentTC = "當前QuestPickId已經完成，請重新配置新的QuestPickId",
    ErrorCodeContent = "当前QuestPickId已经完成，请重新配置新的QuestPickId",
    ErrorCodeId = 6017
  },
  [6018] = {
    ContentEN = "No Drop available for the current Pick",
    ContentES = "No hay Drop disponible para este Pick",
    ContentFR = "Aucun Drop associé à ce Pick",
    ContentJP = "Pickに対応するDropが見つかりません",
    ContentKR = "해당 Pick에 대응하는 Drop이 존재하지 않습니다.",
    ContentTC = "不存在Pick對應的Drop",
    ErrorCodeContent = "不存在Pick对应的Drop",
    ErrorCodeId = 6018
  },
  [6019] = {
    ContentEN = "QuestPickId data already exists. Cannot add duplicates.",
    ContentES = "Ya existen datos para este QuestPickId. No se pueden duplicar.",
    ContentFR = "Les données associées à ce QuestPickID existent déjà. Ajout impossible",
    ContentJP = "QuestPickIdに対応するデータが存在します。繰り返し追加しないでください",
    ContentKR = "QuestPickId에 대응하는 데이터가 이미 존재하여 중복 추가가 금지됩니다.",
    ContentTC = "已經存在QuestPickId對應的資料禁止重複添加",
    ErrorCodeContent = "已经存在QuestPickId对应的数据禁止重复添加",
    ErrorCodeId = 6019
  },
  [6020] = {
    ContentEN = "Incorrect parameters for quest delivery",
    ContentES = "Parámetros incorrectos para la transferencia de misión",
    ContentFR = "Paramètres de transmission de quête incorrects",
    ContentJP = "クエスト伝送パラメータが正しくありません",
    ContentKR = "퀘스트 전송 파라미터 오류",
    ContentTC = "任務傳送參數錯誤",
    ErrorCodeContent = "任务传送参数错误",
    ErrorCodeId = 6020
  },
  [6021] = {
    ContentEN = "Quest chain requirements unmet",
    ContentES = "No se cumplen los requisitos de la cadena de misiones",
    ContentFR = "Conditions de la chaîne de quêtes non remplies",
    ContentJP = "連続クエストが未完成です",
    ContentKR = "퀘스트 체인 미완료",
    ContentTC = "任務鏈未完成",
    ErrorCodeContent = "任务链未完成",
    ErrorCodeId = 6021
  },
  [6022] = {
    ContentEN = "This quest ID does not exist in the quest chain",
    ContentES = "Este ID de cadena de misión no existe",
    ContentFR = "Cet ID de chaîne de quêtes n’existe pas dans le tableau",
    ContentJP = "連続クエストテーブルには該当する連続クエストのIDが見つかりません",
    ContentKR = "퀘스트 체인에 해당 퀘스트 체인 ID가 존재하지 않습니다.",
    ContentTC = "任務鍊表不存在該任務鏈ID",
    ErrorCodeContent = "任务链表不存在该任务链ID",
    ErrorCodeId = 6022
  },
  [6023] = {
    ContentEN = "GameMode does not exist in the quest operation",
    ContentES = "El GameMode no existe en la ejecución de la misión",
    ContentFR = "GameMode inexistant dans l’exécution de la quête",
    ContentJP = "クエスト実行にGameMOdeがありません",
    ContentKR = "퀘스트 진행 GameMode가 존재하지 않습니다.",
    ContentTC = "任務運行不存在GameMOde",
    ErrorCodeContent = "任务运行不存在GameMOde",
    ErrorCodeId = 6023
  },
  [6024] = {
    ContentEN = "IsRegionAllReady shows false in the quest operation",
    ContentES = "IsRegionAllReady es falso en la ejecución de la misión",
    ContentFR = "IsRegionAllReady est défini sur « false » dans l’exécution de la quête",
    ContentJP = "クエスト実行IsRegionAllReadyはfalse",
    ContentKR = "퀘스트 진행 IsRegionAllReady이 false입니다.",
    ContentTC = "任務運行IsRegionAllReady為false",
    ErrorCodeContent = "任务运行IsRegionAllReady为false",
    ErrorCodeId = 6024
  },
  [6025] = {
    ContentEN = "This quest is already in progress and cannot be started again",
    ContentES = "Esta misión ya está en curso, no se puede iniciar de nuevo",
    ContentFR = "Cette quête est déjà en cours et ne peut pas être relancée",
    ContentJP = "クエストが進行中のため、重複して開始することはできません",
    ContentKR = "현재 퀘스트 진행 중, 중복 시작할 수 없습니다.",
    ContentTC = "當前任務正在運行中禁止重複開始",
    ErrorCodeContent = "当前任务正在运行中禁止重复开始",
    ErrorCodeId = 6025
  },
  [6026] = {
    ContentEN = "This quest already exists",
    ContentES = "Esta misión ya existe",
    ContentFR = "Cette quête existe déjà",
    ContentJP = "保存されたクエストはすでに存在します",
    ContentKR = "저장 중인 퀘스트가 존재합니다.",
    ContentTC = "存儲的任務已經存在",
    ErrorCodeContent = "存储的任务已经存在",
    ErrorCodeId = 6026
  },
  [6027] = {
    ContentEN = "Key–value pair to remove not found",
    ContentES = "No existe el par clave-valor que se intenta eliminar",
    ContentFR = "Clé à supprimer introuvable",
    ContentJP = "削除されたキーが存在しません",
    ContentKR = "삭제하려는 키 값이 존재하지 않습니다.",
    ContentTC = "移除的鍵值對不存在",
    ErrorCodeContent = "移除的键值对不存在",
    ErrorCodeId = 6027
  },
  [6028] = {
    ContentEN = "Variable not found or not global",
    ContentES = "La variable no existe o no es una variable global",
    ContentFR = "Variable inexistante ou non globale",
    ContentJP = "グローバル変数が存在しませんまたは、グローバル変数ではありせん",
    ContentKR = "전역 변수가 존재하지 않거나 전역 변수가 아닙니다.",
    ContentTC = "全局變量不存在或者不是全局變量",
    ErrorCodeContent = "全局变量不存在或者不是全局变量",
    ErrorCodeId = 6028
  },
  [6029] = {
    ContentEN = "Prerequisite quest not unlocked",
    ContentES = "Misión previa no desbloqueada",
    ContentFR = "La quête préalable n’est pas débloquée",
    ContentJP = "前提クエストが解放されていません",
    ContentKR = "선행 퀘스트가 해제 상태여야 합니다.",
    ContentTC = "前置任務運行必須是解鎖狀態",
    ErrorCodeContent = "前置任务运行必须是解锁状态",
    ErrorCodeId = 6029
  },
  [6030] = {
    ContentEN = "Prerequisite quest must be accepted and completed manually",
    ContentES = "La misión previa debe ser aceptada y completada manualmente",
    ContentFR = "La quête préalable doit être acceptée et terminée manuellement",
    ContentJP = "前提クエストは手動で受け取る必要があります",
    ContentKR = "해당 선행 퀘스트는 수동으로 수락하여야 합니다.",
    ContentTC = "該前置任務需要手動接取完成",
    ErrorCodeContent = "该前置任务需要手动接取完成",
    ErrorCodeId = 6030
  },
  [6031] = {
    ContentEN = "Quest chain unlocked with no completed prerequisite quests. Unable to start.",
    ContentES = "Cadena de misiones desbloqueada sin misiones previas completadas. No se puede iniciar.",
    ContentFR = "Chaîne de quêtes débloquée sans quête préalable terminée. Impossible de commencer",
    ContentJP = "現在のクエストチェーンが未開放状態であり、前提クエストが実行されておらず、受け取ることはできません",
    ContentKR = "현재 퀘스트 체인이 해제 상태이며, 진행 중인 선행 퀘스트가 없어 수락할 수 없습니다.",
    ContentTC = "當前任務鏈狀態為解鎖且未運行任何前置任務，不能接取",
    ErrorCodeContent = "当前任务链状态为解锁且未运行任何前置任务，不能接取",
    ErrorCodeId = 6031
  },
  [6032] = {
    ContentEN = "Quest is not a prerequisite quest",
    ContentES = "La misión actual no es una misión previa",
    ContentFR = "Cette quête n’est pas une quête préalable",
    ContentJP = "現在のクエストは前提クエストではありません",
    ContentKR = "현재 퀘스트는 선행 퀘스트가 아닙니다.",
    ContentTC = "當前任務不是前置任務",
    ErrorCodeContent = "当前任务不是前置任务",
    ErrorCodeId = 6032
  },
  [6033] = {
    ContentEN = "Daily quest not found",
    ContentES = "Misión diaria no encontrada",
    ContentFR = "Quête quotidienne inexistante",
    ContentJP = "デイリークエストが見つかりません",
    ContentKR = "현재 일상 퀘스트가 존재하지 않습니다.",
    ContentTC = "當前日常任務不存在",
    ErrorCodeContent = "当前日常任务不存在",
    ErrorCodeId = 6033
  },
  [6034] = {
    ContentEN = "Daily achievement not found",
    ContentES = "Logro diario no encontrado",
    ContentFR = "Succès quotidien inexistant",
    ContentJP = "このアチーブメントは存在しません",
    ContentKR = "일상 업적이 존재하지 않습니다.",
    ContentTC = "日常成就不存在",
    ErrorCodeContent = "日常成就不存在",
    ErrorCodeId = 6034
  },
  [6035] = {
    ContentEN = "Daily task not completed",
    ContentES = "Misión diaria no completada",
    ContentFR = "Quête quotidienne non terminée",
    ContentJP = "デイリークエスト未完了",
    ContentKR = "일상 퀘스트가 완료되지 않았습니다.",
    ContentTC = "日常任務未完成",
    ErrorCodeContent = "日常任务未完成",
    ErrorCodeId = 6035
  },
  [6036] = {
    ContentEN = "Daily task not completed",
    ContentES = "Misión diaria no completada",
    ContentFR = "La quête quotidienne n’est pas terminée",
    ContentJP = "デイリークエストが完了状態ではありません",
    ContentKR = "일상 퀘스트가 완료 상태가 아닙니다.",
    ContentTC = "日常任務不是完成狀態",
    ErrorCodeContent = "日常任务不是完成状态",
    ErrorCodeId = 6036
  },
  [6037] = {
    ContentEN = "Progress below required target",
    ContentES = "No has alcanzado el progreso requerido",
    ContentFR = "Progression inférieure à l’objectif requis",
    ContentJP = "現在の進捗は目標進捗を下回っています",
    ContentKR = "현재 진행도가 목표 진행도 이하입니다.",
    ContentTC = "當前進度小於目標進度",
    ErrorCodeContent = "当前进度小于目标进度",
    ErrorCodeId = 6037
  },
  [6038] = {
    ContentEN = "Target progress not found",
    ContentES = "Progreso objetivo no encontrado",
    ContentFR = "Progression cible inexistante",
    ContentJP = "目標進捗は存在しません",
    ContentKR = "목표 진행도가 존재하지 않습니다.",
    ContentTC = "目標進度不存在",
    ErrorCodeContent = "目标进度不存在",
    ErrorCodeId = 6038
  },
  [6039] = {
    ContentEN = "Target progress not reached",
    ContentES = "Progreso objetivo no alcanzado",
    ContentFR = "Progression cible non atteinte",
    ContentJP = "目標進捗が完了状態ではありません",
    ContentKR = "목표 진행도가 완료 상태가 아닙니다.",
    ContentTC = "目標進度不是完成狀態",
    ErrorCodeContent = "目标进度不是完成状态",
    ErrorCodeId = 6039
  },
  [6040] = {
    ContentEN = "No reward available to claim",
    ContentES = "No hay recompensas disponibles para reclamar",
    ContentFR = "Échec de la récupération : aucune récompense disponible",
    ContentJP = "報酬の受取に失敗しました受け取りのできる報酬はありません",
    ContentKR = "수령 실패, 수령할 수 있는 보상이 없습니다.",
    ContentTC = "領取失敗，沒有可領取的獎勵",
    ErrorCodeContent = "领取失败，没有可领取的奖励",
    ErrorCodeId = 6040
  },
  [6041] = {
    ContentEN = "Daily quest is null",
    ContentES = "La misión diaria es nula",
    ContentFR = "Quête quotidienne inexistante",
    ContentJP = "デイリークエストがありません",
    ContentKR = "일상 퀘스트가 없습니다.",
    ContentTC = "日常任務為空",
    ErrorCodeContent = "日常任务为空",
    ErrorCodeId = 6041
  },
  [6042] = {
    ContentEN = "Tracked quest chain does not match target",
    ContentES = "La cadena de misiones seguida no coincide con el objetivo",
    ContentFR = "La chaîne de quêtes suivie ne correspond pas à la chaîne cible",
    ContentJP = "現在追跡中のクエストチェーンが目標クエストチェーンと一致していません",
    ContentKR = "현재 추적 중인 퀘스트 체인과 목표 퀘스트 체인이 일치하지 않습니다.",
    ContentTC = "當前追蹤的任務鏈與目標任務鏈不一致",
    ErrorCodeContent = "当前追踪的任务链与目标任务链不一致",
    ErrorCodeId = 6042
  },
  [6043] = {
    ContentEN = "No reward is available for the current progress level",
    ContentES = "No hay recompensa disponible para el nivel de progreso actual",
    ContentFR = "Aucune récompense associée à ce niveau de progression",
    ContentJP = "該当レベル報酬は存在しません",
    ContentKR = "진행도 테이블에 맞는 레벨 보상이 존재하지 않습니다.",
    ContentTC = "進度在表中不存在對應等級獎勵",
    ErrorCodeContent = "进度在表中不存在对应等级奖励",
    ErrorCodeId = 6043
  },
  [6044] = {
    ContentEN = "Daily quest not unlocked",
    ContentES = "Misión diaria no está desbloqueada",
    ContentFR = "Quêtes quotidiennes non débloquées",
    ContentJP = "デイリークエスト未開放",
    ContentKR = "일상 퀘스트가 해제되지 않았습니다.",
    ContentTC = "日常任務未解鎖",
    ErrorCodeContent = "日常任务未解锁",
    ErrorCodeId = 6044
  },
  [6045] = {
    ContentEN = "Daily dialogue not found",
    ContentES = "Diálogo diario no encontrado",
    ContentFR = "Dialogue quotidien inexistant",
    ContentJP = "デイリー会話は存在しません",
    ContentKR = "일상 대화가 존재하지 않습니다.",
    ContentTC = "日常對話不存在",
    ErrorCodeContent = "日常对话不存在",
    ErrorCodeId = 6045
  },
  [6046] = {
    ContentEN = "Daily quest reward already claimed",
    ContentES = "Recompensa de misión diaria ya reclamada",
    ContentFR = "Récompense de quête quotidienne déjà réclamée",
    ContentJP = "デイリークエスト報酬を受取済みです",
    ContentKR = "일상 퀘스트 보상을 이미 수령했습니다.",
    ContentTC = "日常任務獎勵已經領取",
    ErrorCodeContent = "日常任务奖励已经领取",
    ErrorCodeId = 6046
  },
  [6050] = {
    ContentEN = "Invalid submission quest configuration",
    ContentES = "Configuración incorrecta de la misión de entrega",
    ContentFR = "Configuration de quête de livraison invalide",
    ContentJP = "クエストに配置エラー発生",
    ContentKR = "제출한 퀘스트 설정에 오류가 있습니다.",
    ContentTC = "提交任務配置有誤",
    ErrorCodeContent = "提交任务配置有误",
    ErrorCodeId = 6050
  },
  [6051] = {
    ContentEN = "Submission quest already completed",
    ContentES = "Misión de entrega completada",
    ContentFR = "Quête de livraison déjà complétée",
    ContentJP = "クエストは完了しました",
    ContentKR = "제출한 퀘스트가 이미 완료되었습니다.",
    ContentTC = "提交任務已完成",
    ErrorCodeContent = "提交任务已完成",
    ErrorCodeId = 6051
  },
  [6052] = {
    ContentEN = "Submission quest not in progress",
    ContentES = "La misión de entrega no está en curso",
    ContentFR = "La quête de livraison n’est pas en cours",
    ContentJP = "クエストは進行中ではありません",
    ContentKR = "제출한 퀘스트가 진행 중 상태가 아닙니다.",
    ContentTC = "提交任務未在進行中",
    ErrorCodeContent = "提交任务未在进行中",
    ErrorCodeId = 6052
  },
  [6053] = {
    ContentEN = "Insufficient materials for submission quest",
    ContentES = "Materiales insuficientes para la misión de entrega",
    ContentFR = "Matériaux insuffisants pour la quête de livraison",
    ContentJP = "クエストに必要な素材が不足しています",
    ContentKR = "퀘스트 제출에 필요한 재료가 부족합니다.",
    ContentTC = "提交任務所需材料不足",
    ErrorCodeContent = "提交任务所需材料不足",
    ErrorCodeId = 6053
  },
  [6054] = {
    ContentEN = "The corresponding quest for this submission has not been completed",
    ContentES = "La misión de entrega correspondiente aún no se ha completado",
    ContentFR = "La quête de livraison associée n’est pas complétée",
    ContentJP = "クエスト未完了",
    ContentKR = "해당 퀘스트의 제출 임무가 완료되지 않았습니다.",
    ContentTC = "任務對應的提交任務未完成",
    ErrorCodeContent = "任务对应的提交任务未完成",
    ErrorCodeId = 6054
  },
  [7001] = {
    ContentEN = "Item status change exceeds the allowable range",
    ContentES = "El cambio de estado del objeto excede el rango permitido",
    ContentFR = "Modification de l’état de l’objet hors plage autorisée",
    ContentJP = "アイテムの状態変更が許容範囲を超えました",
    ContentKR = "아이템 상태 변경 범위가 최대를 초과했습니다.",
    ContentTC = "物品狀態改變超過最大狀態改變的跨度",
    ErrorCodeContent = "物品状态改变超过最大状态改变的跨度",
    ErrorCodeId = 7001
  },
  [7002] = {
    ContentEN = "Service unavailable for this item",
    ContentES = "Este objeto no está disponible en el servicio",
    ContentFR = "Cet objet n’existe pas dans le service",
    ContentJP = "このアイテムはサービス対象外です",
    ContentKR = "서비스에 해당 아이템이 존재하지 않습니다.",
    ContentTC = "服務中不存在該物品",
    ErrorCodeContent = "服务中不存在该物品",
    ErrorCodeId = 7002
  },
  [7003] = {
    ContentEN = "This item cannot be sold",
    ContentFR = "Cet objet ne peut pas être vendu",
    ContentJP = "このアイテムは売却できません",
    ContentKR = "해당 아이템을 판매할 수 없습니다",
    ContentTC = "該物品無法出售",
    ErrorCodeContent = "该物品无法出售",
    ErrorCodeId = 7003
  },
  [7004] = {
    ContentEN = "Maximum limit reached. Cannot sell more",
    ContentFR = "Quantité maximale atteinte. Impossible de vendre davantage",
    ContentJP = "売却数量が上限に達しています",
    ContentKR = "판매 수량 상한에 도달했습니다",
    ContentTC = "出售數量已達上限",
    ErrorCodeContent = "出售数量已达上限",
    ErrorCodeId = 7004
  },
  [7005] = {
    ContentEN = "Insufficient item quantity",
    ContentFR = "Quantité d’objets insuffisante",
    ContentJP = "アイテムの数が不足しています",
    ContentKR = "아이템 수량 부족",
    ContentTC = "物品數量不足",
    ErrorCodeContent = "物品数量不足",
    ErrorCodeId = 7005
  },
  [7006] = {
    ContentEN = "Locked Successfully",
    ContentES = "Bloqueado correctamente",
    ContentFR = "Verrouillage réussi",
    ContentJP = "ロックしました",
    ContentKR = "잠금 성공",
    ContentTC = "鎖定成功",
    ErrorCodeContent = "锁定成功",
    ErrorCodeId = 7006
  },
  [7007] = {
    ContentEN = "Unlocked Successfully",
    ContentES = "Desbloqueado correctamente",
    ContentFR = "Déverrouillage réussi",
    ContentJP = "アンロックしました",
    ContentKR = "해제 성공",
    ContentTC = "解鎖成功",
    ErrorCodeContent = "解锁成功",
    ErrorCodeId = 7007
  },
  [7008] = {
    ContentEN = "Sold",
    ContentES = "Venta realizada",
    ContentFR = "Vente réussie",
    ContentJP = "売却しました",
    ContentKR = "판매 성공",
    ContentTC = "出售成功",
    ErrorCodeContent = "出售成功",
    ErrorCodeId = 7008
  },
  [7009] = {
    ContentEN = "Item locked",
    ContentES = "El objeto está bloqueado",
    ContentFR = "Cet objet est verrouillé",
    ContentJP = "このアイテムはロックされています",
    ContentKR = "해당 아이템은 잠금 상태입니다.",
    ContentTC = "該物品已鎖定",
    ErrorCodeContent = "该物品已锁定",
    ErrorCodeId = 7009
  },
  [7010] = {
    ContentEN = "Secured items cannot be sold",
    ContentFR = "Les objets verrouillés ne peuvent pas être vendus ni extraits",
    ContentJP = "ロックされたアイテムは売却できません",
    ContentKR = "잠금 아이템을 판매할 수 없습니다",
    ContentTC = "鎖定物品不可出售",
    ErrorCodeContent = "锁定物品不可出售/萃取",
    ErrorCodeId = 7010
  },
  [7011] = {
    ContentEN = "Maximum limit reached. Cannot sell more",
    ContentES = "Se alcanzó el límite de venta",
    ContentFR = "Limite de vente atteinte",
    ContentJP = "売却可能数が上限に達しています",
    ContentKR = "판매 가능 수량이 최대치에 도달했습니다.",
    ContentTC = "可出售數量已達上限",
    ErrorCodeContent = "可出售数量已达上限",
    ErrorCodeId = 7011
  },
  [7012] = {
    ContentEN = "Equipped weapons cannot be sold",
    ContentFR = "Impossible de recycler une arme équipée",
    ContentJP = "装着中の武器は売却できません",
    ContentKR = "장비 중인 무기를 판매할 수 없습니다",
    ContentTC = "裝備中的武器不可分解",
    ErrorCodeContent = "装备中的武器不可分解",
    ErrorCodeId = 7012
  },
  [7013] = {
    ContentEN = "This item cannot be locked",
    ContentES = "Este objeto no se puede bloquear",
    ContentFR = "Impossible de verrouiller cet objet",
    ContentJP = "このアイテムはロックできません",
    ContentKR = "해당 아이템을 잠글 수 없습니다.",
    ContentTC = "該物品無法鎖定",
    ErrorCodeContent = "该物品无法锁定",
    ErrorCodeId = 7013
  },
  [7014] = {
    ContentEN = "This item cannot be locked, sold or extracted",
    ContentES = "Este objeto no se puede bloquear, vender ni extraer",
    ContentFR = "Impossible de verrouiller, vendre ou extraire cet objet",
    ContentJP = "このアイテムはロック/売却/抽出できません",
    ContentKR = "해당 아이템은 잠금/판매/추출이 불가능합니다.",
    ContentTC = "該物品無法鎖定/出售/萃取",
    ErrorCodeContent = "该物品无法锁定/出售/萃取",
    ErrorCodeId = 7014
  },
  [7015] = {
    ContentEN = "This item cannot be sold",
    ContentFR = "Cet objet ne peut pas être vendu",
    ContentJP = "このアイテムは売却できません",
    ContentKR = "해당 아이템을 판매할 수 없습니다",
    ContentTC = "該物品無法出售",
    ErrorCodeContent = "该物品无法出售",
    ErrorCodeId = 7015
  },
  [7016] = {
    ContentEN = "This item cannot be secured",
    ContentES = "Este objeto no se puede bloquear",
    ContentFR = "Cet objet ne peut pas être débloqué",
    ContentJP = "このアイテムはロックできません",
    ContentKR = "해당 아이템을 잠금할 수 없습니다",
    ContentTC = "該物品無法鎖定",
    ErrorCodeContent = "该物品无法锁定",
    ErrorCodeId = 7016
  },
  [7017] = {
    ContentEN = "This item cannot be unlocked",
    ContentFR = "Cet objet ne peut pas être débloqué",
    ContentJP = "このアイテムのロック解除はできません",
    ContentKR = "해당 아이템을 해제할 수 없습니다.",
    ContentTC = "該物品無法解鎖",
    ErrorCodeContent = "该物品无法解锁",
    ErrorCodeId = 7017
  },
  [7018] = {
    ContentEN = "Failed to lock the item",
    ContentES = "Error al bloquear el objeto",
    ContentFR = "Échec du verrouillage de l’objet",
    ContentJP = "アイテムロックエラー",
    ContentKR = "아이템 잠금에 실패했습니다.",
    ContentTC = "物品鎖定失敗",
    ErrorCodeContent = "物品锁定失败",
    ErrorCodeId = 7018
  },
  [7019] = {
    ContentEN = "Failed to unlock the item",
    ContentES = "Error al desbloquear el objeto",
    ContentFR = "Échec du déverrouillage de l’objet",
    ContentJP = "アイテムアンロックエラー",
    ContentKR = "아이템 잠금 해제에 실패했습니다.",
    ContentTC = "物品解鎖失敗",
    ErrorCodeContent = "物品解锁失败",
    ErrorCodeId = 7019
  },
  [7020] = {
    ContentEN = "Item not locked",
    ContentES = "El objeto no está bloqueado",
    ContentFR = "L’objet n’est pas verrouillé",
    ContentJP = "アイテムがロックされていません",
    ContentKR = "아이템이 잠겨있지 않습니다.",
    ContentTC = "物品沒有上鎖",
    ErrorCodeContent = "物品没有上锁",
    ErrorCodeId = 7020
  },
  [7021] = {
    ContentEN = "Item unavailable",
    ContentES = "El objeto no se puede usar",
    ContentFR = "Objet inutilisable",
    ContentJP = "アイテムが使用できません",
    ContentKR = "아이템을 사용할 수 없습니다.",
    ContentTC = "物品不能使用",
    ErrorCodeContent = "物品不能使用",
    ErrorCodeId = 7021
  },
  [7022] = {
    ContentEN = "Item cannot be selected",
    ContentES = "No se puede seleccionar el objeto",
    ContentFR = "Cet objet ne peut pas être sélectionné",
    ContentJP = "アイテムが選択できません",
    ContentKR = "아이템을 선택할 수 없습니다.",
    ContentTC = "物品不能自選",
    ErrorCodeContent = "物品不能自选",
    ErrorCodeId = 7022
  },
  [7023] = {
    ContentEN = "Invalid parameters for item selection list",
    ContentES = "Parámetros inválidos de la lista de la selección de objetos",
    ContentFR = "Paramètres de la liste de sélection d’objets invalides",
    ContentJP = "アイテム選択リストエラー",
    ContentKR = "아이템 선택 목록 파라미터에 오류가 발생했습니다.",
    ContentTC = "物品自選列表參數錯誤",
    ErrorCodeContent = "物品自选列表参数错误",
    ErrorCodeId = 7023
  },
  [7024] = {
    ContentEN = "Invalid item selection quantity",
    ContentES = "Cantidad de objetos seleccionados no válida",
    ContentFR = "Quantité de sélection d’objets invalide",
    ContentJP = "アイテム選択数エラー",
    ContentKR = "아이템 선택 수량에 오류가 발생했습니다.",
    ContentTC = "物品自選數量錯誤",
    ErrorCodeContent = "物品自选数量错误",
    ErrorCodeId = 7024
  },
  [7025] = {
    ContentEN = "Maximum limit exceeded",
    ContentES = "Se ha superado el límite máximo",
    ContentFR = "Valeur maximale dépassée",
    ContentJP = "最大値を超えました",
    ContentKR = "상한을 초과했습니다.",
    ContentTC = "超過最大值",
    ErrorCodeContent = "超过最大值",
    ErrorCodeId = 7025
  },
  [7026] = {
    ContentEN = "Duplicate item detected",
    ContentES = "Se detectaron objetos duplicados",
    ContentFR = "Ajout en doublon détecté",
    ContentJP = "重複追加",
    ContentKR = "중복 추가입니다.",
    ContentTC = "重複添加",
    ErrorCodeContent = "重复添加",
    ErrorCodeId = 7026
  },
  [7027] = {
    ContentEN = "No matching data found in table",
    ContentES = "Datos coincidentes en la tabla no encontrados",
    ContentFR = "Données correspondantes introuvables dans la table",
    ContentJP = "この情報は存在しません",
    ContentKR = "해당 테이블 정보가 존재하지 않습니다.",
    ContentTC = "不存在該表信息",
    ErrorCodeContent = "不存在该表信息",
    ErrorCodeId = 7027
  },
  [7028] = {
    ContentEN = "Item not found",
    ContentES = "Objeto no encontrado",
    ContentFR = "Objet inexistant",
    ContentJP = "このアイテムは存在しません",
    ContentKR = "해당 아이템이 존재하지 않습니다.",
    ContentTC = "不存在該物品",
    ErrorCodeContent = "不存在该物品",
    ErrorCodeId = 7028
  },
  [7029] = {
    ContentEN = "Source not found",
    ContentES = "Fuente no encontrada",
    ContentFR = "Source inexistante",
    ContentJP = "このソースは存在しません",
    ContentKR = "해당 출처가 존재하지 않습니다.",
    ContentTC = "不存在該來源",
    ErrorCodeContent = "不存在该来源",
    ErrorCodeId = 7029
  },
  [7030] = {
    ContentEN = "Limited-time item not found",
    ContentES = "Objetos de tiempo limitado no encontrados",
    ContentFR = "Objet à durée limitée inexistant",
    ContentJP = "この期間限定アイテムは存在しません",
    ContentKR = "기간 한정 아이템이 존재하지 않습니다.",
    ContentTC = "不存在限時道具",
    ErrorCodeContent = "不存在限时道具",
    ErrorCodeId = 7030
  },
  [7031] = {
    ContentEN = "Item already exists",
    ContentES = "El objeto ya existe",
    ContentFR = "Cet objet existe déjà",
    ContentJP = "このアイテムは存在します",
    ContentKR = "해당 아이템이 존재합니다.",
    ContentTC = "該物品存在",
    ErrorCodeContent = "该物品存在",
    ErrorCodeId = 7031
  },
  [7032] = {
    ContentEN = "Insufficient dyes",
    ContentES = "Tintes insuficientes",
    ContentFR = "Teintures insuffisantes",
    ContentJP = "染料不足",
    ContentKR = "염료가 부족합니다.",
    ContentTC = "染色劑不足",
    ErrorCodeContent = "染色剂不足",
    ErrorCodeId = 7032
  },
  [7033] = {
    ContentEN = "Dyes not found",
    ContentES = "Tintes no encontrados",
    ContentFR = "Ressource de teinture inexistante",
    ContentJP = "該当染料が見つかりません",
    ContentKR = "염료 리소스가 존재하지 않습니다.",
    ContentTC = "不存在染色劑資源",
    ErrorCodeContent = "不存在染色剂资源",
    ErrorCodeId = 7033
  },
  [7034] = {
    ContentEN = "Dye cannot be replenished",
    ContentES = "No es posible recargar el tinte",
    ContentFR = "Cette teinture ne peut pas être rechargée",
    ContentJP = "この染料はカラーリングの補足に適用できません",
    ContentKR = "해당 염료는 염색 리소스 보충을 지원하지 않습니다.",
    ContentTC = "該染色劑不支持補充染色資源",
    ErrorCodeContent = "该染色剂不支持补充染色资源",
    ErrorCodeId = 7034
  },
  [8001] = {
    ContentEN = "Combat in progress, unable to enter the instance",
    ContentFR = "Combat en cours. Impossible d’entrer dans la mission",
    ContentJP = "戦闘中のため、ステージに入れません",
    ContentKR = "전투 중에 스테이지에 진입할 수 없습니다.",
    ContentTC = "正在戰鬥中，無法進入副本",
    ErrorCodeContent = "正在战斗中，无法进入委托",
    ErrorCodeId = 8001
  },
  [8002] = {
    ContentEN = "Matching in progress, unable to enter the instance",
    ContentFR = "Recherche de groupe en cours. Impossible d’entrer dans la mission",
    ContentJP = "マッチング中のため、ステージに入れません",
    ContentKR = "매칭 중에 스테이지에 진입할 수 없습니다.",
    ContentTC = "正在匹配中，無法進入副本",
    ErrorCodeContent = "正在匹配中，无法进入委托",
    ErrorCodeId = 8002
  },
  [8003] = {
    ContentEN = "The instance is not yet unlocked and inaccessible",
    ContentFR = "Mission non débloquée. Entrée impossible",
    ContentJP = "ステージが未解放のため、入れません",
    ContentKR = "스테이지가 해제되지 않아 진입할 수 없습니다.",
    ContentTC = "副本未解鎖，無法進入",
    ErrorCodeContent = "委托未解锁，无法进入",
    ErrorCodeId = 8003
  },
  [8004] = {
    ContentEN = "The instance has been closed and is inaccessible",
    ContentFR = "Mission fermée. Entrée impossible",
    ContentJP = "本ステージが終了しているため、入れません",
    ContentKR = "스테이지가 종료되어 진입할 수 없습니다.",
    ContentTC = "副本已關閉，無法進入",
    ErrorCodeContent = "委托已关闭，无法进入",
    ErrorCodeId = 8004
  },
  [8005] = {
    ContentEN = "The instance does not exist",
    ContentFR = "Cette mission n’existe pas",
    ContentJP = "このステージが見つかりません",
    ContentKR = "존재하지 않는 스테이지입니다.",
    ContentTC = "該副本不存在",
    ErrorCodeContent = "该委托不存在",
    ErrorCodeId = 8005
  },
  [8006] = {
    ContentEN = "Commission not created",
    ContentES = "La comisión no ha sido creada",
    ContentFR = "Cette mission n’a pas été créée",
    ContentJP = "この依頼は作成されていません",
    ContentKR = "해당 의뢰가 생성되지 않았습니다.",
    ContentTC = "該委託未創建",
    ErrorCodeContent = "该委托未创建",
    ErrorCodeId = 8006
  },
  [8007] = {
    ContentEN = "No Geniemons available in this commission",
    ContentES = "No hay mascotas disponibles en esta instancia",
    ContentFR = "Aucun Géniemon disponible dans cette mission",
    ContentJP = "ステージで生成可能なジェネモンがありません",
    ContentKR = "스테이지에 생성 가능한 펫이 없습니다.",
    ContentTC = "副本沒有可生成的寵物",
    ErrorCodeContent = "副本没有可生成的魔灵",
    ErrorCodeId = 8007
  },
  [8008] = {
    ContentEN = "Event generator called outside of the commission",
    ContentES = "El generador de eventos fue llamado fuera de la instancia",
    ContentFR = "Le générateur d’événements a été appelé hors de la mission",
    ContentJP = "イベント生成ジェネレーターがステージ外で呼び出されました",
    ContentKR = "스테이지 이벤트 생성기를 호출할 때 스테이지 내에 있지 않았습니다.",
    ContentTC = "調用副本事件生成器時不在副本中",
    ErrorCodeContent = "调用副本事件生成器时不在副本中",
    ErrorCodeId = 8008
  },
  [8009] = {
    ContentEN = "Unable to catch Geniemons after joining ongoing co-op commissions",
    ContentFR = "Impossible d’obtenir ce Géniemon en rejoignant une mission multijoueur en cours",
    ContentJP = "マルチプレイの依頼に途中参加する場合、ジェネモンを獲得できません。",
    ContentKR = "멀티 의뢰에 중도 합류 시 해당 마령을 획득할 수 없습니다.",
    ContentTC = "中途加入聯機委托，無法獲取該魔靈",
    ErrorCodeContent = "中途加入联机委托，无法获取该魔灵",
    ErrorCodeId = 8009
  },
  [8010] = {
    ContentEN = "Failed to capture Geniemon",
    ContentES = "Error al capturar al Geniemon",
    ContentFR = "Échec de la capture du Géniemon",
    ContentJP = "ジェネモン給餌失敗",
    ContentKR = "마령 포획에 실패했습니다.",
    ContentTC = "魔靈捕捉失敗",
    ErrorCodeContent = "魔灵捕捉失败",
    ErrorCodeId = 8010
  },
  [8011] = {
    ContentEN = "Insufficient Geniemon food resources",
    ContentES = "Recursos de comida para Geniemon insuficientes",
    ContentFR = "Ressources de nourriture pour Géniemon insuffisantes",
    ContentJP = "ジェネモンの食物が不足しています",
    ContentKR = "마령 음식 리소스가 부족합니다.",
    ContentTC = "魔靈食物資源不足",
    ErrorCodeContent = "魔灵食物资源不足",
    ErrorCodeId = 8011
  },
  [8012] = {
    ContentEN = "Stage cannot be run multiple times simultaneously",
    ContentES = "El nivel no puede ejecutarse simultáneamente en varias instancias",
    ContentFR = "Impossible d’exécuter plusieurs instances du même niveau",
    ContentJP = "複数のステージを同時に参加できません",
    ContentKR = "스테이지를 중복 오픈할 수 없습니다.",
    ContentTC = "關卡不能多開",
    ErrorCodeContent = "关卡不能多开",
    ErrorCodeId = 8012
  },
  [8013] = {
    ContentEN = "Invalid stage ticket",
    ContentES = "Ticket de nivel inválido",
    ContentFR = "Ticket de niveau invalide",
    ContentJP = "ステージチケット無効",
    ContentKR = "스테이지 티켓이 유효하지 않습니다.",
    ContentTC = "關卡門票無效",
    ErrorCodeContent = "关卡门票无效",
    ErrorCodeId = 8013
  },
  [8015] = {
    ContentEN = "Treat not allowed for this Geniemon",
    ContentES = "Comida no apta para este Geniemon",
    ContentFR = "Cette friandise ne peut pas être utilisée sur ce Géniemon",
    ContentJP = "ジェネモンにこの餌を使用することはできません",
    ContentKR = "마령에게 현재 사료를 사용할 수 없습니다.",
    ContentTC = "魔靈不允許使用當前飼料",
    ErrorCodeContent = "魔灵不允许使用当前饲料",
    ErrorCodeId = 8015
  },
  [8016] = {
    ContentEN = "Invalid event stage type",
    ContentES = "Tipo de etapa de evento inválido",
    ContentFR = "Type de niveau d’événement invalide",
    ContentJP = "イベントステージのタイプが無効です",
    ContentKR = "이벤트 스테이지 유형이 유효하지 않습니다.",
    ContentTC = "活動關卡類型無效",
    ErrorCodeContent = "活动关卡类型无效",
    ErrorCodeId = 8016
  },
  [8017] = {
    ContentEN = "Event stage not active",
    ContentES = "Etapa del evento no activada",
    ContentFR = "Niveau d’événement non disponible",
    ContentJP = "イベントステージ未開放",
    ContentKR = "이벤트 스테이지가 오픈되지 않았습니다.",
    ContentTC = "活動關卡未開啟",
    ErrorCodeContent = "活动关卡未开启",
    ErrorCodeId = 8017
  },
  [8018] = {
    ContentEN = "Stage has reached maximum number of rounds",
    ContentES = "El nivel alcanzó el número máximo de rondas",
    ContentFR = "Nombre maximal de vagues atteint",
    ContentJP = "ステージの最大ラウンド数に達した",
    ContentKR = "스테이지 최대 라운드에 도달했습니다.",
    ContentTC = "關卡已到最大輪次",
    ErrorCodeContent = "关卡已到最大轮次",
    ErrorCodeId = 8018
  },
  [8019] = {
    ContentEN = "Stage phase does not allow ticket selection",
    ContentES = "No se pueden seleccionar tickets en esta fase del nivel",
    ContentFR = "Impossible de sélectionner un ticket à cette phase",
    ContentJP = "現在の段階では、チケットを選択できません",
    ContentKR = "현재 스테이지 단계에서 티켓을 선택할 수 없습니다.",
    ContentTC = "關卡當前階段不能選擇門票",
    ErrorCodeContent = "关卡当前阶段不能选择门票",
    ErrorCodeId = 8019
  },
  [8020] = {
    ContentEN = "Invalid stage",
    ContentES = "Nivel inválido",
    ContentFR = "Niveau invalide",
    ContentJP = "ステージ無効",
    ContentKR = "스테이지가 유효하지 않습니다.",
    ContentTC = "關卡無效",
    ErrorCodeContent = "关卡无效",
    ErrorCodeId = 8020
  },
  [8021] = {
    ContentEN = "Invalid stage parameters",
    ContentES = "Parámetros del nivel inválidos",
    ContentFR = "Paramètres de niveau invalides",
    ContentJP = "ステージデータ無効",
    ContentKR = "스테이지 파라미터가 유효하지 않습니다.",
    ContentTC = "關卡參數無效",
    ErrorCodeContent = "关卡参数无效",
    ErrorCodeId = 8021
  },
  [8022] = {
    ContentEN = "Stage data not found",
    ContentES = "Información del nivel no encontrada",
    ContentFR = "Données du niveau introuvables",
    ContentJP = "ステージ情報が存在しません",
    ContentKR = "스테이지 정보가 존재하지 않습니다.",
    ContentTC = "關卡信息不存在",
    ErrorCodeContent = "关卡信息不存在",
    ErrorCodeId = 8022
  },
  [8023] = {
    ContentEN = "Co-op stage settlement data not found",
    ContentES = "Datos de liquidación del nivel en cooperativo no encontrados",
    ContentFR = "Données de fin de mission coop introuvables",
    ContentJP = "オンラインのダンジョン決算情報が存在しません",
    ContentKR = "결산 시 멀티 장면 정보가 존재하지 않습니다.",
    ContentTC = "結算聯機場景信息不存在",
    ErrorCodeContent = "结算联机场景信息不存在",
    ErrorCodeId = 8023
  },
  [9001] = {
    ContentEN = "The skill does not exist",
    ContentFR = "Cette compétence n’existe pas",
    ContentJP = "このスキルが見つかりません",
    ContentKR = "존재하지 않는 스킬입니다",
    ContentTC = "該技能不存在",
    ErrorCodeContent = "该技能不存在",
    ErrorCodeId = 9001
  },
  [9002] = {
    ContentEN = "Skill already maxed out",
    ContentES = "La habilidad ya está al nivel máximo",
    ContentFR = "Compétence déjà au niveau maximal",
    ContentJP = "スキルがレベルMAXになっています",
    ContentKR = "스킬이 최대 레벨에 도달했습니다.",
    ContentTC = "技能已滿級",
    ErrorCodeContent = "技能已满级",
    ErrorCodeId = 9002
  },
  [9003] = {
    ContentEN = "Higher Ascend level required for further upgrades",
    ContentES = "Se requiere un nivel de ascenso mayor para mejorar",
    ContentFR = "Phase d’ascension supérieure requise pour continuer l’amélioration",
    ContentJP = "レベルアップは限界突破レベルによって制限されます",
    ContentKR = "현재 돌파 레벨 제한으로 인해 레벨업이 제한됩니다.",
    ContentTC = "升級受到當前突破等級限制",
    ErrorCodeContent = "升级受到当前突破等级限制",
    ErrorCodeId = 9003
  },
  [9004] = {
    ContentEN = "Skill level parameter error",
    ContentES = "Error en los parámetros del nivel de habilidad",
    ContentFR = "Paramètre de niveau de compétence incorrect",
    ContentJP = "スキルレベルのパラメータが正しくありません",
    ContentKR = "스킬 레벨 파라미터가 잘못되었습니다.",
    ContentTC = "技能等級參數錯誤",
    ErrorCodeContent = "技能等级参数错误",
    ErrorCodeId = 9004
  },
  [9005] = {
    ContentEN = "Skill not unlocked",
    ContentES = "Habilidad no desbloqueada",
    ContentFR = "Compétence non débloquée",
    ContentJP = "スキル未解放",
    ContentKR = "스킬이 해제되지 않았습니다.",
    ContentTC = "技能未解鎖",
    ErrorCodeContent = "技能未解锁",
    ErrorCodeId = 9005
  },
  [9006] = {
    ContentEN = "Skill tree not found",
    ContentES = "Árbol de habilidades no encontrados",
    ContentFR = "Arbre de compétences inexistant",
    ContentJP = "スキルツリーが存在しません",
    ContentKR = "스킬 트리가 존재하지 않습니다.",
    ContentTC = "技能樹不存在",
    ErrorCodeContent = "技能树不存在",
    ErrorCodeId = 9006
  },
  [9007] = {
    ContentEN = "Skill tree node not found",
    ContentES = "Nodo del árbol de habilidades no encontrado",
    ContentFR = "Nœud de l’arbre de compétences inexistant",
    ContentJP = " スキルツリーのノードが存在しません",
    ContentKR = "스킬 트리 노드가 존재하지 않습니다.",
    ContentTC = "技能樹節點不存在",
    ErrorCodeContent = "技能树节点不存在",
    ErrorCodeId = 9007
  },
  [9008] = {
    ContentEN = "Skill tree node already active",
    ContentES = "El nodo del árbol de habilidades ya está activado",
    ContentFR = "Nœud de l’arbre de compétences déjà activé",
    ContentJP = " スキルツリーのノードはアクティブ済みです",
    ContentKR = "현재 스킬 트리 노드가 이미 활성화되었습니다.",
    ContentTC = "當前技能樹節點已激活",
    ErrorCodeContent = "当前技能树节点已激活",
    ErrorCodeId = 9008
  },
  [9009] = {
    ContentEN = "Skill node requires higher character ascension level",
    ContentES = "El nodo de habilidad actual requiere un nivel de ascenso de personaje superior",
    ContentFR = "Ce nœud de compétence nécessite un niveau d’ascension du personnage plus élevé",
    ContentJP = " スキルツリーのノードはスキルです",
    ContentKR = "현재 스킬 트리 노드 활성화 여부는 캐릭터의 돌파 레벨에 의해 결정됩니다.",
    ContentTC = "當前技能樹節點是技能節點激活依賴角色的突破等級",
    ErrorCodeContent = "当前技能树节点是技能节点激活依赖角色的突破等级",
    ErrorCodeId = 9009
  },
  [10001] = {
    ContentEN = "Unable to exit the current area",
    ContentFR = "Impossible de quitter cette zone",
    ContentJP = "このエリアから離れません",
    ContentKR = "해당 구역에서 떠날 수 없습니다",
    ContentTC = "無法退出該區域",
    ErrorCodeContent = "无法退出该区域",
    ErrorCodeId = 10001
  },
  [10002] = {
    ContentEN = "Combat in progress, unable to enter the area",
    ContentFR = "Combat en cours. Impossible d’entrer dans la zone",
    ContentJP = "戦闘中のため、このエリアに入れません",
    ContentKR = "현재 전투 상태로 구역에 진입할 수 없습니다",
    ContentTC = "當前處於戰鬥狀態，無法進入區域",
    ErrorCodeContent = "当前处于战斗状态，无法进入区域",
    ErrorCodeId = 10002
  },
  [10003] = {
    ContentEN = "Matching in progress, unable to enter the area",
    ContentFR = "Recherche en cours. Impossible d’entrer dans la zone",
    ContentJP = "マッチング中のため、このエリアに入れません",
    ContentKR = "현재 매칭 상태로 구역에 진입할 수 없습니다",
    ContentTC = "當前處於匹配階段，無法進入區域",
    ErrorCodeContent = "当前处于匹配阶段，无法进入区域",
    ErrorCodeId = 10003
  },
  [10004] = {
    ContentEN = "The area does not exist",
    ContentFR = "Cette zone n’existe pas",
    ContentJP = "このエリアが見つかりません",
    ContentKR = "해당 구역이 존재하지 않습니다",
    ContentTC = "該區域不存在",
    ErrorCodeContent = "该区域不存在",
    ErrorCodeId = 10004
  },
  [10005] = {
    ContentEN = "Quest data does not exist",
    ContentFR = "Données de quête inexistantes",
    ContentJP = "クエストデータが見つかりません",
    ContentKR = "퀘스트 데이터가 존재하지 않습니다",
    ContentTC = "任務資料不存在",
    ErrorCodeContent = "任务数据不存在",
    ErrorCodeId = 10005
  },
  [10006] = {
    ContentEN = "Quest data does not exist",
    ContentFR = "Données de quête inexistantes",
    ContentJP = "クエストデータが見つかりません",
    ContentKR = "퀘스트 데이터가 존재하지 않습니다",
    ContentTC = "任務資料不存在",
    ErrorCodeContent = "任务数据不存在",
    ErrorCodeId = 10006
  },
  [10007] = {
    ContentEN = "Real-time location data unavailable in this area",
    ContentFR = "Synchronisation de position impossible dans cette zone",
    ContentJP = "このエリアでは位置情報の同期ができません",
    ContentKR = "해당 구역에서 위치 정보를 동기화할 수 없습니다",
    ContentTC = "該區域無法同步位置資訊",
    ErrorCodeContent = "该区域无法同步位置信息",
    ErrorCodeId = 10007
  },
  [10008] = {
    ContentEN = "Player info does not exist",
    ContentFR = "Informations du joueur inexistantes",
    ContentJP = "プレイヤー情報が見つかりません",
    ContentKR = "플레이어 정보가 존재하지 않습니다",
    ContentTC = "玩家資訊不存在",
    ErrorCodeContent = "玩家信息不存在",
    ErrorCodeId = 10008
  },
  [10009] = {
    ContentEN = "Already in the area, cannot teleport",
    ContentFR = "Vous êtes déjà dans cette zone. Téléportation impossible",
    ContentJP = "既にこのエリアにいるため、移動できません",
    ContentKR = "이미 해당 구역에 있어 이동할 수 없습니다",
    ContentTC = "已在該區域中，無法跳轉",
    ErrorCodeContent = "已在该区域中，无法跳转",
    ErrorCodeId = 10009
  },
  [10010] = {
    ContentEN = "The target is outside the area",
    ContentFR = "La cible se trouve en dehors de cette zone",
    ContentJP = "目標がこのエリアの外にいます",
    ContentKR = "대상이 해당 구역 밖에 있습니다",
    ContentTC = "目標在該區域之外",
    ErrorCodeContent = "目标在该区域之外",
    ErrorCodeId = 10010
  },
  [10011] = {
    ContentEN = "The area does not exist",
    ContentFR = "Cette zone n’existe pas",
    ContentJP = "このエリアが見つかりません",
    ContentKR = "해당 구역이 존재하지 않습니다",
    ContentTC = "該區域不存在",
    ErrorCodeContent = "该区域不存在",
    ErrorCodeId = 10011
  },
  [10012] = {
    ContentEN = "The area is not in the open world",
    ContentFR = "Cette zone ne se trouve pas dans le monde ouvert",
    ContentJP = "ワールドマップにこのエリアが見つかりません",
    ContentKR = "해당 구역이 월드에 존재하지 않습니다",
    ContentTC = "該區域不在大世界中",
    ErrorCodeContent = "该区域不在大世界中",
    ErrorCodeId = 10012
  },
  [10013] = {
    ContentEN = "The area info is empty",
    ContentFR = "Les informations de cette zone sont vides",
    ContentJP = "このエリアの情報が見つかりません",
    ContentKR = "해당 구역 정보가 비어있습니다",
    ContentTC = "該區域資訊為空",
    ErrorCodeContent = "该区域信息为空",
    ErrorCodeId = 10013
  },
  [10014] = {
    ContentEN = "The target has been destroyed and does not need to be stored",
    ContentFR = "La cible a été détruite. Stockage inutile.",
    ContentJP = "目標は既に破壊されているため、保存する必要はありません",
    ContentKR = "대상이 소거되어 저장할 필요가 없습니다",
    ContentTC = "目標已被銷毀，無需儲存",
    ErrorCodeContent = "目标已被销毁，无需储存",
    ErrorCodeId = 10014
  },
  [10015] = {
    ContentEN = "The target does not exist and needs new data",
    ContentFR = "La cible n’existe pas. De nouvelles données doivent être ajoutées.",
    ContentJP = "目標が見つからないため、新たなデータが必要です",
    ContentKR = "대상이 존재하지 않습니다. 새로운 데이터를 추가하세요",
    ContentTC = "目標不存在，需新增資料",
    ErrorCodeContent = "目标不存在，需新增数据",
    ErrorCodeId = 10015
  },
  [10016] = {
    ContentEN = "The area type does not exist",
    ContentFR = "Type de zone inexistant",
    ContentJP = "エリアのタイプが見つかりません",
    ContentKR = "존재하지 않는 구역 유형입니다",
    ContentTC = "區域類型不存在",
    ErrorCodeContent = "区域类型不存在",
    ErrorCodeId = 10016
  },
  [10017] = {
    ContentEN = "The area is not in the open world or the wilderness",
    ContentFR = "Cette zone ne se trouve pas dans le monde ouvert ou en extérieur",
    ContentJP = "このエリアはワールドマップにも野外にも見つかりません",
    ContentKR = "해당 구역이 월드 또는 필드에 존재하지 않습니다",
    ContentTC = "該區域不在大世界中或者不在野外",
    ErrorCodeContent = "该区域不在大世界中或者不在野外",
    ErrorCodeId = 10017
  },
  [10018] = {
    ContentEN = "Area ID does not exist",
    ContentFR = "ID de zone inexistant",
    ContentJP = "このエリアIDが見つかりません",
    ContentKR = "해당 구역 Id가 존재하지 않습니다",
    ContentTC = "該區域Id不存在",
    ErrorCodeContent = "该区域Id不存在",
    ErrorCodeId = 10018
  },
  [10019] = {
    ContentEN = "Exploration data for the area does not exist",
    ContentFR = "Données d’exploration de la zone inexistantes",
    ContentJP = "このエリアの探索データが見つかりません",
    ContentKR = "해당 구역의 탐색 데이터가 존재하지 않습니다",
    ContentTC = "該區域探索資料不存在",
    ErrorCodeContent = "该区域探索数据不存在",
    ErrorCodeId = 10019
  },
  [10020] = {
    ContentEN = "The index for the area's exploration data does not exist",
    ContentFR = "Index des données d’exploration de la zone inexistant",
    ContentJP = "このエリアの探索データのインデックスが見つかりません",
    ContentKR = "해당 구역의 탐색 데이터 색인이 존재하지 않습니다",
    ContentTC = "該區域探索資料索引不存在",
    ErrorCodeContent = "该区域探索数据索引不存在",
    ErrorCodeId = 10020
  },
  [10021] = {
    ContentEN = "Area EId does not exist",
    ContentFR = "EId de zone inexistant",
    ContentJP = "このエリアのEIdが見つかりません",
    ContentKR = "존재하지 않는 구역 Eid",
    ContentTC = "該區域EId不存在",
    ErrorCodeContent = "该区域EId不存在",
    ErrorCodeId = 10021
  },
  [10022] = {
    ContentEN = "Unable to add more area info",
    ContentFR = "Impossible d’ajouter davantage d’informations de zone",
    ContentJP = "これ以上エリア情報を追加できません",
    ContentKR = "더 많은 구역 정보를 추가할 수 없습니다",
    ContentTC = "無法添加更多區域資訊",
    ErrorCodeContent = "无法添加更多区域信息",
    ErrorCodeId = 10022
  },
  [10023] = {
    ContentEN = "Area ID does not exist",
    ContentFR = "ID de zone inexistant",
    ContentJP = "このエリアIDが見つかりません",
    ContentKR = "존재하지 않는 구역 Id",
    ContentTC = "該區域Id不存在",
    ErrorCodeContent = "该区域Id不存在",
    ErrorCodeId = 10023
  },
  [10024] = {
    ContentEN = "The marker point does not exist",
    ContentFR = "Ce marqueur n’existe pas",
    ContentJP = "このマークポイントが見つかりません",
    ContentKR = "존재하지 않는 마킹 포인트",
    ContentTC = "不存在該標記點",
    ErrorCodeContent = "不存在该标记点",
    ErrorCodeId = 10024
  },
  [10025] = {
    ContentEN = "The number of marker points has exceeded the maximum limit",
    ContentFR = "Nombre maximal de marqueurs dépassé",
    ContentJP = "マークポイントが上限に達しました",
    ContentKR = "마킹한 포인트가 최대 수량에 도달했습니다",
    ContentTC = "標記點超過最大數量",
    ErrorCodeContent = "标记点超过最大数量",
    ErrorCodeId = 10025
  },
  [10026] = {
    ContentEN = "The avatar is already entering the area",
    ContentFR = "Le personnage est déjà en train d’entrer dans la zone",
    ContentJP = "アバターはエリア進入中です",
    ContentKR = "현재 Avatar가 구역에 진입 중인 상태입니다",
    ContentTC = "當前Avatar處於正在進入區域狀態",
    ErrorCodeContent = "当前Avatar处于正在进入区域状态",
    ErrorCodeId = 10026
  },
  [10027] = {
    ContentEN = "LevelDatas not found",
    ContentES = "LevelDatas no encontrado",
    ContentFR = "LevelDatas introuvables",
    ContentJP = "LevelDatasが見つかりません",
    ContentKR = "LevelDatas가 존재하지 않습니다.",
    ContentTC = "不存在LevelDatas",
    ErrorCodeContent = "不存在LevelDatas",
    ErrorCodeId = 10027
  },
  [10028] = {
    ContentEN = "LevelName not found",
    ContentES = "LevelName no encontrado",
    ContentFR = "LevelName introuvable",
    ContentJP = "LevelNameが見つかりません",
    ContentKR = "LevelName이 존재하지 않습니다.",
    ContentTC = "不存在LevelName",
    ErrorCodeContent = "不存在LevelName",
    ErrorCodeId = 10028
  },
  [10029] = {
    ContentEN = "RegionBaseData not found in cache",
    ContentES = "RegionBaseData no encontrado en caché",
    ContentFR = "RegionBaseData introuvable dans le cache",
    ContentJP = "キャッシュにRegionBaseDataが見つかりません",
    ContentKR = "캐시에 RegionBaseData가 존재하지 않습니다.",
    ContentTC = "緩存中不存在RegionBaseData",
    ErrorCodeContent = "缓存中不存在RegionBaseData",
    ErrorCodeId = 10029
  },
  [10030] = {
    ContentEN = "Unknown reason for sync failure",
    ContentES = "Motivo desconocido del fallo de sincronización",
    ContentFR = "Raison de l’arrêt de synchronisation inconnue",
    ContentJP = "原因不明の同期停止",
    ContentKR = "동기화 중단 원인을 알 수 없습니다.",
    ContentTC = "停止同步的原因未知",
    ErrorCodeContent = "停止同步的原因未知",
    ErrorCodeId = 10030
  },
  [10031] = {
    ContentEN = "System error (Failed to switch exploration group)",
    ContentES = "Error del sistema (fallo al cambiar el grupo de exploración)",
    ContentFR = "Impossible de changer l’état du groupe d’exploration",
    ContentJP = "システムエラー：探索グループの状態転換エラー",
    ContentKR = "탐험 그룹 상태 전환에 실패했습니다.",
    ContentTC = "探索組轉換狀態失敗",
    ErrorCodeContent = "探索组转换状态失败",
    ErrorCodeId = 10031
  },
  [10032] = {
    ContentEN = "System error (Failed to update exploration group data)",
    ContentES = "Error del sistema (fallo al actualizar datos del grupo de exploración)",
    ContentFR = "Impossible de mettre à jour les données du groupe d’exploration",
    ContentJP = "システムエラー：探索グループのデータ更新エラー",
    ContentKR = "탐험 그룹 데이터를 업데이트하는 데 실패했습니다.",
    ContentTC = "更新探索組資料失敗",
    ErrorCodeContent = "更新探索组数据失败",
    ErrorCodeId = 10032
  },
  [10033] = {
    ContentEN = "Sync reason not found",
    ContentES = "Motivo de sincronización no encontrado",
    ContentFR = "Motif de synchronisation introuvable",
    ContentJP = "同期の原因が存在しません",
    ContentKR = "동기화 이유가 존재하지 않습니다.",
    ContentTC = "同步原因不存在",
    ErrorCodeContent = "同步原因不存在",
    ErrorCodeId = 10033
  },
  [10034] = {
    ContentEN = "Duplicate static spawn points in the region",
    ContentES = "Puntos de aparición estáticos duplicados en la región",
    ContentFR = "Points de réapparition statiques en doublon dans la zone",
    ContentJP = "エリア内の静的リスボーンポイントが重複しています",
    ContentKR = "지역에서 정적인 리스폰 포인트가 중복되었습니다.",
    ContentTC = "區域中靜態刷新點重複",
    ErrorCodeContent = "区域中静态刷新点重复",
    ErrorCodeId = 10034
  },
  [10035] = {
    ContentEN = "Incorrect SubRegionID in RegionBaseData",
    ContentES = "SubRegionID incorrecto en RegionBaseData",
    ContentFR = "SubRegionID incorrect dans la RegionBaseData",
    ContentJP = "RegionBaseDataにおけるSubRegionIdが正しくありません",
    ContentKR = "RegionBaseData의 SubRegionID가 잘못되었습니다.",
    ContentTC = "RegionBaseData中的SubRegionID錯誤",
    ErrorCodeContent = "RegionBaseData中的SubRegionID错误",
    ErrorCodeId = 10035
  },
  [10036] = {
    ContentEN = "Duplicate WORLDREGIONEID",
    ContentES = "WORLDREGIONEID duplicado",
    ContentFR = "WORLDREGIONEID en doublon",
    ContentJP = "WORLDREGIONEIDが重複しています",
    ContentKR = "WORLDREGIONEID가 중복되었습니다.",
    ContentTC = "WORLDREGIONEID重複",
    ErrorCodeContent = "WORLDREGIONEID重复",
    ErrorCodeId = 10036
  },
  [10037] = {
    ContentEN = "System error (Quest data cannot be directly added through data input page)",
    ContentES = "Error del sistema (los datos de misión no pueden añadirse directamente)",
    ContentFR = "Les données de quête ne peuvent pas être ajoutées via l’interface d’injection de données",
    ContentJP = "システムエラー：クエストデータは、データインターフェースから追加することはできません（クエスト保存完了）",
    ContentKR = "퀘스트 데이터를 데이터 추가 인터페이스로 직접 추가할 수 없습니다(퀘스트 완료 저장).",
    ContentTC = "任務資料不能直接通過資料添加介面(任務完成存儲)任務資料不能直接通過資料添加介面(任務完成存儲)",
    ErrorCodeContent = "任务数据不能直接通过数据添加接口(任务完成存储)任务数据不能直接通过数据添加接口(任务完成存储)",
    ErrorCodeId = 10037
  },
  [10038] = {
    ContentEN = "Associated function not found in the configuration",
    ContentES = "Función asociada no encontrada en la configuración",
    ContentFR = "Function associée dans la configuration introuvable",
    ContentJP = "設定に関連付けられたFunctionが見つかりません",
    ContentKR = "연관된 Function이 존재하지 않습니다.",
    ContentTC = "配置所關聯的Function不存在",
    ErrorCodeContent = "配置所关联的Function不存在",
    ErrorCodeId = 10038
  },
  [10039] = {
    ContentEN = "Stored Param in the configuration is NULL",
    ContentES = "El parámetro almacenado en la configuración es NULL",
    ContentFR = "Le Param stocké dans la configuration est vide",
    ContentJP = "設定に保存されたParamがNULLです",
    ContentKR = "저장된 Param이 NULL입니다.",
    ContentTC = "配置所存儲的的Param是NULL",
    ErrorCodeContent = "配置所存储的的Param是NULL",
    ErrorCodeId = 10039
  },
  [10040] = {
    ContentEN = "Special quest already completed",
    ContentES = "La misión especial ya fue completada",
    ContentFR = "Cette quête spéciale est déjà accomplie",
    ContentJP = "この特別クエストは完了しました",
    ContentKR = "해당 특수 퀘스트가 이미 완료되었습니다.",
    ContentTC = "該特殊任務已經完成",
    ErrorCodeContent = "该特殊任务已经完成",
    ErrorCodeId = 10040
  },
  [10041] = {
    ContentEN = "Currently engaged in a special quest, cannot start another quest",
    ContentES = "Estás en una misión especial. No puedes iniciar otra",
    ContentFR = "Une quête spéciale est en cours. Impossible d’en lancer une autre",
    ContentJP = "特別クエスト進行中のため、他のクエストを行うことができません",
    ContentKR = "현재 특수 퀘스트 중이므로 다른 퀘스트를 수행할 수 없습니다.",
    ContentTC = "當前處於特殊任務中，無法進行其他任務",
    ErrorCodeContent = "当前处于特殊任务中，无法进行其他任务",
    ErrorCodeId = 10041
  },
  [10042] = {
    ContentEN = "Special quest ID not found",
    ContentES = "ID de misión especial no encontrado",
    ContentFR = "ID de quête spéciale introuvable dans la table",
    ContentJP = "特別クエストIDが見つかりません",
    ContentKR = "테이블에 특수 퀘스트 ID가 존재하지 않습니다.",
    ContentTC = "表裡不存在特殊任務ID",
    ErrorCodeContent = "表里不存在特殊任务ID",
    ErrorCodeId = 10042
  },
  [10043] = {
    ContentEN = "Incorrect QuestChainID in RegionBaseData",
    ContentES = "QuestChainID incorrecto en RegionBaseData",
    ContentFR = "QuestChainID incorrect dans la RegionBaseData",
    ContentJP = "RegionBaseDataにおけるQuestChainIDが正しくありません",
    ContentKR = "RegionBaseData의 QuestChainID가 올바르지 않습니다.",
    ContentTC = "RegionBaseData中的QuestChainID不正確",
    ErrorCodeContent = "RegionBaseData中的QuestChainID不正确",
    ErrorCodeId = 10043
  },
  [10044] = {
    ContentEN = "Incorrect RarelyId in RegionBaseData",
    ContentES = "RarelyId incorrecto en RegionBaseData",
    ContentFR = "RarelyID incorrect dans la RegionBaseData",
    ContentJP = "RegionBaseDataにおけるRarelyIdが正しくありません",
    ContentKR = "RegionBaseData의 RarelyId가 올바르지 않습니다.",
    ContentTC = "RegionBaseData中的RarelyId不正確",
    ErrorCodeContent = "RegionBaseData中的RarelyId不正确",
    ErrorCodeId = 10044
  },
  [10045] = {
    ContentEN = "System error (Exploration group not currently active)",
    ContentES = "Error del sistema (grupo de exploración no activo)",
    ContentFR = "Le groupe d’exploration n’est pas actif",
    ContentJP = "システムエラー：探索グループが進行中ではありません",
    ContentKR = "탐험 그룹이 진행 중이지 않습니다.",
    ContentTC = "探索組未在執行中",
    ErrorCodeContent = "探索组未在执行中",
    ErrorCodeId = 10045
  },
  [10046] = {
    ContentEN = "Error in quest data type",
    ContentES = "Error en el tipo de datos de misión",
    ContentFR = "Erreur de type dans les données de quête",
    ContentJP = "クエストデータのタイプが正しくありません",
    ContentKR = "퀘스트 데이터 유형에 오류가 있습니다.",
    ContentTC = "任務資料中類型錯誤",
    ErrorCodeContent = "任务数据中类型错误",
    ErrorCodeId = 10046
  },
  [10047] = {
    ContentEN = "Rewards for this item already claimed",
    ContentES = "Las recompensas de este objeto ya fueron reclamadas",
    ContentFR = "La récompense associée à cet objet a déjà été réclamée",
    ContentJP = "このアイテムに対応する報酬は受取済みです",
    ContentKR = "해당 오브젝트의 보상을 이미 수령했습니다.",
    ContentTC = "該物體對應的獎勵已經領取過",
    ErrorCodeContent = "该物体对应的奖励已经领取过",
    ErrorCodeId = 10047
  },
  [10048] = {
    ContentEN = "Reward reason does not exist",
    ContentES = "Motivo de recompensa inexistente",
    ContentFR = "Motif de récompense inexistant",
    ContentJP = "報酬原因が存在しません",
    ContentKR = "보상 사유가 존재하지 않습니다.",
    ContentTC = "獎勵原因不存在",
    ErrorCodeContent = "奖励原因不存在",
    ErrorCodeId = 10048
  },
  [10049] = {
    ContentEN = "Unique reward identifier not found",
    ContentES = "Identificador único de recompensa no encontrado",
    ContentFR = "Identifiant unique de récompense introuvable",
    ContentJP = "報酬の固有識別子が存在しません",
    ContentKR = "보상의 고유 식별자가 없습니다.",
    ContentTC = "獎勵唯一標識不存在",
    ErrorCodeContent = "奖励唯一标识不存在",
    ErrorCodeId = 10049
  },
  [10050] = {
    ContentEN = "Reward for this Eid already claimed",
    ContentES = "La recompensa de este Eid ya fue reclamada",
    ContentFR = "La récompense liée à cet Eid a déjà été réclamée",
    ContentJP = "このEidの報酬は受取済みです",
    ContentKR = "해당 Eid의 보상을 이미 수령했습니다.",
    ContentTC = "該Eid下的獎勵已經領取",
    ErrorCodeContent = "该Eid下的奖励已经领取",
    ErrorCodeId = 10050
  },
  [10051] = {
    ContentEN = "Configuration key value not found",
    ContentES = "Valor de clave de configuración no encontrado",
    ContentFR = "Key de configuration introuvable",
    ContentJP = "この設定のKey値が見つかりません",
    ContentKR = "설정된 Key 값이 없습니다.",
    ContentTC = "該配置的Key值不存在",
    ErrorCodeContent = "该配置的Key值不存在",
    ErrorCodeId = 10051
  },
  [10052] = {
    ContentEN = "Stored Region ID does not match the server's Region ID",
    ContentES = "El ID de región almacenado no coincide con el del servidor",
    ContentFR = "L’ID de région stocké ne correspond pas à celui du serveur",
    ContentJP = "データが保存されたゾーンIDとサーバーのゾーンIDが一致しません",
    ContentKR = "저장된 데이터의 지역 ID와 서버 지역 ID가 일치하지 않습니다.",
    ContentTC = "存儲資料區域ID與服務端區域ID不一致",
    ErrorCodeContent = "存储数据区域ID与服务端区域ID不一致",
    ErrorCodeId = 10052
  },
  [10053] = {
    ContentEN = "Exploration group type is not set to challenge",
    ContentES = "El tipo de grupo de exploración no es de desafío",
    ContentFR = "Le groupe d’exploration n’est pas de type « Défi »",
    ContentJP = "システムエラー：探索グループのタイプが「挑戦」ではありません",
    ContentKR = "탐험 그룹의 유형이 도전 모드가 아닙니다.",
    ContentTC = "探索組的類型不是挑戰類",
    ErrorCodeContent = "探索组的类型不是挑战类",
    ErrorCodeId = 10053
  },
  [10054] = {
    ContentEN = "Quest chain is locked. Unable to accept the quest.",
    ContentES = "La cadena de misiones está bloqueada. No se puede aceptar",
    ContentFR = "La chaîne de quêtes est verrouillée. Impossible d’accepter la quête",
    ContentJP = "関連クエストが未開放のため受取り不可です",
    ContentKR = "퀘스트 체인의 상태가 잠금 해제되지 않아 진행할 수 없습니다.",
    ContentTC = "任務鏈的狀態不是解鎖狀態無法進行接取",
    ErrorCodeContent = "任务链的状态不是解锁状态无法进行接取",
    ErrorCodeId = 10054
  },
  [10055] = {
    ContentEN = "Failed to change quest status",
    ContentES = "Error al cambiar el estado de la misión",
    ContentFR = "Échec du changement d’état de la quête",
    ContentJP = "クエスト状態転換に失敗しました",
    ContentKR = "퀘스트 상태 전환에 실패했습니다.",
    ContentTC = "任務狀態轉換失敗",
    ErrorCodeContent = "任务状态转换失败",
    ErrorCodeId = 10055
  },
  [10056] = {
    ContentEN = "Quest delivery type error",
    ContentES = "Error en el tipo de entrega de misión",
    ContentFR = "Type de transfert de quête invalide",
    ContentJP = "クエスト伝送のタイプが正しくありません",
    ContentKR = "퀘스트 전송 유형이 잘못되었습니다.",
    ContentTC = "任務傳送類型錯誤",
    ErrorCodeContent = "任务传送类型错误",
    ErrorCodeId = 10056
  },
  [10057] = {
    ContentEN = "Table error or incorrect stored UnitTypeOrId",
    ContentES = "Error de tabla o UnitTypeOrId almacenado incorrecto",
    ContentFR = "Erreur de configuration ou UnitTypeOrId incorrect",
    ContentJP = "テーブルエラー、または保存されているUnitTypeOrIdが正しくありません",
    ContentKR = "테이블 오류 또는 저장된 UnitTypeOrId가 잘못되었습니다.",
    ContentTC = "配表錯誤，或者存儲的UnitTypeOrId錯誤",
    ErrorCodeContent = "配表错误，或者存储的UnitTypeOrId错误",
    ErrorCodeId = 10057
  },
  [10058] = {
    ContentEN = "Interaction ID not found",
    ContentES = "ID de interacción no encontrado",
    ContentFR = "ID d’interaction introuvable",
    ContentJP = "インタラクションIDが見つかりません",
    ContentKR = "상호작용 ID가 존재하지 않습니다.",
    ContentTC = "不存在交互ID",
    ErrorCodeContent = "不存在交互ID",
    ErrorCodeId = 10058
  },
  [10059] = {
    ContentEN = "Specific start or end of the quest does not belong to the quest process",
    ContentES = "El inicio o final específico de la misión no forma parte del flujo de la misión",
    ContentFR = "Cette étape de début ou de fin n’appartient pas au déroulement de la quête",
    ContentJP = "特定のクエスト完了または廃止がクエスト進行の流れに含まれていません",
    ContentKR = "특정 퀘스트 완료 또는 시작이 퀘스트 흐름에 포함되지 않습니다.",
    ContentTC = "特指完成或者開始任務不是任務流程中的一環",
    ErrorCodeContent = "特指完成或者开始任务不是任务流程中的一环",
    ErrorCodeId = 10059
  },
  [10060] = {
    ContentEN = "PetID not found in the Geniemon table",
    ContentES = "El PetID no existe en la tabla de Geniemon",
    ContentFR = "PetID introuvable dans la table des Géniemon",
    ContentJP = "ジェネモンテーブルにPetIdが存在しません",
    ContentKR = "Pet 테이블에 PetId가 존재하지 않습니다.",
    ContentTC = "Pet表不存在PetId",
    ErrorCodeContent = "该魔灵不存在",
    ErrorCodeId = 10060
  },
  [10061] = {
    ContentEN = "System error (Data for this Geniemon already added)",
    ContentES = "Error del sistema (los datos de este Geniemon ya fueron añadidos)",
    ContentFR = "Les données de ce Géniemon existent déjà",
    ContentJP = "システムエラー：このジェネモンに対応するデータはすでに存在します",
    ContentKR = "Pet 테이블에 해당 PetId가 존재하지 않습니다.",
    ContentTC = "該pet所對應的資料已經存在特指添加",
    ErrorCodeContent = "该魔灵所对应的数据已经存在特指添加",
    ErrorCodeId = 10061
  },
  [10062] = {
    ContentEN = "Geniemon not in an active state",
    ContentES = "El Geniemon no está en estado activo",
    ContentFR = "Ce Géniemon n’est pas dans un état actif",
    ContentJP = "このジェネモンはアクティブな状態ではありません",
    ContentKR = "해당 Pet이 활성화 상태가 아닙니다.",
    ContentTC = "該Pet的狀態不是啟動狀態",
    ErrorCodeContent = "该魔灵的状态不是激活状态",
    ErrorCodeId = 10062
  },
  [10063] = {
    ContentEN = "Geniemon not in an active state",
    ContentES = "El Geniemon no está en estado activo (actualización de estado)",
    ContentFR = "Ce Géniemon n’est pas dans un état actif",
    ContentJP = "このジェネモンはアクティブな状態ではありません",
    ContentKR = "해당 마령이 활성화 상태가 아닙니다.",
    ContentTC = "該Pet的狀態不是激活狀態特指狀態更新",
    ErrorCodeContent = "该魔灵的状态不是激活状态特指状态更新",
    ErrorCodeId = 10063
  },
  [10064] = {
    ContentEN = "Marker point already exists",
    ContentES = "El punto de marcador ya existe",
    ContentFR = "Marqueur déjà existant",
    ContentJP = "同じマーカーが存在します。重複追加になります",
    ContentKR = "동일한 마커 포인트가 이미 존재하여 중복 추가할 수 없습니다.",
    ContentTC = "存在相同的標記點，添加重複",
    ErrorCodeContent = "存在相同的标记点，添加重复",
    ErrorCodeId = 10064
  },
  [10065] = {
    ContentEN = "No data found for this MarkPointKey",
    ContentES = "No se encontraron datos para este MarkPointKey",
    ContentFR = "Aucune donnée associée à ce MarkPointKey",
    ContentJP = "MarkPointKeyに対応するデータが見つかりません",
    ContentKR = "MarkPointKey에 해당하는 데이터가 존재하지 않습니다.",
    ContentTC = "不存在MarkPointKey對應的資料",
    ErrorCodeContent = "不存在MarkPointKey对应的数据",
    ErrorCodeId = 10065
  },
  [10066] = {
    ContentEN = "Name exceeds the 13-character limit",
    ContentES = "El nombre supera el límite de 13 caracteres",
    ContentFR = "Le nom dépasse la limite de 13 caractères",
    ContentJP = "ニックネームが最大13文字を超過しています",
    ContentKR = "이름 길이가 최대 제한인 13자를 초과했습니다.",
    ContentTC = "名稱長度超過了最大限制13個字元",
    ErrorCodeContent = "名称长度超过了最大限制13个字符",
    ErrorCodeId = 10066
  },
  [10067] = {
    ContentEN = "Invalid RandomRuleId for random map point",
    ContentES = "RandomRuleId inválido para punto aleatorio",
    ContentFR = "RandomRuleId invalide pour le point aléatoire",
    ContentJP = "ランダム地点のRandomRuleIdが無効です",
    ContentKR = "랜덤 지점의 RandomRuleId에 오류가 있습니다.",
    ContentTC = "隨機點的RandomRuleId錯誤",
    ErrorCodeContent = "随机点的RandomRuleId错误",
    ErrorCodeId = 10067
  },
  [10068] = {
    ContentEN = "RegionDatas for random point is null",
    ContentES = "RegionDatas del punto aleatorio es NULL",
    ContentFR = "RegionDatas est null pour le point aléatoire",
    ContentJP = "ランダムに追加されたRegionDatasがNULLです",
    ContentKR = "랜덤으로 추가된 RegionDatas가 NULL입니다.",
    ContentTC = "隨機添加的RegionDatas為NULL",
    ErrorCodeContent = "随机添加的RegionDatas为NULL",
    ErrorCodeId = 10068
  },
  [10069] = {
    ContentEN = "Invalid method for adding random point. Only specific APIs allowed.",
    ContentES = "Método inválido para añadir punto aleatorio. Solo se permiten APIs específicas",
    ContentFR = "Méthode d’ajout du point aléatoire invalide (interface dédiée requise)",
    ContentJP = "ランダム地点の追加経路にエラーがあります（専用の手段でのみ追加可能）",
    ContentKR = "랜덤 지점 경로 추가 오류(특수 API를 통해서만 추가 가능)",
    ContentTC = "隨機點添加途徑出錯(只能特殊接口添加)",
    ErrorCodeContent = "随机点添加途径出错(只能特殊接口添加)",
    ErrorCodeId = 10069
  },
  [10070] = {
    ContentEN = "Duplicate random rule ID",
    ContentES = "ID de regla aleatoria duplicado",
    ContentFR = "ID de règle aléatoire en doublon",
    ContentJP = "ランダムルールIDが重複しています",
    ContentKR = "랜덤 규칙 ID가 중복되었습니다.",
    ContentTC = "隨機規則ID重複",
    ErrorCodeContent = "随机规则ID重复",
    ErrorCodeId = 10070
  },
  [10071] = {
    ContentEN = "SuitType not found",
    ContentES = "SuitType no encontrado",
    ContentFR = "SuitType inexistant",
    ContentJP = "SuitTypeが見つかりません",
    ContentKR = "SuitType이 존재하지 않습니다.",
    ContentTC = "不存在SuitType",
    ErrorCodeContent = "不存在SuitType",
    ErrorCodeId = 10071
  },
  [10072] = {
    ContentEN = "Invalid random TableId",
    ContentES = "TableId aleatorio inválido",
    ContentFR = "TableId aléatoire invalide",
    ContentJP = "ランダムTableIdが無効です",
    ContentKR = "랜덤 TableId에 오류가 있습니다.",
    ContentTC = "隨機TableId錯誤",
    ErrorCodeContent = "随机TableId错误",
    ErrorCodeId = 10072
  },
  [10073] = {
    ContentEN = "Auto-exported exploration group data is invalid or missing",
    ContentES = "Datos exportados automáticamente del grupo de exploración inválidos o inexistentes",
    ContentFR = "Données d’exportation automatique du groupe d’exploration invalides ou manquantes",
    ContentJP = "探索チームの自動出力データが無効、または見つかりません",
    ContentKR = "탐색 그룹 자동 내보내기 데이터에 오류가 있거나 데이터가 존재하지 않습니다.",
    ContentTC = "探索組自動導出數據有誤或者不存在",
    ErrorCodeContent = "探索组自动导出数据有误或者不存在",
    ErrorCodeId = 10073
  },
  [10074] = {
    ContentEN = "Cannot set status to Challenge Complete",
    ContentES = "No se puede establecer el estado como \"Desafío completado\"",
    ContentFR = "Impossible de définir l’état sur « Défi terminé »",
    ContentJP = "挑戦の完了状態には変更できません",
    ContentKR = "도전을 완료 상태로 설정할 수 없습니다.",
    ContentTC = "不能設置到挑戰完成",
    ErrorCodeContent = "不能设置到挑战完成",
    ErrorCodeId = 10074
  },
  [10075] = {
    ContentEN = "Invalid Dispatch ID. Not found or of incorrect type.",
    ContentES = "ID de envío inválido. No existe o es de tipo incorrecto",
    ContentFR = "ID d’Expédition invalide : introuvable ou de type incorrect",
    ContentJP = "派遣IDが無効です。存在しないか、タイプエラーです",
    ContentKR = "추가한 파견 ID에 오류가 있습니다. 해당 ID가 존재하지 않거나 유형에 오류가 있습니다.",
    ContentTC = "增加的派遣ID錯誤 不存在或者類型錯誤",
    ErrorCodeContent = "增加的派遣ID错误 不存在或者类型错误",
    ErrorCodeId = 10075
  },
  [10076] = {
    ContentEN = "Dispatch entry not found in table",
    ContentES = "Entrada de envío no encontrada en la tabla",
    ContentFR = "Expédition introuvable dans le tableau de configuration",
    ContentJP = "指定された派遣は派遣データに存在しません",
    ContentKR = "파견 목록에 해당 파견이 존재하지 않습니다.",
    ContentTC = "派遣表中不存在該派遣",
    ErrorCodeContent = "派遣表中不存在该派遣",
    ErrorCodeId = 10076
  },
  [10077] = {
    ContentEN = "Dispatch already added",
    ContentES = "Envío ya agregado",
    ContentFR = "Expédition déjà ajoutée",
    ContentJP = "同じ派遣を重複して追加することはできません",
    ContentKR = "중복된 파견을 추가했습니다.",
    ContentTC = "重複添加派遣",
    ErrorCodeContent = "重复添加派遣",
    ErrorCodeId = 10077
  },
  [10078] = {
    ContentEN = "Reason for dispatch addition not found",
    ContentES = "Motivo de adición del envío no encontrado",
    ContentFR = "Raison d’ajout d’Expédition inexistante",
    ContentJP = "派遣に追加された理由が見つかりません",
    ContentKR = "파견 추가 사유가 존재하지 않습니다.",
    ContentTC = "添加派遣的原因不存在",
    ErrorCodeContent = "添加派遣的原因不存在",
    ErrorCodeId = 10078
  },
  [10079] = {
    ContentEN = "Failed to add multiple dispatch entries",
    ContentES = "Error al añadir múltiples envíos",
    ContentFR = "Erreur lors de l’ajout simultané de plusieurs Expéditions",
    ContentJP = "複数の派遣を一括追加する際にエラーが発生しました",
    ContentKR = "한 번에 여러 파견 추가 시 오류가 존재합니다.",
    ContentTC = "一次性添加多個派遣存在錯誤",
    ErrorCodeContent = "一次性添加多个派遣存在错误",
    ErrorCodeId = 10079
  },
  [10080] = {
    ContentEN = "Incorrect number of agents",
    ContentES = "Número de agentes incorrecto",
    ContentFR = "Nombre de personnages requis incorrect",
    ContentJP = "派遣に必要な人数が不正です",
    ContentKR = "파견에 필요한 캐릭터 수가 올바르지 않습니다.",
    ContentTC = "派遣所需的角色數量不正確",
    ErrorCodeContent = "派遣所需的角色数量不正确",
    ErrorCodeId = 10080
  },
  [10081] = {
    ContentEN = "Character currently on assignment",
    ContentES = "Personaje actualmente en envío",
    ContentFR = "Personnage déjà affecté à une Expédition",
    ContentJP = "キャラクターは現在派遣中です",
    ContentKR = "캐릭터가 현재 파견 상태입니다.",
    ContentTC = "角色正在派遣占用中",
    ErrorCodeContent = "角色正在派遣占用中",
    ErrorCodeId = 10081
  },
  [10082] = {
    ContentEN = "Dispatch entry not found or not yet unlocked",
    ContentES = "Envío no encontrado o aún no desbloqueado",
    ContentFR = "Expédition inexistante ou non débloquée",
    ContentJP = "派遣が存在しない、または未解放です",
    ContentKR = "파견이 존재하지 않거나 획득하지 않았습니다.",
    ContentTC = "派遣不存在、或者未獲取",
    ErrorCodeContent = "派遣不存在、或者未获取",
    ErrorCodeId = 10082
  },
  [10083] = {
    ContentEN = "Dispatch entry not in available list",
    ContentES = "Envío no disponible en la lista",
    ContentFR = "Expédition absente de la liste disponible",
    ContentJP = "この派遣は派遣可能リストに含まれていません",
    ContentKR = "파견이 파견 가능 목록에 없습니다.",
    ContentTC = "派遣不在可派遣列表中",
    ErrorCodeContent = "派遣不在可派遣列表中",
    ErrorCodeId = 10083
  },
  [10084] = {
    ContentEN = "Dispatch cannot be activated in current state",
    ContentES = "El envío no puede activarse en su estado actual",
    ContentFR = "L’Expédition ne peut pas être activée dans son état actuel",
    ContentJP = "派遣のステータスが有効化できる状態ではありません",
    ContentKR = "파견 상태가 활성 가능 상태가 아닙니다.",
    ContentTC = "派遣狀態不是可激活狀態",
    ErrorCodeContent = "派遣状态不是可激活状态",
    ErrorCodeId = 10084
  },
  [10085] = {
    ContentEN = "Dispatch region not found",
    ContentES = "Región del envío no encontrada",
    ContentFR = "Région associée à l’Expédition introuvable",
    ContentJP = "派遣先のエリアが見つかりません",
    ContentKR = "파견이 위치한 구역이 존재하지 않습니다.",
    ContentTC = "派遣所在的區域不存在",
    ErrorCodeContent = "派遣所在的区域不存在",
    ErrorCodeId = 10085
  },
  [10086] = {
    ContentEN = "Resonance Rank too low",
    ContentES = "Nivel de Resonancia insuficiente",
    ContentFR = "Niveau de Résonance insuffisant",
    ContentJP = "現在のレゾナンスレベルが条件を満たしていません",
    ContentKR = "해당 레조넌스 레벨이 부족합니다.",
    ContentTC = "當前和鳴等級不滿足",
    ErrorCodeContent = "当前和鸣等级不满足",
    ErrorCodeId = 10086
  },
  [10087] = {
    ContentEN = "Dispatch requirements not met",
    ContentES = "No se cumplen los requisitos de envío",
    ContentFR = "Conditions d’Expédition non remplies",
    ContentJP = "派遣条件を満たしていません",
    ContentKR = "해당 파견 조건을 만족하지 않았습니다.",
    ContentTC = "當前不滿足派遣條件",
    ErrorCodeContent = "当前不满足派遣条件",
    ErrorCodeId = 10087
  },
  [10088] = {
    ContentEN = "Unknown error",
    ContentES = "Error desconocido",
    ContentFR = "Erreur inconnue",
    ContentJP = "原因不明のエラー",
    ContentKR = "알 수 없는 오류가 발생했습니다.",
    ContentTC = "未知錯誤",
    ErrorCodeContent = "未知错误",
    ErrorCodeId = 10088
  },
  [10089] = {
    ContentEN = "Dispatch is cooling down (special slot)",
    ContentES = "El envío está en enfriamiento (ranura especial)",
    ContentFR = "Expédition en temps de recharge (emplacement spécial)",
    ContentJP = "派遣は現在クールダウン中です（特別スロット）",
    ContentKR = "파견 쿨타임 중입니다(특수 슬롯).",
    ContentTC = "派遣處於冷卻中 特製槽位",
    ErrorCodeContent = "派遣处于冷却中 特制槽位",
    ErrorCodeId = 10089
  },
  [10090] = {
    ContentEN = "Dispatch currently in progress",
    ContentES = "Envío en progreso",
    ContentFR = "Expédition en cours",
    ContentJP = "派遣は現在実行中です",
    ContentKR = "파견이 실행 중 상태입니다.",
    ContentTC = "派遣狀態處於執行中",
    ErrorCodeContent = "派遣状态处于执行中",
    ErrorCodeId = 10090
  },
  [10091] = {
    ContentEN = "Dispatch ready for activation",
    ContentES = "Envío listo para activarse",
    ContentFR = "Expédition prête à être lancée",
    ContentJP = "この派遣はアクティブ可能です",
    ContentKR = "파견이 활성화 가능 상태입니다.",
    ContentTC = "派遣狀態處於可激活",
    ErrorCodeContent = "派遣状态处于可激活",
    ErrorCodeId = 10091
  },
  [10092] = {
    ContentEN = "Dispatch has failed",
    ContentES = "El envío ha fallado",
    ContentFR = "Expédition échouée",
    ContentJP = "この派遣は失敗しました",
    ContentKR = "파견이 실패 상태입니다.",
    ContentTC = "派遣狀態處於失敗中",
    ErrorCodeContent = "派遣状态处于失败中",
    ErrorCodeId = 10092
  },
  [10093] = {
    ContentEN = "Dispatch not in progress",
    ContentES = "El envío no está en progreso",
    ContentFR = "Aucune expédition en cours",
    ContentJP = "派遣は現在稼働していません",
    ContentKR = "파견이 진행 중 상태가 아닙니다.",
    ContentTC = "派遣狀態未在進行中",
    ErrorCodeContent = "派遣状态未在进行中",
    ErrorCodeId = 10093
  },
  [10094] = {
    ContentEN = "Dispatch region is locked",
    ContentES = "Región de envío no desbloqueada",
    ContentFR = "Région de l’Expédition non débloquée",
    ContentJP = "エリアロック中",
    ContentKR = "파견 구역이 잠겨 있습니다.",
    ContentTC = "派遣區域未解鎖",
    ErrorCodeContent = "派遣区域未解锁",
    ErrorCodeId = 10094
  },
  [10095] = {
    ContentEN = "Dispatch already exists",
    ContentES = "El envío ya está en la lista",
    ContentFR = "Expédition déjà dans la liste",
    ContentJP = "この派遣は派遣可能リストに含まれています",
    ContentKR = "파견이 이미 파견 목록에 있습니다.",
    ContentTC = "派遣已經在派遣列表中",
    ErrorCodeContent = "派遣已经在派遣列表中",
    ErrorCodeId = 10095
  },
  [10096] = {
    ContentEN = "Dispatch probability too low to be added to list",
    ContentES = "Probabilidad de envío demasiado baja para añadirse a la lista",
    ContentFR = "Probabilité trop faible pour ajouter cette Expédition à la liste",
    ContentJP = "この派遣の出現確率が低すぎるため、派遣リストに追加できません",
    ContentKR = "해당 파견의 확률이 너무 낮아, 파견 목록에 진입할 수 없습니다.",
    ContentTC = "該派遣的概率過低，不能進入派遣列表中",
    ErrorCodeContent = "该派遣的概率过低，不能进入派遣列表中",
    ErrorCodeId = 10096
  },
  [10097] = {
    ContentEN = "Dispatch already complete",
    ContentES = "El envío ya está completado",
    ContentFR = "Expédition terminée",
    ContentJP = "この派遣はすでに完了しています",
    ContentKR = "파견이 완료 상태입니다.",
    ContentTC = "派遣處於完成狀態",
    ErrorCodeContent = "派遣处于完成状态",
    ErrorCodeId = 10097
  },
  [10098] = {
    ContentEN = "At least one agent must be assigned",
    ContentES = "Debes asignar al menos un personaje",
    ContentFR = "Au moins un personnage doit être affecté",
    ContentJP = "派遣には1名以上のキャラクターが必要です",
    ContentKR = "최소 1명의 캐릭터를 파견해야 합니다.",
    ContentTC = "最少派遣一名角色",
    ErrorCodeContent = "最少派遣一名角色",
    ErrorCodeId = 10098
  },
  [10099] = {
    ContentEN = "Current state in cooldown",
    ContentES = "Estado actual en enfriamiento",
    ContentFR = "L’Expédition est en temps de recharge",
    ContentJP = "現在はクールダウン中です",
    ContentKR = "현재 쿨타임이 완료되지 않았습니다.",
    ContentTC = "當前狀態處於冷卻中",
    ErrorCodeContent = "当前状态处于冷却中",
    ErrorCodeId = 10099
  },
  [10100] = {
    ContentEN = "Invalid location data",
    ContentES = "Datos de ubicación inválidos",
    ContentFR = "Données de localisation invalides",
    ContentJP = "位置エラー",
    ContentKR = "위치 정보에 오류가 발생했습니다.",
    ContentTC = "位置信息錯誤",
    ErrorCodeContent = "位置信息错误",
    ErrorCodeId = 10100
  },
  [10101] = {
    ContentEN = "Expedition already unlocked",
    ContentES = "Expedición ya desbloqueada",
    ContentFR = "Expédition déjà déverrouillée",
    ContentJP = "派遣は開放済です",
    ContentKR = "파견이 해제 상태입니다.",
    ContentTC = "派遣狀態處於解鎖狀態",
    ErrorCodeContent = "派遣状态处于解锁状态",
    ErrorCodeId = 10101
  },
  [10102] = {
    ContentEN = "Associated expedition occurrence not unlocked",
    ContentES = "El evento asociado a la expedición no está desbloqueado",
    ContentFR = "L’événement dynamique associé à l’expédition n’est pas déverrouillé",
    ContentJP = "派遣に対応するイベント未開放",
    ContentKR = "파견에 상응하는 이벤트가 해제되지 않았습니다.",
    ContentTC = "派遣所對應的事件未解鎖",
    ErrorCodeContent = "派遣所对应的事件未解锁",
    ErrorCodeId = 10102
  },
  [10103] = {
    ContentEN = "No matching spawn point data found",
    ContentES = "Datos del punto de reaparición de la región no encontrados",
    ContentFR = "Données du point de réapparition de région introuvables",
    ContentJP = "該当エリアのリフレッシュポイントデータが存在しません",
    ContentKR = "상응하는 구역 리셋 포인트 데이터가 존재하지 않습니다.",
    ContentTC = "不存在對應的區域刷新點數據",
    ErrorCodeContent = "不存在对应的区域刷新点数据",
    ErrorCodeId = 10103
  },
  [10104] = {
    ContentEN = "No base data found for spawn point",
    ContentES = "Datos básicos del punto de reaparición no encontrados",
    ContentFR = "Données de base du point de réapparition introuvables",
    ContentJP = "該当リフレッシュポイントのベースデータが存在しません",
    ContentKR = "상응하는 리셋 포인트 기본 데이터가 존재하지 않습니다.",
    ContentTC = "不存在對應的刷新點基礎數據",
    ErrorCodeContent = "不存在对应的刷新点基础数据",
    ErrorCodeId = 10104
  },
  [10105] = {
    ContentEN = "No matching schedule list found",
    ContentES = "Lista de programación coincidente no encontrada",
    ContentFR = "Liste de planification d’expéditions introuvable",
    ContentJP = "該当DispatchListPropが存在しません",
    ContentKR = "상응하는 스케줄 목록이 존재하지 않습니다.",
    ContentTC = "不存在對應排期列表",
    ErrorCodeContent = "不存在对应排期列表",
    ErrorCodeId = 10105
  },
  [10106] = {
    ContentEN = "Failed to claim expedition reward",
    ContentES = "No se pudo reclamar la recompensa de la expedición",
    ContentFR = "Échec de la récupération des récompenses d’expédition",
    ContentJP = "一括派遣による報酬の受け取り失敗",
    ContentKR = "일괄 파견 보상 수령에 실패했습니다.",
    ContentTC = "一鍵派遣領取獎勵失敗",
    ErrorCodeContent = "一键派遣领取奖励失败",
    ErrorCodeId = 10106
  },
  [10107] = {
    ContentEN = "Invalid data from exploration group",
    ContentES = "Datos inválidos del grupo de exploración",
    ContentFR = "Données invalides transmises par le groupe d’exploration",
    ContentJP = "探索グループデータ更新エラー",
    ContentKR = "탐색 그룹 전달 정보에 오류가 발생했습니다.",
    ContentTC = "探索組傳遞的信息有誤",
    ErrorCodeContent = "探索组传递的信息有误",
    ErrorCodeId = 10107
  },
  [10108] = {
    ContentEN = "Not within base",
    ContentES = "No se encuentra dentro de la base",
    ContentFR = "La région actuelle n’est pas un point de base",
    ContentJP = "屋敷にこのエリアが存在しません",
    ContentKR = "현재 구역이 거점에 있지 않습니다.",
    ContentTC = "當前區域不在據點",
    ErrorCodeContent = "当前区域不在据点",
    ErrorCodeId = 10108
  },
  [10109] = {
    ContentEN = "Not flagged in Invite system",
    ContentES = "No está marcado en el sistema de invitación",
    ContentFR = "Non marqué dans le système d’Invitation",
    ContentJP = "招待システムで設定されていません",
    ContentKR = "초대 시스템 마킹 중이 아닙니다.",
    ContentTC = "不處於邀約系統標記中",
    ErrorCodeContent = "不处于邀约系统标记中",
    ErrorCodeId = 10109
  },
  [10110] = {
    ContentEN = "Geniemon capture failed",
    ContentES = "Error al capturar al Geniemon",
    ContentFR = "Capture du Géniemon échouée",
    ContentJP = "ジェネモン給餌失敗",
    ContentKR = "마령 포획에 실패했습니다.",
    ContentTC = "魔靈捕獲失敗",
    ErrorCodeContent = "魔灵捕获失败",
    ErrorCodeId = 10110
  },
  [10111] = {
    ContentEN = "Deployed character cannot be sent on expedition",
    ContentES = "El personaje desplegado no puede enviarse a una expedición",
    ContentFR = "Le personnage actuellement déployé ne peut pas être envoyé en expédition",
    ContentJP = "出撃したキャラクターは派遣できません",
    ContentKR = "현재 출전 중인 캐릭터를 파견할 수 없습니다.",
    ContentTC = "當前出戰的角色不能派遣",
    ErrorCodeContent = "当前出战的角色不能派遣",
    ErrorCodeId = 10111
  },
  [10112] = {
    ContentEN = "Quest stage data can only be added after completion",
    ContentES = "Los datos de misión solo se pueden añadir tras completarla",
    ContentFR = "Les données de quête ne peuvent être ajoutées qu’après la finalisation",
    ContentJP = "クエスト完了、報酬獲得",
    ContentKR = "퀘스트 스테이지 데이터는 퀘스트 완료 시에만 추가할 수 있습니다.",
    ContentTC = "任務關卡數據添加只在任務完成",
    ErrorCodeContent = "任务关卡数据添加只在任务完成",
    ErrorCodeId = 10112
  },
  [10113] = {
    ContentEN = "Failed to start prerequisite quest for quest chain",
    ContentES = "No se pudo iniciar la misión previa de la cadena de misiones",
    ContentFR = "Impossible de démarrer une quête préalable pendant l’exécution de la chaîne",
    ContentJP = "クエストチェーン進行中は前提クエストを開始できません",
    ContentKR = "해당 퀘스트 체인에서 선행 퀘스트를 시작할 수 없습니다.",
    ContentTC = "任務鏈不能開始前置任務",
    ErrorCodeContent = "任务链不能开始前置任务",
    ErrorCodeId = 10113
  },
  [10114] = {
    ContentEN = "Check failed",
    ContentES = "Verificación fallida",
    ContentFR = "Échec du test",
    ContentJP = "チェック失敗",
    ContentKR = "판정에 실패했습니다.",
    ContentTC = "檢定失敗",
    ErrorCodeContent = "检定失败",
    ErrorCodeId = 10114
  },
  [10115] = {
    ContentEN = "Duplicate exploration group detected",
    ContentES = "Grupo de exploración duplicado",
    ContentFR = "Groupe d’exploration en doublon détecté",
    ContentJP = "探索グループ重複",
    ContentKR = "중복된 탐색 그룹입니다.",
    ContentTC = "探索組重複",
    ErrorCodeContent = "探索组重复",
    ErrorCodeId = 10115
  },
  [10116] = {
    ContentEN = "Sync not allowed in current state",
    ContentES = "No se puede sincronizar en el estado actual",
    ContentFR = "Synchronisation impossible dans l’état actuel",
    ContentJP = "現在の状態では同期できません",
    ContentKR = "해당 상태에서 동기화할 수 없습니다.",
    ContentTC = "該狀態下不能同步",
    ErrorCodeContent = "该状态下不能同步",
    ErrorCodeId = 10116
  },
  [10117] = {
    ContentEN = "Region error detected",
    ContentES = "Se detectó un error en la zona",
    ContentFR = "Erreur détectée dans la région",
    ContentJP = "エリアにエラー発生",
    ContentKR = "구역에 오류가 존재합니다.",
    ContentTC = "區域存在錯誤",
    ErrorCodeContent = "区域存在错误",
    ErrorCodeId = 10117
  },
  [10118] = {
    ContentEN = "Seamless transition can only be used within the same region",
    ContentES = "La transición suave solo se puede usar dentro de la misma zona",
    ContentFR = "La transition fluide est uniquement possible au sein d’une même région",
    ContentJP = "同一エリア内でのトランジションにのみ使用可能",
    ContentKR = "동일 구역에서만 원활하게 전환할 수 있습니다.",
    ContentTC = "只能用於同區域平滑過渡",
    ErrorCodeContent = "只能用于同区域平滑过渡",
    ErrorCodeId = 10118
  },
  [10119] = {
    ContentEN = "Special flag active",
    ContentES = "Marcador especial activado",
    ContentFR = "Marquage spécial actif",
    ContentJP = "特殊マーク中",
    ContentKR = "특수 마킹 중입니다.",
    ContentTC = "特殊標記中",
    ErrorCodeContent = "特殊标记中",
    ErrorCodeId = 10119
  },
  [10120] = {
    ContentEN = "Sub-region location does not match server-side region",
    ContentES = "La ubicación de la subregión no coincide con la región del servidor",
    ContentFR = "La sous-région synchronisée ne correspond pas à la région serveur",
    ContentJP = "同期化された位置サブエリアがサーバーエリアに対応していません",
    ContentKR = "동기화 위치의 서브 구역이 서버 구역과 일치하지 않습니다.",
    ContentTC = "同步位置子區域與伺服器區域對應不上",
    ErrorCodeContent = "同步位置子区域与服务器区域对应不上",
    ErrorCodeId = 10120
  },
  [10121] = {
    ContentEN = "Prerequisites not met to unlock chest",
    ContentES = "No se cumplen los requisitos previos para desbloquear el cofre",
    ContentFR = "Conditions non remplies pour déverrouiller le coffre",
    ContentJP = "宝箱の解放条件未達成",
    ContentKR = "보물 상자 해제 조건을 충족하지 않습니다.",
    ContentTC = "寶箱未滿足解鎖條件",
    ErrorCodeContent = "宝箱未满足解锁条件",
    ErrorCodeId = 10121
  },
  [10122] = {
    ContentEN = "Duplicate characters assigned to expedition",
    ContentES = "Personajes duplicados asignados a la expedición",
    ContentFR = "Personnages en doublon assignés à l’expédition",
    ContentJP = "同じキャラクターが派遣中です",
    ContentKR = "파견 중인 동일한 캐릭터가 존재합니다.",
    ContentTC = "存在相同的角色進行派遣",
    ErrorCodeContent = "存在相同的角色进行派遣",
    ErrorCodeId = 10122
  },
  [10123] = {
    ContentEN = "Duplicate data found at randomised point",
    ContentES = "Se encontraron datos duplicados en punto aleatorio",
    ContentFR = "Données en doublon détectées sur un point aléatoire",
    ContentJP = "ランダムポイントに同一のデータが存在します",
    ContentKR = "랜덤 포인트에 동일한 데이터가 존재합니다.",
    ContentTC = "隨機點存在相同數據",
    ErrorCodeContent = "随机点存在相同数据",
    ErrorCodeId = 10123
  },
  [10124] = {
    ContentEN = "Cannot sync while in regional co-op",
    ContentES = "No se puede sincronizar en zona cooperativa",
    ContentFR = "Synchronisation impossible en zone en coop",
    ContentJP = "エリア連携の状態では同期できません",
    ContentKR = "현재 구역 멀티 모드이므로 동기화할 수 없습니다.",
    ContentTC = "當前處於區域聯機不能同步",
    ErrorCodeContent = "当前处于区域联机不能同步",
    ErrorCodeId = 10124
  },
  [10125] = {
    ContentEN = "Currently in Exploration Challenge",
    ContentES = "Actualmente en desafío de exploración",
    ContentFR = "Actuellement en défi d’exploration",
    ContentJP = "ただいま探索挑戦中です",
    ContentKR = "현재 탐색 도전 중입니다.",
    ContentTC = "當前處於探索挑戰中",
    ErrorCodeContent = "当前处于探索挑战中",
    ErrorCodeId = 10125
  },
  [10126] = {
    ContentEN = "Not in Challenge mode",
    ContentES = "Actualmente no está en un desafío",
    ContentFR = "Aucun défi en cours",
    ContentJP = "挑戦中ではありません",
    ContentKR = "현재 도전 중이 아닙니다.",
    ContentTC = "當前不處於挑戰中",
    ErrorCodeContent = "当前不处于挑战中",
    ErrorCodeId = 10126
  },
  [10127] = {
    ContentEN = "Test not enabled",
    ContentES = "Prueba no activada",
    ContentFR = "Test non activé",
    ContentJP = "テスト未開放",
    ContentKR = "테스트가 오픈되지 않았습니다.",
    ContentTC = "未開啟測試",
    ErrorCodeContent = "未开启测试",
    ErrorCodeId = 10127
  },
  [10128] = {
    ContentEN = "Auto-activated spawn point list is empty",
    ContentES = "Los puntos de aparición automáticos están vacíos",
    ContentFR = "Aucun point de réapparition auto-activé disponible",
    ContentJP = "自動起動のリフレッシュポイントが空です",
    ContentKR = "자동 활성화된 리셋 포인트가 없습니다.",
    ContentTC = "自動激活的刷新點為空",
    ErrorCodeContent = "自动激活的刷新点为空",
    ErrorCodeId = 10128
  },
  [10129] = {
    ContentEN = "Expedition system not unlocked",
    ContentES = "Sistema de expediciones no desbloqueado",
    ContentFR = "Système d’expéditions non débloqué",
    ContentJP = "派遣未解放",
    ContentKR = "파견 시스템이 해제되지 않았습니다.",
    ContentTC = "派遣系統未解鎖",
    ErrorCodeContent = "派遣系统未解锁",
    ErrorCodeId = 10129
  },
  [10130] = {
    ContentEN = "Expedition reward not yet claimable",
    ContentES = "Recompensa de expedición no disponible para reclamar",
    ContentFR = "Récompense d’expédition pas encore disponible",
    ContentJP = "該当派遣報酬はまだ受け取れません",
    ContentKR = "현재 파견 보상을 수령할 수 없습니다.",
    ContentTC = "當前派遣獎勵尚不能領取",
    ErrorCodeContent = "当前派遣奖励尚不能领取",
    ErrorCodeId = 10130
  },
  [10131] = {
    ContentEN = "Interface only supports companion quest data updates",
    ContentES = "La interfaz solo admite la actualización de datos de misiones de compañero",
    ContentFR = "Cette interface ne prend en charge que la mise à jour des compagnons de quête",
    ContentJP = "現在のインターフェイスでデータ更新できるのは、クエストメンバーのみ",
    ContentKR = "현재 인터페이스는 퀘스트 동료만 데이터를 업데이트할 수 있습니다.",
    ContentTC = "當前接口只能任務同伴更新數據",
    ErrorCodeContent = "当前接口只能任务同伴更新数据",
    ErrorCodeId = 10131
  },
  [10132] = {
    ContentEN = "Not a quest-related data request",
    ContentES = "Solicitud de datos no relacionada con misiones",
    ContentFR = "Ces données ne concernent pas une quête",
    ContentJP = "クエストデータではありません",
    ContentKR = "현재 퀘스트 데이터가 아닙니다.",
    ContentTC = "當前非任務數據",
    ErrorCodeContent = "当前非任务数据",
    ErrorCodeId = 10132
  },
  [10133] = {
    ContentEN = "Feeding limit exceeded",
    ContentES = "Se ha excedido el límite de alimentación",
    ContentFR = "Limite maximale atteinte",
    ContentJP = "最大給餌数を超えました",
    ContentKR = "먹이주기 상한에 도달했습니다.",
    ContentTC = "超過投餵最大值",
    ErrorCodeContent = "超过投喂最大值",
    ErrorCodeId = 10133
  },
  [10134] = {
    ContentEN = "Random rule not found",
    ContentES = "Regla aleatoria no encontrada",
    ContentFR = "Règle aléatoire inexistante",
    ContentJP = "ランダムルールIDが存在しません",
    ContentKR = "랜덤 규칙이 존재하지 않습니다.",
    ContentTC = "隨機規則不存在",
    ErrorCodeContent = "随机规则不存在",
    ErrorCodeId = 10134
  },
  [10135] = {
    ContentEN = "Random rule already exists",
    ContentES = "Ya existe regla aleatoria",
    ContentFR = "Règle aléatoire déjà existante",
    ContentJP = "ランダムルールIDが存在します",
    ContentKR = "랜덤 규칙이 이미 존재합니다.",
    ContentTC = "隨機規則已經存在",
    ErrorCodeContent = "随机规则已经存在",
    ErrorCodeId = 10135
  },
  [10136] = {
    ContentEN = "Data already added and activated",
    ContentES = "Datos ya añadidos y activados",
    ContentFR = "Données déjà ajoutées et activées",
    ContentJP = "データがアクテイブされました",
    ContentKR = "데이터가 추가 및 활성화되었습니다.",
    ContentTC = "數據已經添加激活",
    ErrorCodeContent = "数据已经添加激活",
    ErrorCodeId = 10136
  },
  [10137] = {
    ContentEN = "Invalid timestamp",
    ContentES = "Marca de tiempo inválida",
    ContentFR = "Horodatage invalide",
    ContentJP = "システム時刻が正しくありません",
    ContentKR = "타임스탬프가 올바르지 않습니다.",
    ContentTC = "時間戳不正確",
    ErrorCodeContent = "时间戳不正确",
    ErrorCodeId = 10137
  },
  [10138] = {
    ContentEN = "Not in regional co-op",
    ContentES = "No está en zona cooperativa",
    ContentFR = "Non présent dans une zone en coop",
    ContentJP = "エリア連携中ではありません",
    ContentKR = "현재 구역 멀티 모드가 아닙니다.",
    ContentTC = "當前不在區域聯機中",
    ErrorCodeContent = "当前不在区域联机中",
    ErrorCodeId = 10138
  },
  [10139] = {
    ContentEN = "Mount already acquired",
    ContentES = "Montura ya obtenida",
    ContentFR = "Monture déjà obtenue",
    ContentJP = "現在のマウントは取得済み",
    ContentKR = "현재 탈것을 이미 획득했습니다.",
    ContentTC = "當前坐騎已經獲取",
    ErrorCodeContent = "当前坐骑已经获取",
    ErrorCodeId = 10139
  },
  [10140] = {
    ContentEN = "Mount acquisition reason not found",
    ContentES = "Motivo de obtención de la montura no encontrado",
    ContentFR = "Motif d’obtention de la monture introuvable",
    ContentJP = "マウントのソースが存在しません",
    ContentKR = "탈것 획득 사유가 존재하지 않습니다.",
    ContentTC = "獲取坐騎的原因不存在",
    ErrorCodeContent = "获取坐骑的原因不存在",
    ErrorCodeId = 10140
  },
  [10141] = {
    ContentEN = "Mount data not found",
    ContentES = "Datos de la montura no encontrados",
    ContentFR = "Données de monture introuvables",
    ContentJP = "マウント情報が存在しません",
    ContentKR = "탈것 정보가 존재하지 않습니다.",
    ContentTC = "不存在坐騎信息",
    ErrorCodeContent = "不存在坐骑信息",
    ErrorCodeId = 10141
  },
  [10142] = {
    ContentEN = "Already at target level",
    ContentES = "Nivel objetivo ya alcanzado",
    ContentFR = "Le niveau actuel est déjà égal au niveau cible",
    ContentJP = "現在のレベルが対象レベルと一致しています",
    ContentKR = "현재 레벨과 목표 레벨이 동일합니다.",
    ContentTC = "當前等級與目標等級相等",
    ErrorCodeContent = "当前等级与目标等级相等",
    ErrorCodeId = 10142
  },
  [10143] = {
    ContentEN = "Level already upgraded",
    ContentES = "Nivel ya mejorado",
    ContentFR = "Niveau déjà amélioré",
    ContentJP = "現在のレベルにレベルアップされました",
    ContentKR = "현재 레벨이 이미 레벨업되었습니다.",
    ContentTC = "當前等級已經升級",
    ErrorCodeContent = "当前等级已经升级",
    ErrorCodeId = 10143
  },
  [10144] = {
    ContentEN = "Level table data not found",
    ContentES = "Datos de la tabla de niveles no encontrados",
    ContentFR = "Données de niveau introuvables",
    ContentJP = "レベル情報が存在しません",
    ContentKR = "해당 레벨 테이블 정보가 존재하지 않습니다.",
    ContentTC = "不存在等級表信息",
    ErrorCodeContent = "不存在等级表信息",
    ErrorCodeId = 10144
  },
  [10145] = {
    ContentEN = "Prerequisite level requirement not met",
    ContentES = "Requisito de nivel previo no cumplido",
    ContentFR = "Niveau préalable non complété",
    ContentJP = "前提レベル未完了",
    ContentKR = "선행 레벨이 완료되지 않았습니다.",
    ContentTC = "前置等級未完成",
    ErrorCodeContent = "前置等级未完成",
    ErrorCodeId = 10145
  },
  [10146] = {
    ContentEN = "Insufficient resources",
    ContentES = "Recursos insuficientes",
    ContentFR = "Ressources insuffisantes",
    ContentJP = "リソースが不足しています",
    ContentKR = "리소스가 부족합니다.",
    ContentTC = "資源不足",
    ErrorCodeContent = "资源不足",
    ErrorCodeId = 10146
  },
  [10147] = {
    ContentEN = "Current level not unlocked",
    ContentES = "Nivel actual no desbloqueado",
    ContentFR = "Niveau actuel non débloqué",
    ContentJP = "現在レベル未解放",
    ContentKR = "현재 레벨이 해제되지 않았습니다.",
    ContentTC = "當前等級未解鎖",
    ErrorCodeContent = "当前等级未解锁",
    ErrorCodeId = 10147
  },
  [10148] = {
    ContentEN = "Mount not found",
    ContentES = "Montura no encontrada",
    ContentFR = "Monture inexistante",
    ContentJP = "マウントが見つかりません",
    ContentKR = "탈것이 존재하지 않습니다.",
    ContentTC = "坐騎不存在",
    ErrorCodeContent = "坐骑不存在",
    ErrorCodeId = 10148
  },
  [10149] = {
    ContentEN = "Insufficient resources",
    ContentES = "Recursos insuficientes",
    ContentFR = "Ressources insuffisantes",
    ContentJP = "リソースが不足しています",
    ContentKR = "리소스가 부족합니다.",
    ContentTC = "資源不足",
    ErrorCodeContent = "资源不足",
    ErrorCodeId = 10149
  },
  [10150] = {
    ContentEN = "Resource cannot be bound to the selected mount",
    ContentES = "No se puede asignar este recurso a la montura seleccionada",
    ContentFR = "Cette ressource ne peut pas être liée à cette monture",
    ContentJP = "該当リソースはマウントにバインドできません",
    ContentKR = "해당 리소스는 탈것을 연동할 수 없습니다.",
    ContentTC = "該資源不能綁定坐騎",
    ErrorCodeContent = "该资源不能绑定坐骑",
    ErrorCodeId = 10150
  },
  [10151] = {
    ContentEN = "Resource already bound to the selected mount",
    ContentES = "Este recurso ya está vinculado a la montura seleccionada",
    ContentFR = "Cette ressource est déjà liée à cette monture",
    ContentJP = "該当リソースはすでにこのマウントにバインドされています",
    ContentKR = "해당 리소스는 이미 탈것과 연동했습니다.",
    ContentTC = "該資源已經綁定該坐騎",
    ErrorCodeContent = "该资源已经绑定该坐骑",
    ErrorCodeId = 10151
  },
  [10152] = {
    ContentEN = "Resource not bound to the selected mount",
    ContentES = "Este recurso no está vinculado a la montura seleccionada",
    ContentFR = "Cette ressource n’est pas liée à cette monture",
    ContentJP = "該当リソースがマウントにバインドされていません",
    ContentKR = "해당 리소스는 이 탈것에 연동하지 않았습니다.",
    ContentTC = "該資源未綁定該坐騎",
    ErrorCodeContent = "该资源未绑定该坐骑",
    ErrorCodeId = 10152
  },
  [10154] = {
    ContentEN = "Mount not owned",
    ContentES = "No posees esta montura",
    ContentFR = "Monture non possédée",
    ContentJP = "この乗り物は所持していません",
    ContentKR = "해당 탈것 미보유",
    ContentTC = "未擁有該載具",
    ErrorCodeContent = "未拥有该载具",
    ErrorCodeId = 10154
  },
  [10156] = {
    ContentEN = "Cannot fly in this area",
    ContentES = "No puedes volar en esta zona",
    ContentFR = "Impossible de voler dans cette zone",
    ContentJP = "このエリアでは飛行できません",
    ContentKR = "현재 구역에서는 비행할 수 없습니다.",
    ContentTC = "當前區域無法飛行",
    ErrorCodeContent = "当前区域无法飞行",
    ErrorCodeId = 10156
  },
  [10157] = {
    ContentEN = "You can't fly here until you unlock the regional Reputation Perk",
    ContentES = "No puedes volar aquí hasta desbloquear la Licencia de prestigio de esta zona.",
    ContentFR = "Impossible de voler sans avantage de réputation régional",
    ContentJP = "当エリアの「名声許可」を解放するまで、ここでは飛行できません",
    ContentKR = "현재 구역의 명성 허가를 얻지 못해 비행할 수 없습니다.",
    ContentTC = "未解鎖當前區域聲名許可，無法飛行",
    ErrorCodeContent = "未解锁当前区域声名许可，无法飞行",
    ErrorCodeId = 10157
  },
  [11001] = {
    ContentEN = "The DS server does not exist",
    ContentFR = "Serveur DS inexistant",
    ContentJP = "データサーバーが見つかりません",
    ContentKR = "DS 서버가 존재하지 않음",
    ContentTC = "DS伺服器不存在",
    ErrorCodeContent = "DS服务器不存在",
    ErrorCodeId = 11001
  },
  [11002] = {
    ContentEN = "The DS server is not approved",
    ContentFR = "Serveur DS non alloué",
    ContentJP = "データサーバーがリクエストされていません",
    ContentKR = "DS 서버 미신청",
    ContentTC = "DS伺服器未申請",
    ErrorCodeContent = "DS服务器未申请",
    ErrorCodeId = 11002
  },
  [11003] = {
    ContentEN = "DS server connection failed",
    ContentFR = "Échec de connexion au serveur DS",
    ContentJP = "データサーバーへの接続に失敗しました",
    ContentKR = "DS 서버 연결 실패",
    ContentTC = "DS伺服器連接失敗",
    ErrorCodeContent = "DS服务器连接失败",
    ErrorCodeId = 11003
  },
  [11004] = {
    ContentEN = "The map does not exist. Failed to switch maps",
    ContentFR = "Cette carte n’existe pas. Échec du changement de carte.",
    ContentJP = "このマップが見つからないため、切り替えに失敗しました",
    ContentKR = "해당 지도가 존재하지 않아 지도 전환에 실패했습니다",
    ContentTC = "該地圖不存在，切換地圖失敗",
    ErrorCodeContent = "该地图不存在，切换地图失败",
    ErrorCodeId = 11004
  },
  [12001] = {
    ContentEN = "The blueprint is unavailable for forging",
    ContentFR = "L’état actuel du plan ne remplit pas les conditions de forge",
    ContentJP = "設計図の原案の状態は製造条件を満たしていません",
    ContentKR = "현재 설계도 상태가 주조 조건을 충족하지 않습니다",
    ContentTC = "當前設計稿狀態不滿足鑄造需求",
    ErrorCodeContent = "当前设计稿状态不满足铸造需求",
    ErrorCodeId = 12001
  },
  [12002] = {
    ContentEN = "Insufficient blueprints",
    ContentFR = "Plans de fabrication insuffisants",
    ContentJP = "設計図の原案が不足しています",
    ContentKR = "설계도 수량이 부족합니다",
    ContentTC = "設計稿數量不足",
    ErrorCodeContent = "设计稿数量不足",
    ErrorCodeId = 12002
  },
  [12003] = {
    ContentEN = "Insufficient currency required for forging",
    ContentFR = "Pièces insuffisantes pour la forge",
    ContentJP = "製造に必要な通貨が不足しています",
    ContentKR = "주조에 필요한 화폐가 부족합니다",
    ContentTC = "鑄造所需貨幣不足",
    ErrorCodeContent = "铸造所需铜币不足",
    ErrorCodeId = 12003
  },
  [12004] = {
    ContentEN = "Insufficient forging materials",
    ContentFR = "Matériaux insuffisants pour la forge",
    ContentJP = "製造に必要な素材が不足しています",
    ContentKR = "주조에 필요한 재료가 부족합니다",
    ContentTC = "鑄造所需材料不足",
    ErrorCodeContent = "铸造所需材料不足",
    ErrorCodeId = 12004
  },
  [12005] = {
    ContentEN = "The blueprint does not exist",
    ContentFR = "Le plan de fabrication n’existe pas",
    ContentJP = "設計図の原案が見つかりません",
    ContentKR = "주조의 설계도가 존재하지 않습니다",
    ContentTC = "鑄造的設計稿不存在",
    ErrorCodeContent = "铸造的设计稿不存在",
    ErrorCodeId = 12005
  },
  [12006] = {
    ContentEN = "Forging failed due to unknown reasons",
    ContentFR = "Échec de la forge pour une raison inconnue",
    ContentJP = "何らかの原因で製造に失敗しました",
    ContentKR = "알 수 없는 원인으로 주조에 실패했습니다",
    ContentTC = "未知原因導致鑄造失敗",
    ErrorCodeContent = "未知原因导致铸造失败",
    ErrorCodeId = 12006
  },
  [12007] = {
    ContentEN = "The blueprint is incomplete",
    ContentFR = "La forge du plan de fabrication n’est pas terminée",
    ContentJP = "設計図の原案が未完成です",
    ContentKR = "설계도가 완료되지 않았습니다",
    ContentTC = "設計稿未完成",
    ErrorCodeContent = "设计稿未完成铸造",
    ErrorCodeId = 12007
  },
  [12008] = {
    ContentEN = "The blueprint to be accelerated is not currently being forged",
    ContentFR = "Le plan de fabrication à accélérer n’est pas en cours de forge",
    ContentJP = "加速する設計図の原案は製造中ではありません",
    ContentKR = "가속한 설계도가 아직 주조 중인 상태가 아닙니다",
    ContentTC = "加速的設計稿未處於鑄造中的狀態",
    ErrorCodeContent = "加速的设计稿未处于铸造中的状态",
    ErrorCodeId = 12008
  },
  [12009] = {
    ContentEN = "Lack of currency required for accelerating",
    ContentFR = "Marteau-jouet inexistant",
    ContentJP = "加速に必要な通貨を所持していません",
    ContentKR = "가속에 필요한 화폐가 없습니다",
    ContentTC = "未持有加速所需貨幣",
    ErrorCodeContent = "玩具气锤不存在",
    ErrorCodeId = 12009
  },
  [12010] = {
    ContentEN = "Insufficient currency required for accelerating",
    ContentFR = "Marteaux-jouet insuffisants",
    ContentJP = "加速に必要な通貨が不足しています",
    ContentKR = "가속에 필요한 화폐 수량이 부족합니다",
    ContentTC = "加速所需貨幣數量不足",
    ErrorCodeContent = "玩具气锤不足",
    ErrorCodeId = 12010
  },
  [12011] = {
    ContentEN = "Forging cannot be cancelled for blueprints that are not being forged",
    ContentFR = "Impossible d’annuler la forge d’un plan qui n’est pas encore en cours de forge",
    ContentJP = "まだ製造していない設計図の原案のキャンセルはできません",
    ContentKR = "주조를 시작하지 않은 설계도를 취소할 수 없습니다",
    ContentTC = "無法取消鑄造還未開始鑄造的設計稿",
    ErrorCodeContent = "无法取消铸造还未开始铸造的设计稿",
    ErrorCodeId = 12011
  },
  [12012] = {
    ContentEN = "Selected weapon is null",
    ContentES = "El arma seleccionada es nula",
    ContentFR = "L’arme sélectionnée est vide",
    ContentJP = "選択された武器が無効です",
    ContentKR = "선택한 무기가 빈 값입니다.",
    ContentTC = "選擇的武器是空值",
    ErrorCodeContent = "选择的武器是空值",
    ErrorCodeId = 12012
  },
  [12013] = {
    ContentEN = "Selected Demon Wedge is null",
    ContentES = "La Cuña Demoníaca seleccionada es nula",
    ContentFR = "Le Sceau démoniaque sélectionné est vide",
    ContentJP = "選択された魔の楔が無効です",
    ContentKR = "선택한 악마의 쐐기가 빈 값입니다.",
    ContentTC = "選擇的魔之楔是空值",
    ErrorCodeContent = "选择的魔之楔是空值",
    ErrorCodeId = 12013
  },
  [12014] = {
    ContentEN = "WeaponID not found in the table for the selected weapon",
    ContentES = "El WeaponID configurado no existe en el arma seleccionada",
    ContentFR = "Le WeaponId configuré n’existe pas dans la sélection",
    ContentJP = "テーブルに設定されたWeaponIdが選択した武器に存在しません",
    ContentKR = "테이블에 설정된 WeaponId가 선택한 무기에 존재하지 않습니다.",
    ContentTC = "表裡配置的WeaponId在選擇武器中不存在",
    ErrorCodeContent = "表里配置的WeaponId在选择武器中不存在",
    ErrorCodeId = 12014
  },
  [12015] = {
    ContentEN = "Demon Wedge ID not found in the table for the selected Demon Wedge",
    ContentES = "El ID de la Cuña Demoníaca no existe en la selección",
    ContentFR = "L’ID de Sceau démoniaque configuré n’existe pas dans la sélection",
    ContentJP = "テーブルに設定された魔の楔IDが選択した魔の楔に存在しません",
    ContentKR = "테이블에 설정된 악마의 쐐기 ID가 선택한 악마의 쐐기에 존재하지 않습니다.",
    ContentTC = "表裡配置的魔之楔ID在選擇魔之楔中不存在",
    ErrorCodeContent = "表里配置的魔之楔ID在选择魔之楔中不存在",
    ErrorCodeId = 12015
  },
  [12016] = {
    ContentEN = "Insufficient target Demon Wedges for forging",
    ContentES = "No hay suficientes Cuñas Demoníacas para la forja",
    ContentFR = "Nombre insuffisant de Sceaux démoniaques requis pour la forge",
    ContentJP = "製造に必要な魔の楔の数が足りません",
    ContentKR = "주조에 필요한 목표 악마의 쐐기 수량이 부족합니다.",
    ContentTC = "鑄造所需要消耗的目標魔之楔數量不夠",
    ErrorCodeContent = "铸造所需要消耗的目标魔之楔数量不够",
    ErrorCodeId = 12016
  },
  [12017] = {
    ContentEN = "Client-selected Demon Wedge amount does not match the configured quantity",
    ContentES = "La cantidad de Cuñas Demoníacas seleccionada no coincide con la configurada",
    ContentFR = "La quantité sélectionnée de Sceaux démoniaques ne correspond pas à la configuration",
    ContentJP = "クライアントで選択された魔の楔の消費数が、設定された数と一致しません",
    ContentKR = "클라이언트에서 선택한 악마의 쐐기 소모 수량이 설정된 수량과 일치하지 않습니다.",
    ContentTC = "用戶端選擇魔之楔消耗的目標數量與配置數量對應不上",
    ErrorCodeContent = "客户端选择魔之楔消耗的目标数量与配置数量对应不上",
    ErrorCodeId = 12017
  },
  [12018] = {
    ContentEN = "Required weapon for forging does not exist or WeaponID does not match",
    ContentES = "El arma requerida para la forja no existe o el WeaponID no coincide",
    ContentFR = "L’arme nécessaire à la forge n’existe pas ou son WeaponId ne correspond pas",
    ContentJP = "製造のために消費する武器が存在しない、または武器のWeaponIDが無効です",
    ContentKR = "주조에 필요한 무기가 존재하지 않거나 무기의 WeaponId가 일치하지 않습니다.",
    ContentTC = "鑄造所需要消耗的武器不存在或者武器的Weaponid無法對應",
    ErrorCodeContent = "铸造所需要消耗的武器不存在或者武器的Weaponid无法对应",
    ErrorCodeId = 12018
  },
  [12019] = {
    ContentEN = "The client-selected amount does not match the configured quantity",
    ContentES = "La cantidad seleccionada no coincide con la configurada",
    ContentFR = "La quantité d’armes sélectionnée ne correspond pas à la configuration",
    ContentJP = "クライアントで選択された武器の消費数が、設定された数と一致しません",
    ContentKR = "클라이언트에서 선택한 무기 소모 수량이 설정된 수량과 일치하지 않습니다.",
    ContentTC = "用戶端選擇武器消耗的目標數量與配置數量對應不上",
    ErrorCodeContent = "客户端选择武器消耗的目标数量与配置数量对应不上",
    ErrorCodeId = 12019
  },
  [12020] = {
    ContentEN = "Forging quantity must be greater than zero",
    ContentES = "La cantidad de forja debe ser mayor que 0",
    ContentFR = "Le nombre d’objets à forger doit être supérieur à zéro",
    ContentJP = "製造数≤0",
    ContentKR = "주조 수량≤0",
    ContentTC = "鑄造數量≤0",
    ErrorCodeContent = "铸造数量≤0",
    ErrorCodeId = 12020
  },
  [12021] = {
    ContentEN = "Duplicate weapons selected for forging",
    ContentES = "Armas duplicadas seleccionadas para forja",
    ContentFR = "Armes en doublon sélectionnées pour la forge",
    ContentJP = "すでに製造済みの武器です",
    ContentKR = "주조 무기가 중복되었습니다.",
    ContentTC = "鑄造武器重複",
    ErrorCodeContent = "铸造武器重复",
    ErrorCodeId = 12021
  },
  [12022] = {
    ContentEN = "Invalid parameters selected for forging",
    ContentES = "Parámetros de forja inválidos",
    ContentFR = "Paramètres de forge invalides",
    ContentJP = "製造の選択パラメータが正しくありません",
    ContentKR = "주조 옵션 파라미터에 문제가 있습니다.",
    ContentTC = "鑄造選擇的參數有問題",
    ErrorCodeContent = "铸造选择的参数有问题",
    ErrorCodeId = 12022
  },
  [12023] = {
    ContentEN = "Reason for adding to forging list not found",
    ContentES = "Motivo de adición a la lista de forja no encontrado",
    ContentFR = "Raison d’ajout à la forge introuvable",
    ContentJP = "製造に追加された理由が見つかりません",
    ContentKR = "주조 추가 사유가 존재하지 않습니다.",
    ContentTC = "鑄造添加原因不存在",
    ErrorCodeContent = "铸造添加原因不存在",
    ErrorCodeId = 12023
  },
  [12024] = {
    ContentEN = "Invalid quantity increment",
    ContentES = "Incremento de cantidad inválido",
    ContentFR = "Quantité ajoutée incorrecte",
    ContentJP = "追加数エラー",
    ContentKR = "수량 추가에 오류가 있습니다.",
    ContentTC = "增加數量錯誤",
    ErrorCodeContent = "增加数量错误",
    ErrorCodeId = 12024
  },
  [12025] = {
    ContentEN = "Forging ID not found",
    ContentES = "ID de forja no encontrado",
    ContentFR = "ID de forge introuvable",
    ContentJP = "製造IDが見つかりません",
    ContentKR = "주조 ID가 존재하지 않습니다.",
    ContentTC = "鑄造ID不存在",
    ErrorCodeContent = "铸造ID不存在",
    ErrorCodeId = 12025
  },
  [12026] = {
    ContentEN = "Maximum forge quantity exceeded",
    ContentES = "Cantidad máxima de forja excedida",
    ContentFR = "Quantité de forge maximale dépassée",
    ContentJP = "製造数は最大値を超えました",
    ContentKR = "주조 수량이 상한을 초과했습니다.",
    ContentTC = "鑄造的數量超過最大值",
    ErrorCodeContent = "铸造的数量超过最大值",
    ErrorCodeId = 12026
  },
  [12027] = {
    ContentEN = "Invalid item detected",
    ContentES = "Se detectó un objeto de forja inválido",
    ContentFR = "Objet illégal détecté",
    ContentJP = "無効な製造アイテムが検出されました",
    ContentKR = "비정상적인 주조물이 있습니다.",
    ContentTC = "存在非法的鑄造物",
    ErrorCodeContent = "存在非法的铸造物",
    ErrorCodeId = 12027
  },
  [12028] = {
    ContentEN = "Invalid material",
    ContentES = "Material no válido",
    ContentFR = "Matériau de reforge invalide",
    ContentJP = "無効な改鋳素材です",
    ContentKR = "재구성 재료에 오류가 있습니다.",
    ContentTC = "重鑄材料錯誤",
    ErrorCodeContent = "重铸材料错误",
    ErrorCodeId = 12028
  },
  [12029] = {
    ContentEN = "Invalid quantity",
    ContentES = "Cantidad no válida",
    ContentFR = "Quantité de reforge invalide",
    ContentJP = "改鋳素材の数量が不正です",
    ContentKR = "재구성 재료 수량에 오류가 있습니다.",
    ContentTC = "重鑄材料數量錯誤",
    ErrorCodeContent = "重铸材料数量错误",
    ErrorCodeId = 12029
  },
  [12030] = {
    ContentEN = "Invalid material",
    ContentES = "Material no válido",
    ContentFR = "Matériau de reforge invalide",
    ContentJP = "無効な改鋳素材です",
    ContentKR = "재구성 재료에 오류가 있습니다.",
    ContentTC = "重鑄材料錯誤",
    ErrorCodeContent = "重铸材料错误",
    ErrorCodeId = 12030
  },
  [12031] = {
    ContentEN = "Invalid material",
    ContentES = "Material no válido",
    ContentFR = "Matériau de reforge invalide",
    ContentJP = "無効な改鋳素材です",
    ContentKR = "재구성 재료에 오류가 있습니다.",
    ContentTC = "重鑄材料錯誤",
    ErrorCodeContent = "重铸材料错误",
    ErrorCodeId = 12031
  },
  [13001] = {
    ContentEN = "Banner parameter error",
    ContentFR = "Paramètres de Myriade incorrects",
    ContentJP = "祈願のパラメータが正しくありません",
    ContentKR = "기원 파라미터 오류",
    ContentTC = "卡池參數錯誤",
    ErrorCodeContent = "万华参数错误",
    ErrorCodeId = 13001
  },
  [13002] = {
    ContentEN = "The Banner has not opened yet",
    ContentFR = "Cette Myriade n’est pas encore ouverte",
    ContentJP = "この祈願は開放されていません",
    ContentKR = "현재 기원이 오픈되지 않았습니다",
    ContentTC = "當前卡池尚未開啟",
    ErrorCodeContent = "当前万华尚未开启",
    ErrorCodeId = 13002
  },
  [13003] = {
    ContentEN = "The Banner does not exist",
    ContentFR = "Cette Myriade n’existe pas",
    ContentJP = "この祈願が見つかりません",
    ContentKR = "현재 기원이 존재하지 않습니다",
    ContentTC = "當前卡池不存在",
    ErrorCodeContent = "当前万华不存在",
    ErrorCodeId = 13003
  },
  [13004] = {
    ContentEN = "Insufficient Phoxene for making the Prayer",
    ContentFR = "Phoxènes insuffisants. Évocation impossible",
    ContentJP = "月ノ石が不足しているため、祈願ができません",
    ContentKR = "월석이 부족해 기원할 수 없습니다",
    ContentTC = "月石不足，無法祈願",
    ErrorCodeContent = "月石不足，无法寻觅",
    ErrorCodeId = 13004
  },
  [13005] = {
    ContentEN = "Insufficient remaining draws in the Banner",
    ContentFR = "Évocations restantes insuffisantes dans cette Myriade",
    ContentJP = "祈願の残り回数が不足しています",
    ContentKR = "기원에 남은 뽑기 횟수가 부족합니다",
    ContentTC = "卡池剩餘抽取次數不足",
    ErrorCodeContent = "万华剩余寻觅次数不足",
    ErrorCodeId = 13005
  },
  [13006] = {
    ContentEN = "Insufficient daily draw attempts",
    ContentES = "No quedan intentos diarios suficientes",
    ContentFR = "Nombre d’évocations quotidiennes insuffisant",
    ContentJP = "本日の残り回数が不足しています",
    ContentKR = "오늘 남은 뽑기 횟수가 부족합니다.",
    ContentTC = "今日剩餘抽取次數不足",
    ErrorCodeContent = "今日剩余寻觅次数不足",
    ErrorCodeId = 13006
  },
  [13007] = {
    ContentEN = "Chrono prerequisite not met",
    ContentES = "No se cumplen los requisitos de Chrono",
    ContentFR = "Condition d’évocation non remplie",
    ContentJP = "探求条件が満たされていません",
    ContentKR = "추억 조건을 충족하지 않습니다.",
    ContentTC = "不滿足追覓條件",
    ErrorCodeContent = "不满足万华条件",
    ErrorCodeId = 13007
  },
  [13008] = {
    ContentEN = "Single-time Weave is not allowed",
    ContentES = "No se permite una invocación individual",
    ContentFR = "Évoquer une fois n’est pas autorisée",
    ContentJP = "1回探求はできません",
    ContentKR = "1회 탐색은 허용되지 않습니다.",
    ContentTC = "不允許單次尋覓",
    ErrorCodeContent = "不允许单次寻觅",
    ErrorCodeId = 13008
  },
  [13009] = {
    ContentEN = "Selection is not allowed in the Myriad",
    ContentES = "No se permite selección en Miríada",
    ContentFR = "La Myriade ne permet pas de sélection",
    ContentJP = "万華では自選できません。",
    ContentKR = "광채를 직접 선택할 수 없습니다.",
    ContentTC = "萬華無法自選",
    ErrorCodeContent = "万华无法自选",
    ErrorCodeId = 13009
  },
  [13010] = {
    ContentEN = "Invalid item",
    ContentES = "Objeto inválido",
    ContentFR = "Objet sélectionné invalide",
    ContentJP = "選択したアイテムが無効です。",
    ContentKR = "선택한 아이템이 유효하지 않습니다.",
    ContentTC = "選擇的道具無效",
    ErrorCodeContent = "选择的道具无效",
    ErrorCodeId = 13010
  },
  [13011] = {
    ContentEN = "Please select a character first",
    ContentES = "Debes seleccionar un personaje primero",
    ContentFR = "Sélectionnez d’abord un personnage",
    ContentJP = "キャラクターが選択されていません",
    ContentKR = "캐릭터를 선택하지 않아 기원할 수 없습니다.",
    ContentTC = "未選擇自選角色，無法祈願",
    ErrorCodeContent = "未选择自选角色，无法祈愿",
    ErrorCodeId = 13011
  },
  [13012] = {
    ContentEN = "Unable to claim Gleamwoven Threads rewards",
    ContentES = "No se pueden reclamar las recompensas de Gleamwoven Threads",
    ContentFR = "Impossible de récupérer les récompenses de Fils d’éclat évoqués",
    ContentJP = "「光の糸を紡ぐ」報酬を受け取れません",
    ContentKR = "뒤얽힌 빛 보상을 수령할 수 없습니다.",
    ContentTC = "無法領取擷光織縷獎勵",
    ErrorCodeContent = "无法领取撷光织缕奖励",
    ErrorCodeId = 13012
  },
  [13013] = {
    ContentEN = "No Gleamwoven Threads rewards",
    ContentES = "No hay recompensas de Gleamwoven Threads disponibles",
    ContentFR = "Aucune récompense de Fils d’éclat évoqués disponible",
    ContentJP = "受け取れる「光の糸を紡ぐ」報酬はありません",
    ContentKR = "수령할 수 없는 뒤얽힌 빛 보상",
    ContentTC = "無可領取的擷光織縷獎勵",
    ErrorCodeContent = "无可领取的撷光织缕奖励",
    ErrorCodeId = 13013
  },
  [14001] = {
    ContentEN = "The item does not exist",
    ContentES = "Objeto no encontrado",
    ContentFR = "Cet article n’existe pas",
    ContentJP = "この商品が見つかりません",
    ContentKR = "존재하지 않는 상품입니다",
    ContentTC = "當前商品不存在",
    ErrorCodeContent = "当前商品不存在",
    ErrorCodeId = 14001
  },
  [14002] = {
    ContentEN = "The item has sold out",
    ContentFR = "Cet article est en rupture de stock",
    ContentJP = "この商品は完売しました",
    ContentKR = "판매 종료된 상품입니다",
    ContentTC = "當前商品已售罄",
    ErrorCodeContent = "当前商品已售罄",
    ErrorCodeId = 14002
  },
  [14003] = {
    ContentEN = "Purchase quantity exceeds the remaining purchase attempts",
    ContentFR = "La quantité demandée dépasse les achats restants",
    ContentJP = "購入する商品数が在庫数を超えています",
    ContentKR = "구매하려는 상품 수량이 남은 구매 가능 횟수를 초과했습니다",
    ContentTC = "所購買的商品數量大於商品剩餘購買次數",
    ErrorCodeContent = "所购买的商品数量大于商品剩余购买次数",
    ErrorCodeId = 14003
  },
  [14004] = {
    ContentEN = "Insufficient currency to make the purchase",
    ContentFR = "Monnaie insuffisante pour cet achat",
    ContentJP = "商品購入に必要な通貨が不足しています",
    ContentKR = "상품 구매에 필요한 화폐가 부족합니다",
    ContentTC = "購買商品所需貨幣不足",
    ErrorCodeContent = "购买商品所需货币不足",
    ErrorCodeId = 14004
  },
  [14005] = {
    ContentEN = "Incorrect item quantity parameter",
    ContentFR = "Paramètre de quantité incorrect",
    ContentJP = "商品量のパラメータが正しくありません",
    ContentKR = "상품 수량 파라미터가 정확하지 않습니다",
    ContentTC = "商品數量參數不正確",
    ErrorCodeContent = "商品数量参数不正确",
    ErrorCodeId = 14005
  },
  [14006] = {
    ContentEN = "The item has been removed. Please return to Shop",
    ContentFR = "Cet article a été retiré de la boutique",
    ContentJP = "この商品は販売が終了しました。ショップへ戻ります。",
    ContentKR = "상품의 판매가 종료되었습니다. 상점으로 돌아가주세요",
    ContentTC = "商品已下架，請返回商城",
    ErrorCodeContent = "商品已下架",
    ErrorCodeId = 14006
  },
  [14007] = {
    ContentEN = "Invalid item type",
    ContentES = "Tipo de objeto no válido",
    ContentFR = "Type d’objet invalide",
    ContentJP = "アイテムタイプが無効です",
    ContentKR = "상품 유형이 유효하지 않습니다.",
    ContentTC = "商品類型無效",
    ErrorCodeContent = "商品类型无效",
    ErrorCodeId = 14007
  },
  [14008] = {
    ContentEN = "Trial Rank requirement not met",
    ContentES = "Nivel de Rango de Aventura insuficiente",
    ContentFR = "Niveau d’Aventure insuffisant",
    ContentJP = "冒険レベル不足",
    ContentKR = "수련 레벨이 부족합니다.",
    ContentTC = "曆練等級不足",
    ErrorCodeContent = "历练等级不足",
    ErrorCodeId = 14008
  },
  [14009] = {
    ContentEN = "Item not found",
    ContentES = "Objeto no encontrado",
    ContentFR = "Cet article n’existe pas",
    ContentJP = "このアイテムが見つかりません",
    ContentKR = "해당 상품은 존재하지 않습니다.",
    ContentTC = "當前商品不存在",
    ErrorCodeContent = "当前商品不存在",
    ErrorCodeId = 14009
  },
  [14010] = {
    ContentEN = "Item not yet unlocked",
    ContentES = "Objeto aún no desbloqueado",
    ContentFR = "Cet article n’est pas encore débloqué",
    ContentJP = "アイテムロック中",
    ContentKR = "해당 상품은 잠겨 있습니다.",
    ContentTC = "當前商品未解鎖",
    ErrorCodeContent = "当前商品未解锁",
    ErrorCodeId = 14010
  },
  [14011] = {
    ContentEN = "Item already owned",
    ContentES = "Ya posees este objeto",
    ContentFR = "Vous possédez déjà cet article",
    ContentJP = "このアイテムは所有済みです",
    ContentKR = "이미 보유 중인 상품입니다.",
    ContentTC = "當前商品已擁有",
    ErrorCodeContent = "当前商品已拥有",
    ErrorCodeId = 14011
  },
  [14012] = {
    ContentEN = "This item cannot be purchased by Phoxene",
    ContentES = "Este objeto no se puede comprar con Phoxene",
    ContentFR = "Cet article ne peut pas être acheté avec du Phoxène",
    ContentJP = "月ノ石で購入できません",
    ContentKR = "월석으로 구매할 수 있는 상품이 아닙니다.",
    ContentTC = "不屬於使用月石購買的商品",
    ErrorCodeContent = "不属于使用月石购买的商品",
    ErrorCodeId = 14012
  },
  [14013] = {
    ContentEN = "Invalid item tag information",
    ContentES = "Información de pestaña incorrecta",
    ContentFR = "Onglet d’article invalide",
    ContentJP = "商品タグデータにエラー発生",
    ContentKR = "상품 탭 정보 오류",
    ContentTC = "商品頁簽信息有誤",
    ErrorCodeContent = "商品页签信息有误",
    ErrorCodeId = 14013
  },
  [14014] = {
    ContentEN = "Item tag not unlocked",
    ContentES = "La pestaña no está desbloqueada",
    ContentFR = "Onglet d’article non débloqué",
    ContentJP = "商品タグ未開放",
    ContentKR = "상품 탭이 해제되지 않았습니다.",
    ContentTC = "商品頁簽未解鎖",
    ErrorCodeContent = "商品页签未解锁",
    ErrorCodeId = 14014
  },
  [14015] = {
    ContentEN = "Enhanced notification not required for item",
    ContentES = "El objeto no requiere notificación mejorada",
    ContentFR = "Aucune notification requise pour cet article",
    ContentJP = "商品には赤点通知不要",
    ContentKR = "상품에 알림 표시를 적용할 필요가 없습니다.",
    ContentTC = "商品無需增強紅點",
    ErrorCodeContent = "商品无需增强红点",
    ErrorCodeId = 14015
  },
  [14016] = {
    ContentEN = "Notification flag already cleared",
    ContentES = "La notificación mejorada ha sido eliminado",
    ContentFR = "Notification déjà supprimée",
    ContentJP = "商品にある赤点通知をクリアしました",
    ContentKR = "상품 알림 표시가 제거되었습니다.",
    ContentTC = "商品增強紅點已清除",
    ErrorCodeContent = "商品增强红点已清除",
    ErrorCodeId = 14016
  },
  [14017] = {
    ContentEN = "Insufficient Battle Points to unlock item",
    ContentES = "Puntos de combate insuficientes para desbloquear el objeto",
    ContentFR = "Points de combat insuffisants pour déverrouiller l’article",
    ContentJP = "商品の解放に必要なバトルポイントが不足しています",
    ContentKR = "상품 해제에 필요한 전투 포인트가 부족합니다.",
    ContentTC = "商品解鎖所需戰鬥積分不足",
    ErrorCodeContent = "商品解锁所需战斗积分不足",
    ErrorCodeId = 14017
  },
  [14018] = {
    ContentEN = "Coupon does not exist",
    ContentES = "El cupón no existe",
    ContentFR = "Bon de réduction introuvable",
    ContentJP = "割引券が存在しません",
    ContentKR = "쿠폰이 없습니다.",
    ContentTC = "折扣券不存在",
    ErrorCodeContent = "折扣券不存在",
    ErrorCodeId = 14018
  },
  [14019] = {
    ContentEN = "Coupon currency type mismatch",
    ContentES = "El tipo de moneda del cupón no coincide",
    ContentFR = "Type de devise du bon de réduction incompatible",
    ContentJP = "割引券の通貨タイプが一致しません",
    ContentKR = "쿠폰 유형과 화폐 유형이 매칭되지 않습니다.",
    ContentTC = "折扣券貨幣類型不匹配",
    ErrorCodeContent = "折扣券货币类型不匹配",
    ErrorCodeId = 14019
  },
  [14020] = {
    ContentEN = "Coupon does not apply to the selected item",
    ContentES = "El cupón no se aplica al objeto seleccionado",
    ContentFR = "Ce bon de réduction ne s’applique pas à l’article sélectionné",
    ContentJP = "割引券の対象商品が一致しません",
    ContentKR = "쿠폰 적용 상품이 매칭되지 않습니다.",
    ContentTC = "折扣券適用商品不匹配",
    ErrorCodeContent = "折扣券适用商品不匹配",
    ErrorCodeId = 14020
  },
  [14021] = {
    ContentEN = "Insufficient Coupons",
    ContentES = "Cupones insuficientes",
    ContentFR = "Nombre de bons de réduction insuffisant",
    ContentJP = "割引券の所持数が不足しています",
    ContentKR = "쿠폰 수량 부족",
    ContentTC = "折扣券數量不足",
    ErrorCodeContent = "折扣券数量不足",
    ErrorCodeId = 14021
  },
  [14022] = {
    ContentEN = "Purchase count does not meet the Coupon conditions",
    ContentES = "La cantidad de compras no cumple las condiciones del cupón",
    ContentFR = "Le nombre d’achats ne remplit pas les conditions du bon de réduction",
    ContentJP = "購入回数が割引券の使用条件を満たしていません",
    ContentKR = "구매 수량이 쿠폰 사용 조건을 충족하지 않습니다.",
    ContentTC = "購買次數未滿足折扣券使用條件",
    ErrorCodeContent = "购买次数未满足折扣券使用条件",
    ErrorCodeId = 14022
  },
  [14023] = {
    ContentEN = "Amount does not meet the Coupon threshold",
    ContentES = "El importe no alcanza el umbral del cupón",
    ContentFR = "Le montant ne remplit pas les conditions d’utilisation du bon de réduction",
    ContentJP = "金額が割引券の利用条件を満たしていません",
    ContentKR = "쿠폰 사용을 위한 최저 금액을 충족하지 않습니다.",
    ContentTC = "金額未達到折扣券使用門檻",
    ErrorCodeContent = "金额未达到折扣券使用门槛",
    ErrorCodeId = 14023
  },
  [14024] = {
    ContentEN = "Cannot add item to shopping cart.",
    ContentFR = "Impossible d’ajouter cet article au panier",
    ContentJP = "商品をカートに追加できません",
    ContentKR = "해당 상품은 장바구니에서 바로 구매할 수 없습니다.",
    ContentTC = "商品不能新增至購物車",
    ErrorCodeContent = "商品不能添加至购物车",
    ErrorCodeId = 14024
  },
  [14025] = {
    ContentEN = "Your cart is empty.",
    ContentFR = "Le panier est vide",
    ContentJP = "カートは空です",
    ContentKR = "장바구니에 담은 상품이 없습니다.",
    ContentTC = "購物車空空如也",
    ErrorCodeContent = "购物车空空如也",
    ErrorCodeId = 14025
  },
  [14026] = {
    ContentEN = "Shopping cart has been updated.",
    ContentFR = "Le panier a été mis à jour",
    ContentJP = "カートの状態が変更されました",
    ContentKR = "장바구니 버전이 이미 변경되었습니다.",
    ContentTC = "購物車版本已變化",
    ErrorCodeContent = "购物车版本已变化",
    ErrorCodeId = 14026
  },
  [14027] = {
    ContentEN = "Item not found in shopping cart.",
    ContentFR = "Cet article n’existe pas dans le panier",
    ContentJP = "カート内の商品が存在しません",
    ContentKR = "장바구니에 담긴 상품이 존재하지 않습니다.",
    ContentTC = "購物車商品不存在",
    ErrorCodeContent = "购物车商品不存在",
    ErrorCodeId = 14027
  },
  [14028] = {
    ContentEN = "Invalid price for item in cart.",
    ContentFR = "Le prix de l’article dans le panier est invalide",
    ContentJP = "カート内の商品価格が無効です",
    ContentKR = "장바구니에 담긴 상품의 가격이 유효하지 않습니다.",
    ContentTC = "購物車商品價格無效",
    ErrorCodeContent = "购物车商品价格无效",
    ErrorCodeId = 14028
  },
  [15001] = {
    ContentEN = "State switching failed",
    ContentES = "Error al cambiar de estado",
    ContentFR = "Échec du changement d’état",
    ContentJP = "状態変更エラー",
    ContentKR = "상태 전환에 실패했습니다.",
    ContentTC = "狀態切換失敗",
    ErrorCodeContent = "状态切换失败",
    ErrorCodeId = 15001
  },
  [16001] = {
    ContentEN = "Impression increase ID does not exist",
    ContentFR = "ID d’amélioration d’impression inexistant",
    ContentJP = "このフィーリングの加算IDが見つかりません",
    ContentKR = "상품의 판매가 종료되었습니다. 상점으로 돌아가주세요",
    ContentTC = "該印象加值ID不存在",
    ErrorCodeContent = "该印象加值ID不存在",
    ErrorCodeId = 16001
  },
  [16002] = {
    ContentEN = "Impression check ID does not exist",
    ContentFR = "ID de vérification d’impression inexistant",
    ContentJP = "このフィーリングの検定IDが見つかりません",
    ContentKR = "해당 인상 판정 ID가 존재하지 않습니다",
    ContentTC = "該印象檢定ID不存在",
    ErrorCodeContent = "该印象检定ID不存在",
    ErrorCodeId = 16002
  },
  [16003] = {
    ContentEN = "Dialogue ID does not exist",
    ContentFR = "ID de dialogue inexistant",
    ContentJP = "この会話IDが見つかりません",
    ContentKR = "해당 대화 ID가 존재하지 않습니다",
    ContentTC = "該對話ID不存在",
    ErrorCodeContent = "该对话ID不存在",
    ErrorCodeId = 16003
  },
  [16004] = {
    ContentEN = "Quest chain does not exist",
    ContentFR = "Cette chaîne de quêtes n’existe pas",
    ContentJP = "このシリーズのクエストが見つかりません",
    ContentKR = "해당 연속 퀘스트가 존재하지 않습니다",
    ContentTC = "該任務鏈不存在",
    ErrorCodeContent = "该任务链不存在",
    ErrorCodeId = 16004
  },
  [16005] = {
    ContentEN = "Dialogue failed",
    ContentFR = "Échec du dialogue",
    ContentJP = "会話ができませんでした",
    ContentKR = "대화 실패",
    ContentTC = "對話失敗",
    ErrorCodeContent = "对话失败",
    ErrorCodeId = 16005
  },
  [16006] = {
    ContentEN = "Impression check not the first time",
    ContentES = "La verificación del sistema de Impresión no es la primera",
    ContentFR = "Test d’Impression déjà effectué",
    ContentJP = "フィーリングシステムのチェックは初めてではありません",
    ContentKR = "인상 시스템이 처음 검사하는 것이 아닙니다.",
    ContentTC = "印象系統不是第一次進行檢測",
    ErrorCodeContent = "印象系统不是第一次进行检测",
    ErrorCodeId = 16006
  },
  [16007] = {
    ContentEN = "Repeated additions not allowed",
    ContentES = "No se permiten adiciones duplicadas",
    ContentFR = "Ajout en double impossible",
    ContentJP = "重複して追加できません",
    ContentKR = "중복된 항목을 추가할 수 없습니다.",
    ContentTC = "重複進行添加",
    ErrorCodeContent = "重复进行添加",
    ErrorCodeId = 16007
  },
  [16008] = {
    ContentEN = "Inconsistent dice count",
    ContentES = "Cantidad de dados inconsistente",
    ContentFR = "Nombre de dés incohérent",
    ContentJP = "ダイスの数が一致しません",
    ContentKR = "주사위 수량이 일치하지 않습니다.",
    ContentTC = "骰子數量不一致",
    ErrorCodeContent = "骰子数量不一致",
    ErrorCodeId = 16008
  },
  [16009] = {
    ContentEN = "Configured resource deduction quantity incorrect",
    ContentES = "Error en la cantidad de recursos a deducir configurada",
    ContentFR = "Quantité de ressources à déduire incorrecte dans la configuration",
    ContentJP = "設定された控除される資源の数量に問題があります",
    ContentKR = "설정된 리소스 차감 수량에 문제가 있습니다.",
    ContentTC = "配置的扣除資源數量有問題",
    ErrorCodeContent = "配置的扣除资源数量有问题",
    ErrorCodeId = 16009
  },
  [16010] = {
    ContentEN = "Target resource for failure deduction missing",
    ContentES = "Falta el recurso objetivo para la deducción por fallo",
    ContentFR = "Ressource à déduire en cas d’échec introuvable",
    ContentJP = "失敗によって控除される資源が存在しません",
    ContentKR = "실패 시 차감될 리소스가 존재하지 않습니다.",
    ContentTC = "不存在失敗所扣除的目標資源",
    ErrorCodeContent = "不存在失败所扣除的目标资源",
    ErrorCodeId = 16010
  },
  [16011] = {
    ContentEN = "Quest node already completed",
    ContentES = "Este nodo de misión ya está completado",
    ContentFR = "Ce nœud de quête est déjà complété",
    ContentJP = "このクエストノードは完了しました",
    ContentKR = "해당 퀘스트 노드가 이미 완료되었습니다.",
    ContentTC = "該任務節點已經完成",
    ErrorCodeContent = "该任务节点已经完成",
    ErrorCodeId = 16011
  },
  [16012] = {
    ContentEN = "Node already successfully cleared",
    ContentES = "Este nodo ya fue completado con éxito",
    ContentFR = "Ce nœud a déjà été validé",
    ContentJP = "このノードは完了しました",
    ContentKR = "해당 노드가 이미 성공적으로 처리되었습니다.",
    ContentTC = "該節點已經成功",
    ErrorCodeContent = "该节点已经成功",
    ErrorCodeId = 16012
  },
  [16013] = {
    ContentEN = "TalkTriggerId not found in the Impression system",
    ContentES = "El TalkTriggerId no existe en el sistema de Impresión",
    ContentFR = "TalkTriggerId introuvable dans le système d’Impression",
    ContentJP = "このフィーリングシステムのtalktriggerIdが存在しません",
    ContentKR = "해당 인상 시스템의 talktriggerId가 존재하지 않습니다.",
    ContentTC = "該印象系統talktriggerId不存在",
    ErrorCodeContent = "该印象系统talktriggerId不存在",
    ErrorCodeId = 16013
  },
  [16014] = {
    ContentEN = "Script not found",
    ContentES = "Guion no encontrado",
    ContentFR = "Script introuvable",
    ContentJP = "シナリオが見つかりません",
    ContentKR = "스크립트가 존재하지 않습니다.",
    ContentTC = "臺本不存在",
    ErrorCodeContent = "台本不存在",
    ErrorCodeId = 16014
  },
  [16015] = {
    ContentEN = "Impression item not found",
    ContentES = "Objeto de Impresión no encontrado",
    ContentFR = "Objet d’Impression introuvable",
    ContentJP = "フィーリングアイテムが存在しません",
    ContentKR = "인상 상품이 존재하지 않습니다.",
    ContentTC = "印象商品不存在",
    ErrorCodeContent = "印象商品不存在",
    ErrorCodeId = 16015
  },
  [16016] = {
    ContentEN = "Impression item prerequisite not met",
    ContentES = "No se cumplen los requisitos para el objeto de Impresión",
    ContentFR = "Condition d’accès à l’objet d’Impression non débloquée",
    ContentJP = "フィーリングアイテムの前提条件が満たされていません",
    ContentKR = "인상 상품의 조건이 해제되지 않았습니다.",
    ContentTC = "印象商品條件未解鎖",
    ErrorCodeContent = "印象商品条件未解锁",
    ErrorCodeId = 16016
  },
  [16017] = {
    ContentEN = "Exceeded maximum purchase limit",
    ContentES = "Se superó el límite máximo de compra",
    ContentFR = "Limite d’achat atteinte",
    ContentJP = "最大購入回数を超過しています",
    ContentKR = "최대 구매 횟수를 초과했습니다.",
    ContentTC = "超過最大購買次數",
    ErrorCodeContent = "超过最大购买次数",
    ErrorCodeId = 16017
  },
  [16018] = {
    ContentEN = "Cannot purchase items from another region in the current area",
    ContentES = "No puedes comprar objetos de otras regiones desde esta zona",
    ContentFR = "Impossible d’acheter des articles d’une autre région depuis votre zone actuelle",
    ContentJP = "現在のゾーンで他のゾーンのアイテムを購入することはできません",
    ContentKR = "현재 지역에서는 다른 지역의 상품을 구매할 수 없습니다.",
    ContentTC = "不能在當前區域購買其他區域的商品",
    ErrorCodeContent = "不能在当前区域购买其他区域的商品",
    ErrorCodeId = 16018
  },
  [16019] = {
    ContentEN = "Config table error: Impression item data not found",
    ContentES = "Error de configuración: no existen datos para este objeto de Impresión",
    ContentFR = "Erreur de configuration : données de l’objet d’Impression introuvables",
    ContentJP = "コンフィグテーブルエラー：このフィーリングアイテムのデータが存在しません",
    ContentKR = "테이블 오류로 인해 해당 인상 상품의 데이터가 존재하지 않습니다.",
    ContentTC = "配表錯誤特指不存在該印象商品的表格資料",
    ErrorCodeContent = "配表错误特指不存在该印象商品的表格数据",
    ErrorCodeId = 16019
  },
  [16020] = {
    ContentEN = "Error in resource consumption config",
    ContentES = "Error en la configuración de consumo de recursos",
    ContentFR = "Erreur de configuration des ressources consommées par l’objet",
    ContentJP = "アイテム消費のリソーステーブルにエラーがあります",
    ContentKR = "상품 소모 리소스 테이블에 오류가 있습니다.",
    ContentTC = "商品消耗資源配表錯誤",
    ErrorCodeContent = "商品消耗资源配表错误",
    ErrorCodeId = 16020
  },
  [16021] = {
    ContentEN = "TalkNodeId is null",
    ContentES = "El TalkNodeId es nulo",
    ContentFR = "TalkNodeId vide",
    ContentJP = "TalkNodeIdが無効です",
    ContentKR = "TalkNodeId가 비어 있습니다.",
    ContentTC = "TalkNodeId是空",
    ErrorCodeContent = "TalkNodeId是空",
    ErrorCodeId = 16021
  },
  [16022] = {
    ContentEN = "Impression increment ID must be a positive integer",
    ContentES = "El ID de incremento de impresión debe ser un número entero positivo",
    ContentFR = "L’ID d’amplification d’Impression doit être un entier positif",
    ContentJP = "フィーリング加点IDは整数かつ1以上である必要があります",
    ContentKR = "인상 값 ID가 정수가 아니거나 0 이하입니다.",
    ContentTC = "印象加值ID不是Int或者小於等於0",
    ErrorCodeContent = "印象加值ID不是Int或者小于等于0",
    ErrorCodeId = 16022
  },
  [16023] = {
    ContentEN = "Incorrect prerequisite node for the Impression check",
    ContentES = "Nodo previo incorrecto en el sistema de Impresión",
    ContentFR = "Nœud préalable incorrect pour le Test d’Impression",
    ContentJP = "フィーリングシステムの前のノードにエラー発生",
    ContentKR = "인상 시스템의 선행 노드에 오류가 있습니다.",
    ContentTC = "印象系統的前置節點錯誤",
    ErrorCodeContent = "印象系统的前置节点错误",
    ErrorCodeId = 16023
  },
  [16024] = {
    ContentEN = "Prerequisite node not completed for the Impression check",
    ContentES = "Nodo previo del sistema de Impresión no completado",
    ContentFR = "Nœud préalable non complété pour le Test d’Impression",
    ContentJP = "フィーリングシステムの前のノードが未完了",
    ContentKR = "인상 시스템의 선행 노드가 완료되지 않았습니다.",
    ContentTC = "印象系統前置節點未完成",
    ErrorCodeContent = "印象系统前置节点未完成",
    ErrorCodeId = 16024
  },
  [16025] = {
    ContentEN = "Incorrect node for the Impression check",
    ContentES = "Nodo actual incorrecto en el sistema de Impresión",
    ContentFR = "Nœud actuel incorrect pour le Test d’Impression",
    ContentJP = "フィーリングシステムの当該ノードにエラー発生",
    ContentKR = "인상 시스템의 현재 노드에 오류가 있습니다.",
    ContentTC = "印象系統當前節點錯誤",
    ErrorCodeContent = "印象系统当前节点错误",
    ErrorCodeId = 16025
  },
  [16026] = {
    ContentEN = "Current node for the Impression check already exists",
    ContentES = "El nodo actual ya existe en el sistema de Impresión",
    ContentFR = "Le nœud actuel du Test d’Impression existe déjà",
    ContentJP = "フィーリングシステムの当該ノードがすでに存在",
    ContentKR = "인상 시스템의 현재 노드가 이미 존재합니다.",
    ContentTC = "印象系統當前節點已經存在",
    ErrorCodeContent = "印象系统当前节点已经存在",
    ErrorCodeId = 16026
  },
  [16027] = {
    ContentEN = "Correct node for the Impression check",
    ContentES = "Nodo de Impresión válido",
    ContentFR = "Nœud d’Impression déjà validé",
    ContentJP = "フィーリングノードはもう成功しました",
    ContentKR = "인상 노드를 이미 성공했습니다.",
    ContentTC = "印象節點已經成功",
    ErrorCodeContent = "印象节点已经成功",
    ErrorCodeId = 16027
  },
  [16028] = {
    ContentEN = "Misconfigured DialogueId in the Impression Check Table",
    ContentES = "Error en DialogueId en la tabla de Impresión",
    ContentFR = "DialogueId mal configuré dans le tableau des Impressions",
    ContentJP = "アクテイブフィーリングテーブルに設定されたDialogueIdにエラー発生",
    ContentKR = "인상 시스템 구성의 DialogueId에 오류가 있습니다.",
    ContentTC = "動態印象表配置的DialogueId錯誤",
    ErrorCodeContent = "动态印象表配置的DialogueId错误",
    ErrorCodeId = 16028
  },
  [16029] = {
    ContentEN = "Invalid storage length",
    ContentES = "Longitud de almacenamiento inválida",
    ContentFR = "Longueur de stockage invalide",
    ContentJP = "ストレージの長さが不正",
    ContentKR = "저장 길이 오류",
    ContentTC = "存儲長度有問題",
    ErrorCodeContent = "存储长度有问题",
    ErrorCodeId = 16029
  },
  [16030] = {
    ContentEN = "A storage node exists among the prerequisite nodes",
    ContentES = "Existe un nodo de almacenamiento en los nodos previos",
    ContentFR = "Un nœud stocké existe parmi les nœuds préalables",
    ContentJP = "ストレージノードが前のノードに存在",
    ContentKR = "선행 노드에 저장된 노드가 존재합니다.",
    ContentTC = "前置節點存在存儲節點",
    ErrorCodeContent = "前置节点存在存储节点",
    ErrorCodeId = 16030
  },
  [16031] = {
    ContentEN = "Subsequent node does not exist",
    ContentES = "El nodo posterior no existe",
    ContentFR = "Nœud ultérieur inexistant",
    ContentJP = "後ろのノードが存在しません",
    ContentKR = "후행 노드가 존재하지 않습니다.",
    ContentTC = "後置節點不存在",
    ErrorCodeContent = "后置节点不存在",
    ErrorCodeId = 16031
  },
  [16032] = {
    ContentEN = "Subsequent node storage error",
    ContentES = "Error de almacenamiento en nodo posterior",
    ContentFR = "Erreur lors de l’enregistrement du nœud ultérieur",
    ContentJP = "後ろのノードにストレージエラー発生",
    ContentKR = "후행 노드 저장 오류",
    ContentTC = "後置節點存儲錯誤",
    ErrorCodeContent = "后置节点存储错误",
    ErrorCodeId = 16032
  },
  [16033] = {
    ContentEN = "No subsequent nodes are stored",
    ContentES = "Ningún nodo posterior está almacenado",
    ContentFR = "Aucun nœud ultérieur enregistré",
    ContentJP = "後ろのノードにストレージが存在しません",
    ContentKR = "후행 노드가 모두 저장되지 않았습니다.",
    ContentTC = "後置節點都未存儲",
    ErrorCodeContent = "后置节点都未存储",
    ErrorCodeId = 16033
  },
  [16034] = {
    ContentEN = "Region usage table does not exist",
    ContentES = "La tabla de uso de región no existe",
    ContentFR = "Table d’utilisation de région inexistante",
    ContentJP = "エリア適用表が存在しません",
    ContentKR = "구역 사용 테이블이 존재하지 않습니다.",
    ContentTC = "區域使用表不存在",
    ErrorCodeContent = "区域使用表不存在",
    ErrorCodeId = 16034
  },
  [16035] = {
    ContentEN = "Region bonus ID does not exist",
    ContentES = "El ID de bonificación de región no existe",
    ContentFR = "ID de bonus régional inexistant",
    ContentJP = "エリアボーナスＩＤが存在しません",
    ContentKR = "구역의 부가 밸류 구역 ID가 존재하지 않습니다.",
    ContentTC = "區域加值區域Id不存在",
    ErrorCodeContent = "区域加值区域Id不存在",
    ErrorCodeId = 16035
  },
  [16036] = {
    ContentEN = "Bonus cannot be applied to the current region",
    ContentES = "No se puede aplicar bonificación en esta región",
    ContentFR = "Impossible d’appliquer un bonus à cette région",
    ContentJP = "現在のエリアにボーナス不能",
    ContentKR = "밸류 부가가 불가능한 구역입니다.",
    ContentTC = "當前區域不能加值",
    ErrorCodeContent = "当前区域不能加值",
    ErrorCodeId = 16036
  },
  [17001] = {
    ContentEN = "The achievement does not exist",
    ContentFR = "Ce succès n’existe pas",
    ContentJP = "このアチーブメントが見つかりません",
    ContentKR = "존재하지 않는 업적",
    ContentTC = "該成就不存在",
    ErrorCodeContent = "该成就不存在",
    ErrorCodeId = 17001
  },
  [17002] = {
    ContentEN = "The achievement reward has already been claimed",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "アチーブメント報酬は受取済みです",
    ContentKR = "업적 보상을 수령했습니다",
    ContentTC = "成就獎勵已經領取",
    ErrorCodeContent = "成就奖励已经领取",
    ErrorCodeId = 17002
  },
  [17003] = {
    ContentEN = "The achievement is not complete",
    ContentFR = "Ce succès n’est pas terminé",
    ContentJP = "このアチーブメントは未達成です",
    ContentKR = "현재 업적을 달성하지 못했습니다",
    ContentTC = "當前成就未完成",
    ErrorCodeContent = "当前成就未完成",
    ErrorCodeId = 17003
  },
  [17004] = {
    ContentEN = "The achievement does not exist",
    ContentFR = "Ce succès n’existe pas",
    ContentJP = "このアチーブメントが見つかりません",
    ContentKR = "존재하지 않는 업적",
    ContentTC = "該成就不存在",
    ErrorCodeContent = "该成就不存在",
    ErrorCodeId = 17004
  },
  [17005] = {
    ContentEN = "The achievement type does not exist",
    ContentFR = "Ce type de succès n’existe pas",
    ContentJP = "このアチーブメントタイプが見つかりません",
    ContentKR = "존재하지 않는 유형의 업적",
    ContentTC = "該成就類型不存在",
    ErrorCodeContent = "该成就类型不存在",
    ErrorCodeId = 17005
  },
  [17006] = {
    ContentEN = "No rewards available for the achievement type",
    ContentFR = "Aucune récompense disponible pour ce type de succès",
    ContentJP = "このアチーブメントタイプには受け取れる報酬がありません",
    ContentKR = "해당 업적 유형에 수령 가능한 보상이 없습니다",
    ContentTC = "當前成就類型無獎勵可領取",
    ErrorCodeContent = "当前成就类型无奖励可领取",
    ErrorCodeId = 17006
  },
  [18001] = {
    ContentEN = "Nocturnal Echoes challenge does not exist",
    ContentFR = "Ce défi des Échos nocturnes n’existe pas",
    ContentJP = "この悪夢の残響が見つかりません",
    ContentKR = "해당 악몽의 잔향이 존재하지 않습니다",
    ContentTC = "該夢魘殘聲不存在",
    ErrorCodeContent = "该梦魇残声不存在",
    ErrorCodeId = 18001
  },
  [18002] = {
    ContentEN = "Difficulty of the Nocturnal Echoes challenge does not exist",
    ContentFR = "Cette difficulté des Échos nocturnes n’existe pas",
    ContentJP = "この悪夢の残響の難易度が見つかりません",
    ContentKR = "해당 악몽의 잔향 난이도가 존재하지 않습니다",
    ContentTC = "該夢魘殘聲難度不存在",
    ErrorCodeContent = "该梦魇残声难度不存在",
    ErrorCodeId = 18002
  },
  [18003] = {
    ContentEN = "Conditions not met for the Nocturnal Echoes challenge",
    ContentFR = "Conditions requises pour les Échos nocturnes non remplies",
    ContentJP = "悪夢の残響の条件を満たしていません",
    ContentKR = "악몽의 잔향에 필요한 조건이 충족되지 않았습니다",
    ContentTC = "當前不滿足夢魘殘聲所需條件",
    ErrorCodeContent = "当前不满足梦魇残声所需条件",
    ErrorCodeId = 18003
  },
  [18004] = {
    ContentEN = "Cannot enter Nocturnal Echoes stages in single-player mode",
    ContentES = "No se puede acceder a Ecos nocturnos en modo solo",
    ContentFR = "Impossible d’entrer dans Échos nocturnes en mode solo",
    ContentJP = "悪夢の残響は、ソロプレイモードでアクセスできません",
    ContentKR = "개인 스테이지 모드로 악몽의 잔향에 진입할 수 없습니다.",
    ContentTC = "夢魘殘聲不能以單機關卡模式進入",
    ErrorCodeContent = "梦魇残声不能以单机关卡模式进入",
    ErrorCodeId = 18004
  },
  [19001] = {
    ContentEN = "Tactical Backpack does not exist",
    ContentFR = "Le Sac tactique n’existe pas",
    ContentJP = "タクティカルバッグが見つかりません",
    ContentKR = "전술 가방이 존재하지 않습니다",
    ContentTC = "戰術背包不存在",
    ErrorCodeContent = "战术背包不存在",
    ErrorCodeId = 19001
  },
  [19002] = {
    ContentEN = "No space in Tactical Backpack",
    ContentFR = "Cet emplacement de Sac tactique n’existe pas",
    ContentJP = "タクティカルバッグがいっぱいです",
    ContentKR = "전술 가방에 빈 슬롯이 없습니다",
    ContentTC = "戰術背包空位不存在",
    ErrorCodeContent = "战术背包槽位不存在",
    ErrorCodeId = 19002
  },
  [19003] = {
    ContentEN = "Tactical Backpack slot already configured",
    ContentFR = "Impossible de configurer plusieurs fois le même emplacement de Sac tactique",
    ContentJP = "タクティカルバッグの空欄を重複配置できません",
    ContentKR = "전술 가방의 빈 슬롯을 중복 설정할 수 없습니다",
    ContentTC = "無法重複設置戰術背包空位",
    ErrorCodeContent = "无法重复设置战术背包槽位",
    ErrorCodeId = 19003
  },
  [19004] = {
    ContentEN = "Weapon's been equipped by another character",
    ContentFR = "Cette arme est déjà équipée par un autre personnage",
    ContentJP = "この武器が他のキャラに装着されています",
    ContentKR = "무기가 다른 캐릭터에 착용된 상태입니다",
    ContentTC = "武器已被其他角色裝備",
    ErrorCodeContent = "武器已被其他角色装备",
    ErrorCodeId = 19004
  },
  [19005] = {
    ContentEN = "Cannot configure duplicate combat items in Tactical Backpack",
    ContentFR = "Le Sac tactique ne peut pas contenir plusieurs fois le même objet",
    ContentJP = "タクティカルバッグに同じ戦闘アイテムを配置できません",
    ContentKR = "전투 가방에 중복되는 전투 아이템을 설정할 수 없습니다",
    ContentTC = "戰術背包無法設置重複的戰鬥道具",
    ErrorCodeContent = "战术背包无法设置重复的道具",
    ErrorCodeId = 19005
  },
  [19006] = {
    ContentEN = "Carried combat items used up",
    ContentFR = "L’objet transporté est épuisé",
    ContentJP = "所持している戦闘アイテムが使い切れました",
    ContentKR = "휴대한 전투 아이템이 모두 소진되었습니다",
    ContentTC = "攜帶的戰鬥道具已耗盡",
    ErrorCodeContent = "携带的道具已耗尽",
    ErrorCodeId = 19006
  },
  [20001] = {
    ContentEN = "Item does not exist",
    ContentFR = "Cet objet n’existe pas",
    ContentJP = "このアイテムが見つかりません",
    ContentKR = "해당 아이템이 존재하지 않습니다",
    ContentTC = "該物品不存在",
    ErrorCodeContent = "该物品不存在",
    ErrorCodeId = 20001
  },
  [20002] = {
    ContentEN = "The Ally is not equipped with any weapon",
    ContentFR = "Le Partenaire de combat n’a pas d’arme équipée",
    ContentJP = "助っ人は武器を装着していません",
    ContentKR = "협력 동료가 무기를 장착하지 않았습니다",
    ContentTC = "協戰同伴沒有裝備武器",
    ErrorCodeContent = "协战同伴没有装备武器",
    ErrorCodeId = 20002
  },
  [20003] = {
    ContentEN = "Item not found in Tactical Backpack",
    ContentFR = "Cet objet n’est pas configuré dans le Sac tactique",
    ContentJP = "タクティカルバッグにはこのアイテムが配置されていません",
    ContentKR = "전술 가방에 해당 아이템을 배치하지 않았습니다",
    ContentTC = "戰術背包中沒有配置該物品",
    ErrorCodeContent = "战术背包中没有配置该物品",
    ErrorCodeId = 20003
  },
  [20004] = {
    ContentEN = "Unable to summon; the character does not exist",
    ContentFR = "Impossible d’utiliser le Partenaire de combat. Ce personnage n’existe pas",
    ContentJP = "このキャラが見つからないため、協戦できません",
    ContentKR = "해당 캐릭터가 존재하지 않아 전투 협력을 사용할 수 없습니다",
    ContentTC = "無法協戰，不存在該角色",
    ErrorCodeContent = "无法使用协战同伴，不存在该角色",
    ErrorCodeId = 20004
  },
  [20005] = {
    ContentEN = "Tactical Backpack configuration not found",
    ContentES = "Configuración de la Mochila táctica no encontrada",
    ContentFR = "Configuration du Sac tactique introuvable",
    ContentJP = "タクティカルバッグの設定が存在しません",
    ContentKR = "휠 설정이 존재하지 않습니다.",
    ContentTC = "輪盤配置不存在",
    ErrorCodeContent = "轮盘配置不存在",
    ErrorCodeId = 20005
  },
  [20006] = {
    ContentEN = "Incorrect resource quantity",
    ContentES = "Cantidad de recursos inválida",
    ContentFR = "Quantité de ressources incorrecte",
    ContentJP = "リソース数エラー",
    ContentKR = "리소스 수량에 오류가 발생했습니다.",
    ContentTC = "資源數量有誤",
    ErrorCodeContent = "资源数量有误",
    ErrorCodeId = 20006
  },
  [21001] = {
    ContentEN = "The mail does not exist",
    ContentFR = "Ce courrier n’existe pas",
    ContentJP = "このメールが見つかりません",
    ContentKR = "해당 우편이 존재하지 않습니다",
    ContentTC = "該信件不存在",
    ErrorCodeContent = "该邮件不存在",
    ErrorCodeId = 21001
  },
  [21002] = {
    ContentEN = "The inbox is full",
    ContentFR = "Messagerie pleine",
    ContentJP = "メールボックスがいっぱいです",
    ContentKR = "우편함이 가득 찼습니다",
    ContentTC = "信件箱已滿",
    ErrorCodeContent = "收件箱已满",
    ErrorCodeId = 21002
  },
  [21003] = {
    ContentEN = "Starred mail storage is full",
    ContentFR = "Courriers favoris saturé",
    ContentJP = "スターマーク付きのメールがいっぱいです",
    ContentKR = "별표 우편이 가득 찼습니다",
    ContentTC = "星標信件已滿",
    ErrorCodeContent = "星标邮件已满",
    ErrorCodeId = 21003
  },
  [21004] = {
    ContentEN = "Player info does not exist",
    ContentFR = "Informations du joueur inexistantes",
    ContentJP = "プレイヤー情報が見つかりません",
    ContentKR = "플레이어 정보가 존재하지 않습니다",
    ContentTC = "玩家資訊不存在",
    ErrorCodeContent = "玩家信息不存在",
    ErrorCodeId = 21004
  },
  [21005] = {
    ContentEN = "The reward in mail has been claimed",
    ContentFR = "Récompense du courrier déjà réclamée",
    ContentJP = "メールの報酬は受取済みです",
    ContentKR = "우편 보상을 수령했습니다",
    ContentTC = "信件獎勵已領取",
    ErrorCodeContent = "邮件奖励已领取",
    ErrorCodeId = 21005
  },
  [21006] = {
    ContentEN = "The mail has been marked as read",
    ContentFR = "Ce courrier a déjà été marqué comme lu",
    ContentJP = "このメールは既読にされています",
    ContentKR = "해당 우편을 읽은 우편으로 변경했습니다",
    ContentTC = "該信件已被標記為已讀",
    ErrorCodeContent = "该邮件已被标记为已读",
    ErrorCodeId = 21006
  },
  [21007] = {
    ContentEN = "No additional rewards in the mail",
    ContentFR = "Aucune récompense jointe à ce courrier",
    ContentJP = "このメールには報酬がありません",
    ContentKR = "해당 우편에 부가된 보상이 없습니다",
    ContentTC = "該信件中無附加獎勵",
    ErrorCodeContent = "该邮件中无附加奖励",
    ErrorCodeId = 21007
  },
  [22001] = {
    ContentEN = "The system tutorial does not exist",
    ContentFR = "Ce didacticiel n’existe pas",
    ContentJP = "このシステムガイドが見つかりません",
    ContentKR = "해당 시스템 가이드가 존재하지 않습니다",
    ContentTC = "該系統引導不存在",
    ErrorCodeContent = "该系统引导不存在",
    ErrorCodeId = 22001
  },
  [22002] = {
    ContentEN = "The system tutorial has been completed",
    ContentFR = "Ce didacticiel est déjà terminé",
    ContentJP = "このシステムガイドは完了しました",
    ContentKR = "이미 해당 시스템 가이드를 완료했습니다",
    ContentTC = "該系統引導已完成",
    ErrorCodeContent = "该系统引导已完成",
    ErrorCodeId = 22002
  },
  [23001] = {
    ContentEN = "The character does not exist",
    ContentFR = "Ce personnage n’existe pas",
    ContentJP = "このキャラが見つかりません",
    ContentKR = "해당 캐릭터가 존재하지 않습니다",
    ContentTC = "該角色不存在",
    ErrorCodeContent = "该角色不存在",
    ErrorCodeId = 23001
  },
  [23002] = {
    ContentEN = "The theme does not exist",
    ContentFR = "Ce sujet n’existe pas",
    ContentJP = "このテーマが見つかりません",
    ContentKR = "해당 테마가 존재하지 않습니다",
    ContentTC = "該主題不存在",
    ErrorCodeContent = "该主题不存在",
    ErrorCodeId = 23002
  },
  [23003] = {
    ContentEN = "Insufficient materials",
    ContentFR = "Matériaux insuffisants",
    ContentJP = "素材が不足しています",
    ContentKR = "재료 부족",
    ContentTC = "材料不足",
    ErrorCodeContent = "材料不足",
    ErrorCodeId = 23003
  },
  [23004] = {
    ContentEN = "The character has been unlocked",
    ContentES = "Personaje ya desbloqueado",
    ContentFR = "Personnage déjà débloqué",
    ContentJP = "このキャラは解放されました",
    ContentKR = "캐릭터가 해제되었습니다.",
    ContentTC = "角色已解鎖",
    ErrorCodeContent = "角色已解锁",
    ErrorCodeId = 23004
  },
  [23005] = {
    ContentEN = "The reward has been claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬は受取済みです",
    ContentKR = "보상을 수령했습니다",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 23005
  },
  [23006] = {
    ContentEN = "The topic is not yet complete",
    ContentFR = "Le sujet précédent n’est pas encore terminé",
    ContentJP = "議題が未完了です",
    ContentKR = "화제가 완료되지 않았습니다",
    ContentTC = "話題尚未完成",
    ErrorCodeContent = "前一话题尚未完成",
    ErrorCodeId = 23006
  },
  [23007] = {
    ContentEN = "Conversation topic already unlocked",
    ContentES = "El tema de conversación ya está desbloqueado",
    ContentFR = "Sujet de discussion déjà débloqué",
    ContentJP = "チャットのトピックが解放済みです",
    ContentKR = "대화 주제가 해제되었습니다.",
    ContentTC = "話題聊天已解鎖",
    ErrorCodeContent = "话题聊天已解锁",
    ErrorCodeId = 23007
  },
  [23008] = {
    ContentEN = "Conversation topic prerequisite not met",
    ContentES = "No se cumplen los requisitos para desbloquear el tema",
    ContentFR = "Condition de déblocage du sujet de discussion non remplie",
    ContentJP = "チャットのトピックの解放条件が満たされていません",
    ContentKR = "대화 주제 해제 조건을 충족하지 않았습니다.",
    ContentTC = "話題聊天解鎖條件不滿足",
    ErrorCodeContent = "话题聊天解锁条件不满足",
    ErrorCodeId = 23008
  },
  [23009] = {
    ContentEN = "Conversation topic not yet unlocked",
    ContentES = "El tema de conversación aún no está desbloqueado",
    ContentFR = "Sujet de discussion non débloqué",
    ContentJP = "チャットのトピックが未解放です",
    ContentKR = "대화 주제가 해제되지 않았습니다.",
    ContentTC = "話題聊天未解鎖",
    ErrorCodeContent = "话题聊天未解锁",
    ErrorCodeId = 23009
  },
  [23010] = {
    ContentEN = "Conversation topic already completed",
    ContentES = "El tema de conversación ya fue completado",
    ContentFR = "Sujet de discussion déjà complété",
    ContentJP = "チャットのトピックが完了しました",
    ContentKR = "대화 주제를 이미 완료했습니다.",
    ContentTC = "話題聊天已完成",
    ErrorCodeContent = "话题聊天已完成",
    ErrorCodeId = 23010
  },
  [24001] = {
    ContentEN = "Insufficient Energy",
    ContentFR = "Énergie insuffisante",
    ContentJP = "スタミナが不足しています",
    ContentKR = "에너지 부족",
    ContentTC = "精力不足",
    ErrorCodeContent = "精力不足",
    ErrorCodeId = 24001
  },
  [24002] = {
    ContentEN = "Sanergy is full",
    ContentES = "Energía llena",
    ContentFR = "Énergie au maximum",
    ContentJP = "スタミナは満タンです",
    ContentKR = "에너지가 가득 찼습니다.",
    ContentTC = "精力已滿",
    ErrorCodeContent = "精力已满",
    ErrorCodeId = 24002
  },
  [24003] = {
    ContentEN = "Sanergy purchase attempts used up",
    ContentES = "Se alcanzó el límite de compras de energía",
    ContentFR = "Limite d’achats d’Énergie atteinte",
    ContentJP = "スタミナ購入回数が上限に達しました",
    ContentKR = "에너지 구매 횟수가 상한에 도달했습니다.",
    ContentTC = "精力購買次數已達上限",
    ErrorCodeContent = "精力购买次数已达上限",
    ErrorCodeId = 24003
  },
  [24004] = {
    ContentEN = "Insufficient resources for Sanergy purchase",
    ContentES = "Recursos insuficientes para comprar energía",
    ContentFR = "Ressources insuffisantes pour acheter de l’Énergie",
    ContentJP = "スタミナ購入に必要なアイテムが不足しています",
    ContentKR = "에너지 구매에 필요한 재화가 부족합니다.",
    ContentTC = "精力購買所需資源不足",
    ErrorCodeContent = "精力购买所需资源不足",
    ErrorCodeId = 24004
  },
  [24005] = {
    ContentEN = "Stamina consumption reward outside claim window",
    ContentES = "Recompensa por consumo de energía fuera del período",
    ContentFR = "Récompense de dépense d’énergie hors période",
    ContentJP = "スタミナ消費ボーナスは対象時間外です",
    ContentKR = "체력 소모 보상이 제한 시간 내에 있지 않습니다.",
    ContentTC = "體力消耗獎勵不在時間範圍內",
    ErrorCodeContent = "体力消耗奖励不在时间范围内",
    ErrorCodeId = 24005
  },
  [24006] = {
    ContentEN = "Stamina consumption reward already claimed",
    ContentES = "Recompensa por consumo de energía ya reclamada",
    ContentFR = "Récompense de dépense d’énergie déjà récupérée",
    ContentJP = "スタミナ消費ボーナスは受け取り済みです",
    ContentKR = "체력 소모 보상을 이미 수령했습니다.",
    ContentTC = "體力消耗獎勵已領取",
    ErrorCodeContent = "体力消耗奖励已领取",
    ErrorCodeId = 24006
  },
  [24007] = {
    ContentEN = "Stamina consumption reward prerequisites not met",
    ContentES = "No se cumplen los requisitos para reclamar la recompensa por consumo de energía",
    ContentFR = "Conditions de récupération de la récompense de dépense d’énergie non remplies",
    ContentJP = "スタミナ消費ボーナスの受取条件を満たしていません",
    ContentKR = "체력 소모 보상이 수령 조건을 충족하지 않습니다.",
    ContentTC = "體力消耗獎勵未滿足領取條件",
    ErrorCodeContent = "体力消耗奖励未满足领取条件",
    ErrorCodeId = 24007
  },
  [24008] = {
    ContentEN = "Stamina consumption reward not found",
    ContentES = "Recompensa por consumo de energía no encontrada",
    ContentFR = "Récompense de dépense d’énergie introuvable",
    ContentJP = "スタミナ消費ボーナスが見つかりません",
    ContentKR = "체력 소모 보상을 찾을 수 없습니다.",
    ContentTC = "體力消耗獎勵未找到",
    ErrorCodeContent = "体力消耗奖励未找到",
    ErrorCodeId = 24008
  },
  [24009] = {
    ContentEN = "Stamina consumption reward prerequisites check failed",
    ContentES = "Error en la verificación de requisitos para la recompensa por consumo de energía",
    ContentFR = "Échec de la vérification des conditions de récompense de dépense d’énergie",
    ContentJP = "スタミナ消費ボーナスの条件チェックに失敗しました",
    ContentKR = "체력 소모 보상 조건 검사에 실패했습니다.",
    ContentTC = "體力消耗獎勵條件檢查失敗",
    ErrorCodeContent = "体力消耗奖励条件检查失败",
    ErrorCodeId = 24009
  },
  [25001] = {
    ContentEN = "Clash with the current accessory",
    ContentFR = "Conflit avec l’accessoire actuel",
    ContentJP = "装着済みのアクセサリーと同時に装着できません",
    ContentKR = "현재 장식과 충돌이 있습니다",
    ContentTC = "與當前裝飾衝突",
    ErrorCodeContent = "与当前装饰冲突",
    ErrorCodeId = 25001
  },
  [25002] = {
    ContentEN = "The accessory does not exist",
    ContentFR = "Cet accessoire n’existe pas",
    ContentJP = "アクセサリーが見つかりません",
    ContentKR = "장식이 존재하지 않습니다",
    ContentTC = "配飾不存在",
    ErrorCodeContent = "配饰不存在",
    ErrorCodeId = 25002
  },
  [25003] = {
    ContentEN = "The accessory page does not exist",
    ContentFR = "Page d’accessoires inexistante",
    ContentJP = "アクセサリーページが見つかりません",
    ContentKR = "장식 페이지가 존재하지 않습니다",
    ContentTC = "不存在配飾頁",
    ErrorCodeContent = "不存在配饰页",
    ErrorCodeId = 25003
  },
  [25004] = {
    ContentEN = "No server-side method to set accessories. The table may change",
    ContentFR = "Méthode serveur manquante pour la configuration des accessoires. Les données ont peut-être été modifiées.",
    ContentJP = "サーバーサイドには装飾設定ができません。テーブルが変更された可能性があります。",
    ContentKR = "서버에 장식을 설정하는 방법이 존재하지 않아 표가 변동될 수 있습니다",
    ContentTC = "服務端不存在設置裝飾的方法，表可能發生更改",
    ErrorCodeContent = "服务端不存在设置装饰的方法，表可能发生更改",
    ErrorCodeId = 25004
  },
  [25005] = {
    ContentEN = "Accessory cannot be equipped by this character",
    ContentES = "Este accesorio no es compatible con el personaje",
    ContentFR = "Impossible d’équiper cet accessoire sur ce personnage",
    ContentJP = "このアクセサリーはキャラクターに装着できません",
    ContentKR = "현재 장식이 캐릭터와 충돌하여 장착할 수 없습니다.",
    ContentTC = "當前配飾與角色衝突不許裝備",
    ErrorCodeContent = "当前配饰与角色冲突不许装备",
    ErrorCodeId = 25005
  },
  [25006] = {
    ContentEN = "Accessory found on server without configuration data",
    ContentES = "Hay un accesorio sin configuración en el servidor",
    ContentFR = "Accessoire présent sur le serveur sans données de configuration",
    ContentJP = "リストに配置されてないアクセサリーがサーバーに存在します",
    ContentKR = "서버에 테이블에 없는 장식이 존재합니다.",
    ContentTC = "服務端存在一個沒有配表的配飾",
    ErrorCodeContent = "服务端存在一个没有配表的配饰",
    ErrorCodeId = 25006
  },
  [26001] = {
    ContentEN = "Player avatar ID not found",
    ContentES = "ID de avatar no encontrado",
    ContentFR = "ID d’avatar de joueur introuvable",
    ContentJP = "アイコンIDが存在しません",
    ContentKR = "유저 프로필 이미지 ID가 존재하지 않습니다.",
    ContentTC = "玩家頭像id不存在",
    ErrorCodeContent = "玩家头像id不存在",
    ErrorCodeId = 26001
  },
  [26002] = {
    ContentEN = "Signature too long",
    ContentES = "La firma es demasiado larga",
    ContentFR = "Signature trop longue",
    ContentJP = "メッセージが長すぎます",
    ContentKR = "유저 상태 메시지가 너무 깁니다.",
    ContentTC = "玩家個性簽名過長",
    ErrorCodeContent = "玩家个性签名过长",
    ErrorCodeId = 26002
  },
  [26003] = {
    ContentEN = "Maximum allowed birthday modifications reached",
    ContentES = "Se alcanzó el límite de cambios de fecha de nacimiento",
    ContentFR = "Limite de modifications de date d’anniversaire atteinte",
    ContentJP = "誕生日変更回数が上限に達しました",
    ContentKR = "유저의 생일 수정 횟수가 상한에 도달했습니다.",
    ContentTC = "玩家修改生日次數已達上限",
    ErrorCodeContent = "玩家修改生日次数已达上限",
    ErrorCodeId = 26003
  },
  [26004] = {
    ContentEN = "Invalid birthday date",
    ContentES = "Fecha de nacimiento no válida",
    ContentFR = "Date d’anniversaire invalide",
    ContentJP = "誕生日の日付が無効です",
    ContentKR = "유저 생일 날짜가 유효하지 않습니다.",
    ContentTC = "玩家生日日期不合法",
    ErrorCodeContent = "玩家生日日期不合法",
    ErrorCodeId = 26004
  },
  [26005] = {
    ContentEN = "Signature contains content that violates the game's rules",
    ContentES = "La firma infringe las normas del juego",
    ContentFR = "Signature non conforme aux règles",
    ContentJP = "メッセージに規約に違反する内容が含まれています",
    ContentKR = "상태 메시지가 규정에 맞지 않습니다.",
    ContentTC = "個性簽名不合規則",
    ErrorCodeContent = "个性签名不合规则",
    ErrorCodeId = 26005
  },
  [26006] = {
    ContentEN = "Player nickname contains content that violates the game's rules",
    ContentES = "El apodo infringe las normas del juego",
    ContentFR = "Pseudonyme non conforme aux règles",
    ContentJP = "ニックネームに規約に違反する内容が含まれています",
    ContentKR = "유저 닉네임이 규정에 맞지 않습니다.",
    ContentTC = "玩家昵稱不合規則",
    ErrorCodeContent = "玩家昵称不合规则",
    ErrorCodeId = 26006
  },
  [26007] = {
    ContentEN = "Player avatar not owned",
    ContentES = "No posees este avatar",
    ContentFR = "Avatar non possédé",
    ContentJP = "アイコンを所有していません",
    ContentKR = "유저가 해당 프로필 이미지를 보유하고 있지 않습니다.",
    ContentTC = "玩家頭像未擁有",
    ErrorCodeContent = "玩家头像未拥有",
    ErrorCodeId = 26007
  },
  [26008] = {
    ContentEN = "Former protagonist name violates naming rules",
    ContentES = "El nombre del antiguo protagonista no cumple las normas",
    ContentFR = "Nom de l’ancien protagoniste non conforme",
    ContentJP = "過去編主人公の名前は使用できません",
    ContentKR = "유효하지 않은 이전 주인공 닉네임입니다.",
    ContentTC = "前主角暱稱違法",
    ErrorCodeContent = "前主角昵称违法",
    ErrorCodeId = 26008
  },
  [26009] = {
    ContentEN = "Former protagonist name is too long",
    ContentES = "El nombre del antiguo protagonista es demasiado largo",
    ContentFR = "Nom de l’ancien protagoniste trop long",
    ContentJP = "過去編主人公の名前は長すぎます",
    ContentKR = "이전 주인공 닉네임이 너무 깁니다.",
    ContentTC = "前主角暱稱過長",
    ErrorCodeContent = "前主角昵称过长",
    ErrorCodeId = 26009
  },
  [26010] = {
    ContentEN = "Avatar already set",
    ContentES = "Avatar ya establecido",
    ContentFR = "Avatar déjà défini",
    ContentJP = "このアイコンが装備済です",
    ContentKR = "현재 프로필 사진이 이미 설정되었습니다.",
    ContentTC = "當前頭像已設置",
    ErrorCodeContent = "当前头像已设置",
    ErrorCodeId = 26010
  },
  [26011] = {
    ContentEN = "Avatar frame already set",
    ContentES = "Marco del avatar ya establecido",
    ContentFR = "Cadre d’avatar déjà défini",
    ContentJP = "このアイコンフレームが装備済です",
    ContentKR = "현재 프로필 프레임이 이미 설정되었습니다.",
    ContentTC = "當前頭像框已設置",
    ErrorCodeContent = "当前头像框已设置",
    ErrorCodeId = 26011
  },
  [26012] = {
    ContentEN = "Avatar frame not owned",
    ContentES = "Marco de avatar no obtenido",
    ContentFR = "Cadre d’avatar non possédé",
    ContentJP = "アイコンフレームを所持していません",
    ContentKR = "유저가 프로필 프레임을 보유하고 있지 않습니다.",
    ContentTC = "玩家頭像框未擁有",
    ErrorCodeContent = "玩家头像框未拥有",
    ErrorCodeId = 26012
  },
  [26013] = {
    ContentEN = "Avatar frame not found",
    ContentES = "Marco de avatar no encontrado",
    ContentFR = "Cadre d’avatar introuvable",
    ContentJP = "アイコンフレームが存在しません",
    ContentKR = "유저의 프로필 프레임이 존재하지 않습니다.",
    ContentTC = "玩家頭像框不存在",
    ErrorCodeContent = "玩家头像框不存在",
    ErrorCodeId = 26013
  },
  [26014] = {
    ContentEN = "Invalid layout configuration index for mobile client",
    ContentES = "Índice de configuración de diseño inválido para dispositivo móvil",
    ContentFR = "Disposition HUD mobile invalide",
    ContentJP = "モバイル端末のUIプランインデックスエラー",
    ContentKR = "유저 모바일 버전 레이아웃 플랜 인덱스에 오류가 발생했습니다.",
    ContentTC = "玩家行動端布局方案索引有誤",
    ErrorCodeContent = "玩家移动端布局方案索引有误",
    ErrorCodeId = 26014
  },
  [27001] = {
    ContentEN = "Artefacts cannot be obtained more than once",
    ContentES = "Los artefactos no pueden obtenerse más de una vez",
    ContentFR = "Les Artéfacts ne peuvent pas être obtenus plusieurs fois",
    ContentJP = "レリックは重複して獲得できません",
    ContentKR = "유물은 중복으로 획득할 수 없습니다.",
    ContentTC = "遺物無法重複獲取",
    ErrorCodeContent = "遗物无法重复获取",
    ErrorCodeId = 27001
  },
  [27002] = {
    ContentEN = "Lampwicks cannot be obtained more than once",
    ContentES = "Las mechas no pueden obtenerse más de una vez",
    ContentFR = "Les Lucimèches ne peuvent pas être obtenues plusieurs fois",
    ContentJP = "キャンドルの芯は重複して獲得できません",
    ContentKR = "심지는 중복으로 획득할 수 없습니다.",
    ContentTC = "燭芯無法重複獲取",
    ErrorCodeContent = "烛芯无法重复获取",
    ErrorCodeId = 27002
  },
  [27003] = {
    ContentEN = "Area unaccessible",
    ContentES = "No se puede acceder a esta zona",
    ContentFR = "Impossible d’accéder à cette zone",
    ContentJP = "このエリアは進入不可",
    ContentKR = "해당 지역 진입 불가",
    ContentTC = "無法去往該區域",
    ErrorCodeContent = "无法去往该区域",
    ErrorCodeId = 27003
  },
  [27004] = {
    ContentEN = "Mystic Maze does not exist",
    ContentES = "El Laberinto místico no existe",
    ContentFR = "Le Dédale mystique n’existe pas",
    ContentJP = "「ラビリンス」が存在しません",
    ContentKR = "미로의 갈림길이 존재하지 않습니다.",
    ContentTC = "歧路迷津不存在",
    ErrorCodeContent = "迷津不存在",
    ErrorCodeId = 27004
  },
  [27005] = {
    ContentEN = "Mystic Maze not open",
    ContentES = "El Laberinto místico no está disponible",
    ContentFR = "Le Dédale mystique n’est pas encore ouvert",
    ContentJP = "「ラビリンス」未解放",
    ContentKR = "미로의 갈림길이 개방되지 않았습니다.",
    ContentTC = "歧路迷津暫未開啟",
    ErrorCodeContent = "迷津暂未开启",
    ErrorCodeId = 27005
  },
  [27006] = {
    ContentEN = "Insufficient Embers",
    ContentES = "Brasas insuficientes",
    ContentFR = "Braises insuffisantes",
    ContentJP = "エンバー不足",
    ContentKR = "잿불 부족",
    ContentTC = "余燼不足",
    ErrorCodeContent = "余烬不足",
    ErrorCodeId = 27006
  },
  [27007] = {
    ContentEN = "Abyssoid unaccessible. You have already completed exploration in this Abyssoid.",
    ContentES = "Ya completaste la exploración de este Abyssoid. No puedes entrar",
    ContentFR = "Cet Umbré a déjà été exploré. Impossible d’y entrer",
    ContentJP = "この「深淵の闇」は探索完了なので進入不可",
    ContentKR = "탐험이 완료된 그림자는 진입할 수 없습니다.",
    ContentTC = "該幽影已完成探索，無法進入",
    ErrorCodeContent = "该幽影已完成探索，无法进入",
    ErrorCodeId = 27007
  },
  [27008] = {
    ContentEN = "Area unaccessible",
    ContentES = "No se puede acceder a esta zona",
    ContentFR = "Impossible d’accéder à cette zone",
    ContentJP = "このエリアは進入不可",
    ContentKR = "해당 지역 진입 불가",
    ContentTC = "無法去往該區域",
    ErrorCodeContent = "无法去往该区域",
    ErrorCodeId = 27008
  },
  [27009] = {
    ContentEN = "Artefact does not exist",
    ContentES = "Artefacto no encontrado",
    ContentFR = "Artéfact inexistant",
    ContentJP = "レリックが存在しません",
    ContentKR = "유물이 없습니다",
    ContentTC = "遺物不存在",
    ErrorCodeContent = "遗物不存在",
    ErrorCodeId = 27009
  },
  [27010] = {
    ContentEN = "Lampwick does not exist",
    ContentES = "Mecha no encontrada",
    ContentFR = "Lucimèche inexistante",
    ContentJP = "キャンドルの芯が存在しません",
    ContentKR = "심지가 없습니다",
    ContentTC = "燭芯不存在",
    ErrorCodeContent = "烛芯不存在",
    ErrorCodeId = 27010
  },
  [27011] = {
    ContentEN = "Information error of Mystic Maze",
    ContentES = "Error de información del Laberinto místico",
    ContentFR = "Informations du Dédale mystique incorrectes",
    ContentJP = "「ラビリンス」情報エラー",
    ContentKR = "미로의 갈림길 정보",
    ContentTC = "歧路迷津信息錯誤",
    ErrorCodeContent = "迷津信息错误",
    ErrorCodeId = 27011
  },
  [27012] = {
    ContentEN = "Insufficient refreshing attempts",
    ContentES = "Intentos de actualización insuficientes",
    ContentFR = "Nombre d’actualisations insuffisant",
    ContentJP = "更新回数が足りません",
    ContentKR = "리셋 횟수 부족",
    ContentTC = "刷新次數不足",
    ErrorCodeContent = "刷新次数不足",
    ErrorCodeId = 27012
  },
  [27013] = {
    ContentEN = "Refreshing requirement not met yet",
    ContentES = "No se cumplen las condiciones para actualizar",
    ContentFR = "Conditions d’actualisation non remplies",
    ContentJP = "更新条件を満たしていません",
    ContentKR = "리셋 조건을 충족하지 않습니다.",
    ContentTC = "當前不滿足刷新條件",
    ErrorCodeContent = "当前不满足刷新条件",
    ErrorCodeId = 27013
  },
  [27014] = {
    ContentEN = "Upgrade item does not exist",
    ContentES = "Objeto de mejora no encontrado",
    ContentFR = "Objet d’amélioration inexistant",
    ContentJP = "レベルアップするアイテムが存在しません",
    ContentKR = "레벨업 아이템이 존재하지 않습니다.",
    ContentTC = "升級的道具不存在",
    ErrorCodeContent = "升级的道具不存在",
    ErrorCodeId = 27014
  },
  [27015] = {
    ContentEN = "Item max level reached",
    ContentES = "Este objeto ya alcanzó el nivel máximo",
    ContentFR = "Cet objet a atteint son niveau maximal",
    ContentJP = "このアイテムは最大レベルに到達しています",
    ContentKR = "해당 아이템은 이미 최고 레벨에 도달하였습니다.",
    ErrorCodeContent = "当前道具已提升至最高等级",
    ErrorCodeId = 27015
  },
  [27016] = {
    ContentEN = "Information of the Abyssal Merchant does not exist",
    ContentES = "Información del comerciante abisal no encontrada",
    ContentFR = "Marchand mystérieux introuvable",
    ContentJP = "謎の行商人の情報がありません",
    ContentKR = "심연 행상인 정보가 존재하지 않습니다.",
    ContentTC = "深淵行商信息不存在",
    ErrorCodeContent = "深渊行商信息不存在",
    ErrorCodeId = 27016
  },
  [27017] = {
    ContentEN = "Item from the Abyssal Merchant does not exist",
    ContentES = "Objeto del comerciante abisal no encontrado",
    ContentFR = "Objet du Marchand mystérieux inexistant",
    ContentJP = "謎の行商人のアイテムがありません",
    ContentKR = "심연 행상인 아이템이 존재하지 않습니다.",
    ContentTC = "深淵行商道具不存在",
    ErrorCodeContent = "深渊行商道具不存在",
    ErrorCodeId = 27017
  },
  [27018] = {
    ContentEN = "Insufficient attempts to purchase at the Abyssal Merchant's stall",
    ContentES = "Intentos de compra insuficientes con el comerciante abisal",
    ContentFR = "Nombre d’achats auprès du Marchand mystérieux insuffisant",
    ContentJP = "謎の行商人のところで購入回数が足りません",
    ContentKR = "심연 행상인 구매 횟수가 부족합니다.",
    ContentTC = "深淵行商處購買次數不足",
    ErrorCodeContent = "深渊行商处购买次数不足",
    ErrorCodeId = 27018
  },
  [27019] = {
    ContentEN = "Lantern can not be lit up",
    ContentES = "No se puede encender la linterna",
    ContentFR = "Impossible d’éveiller la Lanterne",
    ContentJP = "ランタンを灯すことができません",
    ContentKR = "랜턴을 점등할 수 없습니다.",
    ContentTC = "無法點亮提燈",
    ErrorCodeContent = "无法点亮提灯",
    ErrorCodeId = 27019
  },
  [27020] = {
    ContentEN = "Insufficient Glazeystal",
    ContentES = "Glasicristal insuficiente",
    ContentFR = "Lumistella insuffisante",
    ContentJP = "必要な瑠璃が足りません",
    ContentKR = "유리 부족",
    ContentTC = "所需琉璃不足",
    ErrorCodeContent = "所需琉璃不足",
    ErrorCodeId = 27020
  },
  [27021] = {
    ContentEN = "Light up the previous node(s) to proceed",
    ContentES = "Activa las zonas previas para desbloquear esta",
    ContentFR = "Vous devez d’abord activer les nœuds précédents de la Lanterne avant de pouvoir débloquer celui-ci",
    ContentJP = "前のエリアのランタンを灯さないと、このエリアのランタンを灯すことはできません",
    ContentKR = "앞 구역의 랜턴을 점등한 후, 해당 지역의 랜턴 점등이 가능합니다.",
    ContentTC = "點亮提燈前置區域猴才可點亮該區域",
    ErrorCodeContent = "点亮提灯前置区域后才可点亮该区域",
    ErrorCodeId = 27021
  },
  [27022] = {
    ContentEN = "An exploration is currently in progress. Uable to save the Light-Up plan.",
    ContentES = "Hay una exploración en curso. No se puede guardar el plan de iluminación",
    ContentFR = "Une exploration est en cours. Impossible d’enregistrer la configuration de la Lanterne",
    ContentJP = "探索が進行中です。ランタン点灯計画を保存できません",
    ContentKR = "현재 진행 중인 탐색이 있어 랜턴 점등 설계도를 저장할 수 없습니다.",
    ContentTC = "當前有正在進行中的探索，無法保存提燈點亮方案",
    ErrorCodeContent = "当前有正在进行中的探索，无法保存提灯点亮方案",
    ErrorCodeId = 27022
  },
  [27023] = {
    ContentEN = "This option does not exist",
    ContentES = "Esta opción no existe",
    ContentFR = "Option inexistante",
    ContentJP = "選択が存在しません",
    ContentKR = "선택 사항이 존재하지 않습니다.",
    ContentTC = "選項不存在",
    ErrorCodeContent = "选项不存在",
    ErrorCodeId = 27023
  },
  [27024] = {
    ContentEN = "Area information error",
    ContentES = "Error de información de zona",
    ContentFR = "Erreur dans les données de la zone",
    ContentJP = "エリア情報エラー",
    ContentKR = "지역 정보 불일치",
    ContentTC = "區域信息錯誤",
    ErrorCodeContent = "区域信息错误",
    ErrorCodeId = 27024
  },
  [27025] = {
    ContentEN = "No Occurrences in progress",
    ContentES = "No hay eventos en curso",
    ContentFR = "Aucun événement en cours",
    ContentJP = "進行中の事件がありません",
    ContentKR = "현재 진행 중인 이벤트가 없습니다.",
    ContentTC = "當前沒有進行的事件",
    ErrorCodeContent = "当前没有进行的事件",
    ErrorCodeId = 27025
  },
  [27026] = {
    ContentEN = "Difficulty does not exist",
    ContentES = "La dificultad no existe",
    ContentFR = "Difficulté inexistante",
    ContentJP = "難​易​度が存在しません",
    ContentKR = "난이도가 존재하지 않습니다.",
    ContentTC = "難度不存在",
    ErrorCodeContent = "难度不存在",
    ErrorCodeId = 27026
  },
  [27027] = {
    ContentEN = "Difficulty Prerequisite(s) not met",
    ContentFR = "Conditions de déblocage non remplies",
    ContentJP = "難易度の解放条件を満たしていません",
    ContentKR = "난이도 해제 조건 미달성",
    ContentTC = "未滿足難度解鎖條件",
    ErrorCodeContent = "未满足难度解锁条件",
    ErrorCodeId = 27027
  },
  [27028] = {
    ContentEN = "Rewards claimed",
    ContentES = "Recompensas ya reclamadas",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬の受取は完了しました",
    ContentKR = "이미 수령하였습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 27028
  },
  [27029] = {
    ContentEN = "Difficulty does not exist",
    ContentES = "Recompensa no encontrada",
    ContentFR = "Difficulté inexistante",
    ContentJP = "難​易​度が存在しません",
    ContentKR = "난이도가 존재하지 않습니다.",
    ContentTC = "難度不存在",
    ErrorCodeContent = "奖励不存在",
    ErrorCodeId = 27029
  },
  [27030] = {
    ContentEN = "Invalid reward claim count",
    ContentES = "Número de reclamaciones de recompensa inválido",
    ContentFR = "Nombre de récupérations de récompense incorrect",
    ContentJP = "報酬受取回数が無効です",
    ContentKR = "보상 획득 횟수가 유효하지 않습니다.",
    ContentTC = "獲取獎勵次數非法",
    ErrorCodeContent = "获取奖励次数非法",
    ErrorCodeId = 27030
  },
  [27031] = {
    ContentEN = "Reward claim conditions not met",
    ContentES = "No se cumplen las condiciones para reclamar la recompensa",
    ContentFR = "Conditions de récupération de la récompense non remplies",
    ContentJP = "報酬受取条件を満たしていません",
    ContentKR = "보상 수령 조건을 만족하지 않았습니다.",
    ContentTC = "未滿足獎勵領取條件",
    ErrorCodeContent = "未满足奖励领取条件",
    ErrorCodeId = 27031
  },
  [27032] = {
    ContentEN = "Story segment not found",
    ContentES = "Segmento de historia no encontrado",
    ContentFR = "Histoire introuvable",
    ContentJP = "ストーリーが見つかりません",
    ContentKR = "스토리가 존재하지 않습니다.",
    ContentTC = "劇情不存在",
    ErrorCodeContent = "剧情不存在",
    ErrorCodeId = 27032
  },
  [27033] = {
    ContentEN = "Story segment not yet completed",
    ContentES = "Segmento de historia no completado",
    ContentFR = "Histoire non terminé",
    ContentJP = "ストーリー未完了",
    ContentKR = "스토리가 완료되지 않았습니다.",
    ContentTC = "劇情未完成",
    ErrorCodeContent = "剧情未完成",
    ErrorCodeId = 27033
  },
  [27034] = {
    ContentEN = "Failed to save current Depth",
    ContentES = "Error al guardar la Profundidad actual",
    ContentFR = "Échec de l’enregistrement de la profondeur",
    ContentJP = "詳細保存に失敗しました",
    ContentKR = "깊이 저장에 실패했습니다.",
    ContentTC = "深度保存失敗",
    ErrorCodeContent = "深度保存失败",
    ErrorCodeId = 27034
  },
  [27035] = {
    ContentEN = "Invalid Depth data",
    ContentES = "Datos de Profundidad inválidos",
    ContentFR = "Données de profondeur incorrectes",
    ContentJP = "詳細情報エラー",
    ContentKR = "깊이 정보에 오류가 있습니다.",
    ContentTC = "深度信息錯誤",
    ErrorCodeContent = "深度信息错误",
    ErrorCodeId = 27035
  },
  [27036] = {
    ContentEN = "Invalid upgrade data",
    ContentES = "Datos de mejora inválidos",
    ContentFR = "Données d’amélioration incorrectes",
    ContentJP = "レベルアップ情報エラー",
    ContentKR = "레벨업 정보에 오류가 있습니다.",
    ContentTC = "升級信息錯誤",
    ErrorCodeContent = "升级信息错误",
    ErrorCodeId = 27036
  },
  [27037] = {
    ContentEN = "Cannot quit",
    ContentES = "No se puede abandonar",
    ContentFR = "Impossible d’abandonner",
    ContentJP = "リタイアできません",
    ContentKR = "포기할 수 없습니다.",
    ContentTC = "無法放棄",
    ErrorCodeContent = "无法放弃",
    ErrorCodeId = 27037
  },
  [27038] = {
    ContentEN = "Failed to claim Archive collection reward",
    ContentES = "Error al reclamar recompensa de colección del archivo",
    ContentFR = "Échec lors de la récupération de la récompense d’archives",
    ContentJP = "手記コレクション報酬の受取に失敗しました",
    ContentKR = "수첩 수집 보상 수령에 실패했습니다.",
    ContentTC = "手記收集獎勵領取失敗",
    ErrorCodeContent = "手记收集奖励领取失败",
    ErrorCodeId = 27038
  },
  [27039] = {
    ContentEN = "Reward not found",
    ContentES = "Recompensa no encontrada",
    ContentFR = "Récompense introuvable",
    ContentJP = "報酬が見つかりません",
    ContentKR = "보상이 존재하지 않습니다.",
    ContentTC = "獎勵不存在",
    ErrorCodeContent = "奖励不存在",
    ErrorCodeId = 27039
  },
  [28001] = {
    ContentEN = "Matching information error",
    ContentES = "Error en la información de emparejamiento",
    ContentFR = "Erreur dans les informations de matchmaking",
    ContentJP = "マッチング情報エラー",
    ContentKR = "매칭 정보가 존재하지 않습니다.",
    ContentTC = "匹配信息錯誤",
    ErrorCodeContent = "匹配信息错误",
    ErrorCodeId = 28001
  },
  [28002] = {
    ContentEN = "Auto-Equip failed due to poor network conditions.",
    ContentFR = "Connexion instable. Auto-équipement interrompu.",
    ContentJP = "ネットワーク接続状況が不安定です。自動装着を停止しました",
    ContentKR = "네트워크 연결 상태가 원활하지 않아, 자동 장착에 실패했습니다.",
    ContentTC = "網絡狀況不佳，自動裝配停止",
    ErrorCodeContent = "网络状况不佳，自动装配中止",
    ErrorCodeId = 28002
  },
  [28003] = {
    ContentEN = "Matchmaking server is offline",
    ContentES = "El servidor de emparejamiento está desconectado",
    ContentFR = "Serveur coop hors ligne",
    ContentJP = "マッチングサーバーがオフラインになっています",
    ContentKR = "매칭 서버가 닫혔습니다.",
    ContentTC = "匹配伺服器關閉",
    ErrorCodeContent = "匹配服务器关闭",
    ErrorCodeId = 28003
  },
  [28004] = {
    ContentEN = "Matchmaking server is busy",
    ContentES = "Servidor de emparejamiento ocupado",
    ContentFR = "Serveur de matchmaking surchargé",
    ContentJP = "マッチサーバーが混雑しています",
    ContentKR = "매칭 서버가 혼잡합니다.",
    ContentTC = "匹配伺服器繁忙",
    ErrorCodeContent = "匹配服务器繁忙",
    ErrorCodeId = 28004
  },
  [29001] = {
    ContentEN = "UID not found",
    ContentES = "UID no encontrado",
    ContentFR = "UID introuvable",
    ContentJP = "このUIDが見つかりません",
    ContentKR = "해당 UID가 존재하지 않습니다.",
    ContentTC = "該UID不存在",
    ErrorCodeContent = "该UID不存在",
    ErrorCodeId = 29001
  },
  [29002] = {
    ContentEN = "This player is already on your friends list",
    ContentES = "Este jugador ya es tu amigo",
    ContentFR = "Ce joueur est déjà dans votre liste d’amis",
    ContentJP = "このプレイヤーはフレンドリストに登録されています",
    ContentKR = "해당 유저는 이미 친구입니다.",
    ContentTC = "該玩家已是好友",
    ErrorCodeContent = "该玩家已是好友",
    ErrorCodeId = 29002
  },
  [29003] = {
    ContentEN = "Already sent a friend request to this player",
    ContentES = "Ya enviaste una solicitud de amistad a este jugador",
    ContentFR = "Demande d’ami déjà envoyée à ce joueur",
    ContentJP = "このプレイヤーにフレンド申請を送信済です",
    ContentKR = "이미 해당 유저에게 친구 신청을 보냈습니다.",
    ContentTC = "已向該玩家發送過好友申請",
    ErrorCodeContent = "已向该玩家发送过好友申请",
    ErrorCodeId = 29003
  },
  [29004] = {
    ContentEN = "Friend request attempts used up",
    ContentES = "Se alcanzó el límite de solicitudes de amistad",
    ContentFR = "Limite de demandes d’amis atteinte",
    ContentJP = "フレンド申請の送信回数が上限に達しました",
    ContentKR = "친구 신청 횟수가 상한에 도달했습니다.",
    ContentTC = "好友申請發送次數已達上限",
    ErrorCodeContent = "好友申请发送次数已达上限",
    ErrorCodeId = 29004
  },
  [29005] = {
    ContentEN = "You've already blocked this player",
    ContentES = "Este jugador ya está en tu lista negra",
    ContentFR = "Ce joueur est déjà bloqué",
    ContentJP = "このプレイヤーはブロックリストに登録されています",
    ContentKR = "해당 유저는 이미 블랙리스트에 추가되었습니다.",
    ContentTC = "該玩家已被加入黑名單",
    ErrorCodeContent = "该玩家已被加入黑名单",
    ErrorCodeId = 29005
  },
  [29006] = {
    ContentEN = "Friend request not found",
    ContentES = "Solicitud de amistad no encontrada",
    ContentFR = "Demande d’ami introuvable",
    ContentJP = "フレンド申請が存在しません",
    ContentKR = "친구 신청이 존재하지 않습니다.",
    ContentTC = "好友申請不存在",
    ErrorCodeContent = "好友申请不存在",
    ErrorCodeId = 29006
  },
  [29007] = {
    ContentEN = "Friends list full",
    ContentES = "Lista de amigos llena",
    ContentFR = "Liste d’amis pleine",
    ContentJP = "フレンドの数が上限に達しています",
    ContentKR = "친구 수가 상한에 도달했습니다.",
    ContentTC = "好友數量已達上限",
    ErrorCodeContent = "好友数量已达上限",
    ErrorCodeId = 29007
  },
  [29008] = {
    ContentEN = "Friend request has expired",
    ContentES = "La solicitud de amistad ha expirado",
    ContentFR = "Demande d’ami expirée",
    ContentJP = "フレンド申請がタイムアウトしました",
    ContentKR = "친구 신청 시간이 초과되었습니다.",
    ContentTC = "好友申請超時",
    ErrorCodeContent = "好友申请超时",
    ErrorCodeId = 29008
  },
  [29009] = {
    ContentEN = "Blacklist full",
    ContentES = "Lista negra llena",
    ContentFR = "Liste de joueurs bloqués pleine",
    ContentJP = "ブロックリストが上限に達してます",
    ContentKR = "블랙리스트 수가 상한에 도달했습니다.",
    ContentTC = "黑名單數量已達上限",
    ErrorCodeContent = "黑名单数量已达上限",
    ErrorCodeId = 29009
  },
  [29010] = {
    ContentEN = "Favourite friends list full",
    ContentES = "Lista de amigos favoritos llena",
    ContentFR = "Limite de favoris atteinte",
    ContentJP = "お気に入りフレンドの数が上限に達しています",
    ContentKR = "즐겨찾기 친구 수가 상한에 도달했습니다.",
    ContentTC = "星標好友數量已達上限",
    ErrorCodeContent = "星标好友数量已达上限",
    ErrorCodeId = 29010
  },
  [29011] = {
    ContentEN = "Request too frequent. Please try again later.",
    ContentES = "Demasiadas solicitudes. Inténtalo más tarde",
    ContentFR = "Action trop fréquente. Veuillez réessayer ultérieurement",
    ContentJP = "更新頻度が高すぎます。しばらくしてから再度お試しください",
    ContentKR = "너무 자주 새로고침 했습니다. 잠시 후 다시 시도해 주세요",
    ContentTC = "刷新過快，請稍候重試",
    ErrorCodeContent = "刷新过快，请稍后重试",
    ErrorCodeId = 29011
  },
  [29012] = {
    ContentEN = "This player's friends list is full",
    ContentES = "La lista de amigos del jugador está llena",
    ContentFR = "La liste d’amis de ce joueur est pleine",
    ContentJP = "相手のフレンド数が上限に達しています",
    ContentKR = "상대방의 친구 목록이 가득 찼습니다.",
    ContentTC = "對方好友已滿",
    ErrorCodeContent = "对方好友已满",
    ErrorCodeId = 29012
  },
  [29013] = {
    ContentEN = "You've been blocked by this player",
    ContentES = "Has sido bloqueado por este jugador",
    ContentFR = "Vous avez été bloqué par ce joueur",
    ContentJP = "相手のブロックリストに登録されました",
    ContentKR = "상대방이 당신을 블랙리스트에 추가했습니다.",
    ContentTC = "您被對方加入了黑名單",
    ErrorCodeContent = "您被对方加入了黑名单",
    ErrorCodeId = 29013
  },
  [29014] = {
    ContentEN = "Friend request pending",
    ContentES = "Esperando la aprobación del jugador",
    ContentFR = "En attente de la réponse du joueur",
    ContentJP = "相手の承認待ちです",
    ContentKR = "상대방의 수락을 기다리는 중입니다.",
    ContentTC = "正在等待對方同意",
    ErrorCodeContent = "正在等待对方同意",
    ErrorCodeId = 29014
  },
  [29015] = {
    ContentEN = "The message contains sensitive words",
    ContentES = "El mensaje contiene palabras restringidas",
    ContentFR = "Le message contient des termes interdits",
    ContentJP = "不適切な表現が入力されています",
    ContentKR = "입력한 내용에 부적절한 단어가 포함되어 있습니다.",
    ContentTC = "輸入的內容包含敏感詞",
    ErrorCodeContent = "输入的内容包含敏感词",
    ErrorCodeId = 29015
  },
  [29016] = {
    ContentEN = "Cannot add yourself as a friend",
    ContentES = "No se puede agregar a uno mismo como amigo",
    ContentFR = "Impossible de s’ajouter soi-même en ami",
    ContentJP = " 自分をフレンド追加できません",
    ContentKR = "스스로를 친구로 추가할 수 없습니다.",
    ContentTC = "不能添加自己為好友",
    ErrorCodeContent = "不能添加自己为好友",
    ErrorCodeId = 29016
  },
  [29017] = {
    ContentEN = "Player already on blacklist",
    ContentES = "El jugador ya está en la lista negra",
    ContentFR = "Le joueur est déjà dans la liste des joueurs bloqués",
    ContentJP = "既にブラックリストに入っています",
    ContentKR = "이미 블랙리스트에 추가되었습니다.",
    ContentTC = "已經在黑名單中",
    ErrorCodeContent = "已经在黑名单中",
    ErrorCodeId = 29017
  },
  [29018] = {
    ContentEN = "This player has reached the daily friend request limit",
    ContentES = "Este jugador alcanzó el límite diario de solicitudes de amistad",
    ContentFR = "Ce joueur a atteint la limite quotidienne de demandes d’amis",
    ContentJP = " 相手の本日の受信申請数が上限に達しました",
    ContentKR = "상대방의 오늘 친구 신청 수락 횟수가 상한에 도달했습니다.",
    ContentTC = "對方今日接收好友申請次數已達上限",
    ErrorCodeContent = "对方今日接收好友申请次数已达上限",
    ErrorCodeId = 29018
  },
  [30001] = {
    ContentEN = "Invalid channel",
    ContentES = "Canal no válido",
    ContentFR = "Canal invalide",
    ContentJP = "無効なチャンネルです",
    ContentKR = "유효하지 않은 채널입니다.",
    ContentTC = "非法的頻道",
    ErrorCodeContent = "非法的频道",
    ErrorCodeId = 30001
  },
  [30002] = {
    ContentEN = "Message cannot be empty",
    ContentES = "El mensaje no puede estar vacío",
    ContentFR = "Le message ne peut pas être vide",
    ContentJP = "送信内容が入力されていません",
    ContentKR = "메시지 내용은 비워둘 수 없습니다.",
    ContentTC = "發送的內容不可為空",
    ErrorCodeContent = "发送的内容不可为空",
    ErrorCodeId = 30002
  },
  [30003] = {
    ContentEN = "Message too long",
    ContentES = "El mensaje es demasiado largo",
    ContentFR = "Message trop long",
    ContentJP = "送信内容が長すぎます",
    ContentKR = "메시지 내용이 너무 깁니다.",
    ContentTC = "發送的內容太長",
    ErrorCodeContent = "发送的内容太长",
    ErrorCodeId = 30003
  },
  [30004] = {
    ContentEN = "Cannot send private messages to players on your blacklist",
    ContentES = "No puedes enviar mensajes privados a jugadores en tu lista negra",
    ContentFR = "Impossible d’envoyer un message privé à un joueur bloqué",
    ContentJP = "ブロックリストに登録されているプレイヤーにはメッセージを送信できません",
    ContentKR = "블랙리스트에 있는 유저와는 개인 대화를 할 수 없습니다.",
    ContentTC = "黑名單中的玩家不可私聊",
    ErrorCodeContent = "黑名单中的玩家不可私聊",
    ErrorCodeId = 30004
  },
  [30005] = {
    ContentEN = "You are currently muted and cannot send messages",
    ContentES = "Has sido silenciado y no puedes enviar mensajes",
    ContentFR = "Vous êtes actuellement mis en sourdine",
    ContentJP = "あなたはチャットを制限されています",
    ContentKR = "채팅이 금지되었습니다.",
    ContentTC = "您已被禁言",
    ErrorCodeContent = "您已被禁言",
    ErrorCodeId = 30005
  },
  [30006] = {
    ContentEN = "This player is offline. Please add them as a friend first.",
    ContentES = "El jugador está desconectado. Agrégalo como amigo primero",
    ContentFR = "Ce joueur est hors ligne. Veuillez l’ajouter en ami d’abord",
    ContentJP = "相手はオフラインです。まずはフレンド申請を送りましょう",
    ContentKR = "상대방이 오프라인 상태입니다. 먼저 친구 신청을 해주세요.",
    ContentTC = "對方已下線，請先申請為好友",
    ErrorCodeContent = "对方已下线，请先申请为好友",
    ErrorCodeId = 30006
  },
  [30007] = {
    ContentEN = "Read",
    ContentES = "Leído",
    ContentFR = "Message lu",
    ContentJP = "既読",
    ContentKR = "메시지를 읽었습니다.",
    ContentTC = "留言已讀",
    ErrorCodeContent = "留言已读",
    ErrorCodeId = 30007
  },
  [30008] = {
    ContentEN = "You're sending messages too frequently",
    ContentES = "Estás enviando mensajes demasiado rápido",
    ContentFR = "Envoi de messages trop fréquent",
    ContentJP = "送信頻度が高すぎます",
    ContentKR = "메시지를 너무 자주 보냈습니다.",
    ContentTC = "發送太頻繁",
    ErrorCodeContent = "发送太频繁",
    ErrorCodeId = 30008
  },
  [30009] = {
    ContentEN = "Channel not found",
    ContentES = "Canal no encontrado",
    ContentFR = "Canal introuvable",
    ContentJP = "チャンネルが存在しません",
    ContentKR = "채널이 존재하지 않습니다.",
    ContentTC = "頻道不存在",
    ErrorCodeContent = "频道不存在",
    ErrorCodeId = 30009
  },
  [30010] = {
    ContentEN = "Friend not found",
    ContentES = "Amigo no encontrado",
    ContentFR = "Ami introuvable",
    ContentJP = "フレンドが存在しません",
    ContentKR = "친구가 존재하지 않습니다.",
    ContentTC = "好友不存在",
    ErrorCodeContent = "好友不存在",
    ErrorCodeId = 30010
  },
  [30011] = {
    ContentEN = "Incorrect channel type",
    ContentES = "Tipo de canal incorrecto",
    ContentFR = "Type de canal invalide",
    ContentJP = "チャンネルのタイプが正しくありません",
    ContentKR = "채널 유형이 잘못되었습니다.",
    ContentTC = "頻道類型錯誤",
    ErrorCodeContent = "频道类型错误",
    ErrorCodeId = 30011
  },
  [30012] = {
    ContentEN = "You are not currently on this chat channel",
    ContentES = "No estás en este canal de chat",
    ContentFR = "Vous n’avez pas rejoint ce canal de discussion",
    ContentJP = "チャットチャンネルに参加していません",
    ContentKR = "채팅 채널에 가입하지 않았습니다.",
    ContentTC = "未加入聊天頻道",
    ErrorCodeContent = "未加入聊天频道",
    ErrorCodeId = 30012
  },
  [30013] = {
    ContentEN = "The message contains sensitive words",
    ContentES = "El mensaje contiene palabras restringidas",
    ContentFR = "Le message contient des termes interdits",
    ContentJP = "入力された内容に不適切な表現が含まれています",
    ContentKR = "입력한 내용에 부적절한 단어가 포함되어 있습니다.",
    ContentTC = "輸入的內容包含敏感詞",
    ErrorCodeContent = "输入的内容包含敏感词",
    ErrorCodeId = 30013
  },
  [30014] = {
    ContentEN = "Sensitive words detection failed. Please try again later.",
    ContentES = "Error al detectar palabras restringidas. Inténtalo más tarde",
    ContentFR = "Erreur lors de la détection de termes interdits. Veuillez réessayer plus tard",
    ContentJP = "入力された内容の不適切な表現チェック中にエラーが発生しました。しばらくしてから再度お試しください",
    ContentKR = "입력한 내용의 부적절한 단어 검사 중 오류가 발생했습니다. 잠시 후 다시 시도해 주세요.",
    ContentTC = "輸入的內容敏感詞檢測錯誤，請稍候重試",
    ErrorCodeContent = "输入的内容敏感词检测错误，请稍后重试",
    ErrorCodeId = 30014
  },
  [30015] = {
    ContentEN = "Invalid channel status",
    ContentES = "Estado de canal inválido",
    ContentFR = "État du canal invalide",
    ContentJP = "チャンネル状態が正しくありません",
    ContentKR = "채널 상태에 오류가 발생했습니다.",
    ContentTC = "頻道狀態錯誤",
    ErrorCodeContent = "频道状态错误",
    ErrorCodeId = 30015
  },
  [30016] = {
    ContentEN = "Channel is full",
    ContentES = "El canal está lleno",
    ContentFR = "Canal complet",
    ContentJP = "チャンネルが満員です",
    ContentKR = "채널이 가득 찼습니다.",
    ContentTC = "頻道已滿",
    ErrorCodeContent = "频道已满",
    ErrorCodeId = 30016
  },
  [30017] = {
    ContentEN = "Switching channels too frequently",
    ContentES = "Cambias de canal con demasiada frecuencia",
    ContentFR = "Changement de canal trop fréquent",
    ContentJP = "チャンネルの切り替えが頻繁すぎます",
    ContentKR = "채널 변경이 너무 빈번합니다.",
    ContentTC = "頻道切換頻繁",
    ErrorCodeContent = "频道切换频繁",
    ErrorCodeId = 30017
  },
  [31001] = {
    ContentEN = "Failed to generate reward",
    ContentES = "Error al generar la recompensa",
    ContentFR = "Échec de la génération de la récompense",
    ContentJP = "報酬生成エラー",
    ContentKR = "보상 생성에 실패했습니다.",
    ContentTC = "獎勵生成失敗",
    ErrorCodeContent = "奖励生成失败",
    ErrorCodeId = 31001
  },
  [32001] = {
    ContentEN = "The selected Geniemon does not exist",
    ContentES = "El Geniemon seleccionado no existe",
    ContentFR = "Géniemon sélectionné introuvable",
    ContentJP = "選択されたジェネモンが存在しません",
    ContentKR = "소모할 마령이 존재하지 않습니다.",
    ContentTC = "消耗的寵物不存在",
    ErrorCodeContent = "消耗的魔灵不存在",
    ErrorCodeId = 32001
  },
  [32002] = {
    ContentEN = "Geniemon not found",
    ContentES = "Geniemon no encontrado",
    ContentFR = "Géniemon introuvable",
    ContentJP = "ジェネモンが存在しません",
    ContentKR = "마령이 존재하지 않습니다.",
    ContentTC = "寵物不存在",
    ErrorCodeContent = "魔灵不存在",
    ErrorCodeId = 32002
  },
  [32003] = {
    ContentEN = "The selected Geniemon not found in the table",
    ContentES = "El Geniemon no existe en la tabla",
    ContentFR = "Géniemon sélectionné introuvable dans la table",
    ContentJP = "選択されたジェネモンがテーブルに存在しません",
    ContentKR = "소모할 마령이 테이블에 존재하지 않습니다.",
    ContentTC = "消耗的寵物不存在於表中",
    ErrorCodeContent = "消耗的魔灵不存在于表中",
    ErrorCodeId = 32003
  },
  [32004] = {
    ContentEN = "This Geniemon has reached max level",
    ContentES = "El Geniemon ya alcanzó el nivel máximo",
    ContentFR = "Ce Géniemon a atteint son niveau maximal",
    ContentJP = "このジェネモンはレベルMAXになっています",
    ContentKR = "마령의 레벨이 최대치에 도달했습니다.",
    ContentTC = "寵物等級已滿",
    ErrorCodeContent = "魔灵等级已满",
    ErrorCodeId = 32004
  },
  [32005] = {
    ContentEN = "Geniemon level too low",
    ContentES = "Nivel de Geniemon insuficiente",
    ContentFR = "Niveau du Géniemon insuffisant",
    ContentJP = "ジェネモンレベルが低すぎます",
    ContentKR = "마령의 레벨이 부족합니다.",
    ContentTC = "寵物等級不足",
    ErrorCodeContent = "魔灵等级不足",
    ErrorCodeId = 32005
  },
  [32006] = {
    ContentEN = "Geniemon ID mismatch",
    ContentES = "ID de Geniemon no coincide",
    ContentFR = "ID du Géniemon incompatible",
    ContentJP = "ジェネモンIDが一致していません",
    ContentKR = "마령 ID가 일치하지 않습니다.",
    ContentTC = "寵物ID不一致",
    ErrorCodeContent = "魔灵ID不一致",
    ErrorCodeId = 32006
  },
  [32007] = {
    ContentEN = "Ascend this Geniemon first to proceed",
    ContentES = "Debes ascender el Geniemon primero",
    ContentFR = "Ascension du Géniemon requise",
    ContentJP = "ジェネモンの限界突破が必要です",
    ContentKR = "마령 돌파가 필요합니다.",
    ContentTC = "寵物需要突破",
    ErrorCodeContent = "魔灵需要突破",
    ErrorCodeId = 32007
  },
  [32008] = {
    ContentEN = "Geniemon already summoned",
    ContentES = "El Geniemon ya está equipado",
    ContentFR = "Géniemon déjà invoqué",
    ContentJP = "ジェネモンを召喚しました",
    ContentKR = "마령이 이미 장착되어 있습니다.",
    ContentTC = "寵物已裝備",
    ErrorCodeContent = "魔灵已装备",
    ErrorCodeId = 32008
  },
  [32009] = {
    ContentEN = "Geniemon capture successful",
    ContentES = "Captura de Geniemon exitosa",
    ContentFR = "Géniemon capturé !",
    ContentJP = "ジェネモン捕獲に成功しました",
    ContentKR = "마령 포획에 성공했습니다.",
    ContentTC = "魔靈捕獲成功",
    ErrorCodeContent = "投喂成功",
    ErrorCodeId = 32009
  },
  [32010] = {
    ContentEN = "Geniemon capture failed",
    ContentES = "Falló la captura del Geniemon",
    ContentFR = "Échec de la capture du Géniemon",
    ContentJP = "ジェネモン捕獲に失敗しました",
    ContentKR = "마령 포획에 실패했습니다.",
    ContentTC = "魔靈捕獲失敗",
    ErrorCodeContent = "投喂失败",
    ErrorCodeId = 32010
  },
  [32011] = {
    ContentEN = "Selected Geniemon is locked",
    ContentES = "El Geniemon seleccionado está bloqueado",
    ContentFR = "Le Géniemon sélectionné est verrouillé",
    ContentJP = "ロック中のジェネモンは使用できません",
    ContentKR = "소모하려는 마령이 잠겨 있습니다.",
    ContentTC = "消耗的魔靈已鎖定",
    ErrorCodeContent = "消耗的魔灵已锁定",
    ErrorCodeId = 32011
  },
  [32012] = {
    ContentEN = "Selected Geniemon not found in consumption list",
    ContentES = "El Geniemon seleccionado no está en la lista de consumo",
    ContentFR = "Le Géniemon sélectionné ne figure pas dans la liste de consommation",
    ContentJP = "消費リストにないジェネモンは使用できません",
    ContentKR = "소모하려는 마령이 소모 목록에 없습니다.",
    ContentTC = "消耗的魔靈不在消耗列表中",
    ErrorCodeContent = "消耗的魔灵不在消耗列表中",
    ErrorCodeId = 32012
  },
  [32013] = {
    ContentEN = "Insufficient resources for Ascension",
    ContentES = "Recursos insuficientes para Ascensión",
    ContentFR = "Ressources pour l’ascension insuffisantes",
    ContentJP = "限界突破の資源が不足しています",
    ContentKR = "돌파 재료가 부족합니다.",
    ContentTC = "突破資源不足",
    ErrorCodeContent = "突破资源不足",
    ErrorCodeId = 32013
  },
  [32016] = {
    ContentEN = "Invalid Potential upgrade",
    ContentES = "Mejora de Potencial inválida",
    ContentFR = "Amélioration de Trait invalide",
    ContentJP = "ポテンシャルのレベルアップに失敗しました",
    ContentKR = "잠재력 레벨업이 유효하지 않습니다.",
    ContentTC = "潛質升級無效",
    ErrorCodeContent = "潜质升级无效",
    ErrorCodeId = 32016
  },
  [32017] = {
    ContentEN = "Insufficient materials for Potential upgrade",
    ContentES = "Materiales insuficientes para mejorar el Potencial",
    ContentFR = "Matériaux insuffisants pour améliorer le Trait",
    ContentJP = "ポテンシャルのレベルアップ素材の数が不足しています",
    ContentKR = "잠재력 레벨업 소모 재료 수량이 부족합니다.",
    ContentTC = "潛質升級耗材數量不足",
    ErrorCodeContent = "潜质升级耗材数量不足",
    ErrorCodeId = 32017
  },
  [32018] = {
    ContentEN = "Potential level already at maximum",
    ContentES = "El nivel de Potencial ya está al máximo",
    ContentFR = "Le Trait a déjà atteint son niveau maximal",
    ContentJP = "ポテンシャルレベルはMAXです",
    ContentKR = "잠재력 레벨이 최대입니다.",
    ContentTC = "潛質等級已滿",
    ErrorCodeContent = "潜质等级已满",
    ErrorCodeId = 32018
  },
  [32019] = {
    ContentEN = "Invalid Potential replacement",
    ContentES = "Reemplazo de Potencial inválido",
    ContentFR = "Remplacement de Trait invalide",
    ContentJP = "ポテンシャルの変更に失敗しました",
    ContentKR = "잠재력 교체가 유효하지 않습니다.",
    ContentTC = "潛質替換無效",
    ErrorCodeContent = "潜质替换无效",
    ErrorCodeId = 32019
  },
  [32020] = {
    ContentEN = "Insufficient resources for Potential replacement",
    ContentES = "Recursos insuficientes para reemplazar el Potencial",
    ContentFR = "Ressources insuffisantes pour remplacer le Trait",
    ContentJP = "ポテンシャルの変更に必要な素材が不足しています",
    ContentKR = "잠재력 교체 재료가 부족합니다.",
    ContentTC = "潛質替換資源不足",
    ErrorCodeContent = "潜质替换资源不足",
    ErrorCodeId = 32020
  },
  [32021] = {
    ContentEN = "Geniemon has reached maximum Ascension level",
    ContentES = "El Geniemon ya alcanzó la Ascensión máxima",
    ContentFR = "Ce Géniemon a atteint sa phase d’ascension maximale",
    ContentJP = "ジェネモンはすでにレベルMAXです",
    ContentKR = "마령이 이미 최대 레벨을 돌파했습니다.",
    ContentTC = "魔靈已突破至滿級",
    ErrorCodeContent = "魔灵已突破至满级",
    ErrorCodeId = 32021
  },
  [32022] = {
    ContentEN = "Geniemon name contains invalid characters",
    ContentES = "El nombre del Geniemon contiene caracteres inválidos",
    ContentFR = "Le nom du Géniemon contient des caractères invalides",
    ContentJP = "この名前は使用できません",
    ContentKR = "마령 닉네임에 금칙어가 포함되어 있습니다.",
    ContentTC = "魔靈昵稱違法",
    ErrorCodeContent = "魔灵昵称违法",
    ErrorCodeId = 32022
  },
  [32023] = {
    ContentEN = "Geniemon name is too long",
    ContentES = "El nombre del Geniemon es demasiado largo",
    ContentFR = "Nom de Géniemon trop long",
    ContentJP = "この名前は長すぎます",
    ContentKR = "마령 닉네임이 너무 깁니다.",
    ContentTC = "魔靈昵稱過長",
    ErrorCodeContent = "魔灵昵称过长",
    ErrorCodeId = 32023
  },
  [32024] = {
    ContentEN = "Insufficient Geniemon EXP materials",
    ContentES = "Materiales de EXP de Geniemon insuficientes",
    ContentFR = "Matériaux d’EXP de Géniemon insuffisants",
    ContentJP = "ジェネモンのExp素材が不足しています",
    ContentKR = "마령 경험치 재료가 부족합니다.",
    ContentTC = "魔靈經驗資源不足",
    ErrorCodeContent = "魔灵经验资源不足",
    ErrorCodeId = 32024
  },
  [32025] = {
    ContentEN = "Inactive Geniemon cannot be deployed",
    ContentES = "Un Geniemon inactivo no puede desplegarse",
    ContentFR = "Un Géniemon inactif ne peut pas être déployé",
    ContentJP = "非活性化ジェネモンは出陣できません",
    ContentKR = "비활성 마령은 출전할 수 없습니다.",
    ContentTC = "失活魔靈無法出戰",
    ErrorCodeContent = "失活魔灵无法出战",
    ErrorCodeId = 32025
  },
  [32026] = {
    ContentEN = "Potential not found",
    ContentES = "Potencial no encontrado",
    ContentFR = "Trait introuvable",
    ContentJP = "ポテンシャルが見つかりません",
    ContentKR = "잠재력이 존재하지 않습니다.",
    ContentTC = "潛質不存在",
    ErrorCodeContent = "潜质不存在",
    ErrorCodeId = 32026
  },
  [32027] = {
    ContentEN = "Potential already exists",
    ContentES = "El Potencial ya existe",
    ContentFR = "Trait déjà existant",
    ContentJP = "ポテンシャルはすでに存在します",
    ContentKR = "이미 존재하는 잠재력입니다.",
    ContentTC = "潛質已存在",
    ErrorCodeContent = "潜质已存在",
    ErrorCodeId = 32027
  },
  [32028] = {
    ContentEN = "Invalid EXP material",
    ContentES = "Material de EXP inválido",
    ContentFR = "Matériau d’EXP invalide",
    ContentJP = "Exp素材エラー",
    ContentKR = "경험치 재료에 오류가 있습니다.",
    ContentTC = "經驗材料錯誤",
    ErrorCodeContent = "经验材料错误",
    ErrorCodeId = 32028
  },
  [32029] = {
    ErrorCodeContent = "个人主页展示中的魔灵无法放生",
    ErrorCodeId = 32029
  },
  [33001] = {
    ContentEN = "Quick message index error",
    ContentES = "Error en el índice de mensaje rápido",
    ContentFR = "Index de message rapide invalide",
    ContentJP = "定型文のインデックスが正しくありません",
    ContentKR = "빠른 메시지 인덱스 오류입니다.",
    ContentTC = "快捷消息索引錯誤",
    ErrorCodeContent = "快捷消息索引错误",
    ErrorCodeId = 33001
  },
  [33002] = {
    ContentEN = "Quick message exceeds the maximum length",
    ContentES = "El mensaje rápido supera la longitud máxima",
    ContentFR = "Message rapide trop long",
    ContentJP = "定型文が最大文字数を超過しています",
    ContentKR = "빠른 메시지가 최대 길이를 초과했습니다.",
    ContentTC = "快捷消息最大長度",
    ErrorCodeContent = "快捷消息最大长度",
    ErrorCodeId = 33002
  },
  [34001] = {
    ContentEN = "Invalid sticker ID",
    ContentES = "ID de sticker no válido",
    ContentFR = "ID d’émote invalide",
    ContentJP = "スタンプIDが正しくありません",
    ContentKR = "이모티콘 ID 오류",
    ContentTC = "表情包ID錯誤",
    ErrorCodeContent = "表情包ID错误",
    ErrorCodeId = 34001
  },
  [34002] = {
    ContentEN = "Sticker ID already exists",
    ContentES = "El ID de sticker ya existe",
    ContentFR = "ID d’émote déjà existant",
    ContentJP = "スタンプIDがすでに存在しています",
    ContentKR = "이모티콘 ID가 이미 존재합니다.",
    ContentTC = "表情包ID已存在",
    ErrorCodeContent = "表情包ID已存在",
    ErrorCodeId = 34002
  },
  [34003] = {
    ContentEN = "Sticker ID not found",
    ContentES = "ID de sticker no encontrado",
    ContentFR = "ID d’émote introuvable",
    ContentJP = "スタンプIDが存在しません",
    ContentKR = "이모티콘 ID가 존재하지 않습니다.",
    ContentTC = "表情包ID不存在",
    ErrorCodeContent = "表情包ID不存在",
    ErrorCodeId = 34003
  },
  [35001] = {
    ContentEN = "Dynamic Encounter not found",
    ContentES = "Evento dinámico no encontrado",
    ContentFR = "État de l’événement dynamique introuvable",
    ContentJP = "ダイナミックイベントのステータスが存在しません",
    ContentKR = "동적 이벤트 상태가 존재하지 않습니다.",
    ContentTC = "動態事件狀態不存在",
    ErrorCodeContent = "动态事件状态不存在",
    ErrorCodeId = 35001
  },
  [35002] = {
    ContentEN = "Dynamic Encounter not active",
    ContentES = "Evento dinámico no activo",
    ContentFR = "Événement dynamique inactif",
    ContentJP = "ダイナミックイベントのステータスが解放されていません",
    ContentKR = "동적 이벤트 상태가 활성화되지 않았습니다.",
    ContentTC = "動態事件狀態未啟動",
    ErrorCodeContent = "动态事件状态未激活",
    ErrorCodeId = 35002
  },
  [35003] = {
    ContentEN = "Dynamic Encounter is on cooldown",
    ContentES = "Evento dinámico en enfriamiento",
    ContentFR = "Événement dynamique en cours de recharge",
    ContentJP = "ダイナミックイベントはクールダウン中です",
    ContentKR = "동적 이벤트가 재사용 대기 상태(CD)입니다.",
    ContentTC = "動態事件處於CD",
    ErrorCodeContent = "动态事件处于CD",
    ErrorCodeId = 35003
  },
  [35004] = {
    ContentEN = "Player is on global cooldown",
    ContentES = "El jugador está en enfriamiento global",
    ContentFR = "Joueur en temps de recharge global",
    ContentJP = "プレイヤーはクールダウン中です",
    ContentKR = "유저가 재사용 대기 상태(GCD)에 있습니다.",
    ContentTC = "玩家處於GCD",
    ErrorCodeContent = "玩家处于GCD",
    ErrorCodeId = 35004
  },
  [35005] = {
    ContentEN = "Daily Dynamic Encounter attempts used up",
    ContentES = "Se alcanzó el límite diario de eventos dinámicos",
    ContentFR = "Limite quotidienne de quêtes dynamiques atteinte",
    ContentJP = "本日のダイナミックイベント回数を使い切りました",
    ContentKR = "오늘의 동적 이벤트 사용 가능 횟수가 모두 소진되었습니다.",
    ContentTC = "當日限次動態事件已達上限",
    ErrorCodeContent = "当日限次动态事件已达上限",
    ErrorCodeId = 35005
  },
  [35006] = {
    ContentEN = "Maximum completions for this Dynamic Encounter reached",
    ContentES = "Se alcanzó el límite de completaciones de este evento",
    ContentFR = "Limite de participations atteinte pour cet événement dynamique",
    ContentJP = "このダイナミックイベントの最大完了数に達しました",
    ContentKR = "현재 동적 이벤트 완료 횟수가 상한에 도달했습니다.",
    ContentTC = "當前動態事件完成次數已達上限",
    ErrorCodeContent = "当前动态事件完成次数已达上限",
    ErrorCodeId = 35006
  },
  [35007] = {
    ContentEN = "Dynamic Encounter check failed",
    ContentES = "Falló la verificación del evento dinámico",
    ContentFR = "Échec du test de l’événement dynamique",
    ContentJP = "ダイナミックイベント確率チェックエラー",
    ContentKR = "동적 이벤트 확률 판정에 실패했습니다.",
    ContentTC = "動態事件機率判定失敗",
    ErrorCodeContent = "动态事件概率判定失败",
    ErrorCodeId = 35007
  },
  [35008] = {
    ContentEN = "Incorrect parameters for Dynamic Encounter trigger type",
    ContentES = "Parámetros incorrectos para el tipo de activación del evento dinámico",
    ContentFR = "Paramètres invalides pour le type de déclenchement de l’événement dynamique",
    ContentJP = "ダイナミックイベント発動タイプのパラメータが正しくありません",
    ContentKR = "동적 이벤트 트리거 유형의 파라미터가 올바르지 않습니다.",
    ContentTC = "動態事件觸發類型的參數不正確",
    ErrorCodeContent = "动态事件触发类型的参数不正确",
    ErrorCodeId = 35008
  },
  [35009] = {
    ContentEN = "Dynamic Encounter in progress",
    ContentES = "Evento dinámico en curso",
    ContentFR = "Événement dynamique en cours",
    ContentJP = "ダイナミックイベントが進行中です",
    ContentKR = "동적 이벤트가 진행 중입니다.",
    ContentTC = "動態事件狀態進行中",
    ErrorCodeContent = "动态事件状态进行中",
    ErrorCodeId = 35009
  },
  [35010] = {
    ContentEN = "Dynamic Encounter prerequisite not met",
    ContentES = "No se cumplen los requisitos del evento dinámico",
    ContentFR = "Condition de déclenchement non remplie pour l’événement dynamique",
    ContentJP = "ダイナミックイベントの発動条件が満たされていません",
    ContentKR = "동적 이벤트 트리거 조건이 충족되지 않았습니다.",
    ContentTC = "動態事件觸發條件不滿足",
    ErrorCodeContent = "动态事件触发条件不满足",
    ErrorCodeId = 35010
  },
  [35011] = {
    ContentEN = "Failed to set Dynamic Encounter status",
    ContentES = "Error al establecer el estado del evento dinámico",
    ContentFR = "Impossible de modifier l’état de l’événement dynamique",
    ContentJP = "ダイナミックイベント状態の設定エラー",
    ContentKR = "동적 이벤트 상태 설정에 실패했습니다.",
    ContentTC = "設置動態事件狀態失敗",
    ErrorCodeContent = "设置动态事件状态失败",
    ErrorCodeId = 35011
  },
  [35012] = {
    ContentEN = "Player level does not meet requirements to trigger dynamic event",
    ContentES = "El nivel del jugador no cumple los requisitos para activar el evento dinámico",
    ContentFR = "Le niveau du joueur ne permet pas de déclencher cet événement dynamique",
    ContentJP = "動的イベントに必要なプレイヤーレベルエラー",
    ContentKR = "동적 이벤트에 필요한 유저 레벨이 조건을 충족하지 않아 발동할 수 없습니다.",
    ContentTC = "動態事件所需玩家等級不匹配，無法觸發",
    ErrorCodeContent = "动态事件所需玩家等级不匹配，无法触发",
    ErrorCodeId = 35012
  },
  [36001] = {
    ContentEN = "Daily login event not found",
    ContentES = "Evento de inicio de sesión diario no encontrado",
    ContentFR = "Événement de connexion quotidienne introuvable",
    ContentJP = "ログインイベントが存在しません",
    ContentKR = "일일 로그인 이벤트가 존재하지 않습니다.",
    ContentTC = "每日登入活動不存在",
    ErrorCodeContent = "每日登录活动不存在",
    ErrorCodeId = 36001
  },
  [36002] = {
    ContentEN = "Already checked in today",
    ContentES = "Ya registraste asistencia hoy",
    ContentFR = "Connexion quotidienne déjà effectuée",
    ContentJP = "ログインしました",
    ContentKR = "이미 출석 이벤트에 참여했습니다.",
    ContentTC = "已經簽到",
    ErrorCodeContent = "已经签到",
    ErrorCodeId = 36002
  },
  [36003] = {
    ContentEN = "Daily login reward not found",
    ContentES = "Recompensa diaria no encontrada",
    ContentFR = "Récompense de connexion quotidienne introuvable",
    ContentJP = "ログイン報酬が存在しません",
    ContentKR = "일일 로그인 보상이 존재하지 않습니다.",
    ContentTC = "每日登入獎勵不存在",
    ErrorCodeContent = "每日登录奖励不存在",
    ErrorCodeId = 36003
  },
  [36004] = {
    ContentEN = "Insufficient daily login attempts",
    ContentES = "Intentos diarios insuficientes",
    ContentFR = "Nombre de connexions quotidiennes insuffisant",
    ContentJP = "ログイン回数が不足しています",
    ContentKR = "일일 로그인 횟수가 부족합니다.",
    ContentTC = "每日登入次數不足",
    ErrorCodeContent = "每日登录次数不足",
    ErrorCodeId = 36004
  },
  [36005] = {
    ContentEN = "Event currently unavailable",
    ContentES = "Fuera del periodo del evento",
    ContentFR = "Événement actuellement indisponible",
    ContentJP = "イベント時間内ではありません",
    ContentKR = "이벤트 기간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 36005
  },
  [36006] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬は受取り済みです",
    ContentKR = "보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 36006
  },
  [36007] = {
    ContentEN = "Quest not found",
    ContentES = "Misión no encontrada",
    ContentFR = "Quête introuvable",
    ContentJP = "クエストが見つかりません",
    ContentKR = "퀘스트가 존재하지 않습니다.",
    ContentTC = "任務不存在",
    ErrorCodeContent = "任务不存在",
    ErrorCodeId = 36007
  },
  [36008] = {
    ContentEN = "Quest reward already claimed",
    ContentES = "Recompensa de misión ya reclamada",
    ContentFR = "Récompense de quête déjà réclamée",
    ContentJP = "クエスト報酬は受取済みです",
    ContentKR = "퀘스트 보상을 수령했습니다.",
    ContentTC = "任務獎勵已領取",
    ErrorCodeContent = "任务奖励已领取",
    ErrorCodeId = 36008
  },
  [36009] = {
    ContentEN = "Quest not completed",
    ContentES = "Misión no completada",
    ContentFR = "Quête non terminée",
    ContentJP = "クエストが未完了です",
    ContentKR = "퀘스트가 완료되지 않았습니다.",
    ContentTC = "任務未完成",
    ErrorCodeContent = "任务未完成",
    ErrorCodeId = 36009
  },
  [36010] = {
    ContentEN = "Quest reward expired",
    ContentES = "Recompensa de misión expirada",
    ContentFR = "Récompense de quête expirée",
    ContentJP = "クエスト報酬の有効期限が切れました",
    ContentKR = "퀘스트 보상이 만료되었습니다.",
    ContentTC = "任務獎勵已過期",
    ErrorCodeContent = "任务奖励已过期",
    ErrorCodeId = 36010
  },
  [36011] = {
    ContentEN = "Task not currently available",
    ContentES = "Tarea no disponible en este momento",
    ContentFR = "Quête actuellement indisponible",
    ContentJP = "クエスト時間外です",
    ContentKR = "퀘스트 시간을 초과했습니다.",
    ContentTC = "不在任務時間內",
    ErrorCodeContent = "不在任务时间内",
    ErrorCodeId = 36011
  },
  [37001] = {
    ContentEN = "Team does not exist",
    ContentES = "El equipo no existe",
    ContentFR = "Équipe inexistante",
    ContentJP = "チームが存在しません",
    ContentKR = "파티가 존재하지 않습니다.",
    ContentTC = "隊伍不存在",
    ErrorCodeContent = "队伍不存在",
    ErrorCodeId = 37001
  },
  [37002] = {
    ContentEN = "Team member does not exist",
    ContentES = "Miembro del equipo no encontrado",
    ContentFR = "Membre d’équipe inexistant",
    ContentJP = "チームメンバーがいません",
    ContentKR = "파티원이 존재하지 않습니다.",
    ContentTC = "隊伍成員不存在",
    ErrorCodeContent = "队伍成员不存在",
    ErrorCodeId = 37002
  },
  [37003] = {
    ContentEN = "You are not the team leader",
    ContentES = "No eres el líder del equipo",
    ContentFR = "Vous n’êtes pas le chef d’équipe",
    ContentJP = "チームリーダではありません",
    ContentKR = "파티장이 아닙니다.",
    ContentTC = "您不是隊長",
    ErrorCodeContent = "您不是队长",
    ErrorCodeId = 37003
  },
  [37004] = {
    ContentEN = "Invitation not found",
    ContentES = "Invitación no encontrada",
    ContentFR = "Invitation introuvable",
    ContentJP = "招待が見つかりません",
    ContentKR = "초대가 존재하지 않습니다.",
    ContentTC = "邀請不存在",
    ErrorCodeContent = "邀请不存在",
    ErrorCodeId = 37004
  },
  [37005] = {
    ContentEN = "Team is full",
    ContentES = "El equipo está lleno",
    ContentFR = "Équipe complète",
    ContentJP = "チームが満員です",
    ContentKR = "파티가 가득 찼습니다.",
    ContentTC = "隊伍已滿",
    ErrorCodeContent = "队伍已满",
    ErrorCodeId = 37005
  },
  [37006] = {
    ContentEN = "This player is already on the team",
    ContentES = "Este jugador ya está en el equipo",
    ContentFR = "Ce joueur fait déjà partie d’une équipe",
    ContentJP = "相手はチームに所属中です",
    ContentKR = "상대방이 이미 파티에 있습니다.",
    ContentTC = "對方已在隊伍中",
    ErrorCodeContent = "对方已在队伍中",
    ErrorCodeId = 37006
  },
  [37008] = {
    ContentEN = "No team member",
    ContentES = "No hay miembros en el equipo",
    ContentFR = "Aucun membre dans l’équipe",
    ContentJP = "チームにメンバーがいません",
    ContentKR = "파티 멤버가 없습니다.",
    ContentTC = "隊伍成員為空",
    ErrorCodeContent = "队伍成员为空",
    ErrorCodeId = 37008
  },
  [37009] = {
    ContentEN = "You cannot invite yourself",
    ContentES = "No puedes invitarte a ti mismo",
    ContentFR = "Impossible de s’inviter soi-même",
    ContentJP = "自分を招待不可",
    ContentKR = "자신을 초대할 수 없습니다.",
    ContentTC = "不能邀請自己",
    ErrorCodeContent = "不能邀请自己",
    ErrorCodeId = 37009
  },
  [37010] = {
    ContentEN = "Invitation attempts used up",
    ContentES = "Se alcanzó el límite de invitaciones",
    ContentFR = "Limite d’invitations atteinte",
    ContentJP = "招待回数が上限に達しました",
    ContentKR = "초대 횟수가 상한에 도달했습니다.",
    ContentTC = "邀請次數已達上限",
    ErrorCodeContent = "邀请次数已达上限",
    ErrorCodeId = 37010
  },
  [37011] = {
    ContentEN = "Operation unavailable in current state",
    ContentES = "Esta acción no está disponible en el estado actual",
    ContentFR = "Opération impossible dans l’état actuel",
    ContentJP = "現在の状態ではこの操作はできません",
    ContentKR = "현재 상태에서는 해당 작업을 수행할 수 없습니다.",
    ContentTC = "當前狀態不允許該操作",
    ErrorCodeContent = "当前状态不允许该操作",
    ErrorCodeId = 37011
  },
  [37012] = {
    ContentEN = "Invitation automatically declined",
    ContentES = "Invitación rechazada automáticamente",
    ContentFR = "Invitation refusée automatiquement",
    ContentJP = "招待は自動的に拒否されました",
    ContentKR = "자동 거절",
    ContentTC = "自動拒絕",
    ErrorCodeContent = "自动拒绝",
    ErrorCodeId = 37012
  },
  [37013] = {
    ContentEN = "System error",
    ContentES = "Error del sistema",
    ContentFR = "Échec de la vérification des préférences d’équipe",
    ContentJP = "チームの傾向チェックに失敗しました",
    ContentKR = "파티 성향 검사에 실패했습니다.",
    ContentTC = "組隊傾向檢查失敗",
    ErrorCodeContent = "组队倾向检查失败",
    ErrorCodeId = 37013
  },
  [37014] = {
    ContentEN = "At least one team member does not meet the requirements. Cannot start.",
    ContentES = "Al menos un miembro del equipo no cumple los requisitos. No se puede iniciar",
    ContentFR = "Un membre de l’équipe ne remplit pas les conditions d’entrée",
    ContentJP = "条件を満たしてないチームメンバーがいます",
    ContentKR = "파티원 중 입장 조건을 충족하지 않는 사람이 있습니다.",
    ContentTC = "團隊有成員不滿足進入條件",
    ErrorCodeContent = "团队有成员不满足进入条件",
    ErrorCodeId = 37014
  },
  [37015] = {
    ContentEN = "Matchmaking/Commission in progress",
    ContentES = "El equipo está en emparejamiento o misión",
    ContentFR = "L’équipe est déjà en mission ou en matchmaking",
    ContentJP = "チームはインスタンス/マッチング中です",
    ContentKR = "파티가 스테이지 내에 있거나 매칭 중입니다.",
    ContentTC = "隊伍正在副本/匹配中",
    ErrorCodeContent = "队伍正在副本/匹配中",
    ErrorCodeId = 37015
  },
  [37016] = {
    ContentEN = "Challenge invitation declined by at least one team member",
    ContentES = "Un miembro del equipo rechazó la invitación",
    ContentFR = "Invitation de défi refusée par un membre de l’équipe",
    ContentJP = "メンバーが挑戦招待を拒否しました",
    ContentKR = "파티원이 도전 초대를 거절했습니다.",
    ContentTC = "隊友拒絕挑戰邀請",
    ErrorCodeContent = "队友拒绝挑战邀请",
    ErrorCodeId = 37016
  },
  [37017] = {
    ContentEN = "Unable to join this team",
    ContentES = "No puedes unirte a este equipo",
    ContentFR = "Impossible de rejoindre cette équipe",
    ContentJP = "このチームには参加できません",
    ContentKR = "현재 파티에 가입할 수 없습니다.",
    ContentTC = "當前隊伍無法加入",
    ErrorCodeContent = "当前队伍无法加入",
    ErrorCodeId = 37017
  },
  [37018] = {
    ContentEN = "You cannot remove yourself",
    ContentES = "No puedes eliminarte a ti mismo",
    ContentFR = "Impossible de se retirer soi-même",
    ContentJP = "自分を除外することはできません",
    ContentKR = "자기 자신을 제외할 수 없습니다.",
    ContentTC = "無法移除自己",
    ErrorCodeContent = "无法移除自己",
    ErrorCodeId = 37018
  },
  [37019] = {
    ContentEN = "Voting currently unavailable",
    ContentES = "Votación no disponible actualmente",
    ContentFR = "Vote indisponible actuellement",
    ContentJP = "現在の状態では投票できません",
    ContentKR = "현재 투표할 수 없습니다.",
    ContentTC = "當前無法投票",
    ErrorCodeContent = "当前无法投票",
    ErrorCodeId = 37019
  },
  [37020] = {
    ContentEN = "You are not the team leader",
    ContentFR = "Vous n’êtes pas le chef d’équipe",
    ContentJP = "チームリーダーではありません",
    ContentKR = "파티장이 아닙니다.",
    ContentTC = "不是隊長",
    ErrorCodeContent = "不是队长",
    ErrorCodeId = 37020
  },
  [37021] = {
    ContentEN = "You have already applied to join this team",
    ContentFR = "Demande déjà envoyée",
    ContentJP = "すでに参加申請済みです",
    ContentKR = "파티 가입을 이미 신청했습니다.",
    ContentTC = "已申請過入隊",
    ErrorCodeContent = "已申请过入队",
    ErrorCodeId = 37021
  },
  [37022] = {
    ContentEN = "Too many pending join requests",
    ContentFR = "Nombre maximum de demandes atteint",
    ContentJP = "参加申請リストが上限に達しています",
    ContentKR = "가입 신청 대기열이 가득 찼습니다.",
    ContentTC = "入隊申請列表已滿",
    ErrorCodeContent = "入队申请列表已满",
    ErrorCodeId = 37022
  },
  [37023] = {
    ContentEN = "Join requests cannot be approved all at once",
    ContentFR = "Impossible d’accepter plusieurs demandes à la fois",
    ContentJP = "参加申請を一括承認できません",
    ContentKR = "파티 가입 신청은 일괄 수락할 수 없습니다.",
    ContentTC = "不可批量同意入隊申請",
    ErrorCodeContent = "不可批量同意入队申请",
    ErrorCodeId = 37023
  },
  [37024] = {
    ContentEN = "Player not found among pending join requests",
    ContentFR = "Ce joueur ne figure pas parmi les demandes reçues",
    ContentJP = "プレイヤーは参加申請リストに存在しません",
    ContentKR = "플레이어가 파티 가입 신청 리스트에 없습니다.",
    ContentTC = "玩家不在入隊申請列表中",
    ErrorCodeContent = "玩家不在入队申请列表中",
    ErrorCodeId = 37024
  },
  [38001] = {
    ContentEN = "Failed to trigger special monster spawn in this region",
    ContentES = "Error al activar la aparición de monstruos especiales en esta zona",
    ContentFR = "Échec du déclenchement du monstre spécial dans cette région",
    ContentJP = "エリア特殊モンスターの確率判定に失敗しました",
    ContentKR = "구역 특수 몬스터 확률이 실패했습니다.",
    ContentTC = "區域特殊怪物概率失敗",
    ErrorCodeContent = "区域特殊怪物概率失败",
    ErrorCodeId = 38001
  },
  [38002] = {
    ContentEN = "Special monster rules not found for this region",
    ContentES = "Reglas de monstruos especiales en esta zona no encontradas",
    ContentFR = "Règles de monstre spécial introuvables pour cette région",
    ContentJP = "エリア特殊モンスターのルールが存在しません",
    ContentKR = "구역 특수 몬스터 규칙이 존재하지 않습니다.",
    ContentTC = "區域特殊怪物規則不存在",
    ErrorCodeContent = "区域特殊怪物规则不存在",
    ErrorCodeId = 38002
  },
  [38003] = {
    ContentEN = "Special monster cap reached in this region",
    ContentES = "Se alcanzó el límite de monstruos especiales en esta zona",
    ContentFR = "Nombre maximal de monstres spéciaux atteint dans cette région",
    ContentJP = "エリア特殊モンスターの上限数に達しました",
    ContentKR = "구역 특수 몬스터 수량이 상한에 도달했습니다.",
    ContentTC = "區域特殊怪物數量已達上限",
    ErrorCodeContent = "区域特殊怪物数量已达上限",
    ErrorCodeId = 38003
  },
  [38004] = {
    ContentEN = "Special monster not found in this region",
    ContentES = "El monstruo especial no se encuentra en esta zona",
    ContentFR = "Monstre spécial introuvable dans cette région",
    ContentJP = "エリア特殊モンスターがエリア内にいません",
    ContentKR = "구역 특수 몬스터가 구역 내에 있지 않습니다.",
    ContentTC = "區域特殊怪物不在區域內",
    ErrorCodeContent = "区域特殊怪物不在区域内",
    ErrorCodeId = 38004
  },
  [38005] = {
    ContentEN = "Special monster spawn prerequisites not met",
    ContentES = "Monstruo especial no encontrado en esta zona",
    ContentFR = "Conditions de déclenchement du monstre spécial non remplies",
    ContentJP = "エリア特殊モンスターの条件未達成です",
    ContentKR = "구역 특수 몬스터 발동 조건이 실패했습니다.",
    ContentTC = "區域特殊怪物觸發條件失敗",
    ErrorCodeContent = "区域特殊怪物触发条件失败",
    ErrorCodeId = 38005
  },
  [38006] = {
    ContentEN = "Special monster spawn on cooldown",
    ContentES = "La aparición de monstruos especiales en esta zona está en tiempo de espera",
    ContentFR = "Monstre spécial en temps de recharge",
    ContentJP = "エリア特殊モンスターがクールダウン中です",
    ContentKR = "구역 특수 몬스터가 쿨타임 중입니다.",
    ContentTC = "區域特殊怪物冷卻中",
    ErrorCodeContent = "区域特殊怪物冷却中",
    ErrorCodeId = 38006
  },
  [39003] = {
    ContentEN = "CDK usage limit reached",
    ContentES = "Se alcanzó el límite de uso del CDK",
    ContentFR = "Limite d’utilisation du CDK atteinte",
    ContentJP = "CDKの使用回数が上限に達しました",
    ContentKR = "CDK 사용 횟수가 상한에 도달했습니다.",
    ContentTC = "CDK使用次數已達上限",
    ErrorCodeContent = "CDK使用次数已达上限",
    ErrorCodeId = 39003
  },
  [39004] = {
    ContentEN = "Invalid CDK",
    ContentES = "CDK inválido",
    ContentFR = "CDK invalide",
    ContentJP = "CDK無効",
    ContentKR = "CDK가 유효하지 않습니다.",
    ContentTC = "CDK無效",
    ErrorCodeContent = "CDK无效",
    ErrorCodeId = 39004
  },
  [39005] = {
    ContentEN = "CDK channel verification failed",
    ContentES = "Error en la verificación del canal del CDK",
    ContentFR = "Échec de la vérification du canal du CDK",
    ContentJP = "プラットフォームCDKに失敗しました",
    ContentKR = "CDK 채널 검증에 실패했습니다.",
    ContentTC = "CDK渠道校驗失敗",
    ErrorCodeContent = "CDK渠道校验失败",
    ErrorCodeId = 39005
  },
  [40001] = {
    ContentEN = "Reward not found",
    ContentES = "Recompensa no encontrada",
    ContentFR = "Récompense introuvable",
    ContentJP = "報酬が見つかりません",
    ContentKR = "보상이 존재하지 않습니다.",
    ContentTC = "獎勵不存在",
    ErrorCodeContent = "奖励不存在",
    ErrorCodeId = 40001
  },
  [40002] = {
    ContentEN = "Claim prerequisites not met",
    ContentES = "No se cumplen las condiciones para reclamar la recompensa",
    ContentFR = "Conditions de récupération non remplies",
    ContentJP = "受取条件を満たしていません",
    ContentKR = "수령 조건을 충족하지 않습니다.",
    ContentTC = "不滿足領取條件",
    ErrorCodeContent = "不满足领取条件",
    ErrorCodeId = 40002
  },
  [40003] = {
    ContentEN = "Cannot claim reward in stage",
    ContentES = "No se pueden reclamar recompensas durante un nivel",
    ContentFR = "Impossible de récupérer la récompense dans un niveau",
    ContentJP = "該当派遣報酬はまだ受け取れません",
    ContentKR = "스테이지 내에서 보상을 수령할 수 없습니다.",
    ContentTC = "關卡中不能領取獎勵",
    ErrorCodeContent = "关卡中不能领取奖励",
    ErrorCodeId = 40003
  },
  [40004] = {
    ContentEN = "Entry not found",
    ContentES = "Entrada no encontrada",
    ContentFR = "Entrée introuvable",
    ContentJP = "エントリが存在しない",
    ContentKR = "항목이 존재하지 않습니다.",
    ContentTC = "詞條不存在",
    ErrorCodeContent = "词条不存在",
    ErrorCodeId = 40004
  },
  [40005] = {
    ContentEN = "Entry not unlocked",
    ContentES = "Entrada no desbloqueada",
    ContentFR = "Entrée non débloquée",
    ContentJP = "エントリ未解放",
    ContentKR = "항목이 해제되지 않았습니다.",
    ContentTC = "詞條未解鎖",
    ErrorCodeContent = "词条未解锁",
    ErrorCodeId = 40005
  },
  [50001] = {
    ContentEN = "Game mode not found",
    ContentES = "Modo de juego no encontrado",
    ContentFR = "Mode de jeu introuvable",
    ContentJP = "このモードが見つかりません",
    ContentKR = "해당 콘텐츠는 존재하지 않습니다.",
    ContentTC = "當前玩法不存在",
    ErrorCodeContent = "当前玩法不存在",
    ErrorCodeId = 50001
  },
  [50002] = {
    ContentEN = "Invalid number of lineup slots",
    ContentES = "Número de espacios de alineación inválido",
    ContentFR = "Nombre d’emplacements de composition incorrect",
    ContentJP = "チームの編成数が正しくありません",
    ContentKR = "파티 설정의 인원수가 올바르지 않습니다.",
    ContentTC = "隊伍配置數量不正確",
    ErrorCodeContent = "队伍配置数量不正确",
    ErrorCodeId = 50002
  },
  [50003] = {
    ContentEN = "Duplicate characters in lineup",
    ContentES = "Hay personajes duplicados en la alineación",
    ContentFR = "Personnages en doublon dans la composition",
    ContentJP = "チーム編成に重複キャラクターが存在します",
    ContentKR = "파티 설정에 중복된 캐릭터가 존재합니다.",
    ContentTC = "隊伍配置中存在重複角色",
    ErrorCodeContent = "队伍配置中存在重复角色",
    ErrorCodeId = 50003
  },
  [50004] = {
    ContentEN = "Lineup includes unowned characters",
    ContentES = "La alineación incluye personajes no obtenidos",
    ContentFR = "La composition contient des personnages non possédés",
    ContentJP = "所持していないキャラクターは編成できません",
    ContentKR = "파티 설정에 보유하지 않은 캐릭터가 존재합니다.",
    ContentTC = "隊伍配置中存在未擁有角色",
    ErrorCodeContent = "队伍配置中存在未拥有角色",
    ErrorCodeId = 50004
  },
  [50005] = {
    ContentEN = "Floor not found",
    ContentES = "Piso no encontrado",
    ContentFR = "Étage inexistant",
    ContentJP = "この階層が見つかりません",
    ContentKR = "해당 층은 존재하지 않습니다.",
    ContentTC = "當前層數不存在",
    ErrorCodeContent = "当前层数不存在",
    ErrorCodeId = 50005
  },
  [50006] = {
    ContentEN = "Stage not found",
    ContentES = "Etapa no encontrada",
    ContentFR = "Niveau inexistant",
    ContentJP = "このステージが見つかりません",
    ContentKR = "해당 스테이지는 존재하지 않습니다.",
    ContentTC = "當前關卡不存在",
    ErrorCodeContent = "当前关卡不存在",
    ErrorCodeId = 50006
  },
  [50007] = {
    ContentEN = "Room not found",
    ContentES = "Sala no encontrada",
    ContentFR = "Salle inexistante",
    ContentJP = "この部屋が見つかりません",
    ContentKR = "해당 방은 존재하지 않습니다.",
    ContentTC = "當前房間不存在",
    ErrorCodeContent = "当前房间不存在",
    ErrorCodeId = 50007
  },
  [50008] = {
    ContentEN = "Invalid challenge progress",
    ContentES = "Progreso de desafío inválido",
    ContentFR = "Progression du défi incorrecte",
    ContentJP = "挑戦進捗エラー",
    ContentKR = "해당 도전 진행도에 오류가 있습니다.",
    ContentTC = "當前挑戰進度錯誤",
    ErrorCodeContent = "当前挑战进度错误",
    ErrorCodeId = 50008
  },
  [50009] = {
    ContentEN = "No lineup configured",
    ContentES = "No hay alineación configurada",
    ContentFR = "Aucune composition configurée",
    ContentJP = "チームがありません",
    ContentKR = "파티가 설정되어 있지 않습니다.",
    ContentTC = "未配置隊伍",
    ErrorCodeContent = "未配置队伍",
    ErrorCodeId = 50009
  },
  [50010] = {
    ContentEN = "Character missing",
    ContentES = "Falta un personaje",
    ContentFR = "Personnage manquant dans la composition",
    ContentJP = "キャラクターがありません",
    ContentKR = "캐릭터가 없습니다.",
    ContentTC = "角色缺失",
    ErrorCodeContent = "角色缺失",
    ErrorCodeId = 50010
  },
  [50011] = {
    ContentEN = "Melee weapon missing",
    ContentES = "Falta Arma Cuerpo a Cuerpo",
    ContentFR = "Arme de mêlée manquante",
    ContentJP = "近接武器がありません",
    ContentKR = "근접 무기가 없습니다.",
    ContentTC = "近戰武器缺失",
    ErrorCodeContent = "近战武器缺失",
    ErrorCodeId = 50011
  },
  [50012] = {
    ContentEN = "Ranged weapon missing",
    ContentES = "Falta Arma a Distancia",
    ContentFR = "Arme à distance manquante",
    ContentJP = "遠隔武器がありません",
    ContentKR = "원거리 무기가 없습니다.",
    ContentTC = "遠端武器缺失",
    ErrorCodeContent = "远程武器缺失",
    ErrorCodeId = 50012
  },
  [50013] = {
    ContentEN = "Combat Partner weapon missing",
    ContentES = "Falta arma del Compañero de combate",
    ContentFR = "Arme du Partenaire de combat manquante",
    ContentJP = "戦友シジルの武器がありません",
    ContentKR = "협력 인장 무기가 없습니다.",
    ContentTC = "協戰印記武器缺失",
    ErrorCodeContent = "协战印记武器缺失",
    ErrorCodeId = 50013
  },
  [50014] = {
    ContentEN = "Geniemon not acquired",
    ContentES = "No posees este Geniemon",
    ContentFR = "Géniemon non possédé",
    ContentJP = "ジェネモンがありません",
    ContentKR = "보유한 마령이 없습니다.",
    ContentTC = "魔靈未擁有",
    ErrorCodeContent = "魔灵未拥有",
    ErrorCodeId = 50014
  },
  [50015] = {
    ContentEN = "Current lineup is locked",
    ContentES = "La alineación actual está bloqueada",
    ContentFR = "La composition actuelle est verrouillée",
    ContentJP = "このチームをロックしました",
    ContentKR = "해당 파티 설정은 잠겨 있습니다.",
    ContentTC = "當前隊伍配置已鎖定",
    ErrorCodeContent = "当前队伍配置已锁定",
    ErrorCodeId = 50015
  },
  [50016] = {
    ContentEN = "Current lineup is not locked",
    ContentES = "La alineación actual no está bloqueada",
    ContentFR = "La composition actuelle n’est pas verrouillée",
    ContentJP = "このチームはロックされていません",
    ContentKR = "해당 파티 설정은 잠겨 있지 않습니다.",
    ContentTC = "當前隊伍配置未鎖定",
    ErrorCodeContent = "当前队伍配置未锁定",
    ErrorCodeId = 50016
  },
  [50017] = {
    ContentEN = "Season mismatch",
    ContentES = "Temporada no coincide",
    ContentFR = "Saison incompatible",
    ContentJP = "シーズンが一致していません",
    ContentKR = "시즌이 일치하지 않습니다.",
    ContentTC = "賽季不匹配",
    ErrorCodeContent = "赛季不匹配",
    ErrorCodeId = 50017
  },
  [50018] = {
    ContentEN = "Prerequisite stage not cleared",
    ContentES = "Etapa previa no completada",
    ContentFR = "Le niveau préalable n’a pas encore été terminé",
    ContentJP = "前のステージをクリアしてください",
    ContentKR = "아직 이전 스테이지를 클리어하지 않았습니다.",
    ContentTC = "前置關卡暫未通關",
    ErrorCodeContent = "前置关卡暂未通关",
    ErrorCodeId = 50018
  },
  [50019] = {
    ContentEN = "Invalid star rating",
    ContentES = "Número de estrellas inválido",
    ContentFR = "Nombre d’étoiles incorrect",
    ContentJP = "星の数エラー",
    ContentKR = "별 개수에 오류가 있습니다.",
    ContentTC = "星數錯誤",
    ErrorCodeContent = "星数错误",
    ErrorCodeId = 50019
  },
  [50020] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 50020
  },
  [50021] = {
    ContentEN = "Invalid completion time",
    ContentES = "Tiempo de finalización inválido",
    ContentFR = "Temps de réussite incorrect",
    ContentJP = "部屋クリア時間エラー",
    ContentKR = "방 통과 시간에 오류가 있습니다.",
    ContentTC = "房間通過時間錯誤",
    ErrorCodeContent = "房间通过时间错误",
    ErrorCodeId = 50021
  },
  [50022] = {
    ContentEN = "Stage data error",
    ContentES = "Error en los datos de la fase",
    ContentFR = "Paramètres de l’étape invalides",
    ContentJP = "ステージデータエラー",
    ContentKR = "스테이지 파라미터에 오류가 있습니다.",
    ContentTC = "關卡參數錯誤",
    ErrorCodeContent = "关卡参数错误",
    ErrorCodeId = 50022
  },
  [50023] = {
    ContentEN = "Attribute data error",
    ContentES = "Error en los datos de atributos",
    ContentFR = "Paramètres d’attribut invalides",
    ContentJP = "ステータスデータエラー",
    ContentKR = "속성 파라미터가 올바르지 않습니다.",
    ContentTC = "屬性參數錯誤",
    ErrorCodeContent = "属性参数错误",
    ErrorCodeId = 50023
  },
  [51001] = {
    ContentEN = "Insufficient Secret Letters",
    ContentES = "Cartas secretas insuficientes",
    ContentFR = "Quantité de Mandats scellés insuffisante",
    ContentJP = "依頼密書が足りません",
    ContentKR = "의뢰 편지 수량이 부족합니다.",
    ContentTC = "委託密函數量不足",
    ErrorCodeContent = "委托密函数量不足",
    ErrorCodeId = 51001
  },
  [51002] = {
    ContentEN = "Stage does not match the selected Secret Letter",
    ContentES = "El nivel no coincide con la Carta secreta seleccionada",
    ContentFR = "Ce niveau ne permet pas l’utilisation de ce Mandat scellé",
    ContentJP = "現在のステージでは使用不可",
    ContentKR = "현재 스테이지에서 해당 의뢰 편지를 사용할 수 없습니다.",
    ContentTC = "當前關卡無法使用該委託密函",
    ErrorCodeContent = "当前关卡无法使用该委托密函",
    ErrorCodeId = 51002
  },
  [51003] = {
    ContentEN = "Secret Letters cannot be used outside stage",
    ContentES = "No se pueden usar las Cartas secretas fuera del nivel",
    ContentFR = "Impossible d’utiliser un Mandat scellé hors niveau",
    ContentJP = "ステージ外では使用不可",
    ContentKR = "스테이지 밖에서 의뢰 편지를 사용할 수 없습니다.",
    ContentTC = "不能在關卡外使用委託密函",
    ErrorCodeContent = "不能在关卡外使用委托密函",
    ErrorCodeId = 51003
  },
  [51004] = {
    ContentEN = "Stage type does not support Secret Letters",
    ContentES = "Este tipo de nivel no permite usar Cartas secretas",
    ContentFR = "Ce type de niveau ne prend pas en charge les Mandats scellés",
    ContentJP = "使用不可ステージタイプが正しくありません",
    ContentKR = "해당 스테이지 유형에서 이 의뢰 편지를 사용할 수 없습니다.",
    ContentTC = "關卡類型無法使用委託密函",
    ErrorCodeContent = "关卡类型无法使用委托密函",
    ErrorCodeId = 51004
  },
  [51005] = {
    ContentEN = "Selected index out of range",
    ContentES = "Índice seleccionado fuera de rango",
    ContentFR = "Index sélectionné hors limites",
    ContentJP = "選択インデックスが範囲外です",
    ContentKR = "선택 인덱스가 범위를 초과했습니다.",
    ContentTC = "選擇索引超出範圍",
    ErrorCodeContent = "选择索引超出范围",
    ErrorCodeId = 51005
  },
  [51006] = {
    ContentEN = "Failed to claim Secret Letter reward",
    ContentES = "Error al reclamar la recompensa de Carta secreta",
    ContentFR = "Échec de la récupération de la récompense de Mandat scellé",
    ContentJP = "依頼密書の報酬取得に失敗しました",
    ContentKR = "의뢰 편지 보상 획득에 실패했습니다.",
    ContentTC = "獲取委託密函獎勵失敗",
    ErrorCodeContent = "获取委托密函奖励失败",
    ErrorCodeId = 51006
  },
  [51007] = {
    ContentEN = "Cannot select Secret Letters at this time",
    ContentES = "No se puede seleccionar la Carta secreta en este momento",
    ContentFR = "Impossible de sélectionner un Mandat scellé pour le moment",
    ContentJP = "依頼密書を現在選択できません",
    ContentKR = "현재 의뢰 편지를 선택할 수 없습니다.",
    ContentTC = "當前無法選擇委託密函",
    ErrorCodeContent = "当前无法选择委托密函",
    ErrorCodeId = 51007
  },
  [51008] = {
    ContentEN = "Secret Letter system not unlocked for this stage",
    ContentES = "El sistema de Cartas secretas no está desbloqueado para este nivel",
    ContentFR = "Le système de Mandats scellés n’est pas débloqué pour ce niveau",
    ContentJP = "このステージの依頼密書が開放されていません",
    ContentKR = "해당 스테이지는 의뢰 편지가 오픈되지 않았습니다.",
    ContentTC = "該關卡未開啟委託密函",
    ErrorCodeContent = "该关卡未开启委托密函",
    ErrorCodeId = 51008
  },
  [51009] = {
    ContentEN = "Cannot select Secret Letter reward at this time",
    ContentES = "No se puede seleccionar la recompensa de Carta secreta en este momento",
    ContentFR = "Impossible de sélectionner la récompense de Mandat scellé pour le moment",
    ContentJP = "依頼密書報酬を現在選択できません",
    ContentKR = "현재 의뢰 편지 보상을 선택할 수 없습니다.",
    ContentTC = "當前無法選擇委託密函獎勵",
    ErrorCodeContent = "当前无法选择委托密函奖励",
    ErrorCodeId = 51009
  },
  [51010] = {
    ContentEN = "Invalid Secret Letter detected",
    ContentES = "Se detectó una carta de encargo inválida",
    ContentFR = "Mandat scellé non valide",
    ContentJP = "無効な依頼密書が検出されました",
    ContentKR = "비정상적인 의뢰 편지가 있습니다.",
    ContentTC = "存在非法的委託密函",
    ErrorCodeContent = "存在非法的委托密函",
    ErrorCodeId = 51010
  },
  [52001] = {
    ContentEN = "Regional co-op instance not found",
    ContentES = "Instancia de zona cooperativa no encontrada",
    ContentFR = "Instance de zone en coop introuvable",
    ContentJP = "連携エリアが存在しません",
    ContentKR = "구역 멀티 차원이 존재하지 않습니다.",
    ContentTC = "區域聯機位面不存在",
    ErrorCodeContent = "区域联机位面不存在",
    ErrorCodeId = 52001
  },
  [52002] = {
    ContentEN = "Invalid regional co-op instance state",
    ContentES = "Estado de instancia de zona cooperativa inválido",
    ContentFR = "État de l’instance de zone en coop invalide",
    ContentJP = "連携エリアの状態が正しくありません",
    ContentKR = "구역 멀티 차원 상태에 오류가 발생했습니다.",
    ContentTC = "區域聯機位面狀態錯誤",
    ErrorCodeContent = "区域联机位面状态错误",
    ErrorCodeId = 52002
  },
  [52003] = {
    ContentEN = "Character not present in regional co-op instance",
    ContentES = "Personaje no presente en la instancia de zona cooperativa",
    ContentFR = "Personnage absent de l’instance de zone en coop",
    ContentJP = "連携エリアに現在キャラクターがいません",
    ContentKR = "구역 멀티 차원에 현재 캐릭터가 존재하지 않습니다.",
    ContentTC = "區域聯機位面沒有當前角色",
    ErrorCodeContent = "区域联机位面没有当前角色",
    ErrorCodeId = 52003
  },
  [52004] = {
    ContentEN = "Regional co-op instance not unlocked",
    ContentES = "Instancia de zona cooperativa no desbloqueada",
    ContentFR = "Instance de zone en coop non débloquée",
    ContentJP = "連携エリア未開放",
    ContentKR = "구역 멀티 차원이 해제되지 않았습니다.",
    ContentTC = "區域聯機位面未解鎖",
    ErrorCodeContent = "区域联机位面未解锁",
    ErrorCodeId = 52004
  },
  [52005] = {
    ContentEN = "Already in instance",
    ContentES = "Ya estás en la instancia",
    ContentFR = "Entrée en instance déjà effectuée",
    ContentJP = "既に入ります",
    ContentKR = "중복 입장했습니다.",
    ContentTC = "重複進入",
    ErrorCodeContent = "重复进入",
    ErrorCodeId = 52005
  },
  [52006] = {
    ContentEN = "Already exited instance",
    ContentES = "Ya has salido de la instancia",
    ContentFR = "Sortie d’instance déjà effectuée",
    ContentJP = "既に離れます",
    ContentKR = "중복 퇴장했습니다.",
    ContentTC = "重複離開",
    ErrorCodeContent = "重复离开",
    ErrorCodeId = 52006
  },
  [52007] = {
    ContentEN = "Regional co-op instance closed",
    ContentES = "Instancia de zona cooperativa cerrada",
    ContentFR = "Instance de zone en coop fermée",
    ContentJP = "連携エリアが閉まりました",
    ContentKR = "구역 멀티 차원이 종료되었습니다.",
    ContentTC = "區域聯機位面已關閉",
    ErrorCodeContent = "区域联机位面已关闭",
    ErrorCodeId = 52007
  },
  [52008] = {
    ContentEN = "Player not found in this region",
    ContentES = "Jugador en esta región no encontrado",
    ContentFR = "Joueur introuvable dans cette région",
    ContentJP = "このプレイヤーがエリアに存在しません",
    ContentKR = "구역에 해당 유저가 존재하지 않습니다.",
    ContentTC = "區域不存在該玩家",
    ErrorCodeContent = "区域不存在该玩家",
    ErrorCodeId = 52008
  },
  [52009] = {
    ContentEN = "Device not found in this region",
    ContentES = "Mecanismo en esta región no encontrado",
    ContentFR = "Mécanisme créé introuvable dans cette région",
    ContentJP = "ギミックアイテムがエリアに生成されていません",
    ContentKR = "구역에 생성된 해당 장치 아이템이 존재하지 않습니다.",
    ContentTC = "區域不存在該創建的機關物品",
    ErrorCodeContent = "区域不存在该创建的机关物品",
    ErrorCodeId = 52009
  },
  [52010] = {
    ContentEN = "No matching item created by player in this region",
    ContentES = "No se encontró ningún objeto coincidente creado por el jugador en esta región",
    ContentFR = "Aucun objet cible créé par le joueur dans cette région",
    ContentJP = "対象アイテムがエリアに生成されていません",
    ContentKR = "현재 구역 유저가 목표 아이템을 생성하지 않았습니다.",
    ContentTC = "當前區域玩家未創建目標物品",
    ErrorCodeContent = "当前区域玩家未创建目标物品",
    ErrorCodeId = 52010
  },
  [52011] = {
    ContentEN = "Unique mechanism not found",
    ContentES = "Mecanismo único no encontrado",
    ContentFR = "Mécanisme unique introuvable",
    ContentJP = "唯一的なギミックアイテムが存在しません",
    ContentKR = "유일한 장치가 존재하지 않습니다.",
    ContentTC = "不存在該唯一機關",
    ErrorCodeContent = "不存在该唯一机关",
    ErrorCodeId = 52011
  },
  [52012] = {
    ContentEN = "Mechanism already in use by another player",
    ContentES = "El mecanismo ya está en uso por otro jugador",
    ContentFR = "Ce mécanisme est déjà utilisé par un autre joueur",
    ContentJP = "アイテムが他のプレイヤーに占有されています",
    ContentKR = "해당 장치는 사용 중입니다.",
    ContentTC = "該機關已經被他人占用",
    ErrorCodeContent = "该机关已经被他人占用",
    ErrorCodeId = 52012
  },
  [52013] = {
    ContentEN = "Device creator cannot use the device",
    ContentES = "El creador del mecanismo no puede usarlo",
    ContentFR = "Le créateur de l’objet ne peut pas utiliser ce mécanisme",
    ContentJP = "生成者はアイテムを使用できません",
    ContentKR = "아이템 생성자는 장치를 사용할 수 없습니다.",
    ContentTC = "物品創建者不能使用機關",
    ErrorCodeContent = "物品创建者不能使用机关",
    ErrorCodeId = 52013
  },
  [52015] = {
    ContentEN = "Pending item usage request detected",
    ContentES = "Se detectó una solicitud pendiente para usar el objeto",
    ContentFR = "Une requête d’utilisation d’objet est déjà en cours",
    ContentJP = "アイテム使用リクエストが既に存在します",
    ContentKR = "아이템 사용 요청이 존재합니다.",
    ContentTC = "存在物品使用請求",
    ErrorCodeContent = "存在物品使用请求",
    ErrorCodeId = 52015
  },
  [52016] = {
    ContentEN = "Request timed out",
    ContentES = "Tiempo de espera de la solicitud agotado",
    ContentFR = "Délai de requête dépassé",
    ContentJP = "リクエストがタイムアウトしました",
    ContentKR = "요청 시간이 초과되었습니다.",
    ContentTC = "請求超時",
    ErrorCodeContent = "请求超时",
    ErrorCodeId = 52016
  },
  [52017] = {
    ContentEN = "Required resource not found",
    ContentES = "Recursos requeridos no encontrados",
    ContentFR = "Ressource requise introuvable",
    ContentJP = "使用リソースが存在しません",
    ContentKR = "사용 리소스가 존재하지 않습니다.",
    ContentTC = "不存在使用的資源",
    ErrorCodeContent = "不存在使用的资源",
    ErrorCodeId = 52017
  },
  [52018] = {
    ContentEN = "Cannot create mechanism",
    ContentES = "No se puede crear el mecanismo",
    ContentFR = "Impossible de créer un mécanisme",
    ContentJP = "ギミックアイテムが生成できません",
    ContentKR = "장치를 생성할 수 없습니다.",
    ContentTC = "不能創建機關",
    ErrorCodeContent = "不能创建机关",
    ErrorCodeId = 52018
  },
  [52019] = {
    ContentEN = "Target mount not created",
    ContentES = "La montura objetivo no ha sido creada",
    ContentFR = "Monture cible non créée",
    ContentJP = "対象マウントを生成できません",
    ContentKR = "해당 목표 탈것을 생성하지 않았습니다.",
    ContentTC = "沒有創建該目標坐騎",
    ErrorCodeContent = "没有创建该目标坐骑",
    ErrorCodeId = 52019
  },
  [52020] = {
    ContentEN = "No global mechanism exists at index",
    ContentES = "Mecanismo global en el índice especificado no encontrado",
    ContentFR = "Aucun mécanisme global à cet index",
    ContentJP = "グローバルギミックアイテムが存在しません",
    ContentKR = "해당 인덱스의 전역 장치가 존재하지 않습니다.",
    ContentTC = "不存在該索引的全局機關",
    ErrorCodeContent = "不存在该索引的全局机关",
    ErrorCodeId = 52020
  },
  [52021] = {
    ContentEN = "Host player is offline",
    ContentES = "El anfitrión está desconectado",
    ContentFR = "Le joueur hôte est hors ligne",
    ContentJP = "ホストプレーヤーがオンラインではありません",
    ContentKR = "호스트 유저가 오프라인 상태입니다.",
    ContentTC = "主機玩家不在線",
    ErrorCodeContent = "主机玩家不在线",
    ErrorCodeId = 52021
  },
  [52022] = {
    ContentEN = "Message recipient is offline",
    ContentES = "El destinatario está desconectado",
    ContentFR = "Le destinataire du message est hors ligne",
    ContentJP = "受信者がオンラインではありません",
    ContentKR = "메시지 수신 유저가 오프라인 상태입니다.",
    ContentTC = "消息接收方不在線",
    ErrorCodeContent = "消息接收方不在线",
    ErrorCodeId = 52022
  },
  [52023] = {
    ContentEN = "Interaction data not found",
    ContentES = "Datos de interacción no encontrados",
    ContentFR = "Données d’interaction introuvables",
    ContentJP = "アクション情報が見つかりません",
    ContentKR = "상호작용 정보가 존재하지 않습니다.",
    ContentTC = "不存在交互信息",
    ErrorCodeContent = "不存在交互信息",
    ErrorCodeId = 52023
  },
  [52024] = {
    ContentEN = "Request in progress. Please wait...",
    ContentES = "Solicitud en curso, espera un momento",
    ContentFR = "Requête en cours, veuillez patienter",
    ContentJP = "リクエスト中です…少々お待ちください",
    ContentKR = "요청 중, 잠시 기다려 주세요.",
    ContentTC = "請求中，請稍後",
    ErrorCodeContent = "请求中，请稍后",
    ErrorCodeId = 52024
  },
  [52025] = {
    ContentEN = "Request timed out",
    ContentES = "Tiempo de espera de la solicitud agotado",
    ContentFR = "Délai de requête dépassé",
    ContentJP = "リクエストがタイムアウトしました",
    ContentKR = "요청 시간이 초과되었습니다.",
    ContentTC = "請求超時",
    ErrorCodeContent = "请求超时",
    ErrorCodeId = 52025
  },
  [52026] = {
    ContentEN = "This device can't be used while mounted",
    ContentES = "No puedes usar este dispositivo mientras estás montado",
    ContentFR = "Impossible d’utiliser ce dispositif à dos de monture",
    ContentJP = "騎乗中はこの機能を使用できません",
    ContentKR = "탈것은 해당 장치를 사용할 수 없습니다.",
    ContentTC = "載具不能使用該機關",
    ErrorCodeContent = "载具不能使用该机关",
    ErrorCodeId = 52026
  },
  [52027] = {
    ContentEN = "Failed to create regional channel",
    ContentES = "No se pudo crear el canal regional",
    ContentFR = "Échec de la création du canal des zones en coop",
    ContentJP = "エリアチャンネルの作成に失敗しました",
    ContentKR = "구역 채널 생성에 실패했습니다.",
    ContentTC = "區域頻道創建失敗",
    ErrorCodeContent = "区域频道创建失败",
    ErrorCodeId = 52027
  },
  [52028] = {
    ContentEN = "Regional channel is full",
    ContentES = "El canal regional está lleno",
    ContentFR = "Canal des zones en coop complet",
    ContentJP = "エリアチャンネルが満員です",
    ContentKR = "구역 채널이 가득 찼습니다.",
    ContentTC = "區域頻道已滿",
    ErrorCodeContent = "区域频道已满",
    ErrorCodeId = 52028
  },
  [52029] = {
    ContentEN = "Weapon type not displayed in co-op instances",
    ContentES = "El tipo de arma no se muestra en instancias cooperativas regionales",
    ContentFR = "Type d’arme non affiché dans les zones en coop",
    ContentJP = "エリア連携画面では武器タイプは表示されません",
    ContentKR = "구역 멀티 차원에 무기 유형이 표시되지 않습니다.",
    ContentTC = "區域聯機位面不顯示武器類型",
    ErrorCodeContent = "区域联机位面不显示武器类型",
    ErrorCodeId = 52029
  },
  [52030] = {
    ContentEN = "Switching channels too frequently",
    ContentES = "Cambias de canal con demasiada frecuencia",
    ContentFR = "Changement de canal trop fréquent",
    ContentJP = "チャンネルの切り替えが頻繁すぎます",
    ContentKR = "채널 변경이 너무 빈번합니다.",
    ContentTC = "頻道切換頻繁",
    ErrorCodeContent = "频道切换频繁",
    ErrorCodeId = 52030
  },
  [52031] = {
    ContentEN = "Regional channel does not exist",
    ContentES = "Este canal regional no existe",
    ContentFR = "Canal des zones en coop introuvable",
    ContentJP = "このエリアチャンネルは存在しません",
    ContentKR = "해당 구역 채널이 존재하지 않습니다.",
    ContentTC = "該區域頻道不存在",
    ErrorCodeContent = "该区域频道不存在",
    ErrorCodeId = 52031
  },
  [52032] = {
    ContentEN = "Already in this regional channel",
    ContentES = "Ya estás en este canal regional",
    ContentFR = "Déjà présent dans ce canal des zones en coop",
    ContentJP = "すでにこのエリアチャンネルにいます",
    ContentKR = "이미 해당 구역 채널에 있습니다.",
    ContentTC = "已在該區域頻道",
    ErrorCodeContent = "已在该区域频道",
    ErrorCodeId = 52032
  },
  [53001] = {
    ContentEN = "Commission type is not Trial",
    ContentES = "El tipo de comisión no es de prueba",
    ContentFR = "Ce type de mission n’est pas un mode d’essai",
    ContentJP = "ステージタイプがトライアルではありません。",
    ContentKR = "데모 플레이 유형의 스테이지가 아닙니다.",
    ContentTC = "副本類型不為試玩類型",
    ErrorCodeContent = "副本类型不为试玩类型",
    ErrorCodeId = 53001
  },
  [53002] = {
    ContentEN = "Trial event does not exist",
    ContentES = "El evento de prueba no existe",
    ContentFR = "Événement d’essai inexistant",
    ContentJP = "テストプレイイベントは存在しません",
    ContentKR = "데모 플레이 이벤트가 존재하지 않습니다.",
    ContentTC = "試玩活動不存在",
    ErrorCodeContent = "试玩活动不存在",
    ErrorCodeId = 53002
  },
  [53003] = {
    ContentEN = "Trial event has not started",
    ContentES = "El evento de prueba no ha comenzado",
    ContentFR = "L’événement d’essai n’a pas commencé",
    ContentJP = "テストプレイイベント未開放",
    ContentKR = "데모 플레이 이벤트가 시작되지 않았습니다.",
    ContentTC = "試玩活動未開啟",
    ErrorCodeContent = "试玩活动未开启",
    ErrorCodeId = 53003
  },
  [53004] = {
    ContentEN = "Rewards have already been claimed",
    ContentES = "Recompensas ya reclamadas",
    ContentFR = "Récompenses déjà réclamées",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "已經領取獎勵",
    ErrorCodeContent = "已经领取奖励",
    ErrorCodeId = 53004
  },
  [53005] = {
    ContentEN = "Trial event is not completed",
    ContentES = "El evento de prueba no está completado",
    ContentFR = "Événement d’essai non terminé",
    ContentJP = "テストプレイイベント未完了",
    ContentKR = "데모 플레이 이벤트를 완료하지 않았습니다.",
    ContentTC = "試玩活動未完成",
    ErrorCodeContent = "试玩活动未完成",
    ErrorCodeId = 53005
  },
  [54001] = {
    ContentEN = "Verification failed",
    ContentES = "Error de verificación",
    ContentFR = "Échec de la vérification",
    ContentJP = "チェック失敗",
    ContentKR = "검사에 실패했습니다.",
    ContentTC = "校驗失敗",
    ErrorCodeContent = "校验失败",
    ErrorCodeId = 54001
  },
  [54002] = {
    ContentEN = "Verification failed",
    ContentES = "Error de verificación",
    ContentFR = "Échec de la vérification",
    ContentJP = "チェック失敗",
    ContentKR = "검사에 실패했습니다.",
    ContentTC = "校驗失敗",
    ErrorCodeContent = "校验失败",
    ErrorCodeId = 54002
  },
  [54003] = {
    ContentEN = "Verification failed",
    ContentES = "Error de verificación",
    ContentFR = "Échec de la vérification",
    ContentJP = "チェック失敗",
    ContentKR = "검사에 실패했습니다.",
    ContentTC = "校驗失敗",
    ErrorCodeContent = "校验失败",
    ErrorCodeId = 54003
  },
  [55001] = {
    ContentEN = "Collection entry not found",
    ContentES = "Entrada de colección no encontrada",
    ContentFR = "Entrée d’archives introuvable",
    ContentJP = "図鑑が見つかりません",
    ContentKR = "도감이 존재하지 않습니다.",
    ContentTC = "圖鑒不存在",
    ErrorCodeContent = "图鉴不存在",
    ErrorCodeId = 55001
  },
  [55002] = {
    ContentEN = "Invalid number of collection entries",
    ContentES = "Número de entradas de colección inválido",
    ContentFR = "Nombre d’entrées d’archives incorrect",
    ContentJP = "図鑑の数エラー",
    ContentKR = "도감 수량에 오류가 있습니다.",
    ContentTC = "圖鑒數量錯誤",
    ErrorCodeContent = "图鉴数量错误",
    ErrorCodeId = 55002
  },
  [55003] = {
    ContentEN = "Collection rewards already claimed",
    ContentES = "Recompensas de colección ya reclamadas",
    ContentFR = "Récompense d’archives déjà réclamée",
    ContentJP = "図鑑の報酬受取済み",
    ContentKR = "이미 도감 보상을 획득했습니다.",
    ContentTC = "圖鑒獎勵已獲取",
    ErrorCodeContent = "图鉴奖励已获取",
    ErrorCodeId = 55003
  },
  [55004] = {
    ContentEN = "Glamour Gallery does not exist",
    ContentES = "Galería de esplendor inexistente",
    ContentFR = "Galerie d’éclat inexistante",
    ContentJP = "外見ギャラリーが見つかりません",
    ContentKR = "빛나는 진열실이 존재하지 않습니다.",
    ContentTC = "華彩陳列室不存在",
    ErrorCodeContent = "华彩陈列室不存在",
    ErrorCodeId = 55004
  },
  [55005] = {
    ContentEN = "Incorrect reward information",
    ContentES = "Información de recompensa no válida",
    ContentFR = "Informations de récompense invalides",
    ContentJP = "報酬データにエラー発生",
    ContentKR = "보상 정보에 오류가 있습니다.",
    ContentTC = "獎勵信息有誤",
    ErrorCodeContent = "奖励信息有误",
    ErrorCodeId = 55005
  },
  [55006] = {
    ContentEN = "Reward claim requirements not met",
    ContentES = "No se cumplen las condiciones para reclamar la recompensa",
    ContentFR = "Conditions de récupération de la récompense non remplies",
    ContentJP = "報酬受取条件を満たしていません",
    ContentKR = "보상 수령 조건을 만족하지 않습니다.",
    ContentTC = "不滿足獎勵領取要求",
    ErrorCodeContent = "不满足奖励领取要求",
    ErrorCodeId = 55006
  },
  [55007] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 55007
  },
  [55008] = {
    ContentEN = "Error in Glamour Score acquisition",
    ContentES = "Error al obtener los puntos de esplendor",
    ContentFR = "Erreur lors de l’obtention du score d’éclat",
    ContentJP = "外見スコアデータにエラー発生",
    ContentKR = "찬란도 획득에 오류가 있습니다.",
    ContentTC = "獲取華彩值有誤",
    ErrorCodeContent = "获取华彩值有误",
    ErrorCodeId = 55008
  },
  [55009] = {
    ContentEN = "Reward does not exist",
    ContentES = "Recompensa inexistente",
    ContentFR = "Récompense de score d’éclat inexistante",
    ContentJP = "報酬が見つかりません",
    ContentKR = "보상이 존재하지 않습니다.",
    ContentTC = "獎勵不存在",
    ErrorCodeContent = "奖励不存在",
    ErrorCodeId = 55009
  },
  [55010] = {
    ContentEN = "Reward claim requirements not met",
    ContentES = "No se cumplen las condiciones para reclamar la recompensa",
    ContentFR = "Conditions de récupération de la récompense non remplies",
    ContentJP = "報酬受取条件を満たしていません",
    ContentKR = "보상 수령 조건을 만족하지 않습니다.",
    ContentTC = "不滿足獎勵領取要求",
    ErrorCodeContent = "不满足奖励领取要求",
    ErrorCodeId = 55010
  },
  [55011] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 55011
  },
  [56001] = {
    ContentEN = "Invalid or missing fishing spot parameters",
    ContentES = "Parámetros del punto de pesca inválidos o inexistentes",
    ContentFR = "Paramètres du point de pêche invalides ou inexistants",
    ContentJP = "釣り場データエラー",
    ContentKR = "낚시 포인트 파라미터 오류, 존재하지 않습니다.",
    ContentTC = "釣魚點參數有誤不存在",
    ErrorCodeContent = "钓鱼点参数有误不存在",
    ErrorCodeId = 56001
  },
  [56002] = {
    ContentEN = "Invalid or missing rod parameters",
    ContentES = "Parámetros de la caña de pescar inválidos o inexistentes",
    ContentFR = "Paramètres de la canne à pêche invalides ou inexistants",
    ContentJP = "釣り竿データエラー",
    ContentKR = "낚싯대 파라미터 오류, 존재하지 않습니다.",
    ContentTC = "魚竿參數有誤不存在",
    ErrorCodeContent = "鱼竿参数有误不存在",
    ErrorCodeId = 56002
  },
  [56003] = {
    ContentEN = "Invalid or missing bait parameters",
    ContentES = "Parámetros del cebo de pesca inválidos o inexistentes",
    ContentFR = "Paramètres de l’appât invalides ou inexistants",
    ContentJP = "エサデータエラー",
    ContentKR = "미끼 파라미터 오류, 존재하지 않습니다.",
    ContentTC = "魚餌參數有誤不存在",
    ErrorCodeContent = "鱼饵参数有误不存在",
    ErrorCodeId = 56003
  },
  [56004] = {
    ContentEN = "All fish caught at the fishing spot",
    ContentES = "Todos los peces en el punto de pesca han sido capturados",
    ContentFR = "Plus aucun poisson disponible sur ce point de pêche",
    ContentJP = "釣り場に魚がいません",
    ContentKR = "낚시 포인트의 물고기를 전부 낚았습니다.",
    ContentTC = "釣魚點魚已釣完",
    ErrorCodeContent = "钓鱼点鱼已钓完",
    ErrorCodeId = 56004
  },
  [56005] = {
    ContentEN = "Fishing achievement not found",
    ContentES = "Logro de pesca no encontrado",
    ContentFR = "Succès de pêche inexistant",
    ContentJP = " 釣りのアチーブメントが存在しません",
    ContentKR = "낚시 업적이 존재하지 않습니다.",
    ContentTC = "釣魚成就不存在",
    ErrorCodeContent = "钓鱼成就不存在",
    ErrorCodeId = 56005
  },
  [56006] = {
    ContentEN = "Fishing achievement not completed",
    ContentES = "No se completó el logro de pesca",
    ContentFR = "Succès de pêche non complété",
    ContentJP = " 釣りのアチーブメントが未達成です",
    ContentKR = "낚시 업적을 달성하지 못했습니다.",
    ContentTC = "釣魚成就未完成",
    ErrorCodeContent = "钓鱼成就未完成",
    ErrorCodeId = 56006
  },
  [56007] = {
    ContentEN = "Fishing achievement reward already claimed",
    ContentES = "Recompensa del logro de pesca ya reclamada",
    ContentFR = "Récompense de succès de pêche déjà récupérée",
    ContentJP = " 釣りのアチーブメント報酬を受取済みです",
    ContentKR = "낚시 업적 보상을 이미 수령했습니다.",
    ContentTC = "釣魚成就獎勵已領取",
    ErrorCodeContent = "钓鱼成就奖励已领取",
    ErrorCodeId = 56007
  },
  [56008] = {
    ContentEN = "Fish size not found",
    ContentES = "Tamaño del pez no encontrado",
    ContentFR = "Taille de poisson inexistante",
    ContentJP = "魚のサイズが存在しません",
    ContentKR = "낚시 크기가 존재하지 않습니다.",
    ContentTC = "釣魚尺寸不存在",
    ErrorCodeContent = "钓鱼尺寸不存在",
    ErrorCodeId = 56008
  },
  [56009] = {
    ContentEN = "Fish resource already locked",
    ContentES = "Recurso de pesca bloqueado",
    ContentFR = "Ressource de poisson déjà verrouillée",
    ContentJP = "魚はロック状態です",
    ContentKR = "물고기 리소스가 이미 잠겼습니다.",
    ContentTC = "魚資源已經上鎖",
    ErrorCodeContent = "鱼资源已经上解锁",
    ErrorCodeId = 56009
  },
  [56010] = {
    ContentEN = "Fish resource already unlocked",
    ContentES = "Recurso de pesca desbloqueado",
    ContentFR = "Ressource de poisson déjà déverrouillée",
    ContentJP = "魚はロック解除可能状態です",
    ContentKR = "물고기 리소스가 이미 해제되었습니다.",
    ContentTC = "魚資源已經解鎖",
    ErrorCodeContent = "鱼资源已经解锁",
    ErrorCodeId = 56010
  },
  [57001] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 57001
  },
  [57002] = {
    ContentEN = "Reward not currently available",
    ContentES = "Recompensa no disponible actualmente",
    ContentFR = "Récompense indisponible",
    ContentJP = "報酬は受取できません",
    ContentKR = "보상을 수령할 수 없습니다.",
    ContentTC = "獎勵不可領取",
    ErrorCodeContent = "奖励不可领取",
    ErrorCodeId = 57002
  },
  [58001] = {
    ContentEN = "Deduction failed",
    ContentES = "Deducción fallida",
    ContentFR = "Déduction échouée",
    ContentJP = "推理失敗",
    ContentKR = "추리에 실패했습니다.",
    ContentTC = "推理失敗",
    ErrorCodeContent = "推理失败",
    ErrorCodeId = 58001
  },
  [58002] = {
    ContentEN = "Submission failed",
    ContentES = "Envío fallido",
    ContentFR = "Échec de la soumission",
    ContentJP = "提出失敗",
    ContentKR = "제출에 실패했습니다.",
    ContentTC = "提交失敗",
    ErrorCodeContent = "提交失败",
    ErrorCodeId = 58002
  },
  [58003] = {
    ContentEN = "Clue not found",
    ContentES = "Pista no encontrada",
    ContentFR = "Indice introuvable",
    ContentJP = "手がかりが存在しません",
    ContentKR = "단서가 존재하지 않습니다.",
    ContentTC = "線索不存在",
    ErrorCodeContent = "线索不存在",
    ErrorCodeId = 58003
  },
  [58004] = {
    ContentEN = "No result found",
    ContentES = "No se encontró ningún resultado",
    ContentFR = "Aucun résultat",
    ContentJP = "結果がありません",
    ContentKR = "결과가 없습니다.",
    ContentTC = "無結果",
    ErrorCodeContent = "无结果",
    ErrorCodeId = 58004
  },
  [58005] = {
    ContentEN = "No issue detected",
    ContentES = "No se detectaron problemas",
    ContentFR = "Aucune question en cours",
    ContentJP = "問題が存在しません",
    ContentKR = "문제가 없습니다.",
    ContentTC = "無問題",
    ErrorCodeContent = "无问题",
    ErrorCodeId = 58005
  },
  [59001] = {
    ContentEN = "Lineup index already exists",
    ContentES = "El índice de alineación ya existe",
    ContentFR = "Index de composition déjà existant",
    ContentJP = "指定された編成インデックスは既に存在しています",
    ContentKR = "라인업 인덱스가 이미 존재합니다.",
    ContentTC = "陣容索引已存在",
    ErrorCodeContent = "阵容索引已存在",
    ErrorCodeId = 59001
  },
  [59002] = {
    ContentEN = "Character not found",
    ContentES = "Personaje no encontrado",
    ContentFR = "Ce personnage n’existe pas",
    ContentJP = "キャラクターが見つかりません",
    ContentKR = "캐릭터가 존재하지 않습니다.",
    ContentTC = "角色不存在",
    ErrorCodeContent = "角色不存在",
    ErrorCodeId = 59002
  },
  [59003] = {
    ContentEN = "Demon Wedge setup for character not found",
    ContentES = "Configuración de Cuña Demoníaca del personaje no encontrada",
    ContentFR = "Ensemble de Sceaux démoniaques introuvable pour ce personnage",
    ContentJP = "キャラクターの魔の楔プランが見つかりません",
    ContentKR = "캐릭터의 악마의 쐐기 프리셋이 존재하지 않습니다.",
    ContentTC = "角色魔之楔方案不存在",
    ErrorCodeContent = "角色魔之楔方案不存在",
    ErrorCodeId = 59003
  },
  [59004] = {
    ContentEN = "Melee weapon not found",
    ContentES = "Arma Cuerpo a Cuerpo no encontrada",
    ContentFR = "Arme de mêlée introuvable",
    ContentJP = "この武器が見つかりません",
    ContentKR = "근접 무기가 존재하지 않습니다.",
    ContentTC = "近戰武器不存在",
    ErrorCodeContent = "近战武器不存在",
    ErrorCodeId = 59004
  },
  [59005] = {
    ContentEN = "Demon Wedge setup for melee weapon not found",
    ContentES = "Configuración de Cuña Demoníaca para Arma Cuerpo a Cuerpo no encontrada",
    ContentFR = "Ensemble de Sceaux démoniaques introuvable pour l’arme de mêlée",
    ContentJP = "近接武器の魔の楔プランが見つかりません",
    ContentKR = "근접 무기 악마의 쐐기 프리셋이 존재하지 않습니다.",
    ContentTC = "近戰武器魔之楔方案不存在",
    ErrorCodeContent = "近战武器魔之楔方案不存在",
    ErrorCodeId = 59005
  },
  [59006] = {
    ContentEN = "Ranged weapon not found",
    ContentES = "Arma a Distancia no encontrada",
    ContentFR = "Arme à distance introuvable",
    ContentJP = "この武器が見つかりません",
    ContentKR = "원거리 무기가 존재하지 않습니다.",
    ContentTC = "遠端武器不存在",
    ErrorCodeContent = "远程武器不存在",
    ErrorCodeId = 59006
  },
  [59007] = {
    ContentEN = "Demon Wedge setup for ranged weapon not found",
    ContentES = "Configuración de Cuña Demoníaca para Arma a Distancia no encontrada",
    ContentFR = "Ensemble de Sceaux démoniaques introuvable pour l’arme à distance",
    ContentJP = "遠隔武器の魔の楔プランが見つかりません",
    ContentKR = "원거리 무기 악마의 쐐기 프리셋이 존재하지 않습니다.",
    ContentTC = "遠端武器魔之楔方案不存在",
    ErrorCodeContent = "远程武器魔之楔方案不存在",
    ErrorCodeId = 59007
  },
  [59008] = {
    ContentEN = "Geniemon not found",
    ContentES = "Geniemon no encontrado",
    ContentFR = "Géniemon introuvable",
    ContentJP = "ジェネモンが見つかりません",
    ContentKR = "마령이 존재하지 않습니다.",
    ContentTC = "魔靈不存在",
    ErrorCodeContent = "魔灵不存在",
    ErrorCodeId = 59008
  },
  [59009] = {
    ContentEN = "Tactical Backpack loadout not found",
    ContentES = "Configuración de Mochila táctica no encontrada",
    ContentFR = "Préréglage du Sac tactique introuvable",
    ContentJP = "タクティカルバッグプランが見つかりません",
    ContentKR = "전술 가방 프리셋이 존재하지 않습니다.",
    ContentTC = "戰術背包方案不存在",
    ErrorCodeContent = "战术背包方案不存在",
    ErrorCodeId = 59009
  },
  [59010] = {
    ContentEN = "Combat Partner does not exist",
    ContentES = "Compañero de combate no encontrado",
    ContentFR = "Partenaire de combat inexistant",
    ContentJP = "戦友が存在しません",
    ContentKR = "협력 동료가 존재하지 않습니다.",
    ContentTC = "協戰同伴不存在",
    ErrorCodeContent = "协战同伴不存在",
    ErrorCodeId = 59010
  },
  [59011] = {
    ContentEN = "Weapon not found",
    ContentES = "Arma no encontrada",
    ContentFR = "Arme introuvable",
    ContentJP = "武器が見つかりません",
    ContentKR = "무기가 존재하지 않습니다.",
    ContentTC = "武器不存在",
    ErrorCodeContent = "武器不存在",
    ErrorCodeId = 59011
  },
  [59012] = {
    ContentEN = "Demon Wedge setup for weapon not found",
    ContentES = "Configuración de Cuña Demoníaca del arma no encontrada",
    ContentFR = "Ensemble de Sceaux démoniaques introuvable pour cette arme",
    ContentJP = "武器の魔の楔プランが見つかりません",
    ContentKR = "무기 악마의 쐐기 프리셋이 존재하지 않습니다.",
    ContentTC = "武器魔之楔方案不存在",
    ErrorCodeContent = "武器魔之楔方案不存在",
    ErrorCodeId = 59012
  },
  [59013] = {
    ContentEN = "Lineup index not found",
    ContentES = "Índice de alineación no encontrado",
    ContentFR = "Index de composition introuvable",
    ContentJP = "編成インデックスが見つかりません",
    ContentKR = "라인업 인덱스가 존재하지 않습니다.",
    ContentTC = "陣容索引不存在",
    ErrorCodeContent = "阵容索引不存在",
    ErrorCodeId = 59013
  },
  [59014] = {
    ContentEN = "Invalid index parameters",
    ContentES = "Parámetros de alineación inválidos",
    ContentFR = "Paramètres de composition invalides",
    ContentJP = "編成パラメータが存在しません",
    ContentKR = "라인업 인덱스가 유효하지 않습니다.",
    ContentTC = "陣容參數無效",
    ErrorCodeContent = "阵容参数无效",
    ErrorCodeId = 59014
  },
  [59015] = {
    ContentEN = "Missing lineup parameters",
    ContentES = "Faltan parámetros de alineación",
    ContentFR = "Paramètres de composition manquants",
    ContentJP = "編成に必要なパラメータが不足しています",
    ContentKR = "라인업 파라미터가 부족합니다.",
    ContentTC = "陣容缺少參數",
    ErrorCodeContent = "阵容缺少参数",
    ErrorCodeId = 59015
  },
  [59016] = {
    ContentEN = "Cannot delete the last remaining lineup",
    ContentES = "No se puede eliminar la última alineación",
    ContentFR = "Impossible de supprimer la dernière composition",
    ContentJP = "これ以上編成を削除することはできません",
    ContentKR = "마지막 라인업은 삭제할 수 없습니다.",
    ContentTC = "不能刪除最後一個陣容",
    ErrorCodeContent = "不能删除最后一个阵容",
    ErrorCodeId = 59016
  },
  [59017] = {
    ContentEN = "Lineup capacity exceeded",
    ContentES = "Se superó el límite de alineaciones",
    ContentFR = "Limite de compositions atteinte",
    ContentJP = "編成数が上限に達しました",
    ContentKR = "라인업 수량이 최대치를 초과했습니다.",
    ContentTC = "陣容數量超過上限",
    ErrorCodeContent = "阵容数量超过上限",
    ErrorCodeId = 59017
  },
  [59018] = {
    ContentEN = "Duplicate characters in lineup",
    ContentES = "Hay personajes duplicados en la alineación",
    ContentFR = "Personnages en doublon dans la composition",
    ContentJP = "キャラクターが重複しています",
    ContentKR = "중복된 캐릭터가 존재합니다.",
    ContentTC = "角色存在重複",
    ErrorCodeContent = "角色存在重复",
    ErrorCodeId = 59018
  },
  [59019] = {
    ContentEN = "Invalid weapon tag",
    ContentES = "Etiqueta de arma inválida",
    ContentFR = "Tag d’arme invalide",
    ContentJP = "武器タグが正しくありません",
    ContentKR = "무기 태그에 오류가 있습니다.",
    ContentTC = "武器標簽錯誤",
    ErrorCodeContent = "武器标签错误",
    ErrorCodeId = 59019
  },
  [59020] = {
    ContentEN = "Duplicate weapons in lineup",
    ContentES = "Hay armas duplicadas en la alineación",
    ContentFR = "Armes en doublon dans la composition",
    ContentJP = "武器が重複しています",
    ContentKR = "중복된 무기가 존재합니다.",
    ContentTC = "武器存在重複",
    ErrorCodeContent = "武器存在重复",
    ErrorCodeId = 59020
  },
  [59021] = {
    ContentEN = "Combat Partner does not exist",
    ContentES = "Arma del compañero de combate no encontrada",
    ContentFR = "Partenaire de combat inexistant",
    ContentJP = "戦友が存在しません",
    ContentKR = "협력 동료가 존재하지 않습니다.",
    ContentTC = "協戰同伴不存在",
    ErrorCodeContent = "协战同伴武器不存在",
    ErrorCodeId = 59021
  },
  [60001] = {
    ContentEN = "Character not found",
    ContentES = "Personaje no encontrado",
    ContentFR = "Personnage introuvable",
    ContentJP = "キャラクターが見つかりません",
    ContentKR = "캐릭터가 존재하지 않습니다.",
    ContentTC = "角色不存在",
    ErrorCodeContent = "角色不存在",
    ErrorCodeId = 60001
  },
  [60002] = {
    ContentEN = "Skin not found",
    ContentES = "Aspecto no encontrado",
    ContentFR = "Apparence introuvable",
    ContentJP = "外見が見つかりません",
    ContentKR = "외형이 존재하지 않습니다.",
    ContentTC = "外觀不存在",
    ErrorCodeContent = "外观不存在",
    ErrorCodeId = 60002
  },
  [60004] = {
    ContentEN = "Character showcase already exists",
    ContentES = "Ya existe la presentación del personaje",
    ContentFR = "Présentation de personnage déjà existante",
    ContentJP = "キャラクタープレビューが既に存在します",
    ContentKR = "캐릭터 전시가 이미 존재합니다.",
    ContentTC = "角色展示已存在",
    ErrorCodeContent = "角色展示已存在",
    ErrorCodeId = 60004
  },
  [60005] = {
    ContentEN = "Character showcase not found",
    ContentES = "Presentación del personaje no encontrada",
    ContentFR = "Présentation de personnage introuvable",
    ContentJP = "キャラクタープレビューが存在しません",
    ContentKR = "캐릭터 전시가 존재하지 않습니다.",
    ContentTC = "角色展示不存在",
    ErrorCodeContent = "角色展示不存在",
    ErrorCodeId = 60005
  },
  [60006] = {
    ContentEN = "Maximum number of showcases reached",
    ContentES = "Se alcanzó el número máximo de presentaciones",
    ContentFR = "Nombre maximal de présentations atteint",
    ContentJP = "プレビュー数が上限に達しています",
    ContentKR = "전시 수량이 상한에 도달했습니다.",
    ContentTC = "展示數量已達上限",
    ErrorCodeContent = "展示数量已达上限",
    ErrorCodeId = 60006
  },
  [60007] = {
    ContentEN = "Weapon not found",
    ContentES = "Arma no encontrada",
    ContentFR = "Arme introuvable",
    ContentJP = "武器が見つかりません",
    ContentKR = "무기가 존재하지 않습니다.",
    ContentTC = "武器不存在",
    ErrorCodeContent = "武器不存在",
    ErrorCodeId = 60007
  },
  [60008] = {
    ContentEN = "Weapon showcase already exists",
    ContentES = "Ya existe la presentación del arma",
    ContentFR = "Présentation d’arme déjà existante",
    ContentJP = "武器プレビューが既に存在します",
    ContentKR = "무기 전시가 이미 존재합니다.",
    ContentTC = "武器展示已存在",
    ErrorCodeContent = "武器展示已存在",
    ErrorCodeId = 60008
  },
  [60009] = {
    ContentEN = "Weapon showcase not found",
    ContentES = "Presentación del arma no encontrada",
    ContentFR = "Présentation d’arme introuvable",
    ContentJP = "武器プレビューが存在しません",
    ContentKR = "무기 전시가 존재하지 않습니다.",
    ContentTC = "武器展示不存在",
    ErrorCodeContent = "武器展示不存在",
    ErrorCodeId = 60009
  },
  [60010] = {
    ContentEN = "Player data not found",
    ContentES = "Los datos del jugador no existen",
    ContentFR = "Informations du joueur introuvables",
    ContentJP = "プレイヤー情報が見つかりません",
    ContentKR = "해당 유저의 정보를 검색하지 못했습니다.",
    ContentTC = "未找到該玩家信息",
    ErrorCodeContent = "未找到该玩家信息",
    ErrorCodeId = 60010
  },
  [60012] = {
    ContentEN = "Invalid turret event",
    ContentES = "Evento de torreta inválido",
    ContentFR = "Configuration invalide de l’événement tourelle",
    ContentJP = "砲台イベントエラー",
    ContentKR = "포대 이벤트에 오류가 발생했습니다.",
    ContentTC = "炮台活動錯誤",
    ErrorCodeContent = "炮台活动错误",
    ErrorCodeId = 60012
  },
  [60013] = {
    ContentEN = "Turret event data not found",
    ContentES = "Información sobre el evento de torreta no encontrada",
    ContentFR = "Données de l’événement tourelle introuvables",
    ContentJP = "砲台イベントデータが存在しません",
    ContentKR = "포대 이벤트 데이터가 존재하지 않습니다.",
    ContentTC = "炮台活動數據不存在",
    ErrorCodeContent = "炮台活动数据不存在",
    ErrorCodeId = 60013
  },
  [60014] = {
    ContentEN = "Turret event stage data not found",
    ContentES = "Datos del nivel del evento de torreta no encontrados",
    ContentFR = "Données de niveau de l’événement tourelle introuvables",
    ContentJP = "砲台ステージデータが存在しません",
    ContentKR = "포대 스테이지 데이터가 존재하지 않습니다.",
    ContentTC = "炮台關卡數據不存在",
    ErrorCodeContent = "炮台关卡数据不存在",
    ErrorCodeId = 60014
  },
  [60015] = {
    ContentEN = "Prerequisite stage for turret event not completed",
    ContentES = "No se ha completado el nivel previo del evento de torreta",
    ContentFR = "Niveau préalable de l’événement tourelle non complété",
    ContentJP = "砲台の前提ステージをクリアしていません",
    ContentKR = "선행 포대 스테이지를 클리어하지 못했습니다.",
    ContentTC = "炮台關卡前置關卡未通關",
    ErrorCodeContent = "炮台关卡前置关卡未通关",
    ErrorCodeId = 60015
  },
  [61001] = {
    ContentEN = "Monthly Pass not activated",
    ContentES = "Pase mensual no activado",
    ContentFR = "Pass mensuel non activé",
    ContentJP = "月額利用料が未開放です",
    ContentKR = "월간 카드가 오픈되지 않았습니다.",
    ContentTC = "月卡未開啟",
    ErrorCodeContent = "月卡未开启",
    ErrorCodeId = 61001
  },
  [61002] = {
    ContentEN = "Monthly Pass purchase limit reached",
    ContentES = "Límite de compra del Pase mensual alcanzado",
    ContentFR = "Limite d’achat du Pass mensuel atteinte",
    ContentJP = "月額利用料の購入回数が上限に達しました",
    ContentKR = "월간 카드 구매 횟수가 상한에 도달했습니다.",
    ContentTC = "月卡購買次數達到上限",
    ErrorCodeContent = "月卡购买次数达到上限",
    ErrorCodeId = 61002
  },
  [61003] = {
    ContentEN = "No product data found for Monthly Pass",
    ContentES = "No se encontraron datos del producto del Pase mensual",
    ContentFR = "Données du produit du Pass mensuel introuvables",
    ContentJP = "月額利用料商品情報がありません",
    ContentKR = "월간 카드 상품 정보가 없습니다.",
    ContentTC = "月卡沒有商品信息",
    ErrorCodeContent = "月卡没有商品信息",
    ErrorCodeId = 61003
  },
  [62001] = {
    ContentEN = "Invalid quest type",
    ContentES = "Tipo de misión inválido",
    ContentFR = "Type de quête invalide",
    ContentJP = "クエストタイプエラー",
    ContentKR = "퀘스트 유형에 오류가 있습니다.",
    ContentTC = "任務類型錯誤",
    ErrorCodeContent = "任务类型错误",
    ErrorCodeId = 62001
  },
  [62002] = {
    ContentEN = "Invalid quest ID",
    ContentES = "ID de misión inválido",
    ContentFR = "ID de quête invalide",
    ContentJP = "クエストIDエラー",
    ContentKR = "퀘스트 ID에 오류가 있습니다.",
    ContentTC = "任務ID錯誤",
    ErrorCodeContent = "任务ID错误",
    ErrorCodeId = 62002
  },
  [62003] = {
    ContentEN = "Quest not yet completed",
    ContentES = "Misión no completada",
    ContentFR = "Quête non terminée",
    ContentJP = "クエスト未完了",
    ContentKR = "퀘스트가 완료되지 않았습니다.",
    ContentTC = "任務未完成",
    ErrorCodeContent = "任务未完成",
    ErrorCodeId = 62003
  },
  [62004] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 62004
  },
  [62005] = {
    ContentEN = "Invalid Bard's Tome level",
    ContentES = "Nivel de Tomo del bardo inválido",
    ContentFR = "Niveau de la Ballade du Ménestrel incorrect",
    ContentJP = "詩歌集レベルエラー",
    ContentKR = "음유 시집 레벨에 오류가 있습니다.",
    ContentTC = "吟遊詩集等級錯誤",
    ErrorCodeContent = "吟游诗集等级错误",
    ErrorCodeId = 62005
  },
  [62006] = {
    ContentEN = "Invalid Bard's Tome season",
    ContentES = "Temporada del Tomo del bardo inválida",
    ContentFR = "Saison de la Ballade du Ménestrel incorrect",
    ContentJP = "詩歌集のシーズンエラー",
    ContentKR = "음유 시집 버전에 오류가 있습니다.",
    ContentTC = "吟遊詩集期數錯誤",
    ErrorCodeContent = "吟游诗集期数错误",
    ErrorCodeId = 62006
  },
  [62007] = {
    ContentEN = "Binding Design not yet unlocked",
    ContentES = "Diseño de encuadernación no desbloqueado",
    ContentFR = "Édition non débloqué",
    ContentJP = "装飾スタイルロック中",
    ContentKR = "장정 옵션이 잠겨 있습니다.",
    ContentTC = "裝幀方案未解鎖",
    ErrorCodeContent = "装帧方案未解锁",
    ErrorCodeId = 62007
  },
  [62008] = {
    ContentEN = "Level requirement not met",
    ContentES = "Nivel requerido no alcanzado",
    ContentFR = "Niveau insuffisant",
    ContentJP = "レベル不足",
    ContentKR = "레벨이 부족합니다.",
    ContentTC = "等級未滿足",
    ErrorCodeContent = "等级未满足",
    ErrorCodeId = 62008
  },
  [62009] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 62009
  },
  [62010] = {
    ContentEN = "Bard's Tome not found",
    ContentES = "Tomo del bardo no encontrado",
    ContentFR = "Ballade du Ménestrel introuvable",
    ContentJP = "詩歌集が見つかりません",
    ContentKR = "음유 시집이 존재하지 않습니다.",
    ContentTC = "吟遊詩集不存在",
    ErrorCodeContent = "吟游诗集不存在",
    ErrorCodeId = 62010
  },
  [62011] = {
    ContentEN = "Geniemon already claimed",
    ContentES = "Geniemon ya reclamado",
    ContentFR = "Géniemon déjà réclamé",
    ContentJP = "ジェネモン受取済み",
    ContentKR = "이미 마령을 수령했습니다.",
    ContentTC = "魔靈已領取",
    ErrorCodeContent = "魔灵已领取",
    ErrorCodeId = 62011
  },
  [62012] = {
    ContentEN = "Previous Bard's Tome not found",
    ContentES = "Tomo del bardo anterior no encontrado",
    ContentFR = "Ballade du Ménestrel précédente introuvable",
    ContentJP = "前回の詩歌集が見つかりません",
    ContentKR = "이전 버전의 음유 시집이 존재하지 않습니다.",
    ContentTC = "上一期吟遊詩集不存在",
    ErrorCodeContent = "上一期吟游诗集不存在",
    ErrorCodeId = 62012
  },
  [62013] = {
    ContentEN = "Geniemon not found",
    ContentES = "Geniemon no encontrado",
    ContentFR = "Géniemon introuvable",
    ContentJP = "ジェネモンが見つかりません",
    ContentKR = "마령이 존재하지 않습니다.",
    ContentTC = "魔靈不存在",
    ErrorCodeContent = "魔灵不存在",
    ErrorCodeId = 62013
  },
  [62014] = {
    ContentEN = "Purchase validation failed",
    ContentES = "Falló la validación de compra",
    ContentFR = "Échec de la validation d’achat",
    ContentJP = "購入確認に失敗しました",
    ContentKR = "구매 확인에 실패했습니다.",
    ContentTC = "購買檢查失敗",
    ErrorCodeContent = "购买检查失败",
    ErrorCodeId = 62014
  },
  [62015] = {
    ContentEN = "Insufficient resources for purchase",
    ContentES = "Recursos insuficientes para la compra",
    ContentFR = "Ressources insuffisantes pour l’achat",
    ContentJP = "資源が不足しています",
    ContentKR = "구매한 재료가 부족합니다.",
    ContentTC = "購買資源不足",
    ErrorCodeContent = "购买资源不足",
    ErrorCodeId = 62015
  },
  [63001] = {
    ContentEN = "Failed to generate order",
    ContentES = "No se pudo generar el pedido",
    ContentFR = "Échec de la génération de la commande",
    ContentJP = "オーダーの生成に失敗しました",
    ContentKR = "주문 생성에 실패했습니다.",
    ContentTC = "訂單生成失敗",
    ErrorCodeContent = "订单生成失败",
    ErrorCodeId = 63001
  },
  [63002] = {
    ContentEN = "Recharge item not found",
    ContentES = "Objetos de recarga no encontrados",
    ContentFR = "Objet de recharge introuvable",
    ContentJP = " 決済商品は存在しません",
    ContentKR = "충전 아이템이 존재하지 않습니다.",
    ContentTC = "充值道具不存在",
    ErrorCodeContent = "充值道具不存在",
    ErrorCodeId = 63002
  },
  [63003] = {
    ContentEN = "Order failed",
    ContentES = "Error en el pedido",
    ContentFR = "Échec de la commande",
    ContentJP = "オーダー失敗",
    ContentKR = "주문에 실패했습니다.",
    ContentTC = "訂單失敗",
    ErrorCodeContent = "订单失败",
    ErrorCodeId = 63003
  },
  [63004] = {
    ContentEN = "Item cannot be purchased",
    ContentES = "No se puede adquirir este objeto",
    ContentFR = "Cet objet ne peut pas être acheté",
    ContentJP = " このアイテムは購入できません",
    ContentKR = "아이템을 구매할 수 없습니다.",
    ContentTC = "道具不可購買",
    ErrorCodeContent = "道具不可购买",
    ErrorCodeId = 63004
  },
  [63005] = {
    ContentEN = "Order processing",
    ContentES = "El pedido se está procesando",
    ContentFR = "Commande en cours de traitement",
    ContentJP = "オーダーを処理中です",
    ContentKR = "주문을 처리 중입니다.",
    ContentTC = "訂單正在處理中",
    ErrorCodeContent = "订单正在处理中",
    ErrorCodeId = 63005
  },
  [64001] = {
    ContentEN = "Demon Wedge handbook task not found",
    ContentES = "Misión del manual de la Cuña Demoníaca no encontrada",
    ContentFR = "Tâche du Manuel des Sceaux démoniaques inexistante",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼が見つかりません",
    ContentKR = "악마의 쐐기 수첩 퀘스트가 존재하지 않습니다.",
    ContentTC = "魔之楔手冊任務不存在",
    ErrorCodeContent = "魔之楔手册任务不存在",
    ErrorCodeId = 64001
  },
  [64002] = {
    ContentEN = "Demon Wedge handbook task not completed",
    ContentES = "Misión del manual de la Cuña Demoníaca no completada",
    ContentFR = "Tâche du Manuel des Sceaux démoniaques non complétée",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼が未完了",
    ContentKR = "악마의 쐐기 수첩 퀘스트가 완료되지 않았습니다.",
    ContentTC = "魔之楔手冊任務未完成",
    ErrorCodeContent = "魔之楔手册任务未完成",
    ErrorCodeId = 64002
  },
  [64003] = {
    ContentEN = "Demon Wedge handbook task reward already claimed",
    ContentES = "Recompensa de la misión del manual de la Cuña Demoníaca ya reclamada",
    ContentFR = "Récompense de tâche du Manuel des Sceaux démoniaques déjà récupérée",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼報酬は受取済みです",
    ContentKR = "악마의 쐐기 수첩 퀘스트 보상을 이미 수령했습니다.",
    ContentTC = "魔之楔手冊任務獎勵已領取",
    ErrorCodeContent = "魔之楔手册任务奖励已领取",
    ErrorCodeId = 64003
  },
  [64004] = {
    ContentEN = "Demon Wedge handbook task not unlocked",
    ContentES = "Misión del manual de la Cuña Demoníaca no desbloqueada",
    ContentFR = "Tâche du Manuel des Sceaux démoniaques non débloquée",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼未開放",
    ContentKR = "악마의 쐐기 수첩 퀘스트가 해제되지 않았습니다.",
    ContentTC = "魔之楔手冊任務未解鎖",
    ErrorCodeContent = "魔之楔手册任务未解锁",
    ErrorCodeId = 64004
  },
  [64005] = {
    ContentEN = "Demon Wedge handbook task phase not found",
    ContentES = "Fase de la misión del manual de la Cuña Demoníaca no encontrada",
    ContentFR = "Phase de tâche du Manuel des Sceaux démoniaques introuvable",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼段階が見つかりません",
    ContentKR = "악마의 쐐기 수첩 퀘스트 단계가 존재하지 않습니다.",
    ContentTC = "魔之楔手冊任務階段不存在",
    ErrorCodeContent = "魔之楔手册任务阶段不存在",
    ErrorCodeId = 64005
  },
  [64006] = {
    ContentEN = "Demon Wedge handbook task phase reward already claimed",
    ContentES = "Recompensa de la fase de la misión del manual de la Cuña Demoníaca ya reclamada",
    ContentFR = "Récompenses d’étape du Manuel des Sceaux démoniaques déjà récupérée",
    ContentJP = "ノクトボイジャー手帳の魔の楔依頼段階報酬は受取済みです",
    ContentKR = "악마의 쐐기 수첩 퀘스트 단계 보상을 이미 수령했습니다.",
    ContentTC = "魔之楔手冊任務階段獎勵已領取",
    ErrorCodeContent = "魔之楔手册任务阶段奖励已领取",
    ErrorCodeId = 64006
  },
  [65001] = {
    ContentEN = "Event not found",
    ContentES = "Evento no encontrado",
    ContentFR = "Événement introuvable",
    ContentJP = "イベントが見つかりません",
    ContentKR = "이벤트가 존재하지 않습니다.",
    ContentTC = "活動不存在",
    ErrorCodeContent = "活动不存在",
    ErrorCodeId = 65001
  },
  [65002] = {
    ContentEN = "Invalid resource submitted",
    ContentES = "Recurso enviado inválido",
    ContentFR = "Ressource soumise invalide",
    ContentJP = "リソースの提出エラー",
    ContentKR = "제출한 재료에 오류가 있습니다.",
    ContentTC = "提交資源錯誤",
    ErrorCodeContent = "提交资源错误",
    ErrorCodeId = 65002
  },
  [65003] = {
    ContentEN = "Insufficient resources submitted",
    ContentES = "Recursos enviados insuficientes",
    ContentFR = "Ressources soumises insuffisantes",
    ContentJP = "資源が不足しています",
    ContentKR = "제출한 재료가 부족합니다.",
    ContentTC = "提交資源不足",
    ErrorCodeContent = "提交资源不足",
    ErrorCodeId = 65003
  },
  [65004] = {
    ContentEN = "Final reward already claimed",
    ContentES = "Recompensa final ya reclamada",
    ContentFR = "Récompense finale déjà réclamée",
    ContentJP = "最終報酬受取済み",
    ContentKR = "이미 최종 보상을 수령했습니다.",
    ContentTC = "最終獎勵已領取",
    ErrorCodeContent = "最终奖励已领取",
    ErrorCodeId = 65004
  },
  [66001] = {
    ContentEN = "Reward not found",
    ContentES = "Recompensa no encontrada",
    ContentFR = "Récompense introuvable",
    ContentJP = "報酬が見つかりません",
    ContentKR = "보상이 존재하지 않습니다.",
    ContentTC = "獎勵不存在",
    ErrorCodeContent = "奖励不存在",
    ErrorCodeId = 66001
  },
  [66002] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 66002
  },
  [66003] = {
    ContentEN = "Event has not started",
    ContentES = "El evento aún no ha comenzado",
    ContentFR = "L’événement n’a pas commencé",
    ContentJP = "イベント未開放",
    ContentKR = "이벤트가 오픈되지 않았습니다.",
    ContentTC = "活動未開啟",
    ErrorCodeContent = "活动未开启",
    ErrorCodeId = 66003
  },
  [66004] = {
    ContentEN = "Final reward already claimed",
    ContentES = "Nivel de Rango de Aventura insuficiente",
    ContentFR = "Récompense finale déjà réclamée",
    ContentJP = "最終報酬受取済み",
    ContentKR = "최종 보상을 이미 수령했습니다.",
    ContentTC = "最終獎勵已領取",
    ErrorCodeContent = "历练等级不足",
    ErrorCodeId = 66004
  },
  [67001] = {
    ContentEN = "Quest not found",
    ContentES = "Misión no encontrada",
    ContentFR = "Quête introuvable",
    ContentJP = "クエストが見つかりません",
    ContentKR = "퀘스트가 존재하지 않습니다.",
    ContentTC = "任務不存在",
    ErrorCodeContent = "任务不存在",
    ErrorCodeId = 67001
  },
  [67002] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 67002
  },
  [67003] = {
    ContentEN = "Quest not yet completed",
    ContentES = "Misión no completada",
    ContentFR = "Quête non terminée",
    ContentJP = "クエスト未完了",
    ContentKR = "퀘스트가 완료되지 않았습니다.",
    ContentTC = "任務未完成",
    ErrorCodeContent = "任务未完成",
    ErrorCodeId = 67003
  },
  [68001] = {
    ContentEN = "Friendly Games event does not exist",
    ContentES = "El evento Juegos amistosos no existe",
    ContentFR = "Jeux de l’Amitié inexistant",
    ContentJP = "「平和な賭け事」イベントが見つかりません",
    ContentKR = "문명 대결 이벤트가 존재하지 않습니다.",
    ContentTC = "文明博弈活動不存在",
    ErrorCodeContent = "文明博弈活动不存在",
    ErrorCodeId = 68001
  },
  [68002] = {
    ContentEN = "The reward collection period for Friendly Games has ended",
    ContentES = "El período de recompensas de Juegos amistosos terminó",
    ContentFR = "La période de récupération des récompenses de Jeux de l’Amitié est terminée",
    ContentJP = "「平和な賭け事」の報酬の受け取りは終了しました",
    ContentKR = "문명 대결 보상 수령 기간이 종료되었습니다.",
    ContentTC = "文明博弈獎勵領取時間已結束",
    ErrorCodeContent = "文明博弈奖励领取时间已结束",
    ErrorCodeId = 68002
  },
  [68003] = {
    ContentEN = "No available Luno Collections to claim in Friendly Games",
    ContentES = "No hay Luno Collections disponibles en Juegos amistosos",
    ContentFR = "Aucune Collection de Luno à récupérer dans les Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」に受取可能なルーナ族の秘蔵品がありません",
    ContentKR = "문명 대결에 수령 가능한 루나의 보물이 없습니다.",
    ContentTC = "文明博弈沒有皎皎珍藏可領取",
    ErrorCodeContent = "文明博弈没有皎皎珍藏可领取",
    ErrorCodeId = 68003
  },
  [68004] = {
    ContentEN = "No available Luno Points to claim in Friendly Games",
    ContentES = "No hay Luno Points disponibles en Juegos amistosos",
    ContentFR = "Aucun Point Luno à récupérer dans les Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」に受取可能なルーナ族ポイントがありません",
    ContentKR = "문명 대결에 수령 가능한 루나 포인트가 없습니다.",
    ContentTC = "文明博弈沒有皎皎積分可領取",
    ErrorCodeContent = "文明博弈没有皎皎积分可领取",
    ErrorCodeId = 68004
  },
  [68005] = {
    ContentEN = "Friendly Games constant configuration error",
    ContentES = "Error de configuración en Juegos amistosos",
    ContentFR = "Erreur de configuration des constantes des Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」定数設定エラー",
    ContentKR = "문명 대결 상수가 잘못 설정되었습니다.",
    ContentTC = "文明博弈常量配置錯誤",
    ErrorCodeContent = "文明博弈常量配置错误",
    ErrorCodeId = 68005
  },
  [68006] = {
    ContentEN = "No available rewards to claim in Friendly Games",
    ContentES = "No hay recompensas disponibles en Juegos amistosos",
    ContentFR = "Aucune récompense disponible des Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」に受取可能な賭け事報酬がありません",
    ContentKR = "문명 대결에 수령 가능한 대결 보상이 없습니다.",
    ContentTC = "文明博弈沒有博弈獎勵可領取",
    ErrorCodeContent = "文明博弈没有博弈奖励可领取",
    ErrorCodeId = 68006
  },
  [68007] = {
    ContentEN = "Please claim Luno Collections first",
    ContentES = "Reclama primero las Luno Collections",
    ContentFR = "Veuillez d’abord récupérer les Collections Luno",
    ContentJP = "ルーナ族の秘蔵品を受け取ることが必要です",
    ContentKR = "먼저 루나의 보물을 수령해야 합니다.",
    ContentTC = "需要先領取皎皎珍藏",
    ErrorCodeContent = "需要先领取皎皎珍藏",
    ErrorCodeId = 68007
  },
  [68008] = {
    ContentEN = "This game does not exist in Friendly Games",
    ContentES = "Este modo no existe en Juegos amistosos",
    ContentFR = "Ce jeu n’existe pas dans les Jeux de l’Amitié",
    ContentJP = "該当賭け事は「平和な賭け事」に存在しません",
    ContentKR = "문명 대결에 해당 보상이 없습니다.",
    ContentTC = "文明博弈沒有該博弈",
    ErrorCodeContent = "文明博弈没有该博弈",
    ErrorCodeId = 68008
  },
  [68009] = {
    ContentEN = "Incorrect Friendly Games reward values",
    ContentES = "Valores de recompensa incorrectos en Juegos amistosos",
    ContentFR = "Valeur de récompense incorrecte dans les Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」の報酬データにエラー発生",
    ContentKR = "문명 대결의 보상 수치가 잘못되었습니다.",
    ContentTC = "文明博弈的博弈獎勵數值錯誤",
    ErrorCodeContent = "文明博弈的博弈奖励数值错误",
    ErrorCodeId = 68009
  },
  [68010] = {
    ContentEN = "Friendly Games configuration error",
    ContentES = "Error de configuración en Juegos amistosos",
    ContentFR = "Erreur de configuration des Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」の賭け事に設定エラー発生",
    ContentKR = "문명 대결의 대결 구성에 오류가 있습니다.",
    ContentTC = "文明博弈的博弈配置錯誤",
    ErrorCodeContent = "文明博弈的博弈配置错误",
    ErrorCodeId = 68010
  },
  [68011] = {
    ContentEN = "No available Challenge Points to claim in Friendly Games",
    ContentES = "No hay puntos de desafío disponibles en Juegos amistosos",
    ContentFR = "Aucun Point de défi à récupérer dans les Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」に受取可能なチャレンジポイントがありません",
    ContentKR = "문명 대결에 수령 가능한 도전 포인트가 없습니다.",
    ContentTC = "文明博弈沒有挑戰積分可領取",
    ErrorCodeContent = "文明博弈没有挑战积分可领取",
    ErrorCodeId = 68011
  },
  [68012] = {
    ContentEN = "No available Challenge Collection to claim in Friendly Games",
    ContentES = "No hay colecciones de desafío disponibles en Juegos amistosos",
    ContentFR = "Aucune Collection de défi à récupérer dans les Jeux de l’Amitié",
    ContentJP = "「平和な賭け事」に受取可能なチャレンジ秘蔵品がありません",
    ContentKR = "문명 대결에 수령 가능한 도전 보물이 없습니다.",
    ContentTC = "文明博弈沒有挑戰珍藏可領取",
    ErrorCodeContent = "文明博弈没有挑战珍藏可领取",
    ErrorCodeId = 68012
  },
  [68013] = {
    ContentEN = "Friendly Games data does not exist",
    ContentES = "Datos del evento Juegos amistosos no encontrados",
    ContentFR = "Données des Jeux de l’Amitié introuvables",
    ContentJP = "「平和な賭け事」データが存在しません",
    ContentKR = "문명 대결 데이터가 없습니다.",
    ContentTC = "文明博弈數據不存在",
    ErrorCodeContent = "文明博弈数据不存在",
    ErrorCodeId = 68013
  },
  [68014] = {
    ContentEN = "Friendly Games is not open",
    ContentES = "El evento Juegos amistosos no está disponible",
    ContentFR = "Les Jeux de l’Amitié ne sont pas ouverts",
    ContentJP = "イベント「平和な賭け事」未開放",
    ContentKR = "문명 대결이 시작되지 않았습니다.",
    ContentTC = "文明博弈未開啟",
    ErrorCodeContent = "文明博弈未开启",
    ErrorCodeId = 68014
  },
  [68015] = {
    ContentEN = "Friendly Games quest is not completed",
    ContentES = "La misión de Juegos amistosos no está completada",
    ContentFR = "Quête des Jeux de l’Amitié non complétée",
    ContentJP = "「平和な賭け事」クエスト未完了",
    ContentKR = "문명 대결 퀘스트가 완료되지 않았습니다.",
    ContentTC = "文明博弈任務未完成",
    ErrorCodeContent = "文明博弈任务未完成",
    ErrorCodeId = 68015
  },
  [68016] = {
    ContentEN = "Friendly Games quest reward already claimed",
    ContentES = "La recompensa de Juegos amistosos ya fue reclamada",
    ContentFR = "Récompense de quête des Jeux de l’Amitié déjà réclamée",
    ContentJP = "「平和な賭け事」クエスト報酬重複受取",
    ContentKR = "문명 대결 퀘스트 보상 수령 중복",
    ContentTC = "文明博弈任務重複領獎",
    ErrorCodeContent = "文明博弈任务重复领奖",
    ErrorCodeId = 68016
  },
  [69001] = {
    ContentEN = "Invalid parameters",
    ContentES = "Parámetros inválidos en el evento de torreta",
    ContentFR = "Paramètre invalide de l’événement tourelle",
    ContentJP = "砲台イベントデータエラー",
    ContentKR = "포대 이벤트 파라미터가 유효하지 않습니다.",
    ContentTC = "炮台活動無效參數",
    ErrorCodeContent = "炮台活动无效参数",
    ErrorCodeId = 69001
  },
  [69002] = {
    ContentEN = "Incorrect stage type configuration",
    ContentES = "Configuración no válida del tipo de nivel en el evento de torreta",
    ContentFR = "Configuration invalide du type de niveau de l’événement tourelle",
    ContentJP = "砲台イベントのステージタイプが無効です",
    ContentKR = "포대 이벤트 스테이지 유형 설정에 오류가 발생했습니다.",
    ContentTC = "炮台活動關卡類型配置錯誤",
    ErrorCodeContent = "炮台活动关卡类型配置错误",
    ErrorCodeId = 69002
  },
  [69003] = {
    ContentEN = "Turret event mismatch",
    ContentES = "Evento de torreta incompatible",
    ContentFR = "Événement tourelle incompatible",
    ContentJP = "砲台イベントデータが一致していません",
    ContentKR = "포대 이벤트가 매칭되지 않습니다.",
    ContentTC = "炮台活動不匹配",
    ErrorCodeContent = "炮台活动不匹配",
    ErrorCodeId = 69003
  },
  [69004] = {
    ContentEN = "Turret event not active",
    ContentES = "Evento de torreta no activado",
    ContentFR = "Événement tourelle non actif",
    ContentJP = "砲台イベント未開放",
    ContentKR = "포대 이벤트가 오픈되지 않았습니다.",
    ContentTC = "炮台活動未開啟",
    ErrorCodeContent = "炮台活动未开启",
    ErrorCodeId = 69004
  },
  [69005] = {
    ContentEN = "The selected stage not unlocked",
    ContentES = "Nivel seleccionado del evento de torreta no desbloqueado",
    ContentFR = "Niveau sélectionné de l’événement tourelle non débloqué",
    ContentJP = "砲台イベントのステージID未開放",
    ContentKR = "포대 이벤트의 현재 번호 스테이지가 해제되지 않았습니다.",
    ContentTC = "炮台活動當前序號關卡未解鎖",
    ErrorCodeContent = "炮台活动当前序号关卡未解锁",
    ErrorCodeId = 69005
  },
  [69006] = {
    ContentEN = "Invalid score parameter",
    ContentES = "Parámetro de puntuación inválido del evento de torreta",
    ContentFR = "Paramètre de score invalide de l’événement tourelle",
    ContentJP = "砲台イベントのスコアが無効です",
    ContentKR = "포대 이벤트의 포인트 파라미터가 유효하지 않습니다.",
    ContentTC = "炮台活動無效積分參數",
    ErrorCodeContent = "炮台活动无效积分参数",
    ErrorCodeId = 69006
  },
  [69007] = {
    ContentEN = "Reward claim timed out",
    ContentES = "Tiempo de reclamación de recompensa del evento de torreta agotado",
    ContentFR = "Délai de récupération de récompense de l’événement tourelle dépassé",
    ContentJP = "砲台イベントの報酬収集タイムアウト",
    ContentKR = "포대 이벤트의 보상 수령 시간을 초과했습니다.",
    ContentTC = "炮台活動獎勵領取超時",
    ErrorCodeContent = "炮台活动奖励领取超时",
    ErrorCodeId = 69007
  },
  [69008] = {
    ContentEN = "Score prerequisites not met",
    ContentES = "Requisitos de puntuación no cumplidos para el evento de torreta",
    ContentFR = "Conditions de score non remplies pour l’événement tourelle",
    ContentJP = "砲台イベントスコアの条件が満たされていません",
    ContentKR = "포대 이벤트의 포인트 조건을 충족하지 않습니다.",
    ContentTC = "炮台活動積分條件不滿足",
    ErrorCodeContent = "炮台活动积分条件不满足",
    ErrorCodeId = 69008
  },
  [69009] = {
    ContentEN = "Score rewards already claimed",
    ContentES = "Recompensas de puntuación del evento de torreta ya reclamadas",
    ContentFR = "Récompense de score de l’événement tourelle déjà récupérée",
    ContentJP = "砲台イベントのスコア報酬を受取済みです",
    ContentKR = "포대 이벤트 포인트 보상을 이미 수령했습니다.",
    ContentTC = "炮台活動積分獎勵已領取",
    ErrorCodeContent = "炮台活动积分奖励已领取",
    ErrorCodeId = 69009
  },
  [69010] = {
    ContentEN = "No score rewards available to claim",
    ContentES = "No hay recompensas de puntuación disponibles para el evento de torreta",
    ContentFR = "Aucune récompense de score disponible pour l’événement tourelle",
    ContentJP = "砲台イベントのスコア報酬がありません",
    ContentKR = "포대 이벤트에 수령할 수 있는 포인트 보상이 없습니다.",
    ContentTC = "炮台活動沒有積分獎勵可領取",
    ErrorCodeContent = "炮台活动没有积分奖励可领取",
    ErrorCodeId = 69010
  },
  [69011] = {
    ContentEN = "Turret event buff not unlocked",
    ContentES = "Mejora del evento de torreta no desbloqueada",
    ContentFR = "Amélioration non débloquée pour l’événement tourelle",
    ContentJP = "砲台イベントの強化バフが未解放です",
    ContentKR = "포대 이벤트 버프가 해제되지 않았습니다.",
    ContentTC = "炮台活動增益未解鎖",
    ErrorCodeContent = "炮台活动增益未解锁",
    ErrorCodeId = 69011
  },
  [70001] = {
    ContentEN = "Event not found",
    ContentES = "Evento no encontrado",
    ContentFR = "Événement introuvable",
    ContentJP = "アクティビティ条件報酬が存在しません",
    ContentKR = "조건 달성 보상 이벤트가 존재하지 않습니다.",
    ContentTC = "條件發獎活動不存在",
    ErrorCodeContent = "条件发奖活动不存在",
    ErrorCodeId = 70001
  },
  [70002] = {
    ContentEN = "Event not completed",
    ContentES = "Evento no completado",
    ContentFR = "Événement non complété",
    ContentJP = "アクティビティ条件報酬が未達成です",
    ContentKR = "조건 달성 보상 이벤트가 완료되지 않았습니다.",
    ContentTC = "條件發獎活動未完成",
    ErrorCodeContent = "条件发奖活动未完成",
    ErrorCodeId = 70002
  },
  [70003] = {
    ContentEN = "Event reward already claimed",
    ContentES = "Recompensa del evento ya reclamada",
    ContentFR = "Récompense de l’événement déjà récupérée",
    ContentJP = "アクティビティ条件報酬が受け取り済みです",
    ContentKR = "조건 달성 보상 이벤트를 이미 수령했습니다.",
    ContentTC = "條件發獎活動已領取",
    ErrorCodeContent = "条件发奖活动已领取",
    ErrorCodeId = 70003
  },
  [71001] = {
    ContentEN = "Insufficient challenge attempts for limited-time Demon Wedge commission",
    ContentES = "Intentos insuficientes en encargos temporales de Cuña Demoníaca",
    ContentFR = "Nombre de tentatives insuffisant pour la Mission temporaire – Sceau démoniaque",
    ContentJP = "限定魔の楔依頼の挑戦回数が不足しています",
    ContentKR = "기간 한정 악마의 쐐기 의뢰 도전 횟수가 부족합니다.",
    ContentTC = "限時魔之楔委託的挑戰次數不足",
    ErrorCodeContent = "限时魔之楔委托的挑战次数不足",
    ErrorCodeId = 71001
  },
  [72001] = {
    ContentEN = "Invalid task",
    ContentES = "Misión inválida",
    ContentFR = "Quête d’événement invalide",
    ContentJP = "無効なクエストです",
    ContentKR = "퀘스트가 유효하지 않습니다.",
    ContentTC = "無效任務",
    ErrorCodeContent = "无效任务",
    ErrorCodeId = 72001
  },
  [72002] = {
    ContentEN = "Invalid event",
    ContentES = "Evento inválido",
    ContentFR = "Événement invalide",
    ContentJP = "無効なイベントです",
    ContentKR = "이벤트가 유효하지 않습니다.",
    ContentTC = "無效活動",
    ErrorCodeContent = "无效活动",
    ErrorCodeId = 72002
  },
  [72003] = {
    ContentEN = "Event task reward outside claim window",
    ContentES = "Recompensa de misión del evento fuera del período de reclamación",
    ContentFR = "Récompense de quête d’événement hors période de récupération",
    ContentJP = "イベントクエストの報酬タイムアウト",
    ContentKR = "이벤트 퀘스트 보상 수령 기간이 아닙니다.",
    ContentTC = "活動任務不在獎勵領取時間內",
    ErrorCodeContent = "活动任务不在奖励领取时间内",
    ErrorCodeId = 72003
  },
  [72004] = {
    ContentEN = "Event task data empty",
    ContentES = "Datos de la misión del evento vacíos",
    ContentFR = "Données de quête d’événement vides",
    ContentJP = "イベントクエストデータが空です",
    ContentKR = "이벤트 퀘스트 데이터가 없습니다.",
    ContentTC = "活動任務數據空",
    ErrorCodeContent = "活动任务数据空",
    ErrorCodeId = 72004
  },
  [72005] = {
    ContentEN = "Event task data not found",
    ContentES = "Datos de la misión del evento no encontrados",
    ContentFR = "Données de quête d’événement introuvables",
    ContentJP = "イベントクエストデータが存在しません",
    ContentKR = "이벤트 퀘스트 데이터가 존재하지 않습니다.",
    ContentTC = "活動任務任務數據不存在",
    ErrorCodeContent = "活动任务任务数据不存在",
    ErrorCodeId = 72005
  },
  [72006] = {
    ContentEN = "Event task reward already claimed",
    ContentES = "Recompensa de misión del evento ya reclamada",
    ContentFR = "Récompense de quête d’événement déjà récupérée",
    ContentJP = "イベントクエストの報酬は受取済みです",
    ContentKR = "이벤트 퀘스트 보상을 이미 수령했습니다.",
    ContentTC = "活動任務獎勵領已領取",
    ErrorCodeContent = "活动任务奖励领已领取",
    ErrorCodeId = 72006
  },
  [72007] = {
    ContentEN = "Event task not completed",
    ContentES = "Misión del evento no completada",
    ContentFR = "Quête d’événement non complétée",
    ContentJP = "イベントクエスト未完了",
    ContentKR = "이벤트 퀘스트가 완료되지 않았습니다.",
    ContentTC = "活動任務未完成",
    ErrorCodeContent = "活动任务未完成",
    ErrorCodeId = 72007
  },
  [72008] = {
    ContentEN = "No reward available for the event task",
    ContentES = "No hay recompensa disponible para esta misión del evento",
    ContentFR = "Aucune récompense disponible pour cette quête d’événement",
    ContentJP = "イベントクエストには受け取れる報酬がありません",
    ContentKR = "수령할 수 있는 이벤트 퀘스트 보상이 없습니다.",
    ContentTC = "活動任務沒有獎勵可領取",
    ErrorCodeContent = "活动任务没有奖励可领取",
    ErrorCodeId = 72008
  },
  [72009] = {
    ContentEN = "Invalid phase ID for the event task",
    ContentES = "ID de fase de misión del evento no válido",
    ContentFR = "Phase de quête d’événement invalide",
    ContentJP = "このイベントクエス段階IDは無効です",
    ContentKR = "이벤트 퀘스트 단계 ID가 유효하지 않습니다.",
    ContentTC = "活動任務無效階段id",
    ErrorCodeContent = "活动任务无效阶段id",
    ErrorCodeId = 72009
  },
  [72010] = {
    ContentEN = "Invalid event reward",
    ContentES = "Recompensa de evento no válida",
    ContentFR = "Récompense d’événement invalide",
    ContentJP = "無効なイベント報酬です",
    ContentKR = "이벤트 보상이 유효하지 않습니다.",
    ContentTC = "無效的活動獎勵",
    ErrorCodeContent = "无效的活动奖励",
    ErrorCodeId = 72010
  },
  [72011] = {
    ContentEN = "Event quest not completed",
    ContentES = "La misión del evento no está completada",
    ContentFR = "Quête d’événement non complétée",
    ContentJP = "イベントクエスト未完了",
    ContentKR = "이벤트 퀘스트가 완료되지 않았습니다.",
    ContentTC = "活動任務未完成",
    ErrorCodeContent = "活动任务未完成",
    ErrorCodeId = 72011
  },
  [72012] = {
    ContentEN = "Event quest not open",
    ContentES = "La misión del evento no está disponible",
    ContentFR = "La quête d’événement n’est pas encore disponible",
    ContentJP = "イベントクエスト未開放",
    ContentKR = "이벤트 퀘스트가 열리지 않았습니다.",
    ContentTC = "活動任務未開啟",
    ErrorCodeContent = "活动任务未开启",
    ErrorCodeId = 72012
  },
  [72013] = {
    ContentEN = "Event reward already claimed",
    ContentES = "La recompensa del evento ya fue reclamada",
    ContentFR = "Récompense d’événement déjà réclamée",
    ContentJP = "イベント報酬受取済み",
    ContentKR = "이벤트 보상을 이미 수령했습니다.",
    ContentTC = "活動獎勵已領取",
    ErrorCodeContent = "活动奖励已领取",
    ErrorCodeId = 72013
  },
  [72014] = {
    ContentEN = "Event rewards cannot be claimed",
    ContentES = "No se pueden reclamar recompensas del evento",
    ContentFR = "Impossible de récupérer les récompenses de l’événement",
    ContentJP = "このイベントでは報酬を受け取れません",
    ContentKR = "이벤트 보상을 수령할 수 없습니다.",
    ContentTC = "活動不可領獎",
    ErrorCodeContent = "活动不可领奖",
    ErrorCodeId = 72014
  },
  [73001] = {
    ContentEN = "Social media not configured on server",
    ContentES = "Redes sociales no configuradas en el servidor",
    ContentFR = "Réseau social non configuré sur le serveur",
    ContentJP = "サーバーSNSが配置されていません",
    ContentKR = "서버 소셜미디어를 설정하지 않았습니다.",
    ContentTC = "未配置伺服器社媒",
    ErrorCodeContent = "未配置服务器社媒",
    ErrorCodeId = 73001
  },
  [73002] = {
    ContentEN = "Server does not support this social media",
    ContentES = "El servidor actual no admite esta red social",
    ContentFR = "Ce réseau social n’est pas pris en charge par le serveur",
    ContentJP = "このSNSは現在のサーバーに所属していません",
    ContentKR = "현재 서버에 해당 소셜미디어가 포함되지 않았습니다.",
    ContentTC = "當前伺服器不包含此社媒",
    ErrorCodeContent = "当前服务器不包含此社媒",
    ErrorCodeId = 73002
  },
  [73003] = {
    ContentEN = "Social media platform not found",
    ContentES = "Plataforma de red social no encontrada",
    ContentFR = "Plateforme de réseau social introuvable",
    ContentJP = "該当SNSが見つかりません",
    ContentKR = "해당 소셜미디어가 존재하지 않습니다.",
    ContentTC = "該社媒不存在",
    ErrorCodeContent = "该社媒不存在",
    ErrorCodeId = 73003
  },
  [73004] = {
    ContentEN = "Registration required for this social media",
    ContentES = "Registro requerido en esta red social",
    ContentFR = "Inscription requise pour ce réseau social",
    ContentJP = "このSNSには登録が必要です",
    ContentKR = "해당 소셜미디어는 가입 후 사용할 수 있습니다.",
    ContentTC = "該社媒需要註冊",
    ErrorCodeContent = "该社媒需要注册",
    ErrorCodeId = 73004
  },
  [73005] = {
    ContentEN = "Social media account already followed",
    ContentES = "Cuenta de red social ya seguida",
    ContentFR = "Compte de réseau social déjà suivi",
    ContentJP = "このSNSをフォロー済みです",
    ContentKR = "해당 소셜미디어를 팔로우했습니다.",
    ContentTC = "該社媒已關注",
    ErrorCodeContent = "该社媒已关注",
    ErrorCodeId = 73005
  },
  [73006] = {
    ContentEN = "Social media platform reward not claimable",
    ContentES = "Recompensa de la plataforma no reclamable",
    ContentFR = "Récompense du réseau social non récupérable",
    ContentJP = "このSNS報酬は受取できません",
    ContentKR = "해당 소셜미디어 보상을 수령할 수 없습니다.",
    ContentTC = "該社媒獎勵不可領取",
    ErrorCodeContent = "该社媒奖励不可领取",
    ErrorCodeId = 73006
  },
  [74001] = {
    ContentEN = "Invalid stage ID",
    ContentES = "ID de fase inválido",
    ContentFR = "ID de niveau invalide",
    ContentJP = "無効なステージid",
    ContentKR = "유효하지 않은 스테이지 ID입니다.",
    ContentTC = "無效關卡id",
    ErrorCodeContent = "无效关卡id",
    ErrorCodeId = 74001
  },
  [74002] = {
    ContentEN = "Invalid event ID",
    ContentES = "ID de evento inválido",
    ContentFR = "ID d’événement invalide",
    ContentJP = "無効なイベントid",
    ContentKR = "유효하지 않은 이벤트 ID입니다.",
    ContentTC = "無效活動id",
    ErrorCodeContent = "无效活动id",
    ErrorCodeId = 74002
  },
  [74003] = {
    ContentEN = "Rewards already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompenses déjà réclamées",
    ContentJP = "報酬受取済",
    ContentKR = "보상를 이미 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 74003
  },
  [74004] = {
    ContentEN = "Insufficient star progress",
    ContentES = "Progreso de estrellas insuficiente",
    ContentFR = "Progression d’étoiles insuffisante",
    ContentJP = "星数進度が不足しています",
    ContentKR = "별 개수 진행도가 부족합니다.",
    ContentTC = "星數進度不足",
    ErrorCodeContent = "星数进度不足",
    ErrorCodeId = 74004
  },
  [74005] = {
    ContentEN = "Invalid commission",
    ContentES = "Comisión inválida",
    ContentFR = "Mission invalide",
    ContentJP = "無効なステージ",
    ContentKR = "유효하지 않은 스테이지입니다.",
    ContentTC = "無效副本",
    ErrorCodeContent = "无效副本",
    ErrorCodeId = 74005
  },
  [74006] = {
    ContentEN = "Event has not started",
    ContentES = "El evento aún no ha comenzado",
    ContentFR = "L’événement n’a pas commencé",
    ContentJP = "イベント未開放",
    ContentKR = "이벤트가 시작되지 않았습니다.",
    ContentTC = "活動未開啟",
    ErrorCodeContent = "活动未开启",
    ErrorCodeId = 74006
  },
  [74007] = {
    ContentEN = "Stage has not started",
    ContentES = "La fase no ha comenzado",
    ContentFR = "Le niveau n’a pas commencé",
    ContentJP = "ステージ未開放",
    ContentKR = "스테이지가 시작되지 않았습니다.",
    ContentTC = "關卡未開啟",
    ErrorCodeContent = "关卡未开启",
    ErrorCodeId = 74007
  },
  [74008] = {
    ContentEN = "Invalid reward KeyID",
    ContentES = "KeyID de recompensa inválido",
    ContentFR = "KeyID de récompense invalide",
    ContentJP = "無効な報酬keyid",
    ContentKR = "유효하지 않은 보상 KeyID입니다.",
    ContentTC = "無效獎勵keyid",
    ErrorCodeContent = "无效奖励keyid",
    ErrorCodeId = 74008
  },
  [74009] = {
    ContentEN = "No avaliable rewards",
    ContentES = "No hay recompensas disponibles",
    ContentFR = "Aucune récompense disponible",
    ContentJP = "受取可能な報酬がありません",
    ContentKR = "수령할 수 있는 보상이 없습니다.",
    ContentTC = "沒有獎勵可領取",
    ErrorCodeContent = "没有奖励可领取",
    ErrorCodeId = 74009
  },
  [74010] = {
    ContentEN = "Not within the reward collection period",
    ContentES = "Fuera del periodo de reclamación de recompensas",
    ContentFR = "Hors période de récupération des récompenses",
    ContentJP = "報酬の受取期間外です",
    ContentKR = "보상 수령 기간이 아닙니다.",
    ContentTC = "不在獎勵領取時間內",
    ErrorCodeContent = "不在奖励领取时间内",
    ErrorCodeId = 74010
  },
  [75001] = {
    ContentEN = "Event progress error",
    ContentES = "Error en el progreso del evento",
    ContentFR = "Erreur de progression de l’événement",
    ContentJP = "イベント進捗エラー",
    ContentKR = "이벤트 진행도에 오류가 발생했습니다.",
    ContentTC = "活動進度錯誤",
    ErrorCodeContent = "活动进度错误",
    ErrorCodeId = 75001
  },
  [75002] = {
    ContentEN = "Event data not found",
    ContentES = "Datos del evento no encontrados",
    ContentFR = "Données de l’événement introuvables",
    ContentJP = "イベントデータが存在しません",
    ContentKR = "이벤트 데이터가 존재하지 않습니다.",
    ContentTC = "活動數據不存在",
    ErrorCodeContent = "活动数据不存在",
    ErrorCodeId = 75002
  },
  [75003] = {
    ContentEN = "Cannot claim reward in current state",
    ContentES = "No se puede reclamar la recompensa en el estado actual",
    ContentFR = "Impossible de récupérer la récompense dans l’état actuel",
    ContentJP = "現在の状態では受取不可",
    ContentKR = "현재 상태에서 보상을 수령할 수 없습니다.",
    ContentTC = "當前狀態不能領取獎勵",
    ErrorCodeContent = "当前状态不能领取奖励",
    ErrorCodeId = 75003
  },
  [75004] = {
    ContentEN = "No reward selected to claim",
    ContentES = "Ninguna recompensa seleccionada",
    ContentFR = "Aucune récompense sélectionnée à récupérer",
    ContentJP = "報酬空",
    ContentKR = "수령 보상이 없습니다.",
    ContentTC = "領取獎勵為空",
    ErrorCodeContent = "领取奖励为空",
    ErrorCodeId = 75004
  },
  [76001] = {
    ContentEN = "Cat name violates naming rules",
    ContentES = "El nombre del gato incumple las normas",
    ContentFR = "Nom du chat non conforme",
    ContentJP = "ネコにこの名前は使用できません",
    ContentKR = "고양이 이름이 유효하지 않습니다.",
    ContentTC = "貓貓名字違法",
    ErrorCodeContent = "猫猫名字违法",
    ErrorCodeId = 76001
  },
  [77001] = {
    ContentEN = "Invalid event ID",
    ContentES = "ID de evento inválido",
    ContentFR = "ID d’événement invalide",
    ContentJP = "イベントidが無効です",
    ContentKR = "이벤트 ID가 유효하지 않습니다.",
    ContentTC = "活動Id無效",
    ErrorCodeContent = "活动Id无效",
    ErrorCodeId = 77001
  },
  [77002] = {
    ContentEN = "Invalid Level ID",
    ContentES = "Level ID inválido",
    ContentFR = "ID de niveau invalide",
    ContentJP = "無効なlevelId",
    ContentKR = "유효하지 않은 Level ID입니다.",
    ContentTC = "無效levelId",
    ErrorCodeContent = "无效levelId",
    ErrorCodeId = 77002
  },
  [77003] = {
    ContentEN = "Current Level not unlocked",
    ContentES = "Nivel actual no desbloqueado",
    ContentFR = "Niveau non débloqué",
    ContentJP = "現在のlevelIdまだ未開放",
    ContentKR = "현재 레벨이 해제되지 않았습니다.",
    ContentTC = "當前Level未解鎖",
    ErrorCodeContent = "当前Level未解锁",
    ErrorCodeId = 77003
  },
  [77004] = {
    ContentEN = "Event data is null",
    ContentES = "Datos del evento nulos",
    ContentFR = "Données d’événement nulles",
    ContentJP = "イベントデータnil",
    ContentKR = "이벤트 데이터 nil",
    ContentTC = "活動數據nil",
    ErrorCodeContent = "活动数据nil",
    ErrorCodeId = 77004
  },
  [77005] = {
    ContentEN = "Reward quest is not completed",
    ContentES = "La misión de recompensa no está completada",
    ContentFR = "Tâche de récompense non terminée",
    ContentJP = "報酬任務未完了",
    ContentKR = "보상 퀘스트를 완료하지 않았습니다.",
    ContentTC = "獎勵任務未完成",
    ErrorCodeContent = "奖励任务未完成",
    ErrorCodeId = 77005
  },
  [77006] = {
    ContentEN = "Duplicate reward claim",
    ContentES = "Recompensa reclamada duplicada",
    ContentFR = "Récompenses déjà réclamées",
    ContentJP = "報酬受取に重複",
    ContentKR = "보상 수령이 중복되었습니다.",
    ContentTC = "領獎重複",
    ErrorCodeContent = "领奖重复",
    ErrorCodeId = 77006
  },
  [77007] = {
    ContentEN = "Rewards are empty",
    ContentES = "No hay recompensas",
    ContentFR = "Aucune récompense disponible",
    ContentJP = "報酬がなし",
    ContentKR = "보상이 비어 있습니다.",
    ContentTC = "獎勵空",
    ErrorCodeContent = "奖励空",
    ErrorCodeId = 77007
  },
  [77008] = {
    ContentEN = "Not within the event period",
    ContentES = "Fuera del periodo del evento",
    ContentFR = "Événement actuellement indisponible",
    ContentJP = "イベント時間内ではありません",
    ContentKR = "이벤트 기간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 77008
  },
  [77009] = {
    ContentEN = "Invalid lineup preset",
    ContentES = "Configuración de formación no válida",
    ContentFR = "Préréglage de disposition invalide",
    ContentJP = "プリセット編成が存在しません",
    ContentKR = "포진 프리셋이 유효하지 않습니다.",
    ContentTC = "陣容預設無效",
    ErrorCodeContent = "阵容预设无效",
    ErrorCodeId = 77009
  },
  [78001] = {
    ContentEN = "First-time status already set for limited-time Demon Wedge commission",
    ContentES = "Identificador inicial duplicado en encargos de Cuña Demoníaca",
    ContentFR = "Statut de première tentative déjà défini pour la Mission temporaire – Sceau démoniaque",
    ContentJP = "限定魔の楔依頼の 初回設定が重複しています",
    ContentKR = "기간 한정 악마의 쐐기 의뢰 첫 마킹 설정이 중복되었습니다.",
    ContentTC = "限時魔之楔委託首次標識設置重複",
    ErrorCodeContent = "限时魔之楔委托首次标识设置重复",
    ErrorCodeId = 78001
  },
  [79001] = {
    ContentEN = "Invalid theatre event task",
    ContentES = "Misión del evento de teatro inválida",
    ContentFR = "Tâche d’événement du théâtre invalide",
    ContentJP = "劇場イベントクエスト無効",
    ContentKR = "극장 이벤트 퀘스트가 유효하지 않습니다.",
    ContentTC = "劇場活動無效任務",
    ErrorCodeContent = "剧场活动无效任务",
    ErrorCodeId = 79001
  },
  [79002] = {
    ContentEN = "Theatre event not active",
    ContentES = "Evento de teatro no activado",
    ContentFR = "Événement du théâtre non actif",
    ContentJP = "劇場イベント未開放",
    ContentKR = "극장 이벤트가 오픈되지 않았습니다.",
    ContentTC = "劇場活動未開啟",
    ErrorCodeContent = "剧场活动未开启",
    ErrorCodeId = 79002
  },
  [79003] = {
    ContentEN = "Theatre event data empty",
    ContentES = "Datos del evento de teatro vacíos",
    ContentFR = "Données de l’événement du théâtre vides",
    ContentJP = "劇場イベントのデータが空です",
    ContentKR = "극장 이벤트 데이터가 없습니다.",
    ContentTC = "劇場活動數據空",
    ErrorCodeContent = "剧场活动数据空",
    ErrorCodeId = 79003
  },
  [79004] = {
    ContentEN = "Theatre event task not completed",
    ContentES = "Misión del evento de teatro no completada",
    ContentFR = "Tâche de l’événement du théâtre non complétée",
    ContentJP = "劇場イベントクエスト未完了",
    ContentKR = "극장 퀘스트가 완료되지 않았습니다.",
    ContentTC = "劇場活動任務未完成",
    ErrorCodeContent = "剧场活动任务未完成",
    ErrorCodeId = 79004
  },
  [79005] = {
    ContentEN = "Theatre event task reward already claimed",
    ContentES = "Recompensa de misión del evento de teatro ya reclamada",
    ContentFR = "Récompense de tâche de l’événement du théâtre déjà récupérée",
    ContentJP = "劇場イベントクエストの報酬は受取済みです",
    ContentKR = "극장 이벤트 퀘스트 보상을 이미 수령했습니다.",
    ContentTC = "劇場活動任務獎勵已領取",
    ErrorCodeContent = "剧场活动任务奖励已领取",
    ErrorCodeId = 79005
  },
  [79006] = {
    ContentEN = "No materials submitted for theatre event",
    ContentES = "No se han enviado materiales para el evento de teatro",
    ContentFR = "Aucun matériau soumis pour l’événement du théâtre",
    ContentJP = "劇場素材納品が空です",
    ContentKR = "극장 제출 재료가 없습니다.",
    ContentTC = "劇場交付材料空",
    ErrorCodeContent = "剧场交付材料空",
    ErrorCodeId = 79006
  },
  [79007] = {
    ContentEN = "Invalid theatre event",
    ContentES = "Evento de teatro inválido",
    ContentFR = "Événement du théâtre invalide",
    ContentJP = "劇場イベント無効",
    ContentKR = "극장 이벤트가 유효하지 않습니다.",
    ContentTC = "劇場活動無效",
    ErrorCodeContent = "剧场活动无效",
    ErrorCodeId = 79007
  },
  [79008] = {
    ContentEN = "Invalid theatre event phase",
    ContentES = "Fase del evento de teatro inválida",
    ContentFR = "Phase de l’événement du théâtre invalide",
    ContentJP = "劇場段階無効",
    ContentKR = "극장 단계가 유효하지 않습니다.",
    ContentTC = "劇場階段無效",
    ErrorCodeContent = "剧场阶段无效",
    ErrorCodeId = 79008
  },
  [79009] = {
    ContentEN = "Insufficient resources for submission",
    ContentES = "Recursos insuficientes para la entrega",
    ContentFR = "Ressources insuffisantes pour la soumission",
    ContentJP = "劇場納品が足りません",
    ContentKR = "극장 제출 리소스가 부족합니다.",
    ContentTC = "劇場交付資源不足",
    ErrorCodeContent = "剧场交付资源不足",
    ErrorCodeId = 79009
  },
  [79010] = {
    ContentEN = "Submission phase does not match theatre event phase",
    ContentES = "La fase de entrega no coincide con la fase del evento de teatro",
    ContentFR = "La phase de soumission ne correspond pas à la phase de l’événement du théâtre",
    ContentJP = "劇場納品段階が一致していません",
    ContentKR = "극장 제출 단계가 매칭되지 않습니다.",
    ContentTC = "劇場交付階段不匹配",
    ErrorCodeContent = "剧场交付阶段不匹配",
    ErrorCodeId = 79010
  },
  [79011] = {
    ContentEN = "All required materials already submitted for the current phase",
    ContentES = "Todos los materiales requeridos ya han sido entregados para la fase actual",
    ContentFR = "Toutes les ressources requises ont déjà été soumises pour la phase actuelle",
    ContentJP = "現在の段階の納品要件完了",
    ContentKR = "극장 현재 단계의 제출 요구사항이 완료되었습니다.",
    ContentTC = "劇場當前階段的交付需求已完成",
    ErrorCodeContent = "剧场当前阶段的交付需求已完成",
    ErrorCodeId = 79011
  },
  [79012] = {
    ContentEN = "Not within the task acceptance window for the minigame",
    ContentES = "En estos momentos, no se puede aceptar minijuegos de teatro",
    ContentFR = "Hors période d’acceptation de la tâche du mini-jeu de performance",
    ContentJP = "劇場ミニゲームに参加可能時間ではありません",
    ContentKR = "극장 미니게임 공연 퀘스트 수락 시간이 아닙니다.",
    ContentTC = "劇場表演小遊戲不是接取任務時間",
    ErrorCodeContent = "剧场表演小游戏不是接取任务时间",
    ErrorCodeId = 79012
  },
  [79013] = {
    ContentEN = "Minigame task already accepted",
    ContentES = "Misión del minijuego de teatro ya aceptada",
    ContentFR = "Tâche du mini-jeu de performance déjà acceptée",
    ContentJP = "劇場ミニゲームのクエスト参加済みです",
    ContentKR = "극장 미니게임 공연 퀘스트를 이미 수락했습니다.",
    ContentTC = "劇場表演小遊戲已經接取過任務",
    ErrorCodeContent = "剧场表演小游戏已经接取过任务",
    ErrorCodeId = 79013
  },
  [79014] = {
    ContentEN = "Not within the performance time",
    ContentES = "No está dentro del horario de actuación",
    ContentFR = "Hors période de performance",
    ContentJP = "劇場ミニゲームの時間ではありません",
    ContentKR = "극장 미니게임 공연 시간이 아닙니다.",
    ContentTC = "劇場表演小遊戲不是表演時間",
    ErrorCodeContent = "剧场表演小游戏不是表演时间",
    ErrorCodeId = 79014
  },
  [79015] = {
    ContentEN = "Performance does not match the requirements for the minigame",
    ContentES = "No coincide con los requisitos del minijuego",
    ContentFR = "La performance ne correspond pas aux exigences du mini-jeu",
    ContentJP = "劇場ミニゲームが一致していません",
    ContentKR = "극장 미니게임 공연이 매칭되지 않습니다.",
    ContentTC = "劇場表演小遊戲表演不匹配",
    ErrorCodeContent = "剧场表演小游戏表演不匹配",
    ErrorCodeId = 79015
  },
  [79016] = {
    ContentEN = "Minigame task not accepted",
    ContentES = "Misión del minijuego de teatro no aceptada",
    ContentFR = "Tâche du mini-jeu de performance non acceptée",
    ContentJP = "劇場ミニゲームに参加していません",
    ContentKR = "극장 미니게임 공연 퀘스트를 수락하지 않았습니다.",
    ContentTC = "劇場表演小遊戲未接取任務",
    ErrorCodeContent = "剧场表演小游戏未接取任务",
    ErrorCodeId = 79016
  },
  [79017] = {
    ContentEN = "Performance already completed",
    ContentES = "Actuación ya completada",
    ContentFR = "Performance déjà effectuée",
    ContentJP = "劇場ミニゲームは実施済みです",
    ContentKR = "극장 미니게임 공연이 이미 완료되었습니다.",
    ContentTC = "劇場表演小遊戲已經表演過",
    ErrorCodeContent = "剧场表演小游戏已经表演过",
    ErrorCodeId = 79017
  },
  [79018] = {
    ContentEN = "Invalid performance",
    ContentES = "Actuación inválida",
    ContentFR = "Performance invalide",
    ContentJP = "劇場ミニゲーム無効",
    ContentKR = "극장 미니게임 공연이 유효하지 않습니다.",
    ContentTC = "劇場表演小遊戲無效表演",
    ErrorCodeContent = "剧场表演小游戏无效表演",
    ErrorCodeId = 79018
  },
  [79019] = {
    ContentEN = "Theatre event task reward empty",
    ContentES = "No hay recompensa disponible para la misión del teatro",
    ContentFR = "Récompense de tâche de l’événement du théâtre vide",
    ContentJP = "劇場ミニゲームの報酬が空です",
    ContentKR = "극장 퀘스트 보상이 없습니다.",
    ContentTC = "劇場任務獎勵空",
    ErrorCodeContent = "剧场任务奖励空",
    ErrorCodeId = 79019
  },
  [80001] = {
    ContentEN = "No season data found for this event",
    ContentES = "Datos de temporada para este evento no encontrados",
    ContentFR = "Données de saison introuvables pour cet événement",
    ContentJP = "イベントに対応するシーズンは存在しません",
    ContentKR = "해당 이벤트에 맞는 시즌이 존재하지 않습니다.",
    ContentTC = "不存在該活動對應的賽季",
    ErrorCodeContent = "不存在该活动对应的赛季",
    ErrorCodeId = 80001
  },
  [80002] = {
    ContentEN = "Selected stage not open in current season",
    ContentES = "El nivel seleccionado no está disponible en la temporada actual",
    ContentFR = "Le niveau sélectionné n’est pas disponible pour la saison actuelle",
    ContentJP = "現在のシーズンはステージと一致していません",
    ContentKR = "현재 시즌과 스테이지 시즌이 매칭되지 않습니다.",
    ContentTC = "當前賽季與關卡賽季不匹配",
    ErrorCodeContent = "当前赛季与关卡赛季不匹配",
    ErrorCodeId = 80002
  },
  [80003] = {
    ContentEN = "No matching stage found",
    ContentES = "Nivel correspondiente para esta temporada no encontrado",
    ContentFR = "Aucun niveau correspondant trouvé",
    ContentJP = "対応するシーズンステージは存在しません",
    ContentKR = "상응하는 시즌 스테이지가 존재하지 않습니다.",
    ContentTC = "不存在對應的賽季關卡",
    ErrorCodeContent = "不存在对应的赛季关卡",
    ErrorCodeId = 80003
  },
  [80004] = {
    ContentEN = "Selected season not yet unlocked",
    ContentES = "La temporada seleccionada aún no está desbloqueada",
    ContentFR = "La saison sélectionnée n’est pas encore débloquée",
    ContentJP = "シーズンステージは未解放です",
    ContentKR = "시즌 스테이지 해제 시간이 아닙니다.",
    ContentTC = "賽季關卡未到解鎖時間",
    ErrorCodeContent = "赛季关卡未到解锁时间",
    ErrorCodeId = 80004
  },
  [80005] = {
    ContentEN = "Stage type condition not found",
    ContentES = "Requisitos para este nivel no encontrados",
    ContentFR = "Condition de type de niveau introuvable",
    ContentJP = "ステージタイプが見つかりません",
    ContentKR = "해당 스테이지 유형의 판단이 존재하지 않습니다.",
    ContentTC = "不存在該關卡類型的判斷",
    ErrorCodeContent = "不存在该关卡类型的判断",
    ErrorCodeId = 80005
  },
  [80006] = {
    ContentEN = "Season data not found",
    ContentES = "Datos de la temporada no encontrados",
    ContentFR = "Données de saison introuvables",
    ContentJP = "シーズンデータが見つかりません",
    ContentKR = "상응하는 시즌 데이터가 존재하지 않습니다.",
    ContentTC = "不存在對應的賽季數據",
    ErrorCodeContent = "不存在对应的赛季数据",
    ErrorCodeId = 80006
  },
  [80007] = {
    ContentEN = "Not within Group Rankings event time",
    ContentES = "No está dentro del tiempo del evento de Fase de grupos",
    ContentFR = "Hors période des Phases de groupes",
    ContentJP = "ランキング戦の時間ではありません",
    ContentKR = "예선전 기간이 아닙니다.",
    ContentTC = "不是排名賽時間",
    ErrorCodeContent = "不是排名赛时间",
    ErrorCodeId = 80007
  },
  [80008] = {
    ContentEN = "Not within Apex Rankings event time",
    ContentES = "No está dentro del tiempo del evento de Clasificación suprema",
    ContentFR = "Hors période des Classements suprême",
    ContentJP = "頂上ランキング戦の時間ではありません",
    ContentKR = "정식 리그 기간이 아닙니다.",
    ContentTC = "不是巔峰賽時間",
    ErrorCodeContent = "不是巅峰赛时间",
    ErrorCodeId = 80008
  },
  [80009] = {
    ContentEN = "Cannot claim reward",
    ContentES = "No se puede reclamar la recompensa",
    ContentFR = "Impossible de récupérer la récompense",
    ContentJP = "報酬は受取できません",
    ContentKR = "보상을 수령할 수 없습니다.",
    ContentTC = "無法領取獎勵",
    ErrorCodeContent = "无法领取奖励",
    ErrorCodeId = 80009
  },
  [80010] = {
    ContentEN = "Reward already claimed",
    ContentES = "Recompensa ya reclamada",
    ContentFR = "Récompense déjà récupérée",
    ContentJP = "報酬重複受取",
    ContentKR = "중복된 보상 수령입니다.",
    ContentTC = "重複領獎",
    ErrorCodeContent = "重复领奖",
    ErrorCodeId = 80010
  },
  [80011] = {
    ContentEN = "Invalid Group Rankings event configuration",
    ContentES = "Configuración inválida en la Fase de grupos",
    ContentFR = "Configuration invalide des Phases de groupes",
    ContentJP = "ランキング戦に配置エラー発生",
    ContentKR = "예선전 설정에 오류가 발생했습니다.",
    ContentTC = "排名賽配置錯誤",
    ErrorCodeContent = "排名赛配置错误",
    ErrorCodeId = 80011
  },
  [80012] = {
    ContentEN = "Invalid Group Rankings rewards configuration",
    ContentES = "Configuración de recompensas inválida en la Fase de grupos",
    ContentFR = "Configuration invalide des récompenses des Phases de groupes",
    ContentJP = "ランキング戦報酬の配置にエラー発生",
    ContentKR = "예선전 보상 설정에 오류가 발생했습니다.",
    ContentTC = "排名賽獎勵配置錯誤",
    ErrorCodeContent = "排名赛奖励配置错误",
    ErrorCodeId = 80012
  },
  [80013] = {
    ContentEN = "Group Rankings data empty",
    ContentES = "No hay datos en la Fase de grupos",
    ContentFR = "Données des Phases de groupes vides",
    ContentJP = "ランキング戦のデータが空です",
    ContentKR = "예선전 랭킹 데이터가 없습니다.",
    ContentTC = "排名賽排名數據空",
    ErrorCodeContent = "排名赛排名数据空",
    ErrorCodeId = 80013
  },
  [80014] = {
    ContentEN = "Group Rankings grouping error",
    ContentES = "Error de agrupación en clasificatoria",
    ContentFR = "Erreur d’attribution de la Phase de groupes",
    ContentJP = "ランキング戦のグループ分けエラー",
    ContentKR = "예선전 그룹 배정 오류",
    ContentTC = "排名賽分組錯誤",
    ErrorCodeContent = "排名赛分组错误",
    ErrorCodeId = 80014
  },
  [80015] = {
    ContentEN = "Failed to create group",
    ContentES = "No se pudo crear el grupo",
    ContentFR = "Échec de l’attribution de la Phase de groupes",
    ContentJP = "ランキング戦のグループ分けに失敗しました",
    ContentKR = "예선전 그룹 배정 실패",
    ContentTC = "排名賽分組失敗",
    ErrorCodeContent = "排名赛分组失败",
    ErrorCodeId = 80015
  },
  [80016] = {
    ContentEN = "Ranking data error",
    ContentES = "Error en datos de clasificación",
    ContentFR = "Erreur de données de classement",
    ContentJP = "ランキング戦の順位データエラー",
    ContentKR = "예선전 랭킹 데이터가 없습니다.",
    ContentTC = "排名賽排名數據錯誤",
    ErrorCodeContent = "排名赛排名数据错误",
    ErrorCodeId = 80016
  },
  [80018] = {
    ErrorCodeContent = "封禁期间无法参与",
    ErrorCodeId = 80018
  },
  [81001] = {
    ContentEN = "Invalid web redirect server",
    ContentES = "Servidor de redirección web inválido",
    ContentFR = "Serveur de redirection web invalide",
    ContentJP = "ウェブページのリダイレクトサーバーが無効です",
    ContentKR = "웹페이지-서버 리다이렉션이 유효하지 않습니다.",
    ContentTC = "網頁跳轉伺服器無效",
    ErrorCodeContent = "网页跳转服务器无效",
    ErrorCodeId = 81001
  },
  [81002] = {
    ContentEN = "Web redirect table configuration empty",
    ContentES = "Configuración de la tabla de redirección web vacía",
    ContentFR = "Configuration de la table de redirection web vide",
    ContentJP = "リダイレクトデータ設定が空です",
    ContentKR = "웹페이지 리다이렉션 테이블을 설정하지 않았습니다.",
    ContentTC = "網頁跳轉表配置空",
    ErrorCodeContent = "网页跳转表配置空",
    ErrorCodeId = 81002
  },
  [81003] = {
    ContentEN = "Webpage already redirected",
    ContentES = "Ya se redirigió la página web",
    ContentFR = "Page web déjà redirigée",
    ContentJP = "既に移動しました",
    ContentKR = "웹페이지가 리다이렉션되었습니다.",
    ContentTC = "網頁已跳轉",
    ErrorCodeContent = "网页已跳转",
    ErrorCodeId = 81003
  },
  [81004] = {
    ContentEN = "Cannot claim reward via web redirect",
    ContentES = "No es posible recibir la recompensa mediante una página web redirigida",
    ContentFR = "Impossible de récupérer la récompense via la redirection web",
    ContentJP = "移動先の報酬は受取できません",
    ContentKR = "웹페이지가 리다이렉션되어 보상을 수령할 수 없습니다.",
    ContentTC = "網頁跳轉無法領取獎勵",
    ErrorCodeContent = "网页跳转无法领取奖励",
    ErrorCodeId = 81004
  },
  [82001] = {
    ContentEN = "Great Chaos of Mechapuppets data does not exist",
    ContentES = "Datos de Gran caos de mecatíteres no encontrados",
    ContentFR = "Informations du Grand chaos des Méchapoupées introuvables",
    ContentJP = "『人形大乱闘』情報が見つかりません",
    ContentKR = "기계 꼭두각시 대난투 정보가 존재하지 않습니다.",
    ContentTC = "機傀大亂鬥資訊不存在",
    ErrorCodeContent = "机傀大乱斗信息不存在",
    ErrorCodeId = 82001
  },
  [82002] = {
    ContentEN = "Great Chaos of Mechapuppets is not unlocked",
    ContentES = "Gran caos de mecatíteres no está desbloqueado",
    ContentFR = "Le Grand chaos des Méchapoupées n’est pas débloqué",
    ContentJP = "『人形大乱闘』未開放",
    ContentKR = "기계 꼭두각시 대난투가 해제되지 않았습니다.",
    ContentTC = "機傀大亂鬥未解鎖",
    ErrorCodeContent = "机傀大乱斗未解锁",
    ErrorCodeId = 82002
  },
  [82003] = {
    ContentEN = "Cannot enter this board with your current rank",
    ContentES = "No puedes entrar a este tablero con tu rango actual",
    ContentFR = "Votre rang actuel ne permet pas d’accéder à ce plateau",
    ContentJP = "現在の段位では参加不可",
    ContentKR = "현재 단급으로 해당 대국에 입장할 수 없습니다.",
    ContentTC = "當前段位無法進入該棋局",
    ErrorCodeContent = "当前段位无法进入该棋局",
    ErrorCodeId = 82003
  },
  [82004] = {
    ContentEN = "Great Chaos of Mechapuppets event is not open",
    ContentES = "El evento Gran caos de mecatíteres no está disponible",
    ContentFR = "L’événement Grand chaos des Méchapoupées n’a pas commencé",
    ContentJP = "イベント『人形大乱闘』未開放",
    ContentKR = "기계 꼭두각시 대난투 이벤트가 오픈되지 않았습니다.",
    ContentTC = "機傀大亂鬥活動未開啟",
    ErrorCodeContent = "机傀大乱斗活动未开启",
    ErrorCodeId = 82004
  },
  [82005] = {
    ContentEN = "Great Chaos of Mechapuppets quest is invalid",
    ContentES = "Misión no válida en Gran caos de mecatíteres",
    ContentFR = "Quête du Grand chaos des Méchapoupées invalide",
    ContentJP = "『人形大乱闘』クエスト無効",
    ContentKR = "기계 꼭두각시 대난투 퀘스트가 유효하지 않습니다.",
    ContentTC = "機傀大亂鬥任務無效",
    ErrorCodeContent = "机傀大乱斗任务无效",
    ErrorCodeId = 82005
  },
  [82006] = {
    ContentEN = "Mechapuppet not unlocked",
    ContentES = "Mecamarioneta no desbloqueada",
    ContentFR = "Méchapoupée du Grand chaos des Méchapoupées non débloquée",
    ContentJP = "『人形大乱闘』からくり人形未開放",
    ContentKR = "기계 꼭두각시 대난투의 기계 꼭두각시가 해제되지 않았습니다.",
    ContentTC = "機傀大亂鬥機傀未解鎖",
    ErrorCodeContent = "机傀大乱斗机傀未解锁",
    ErrorCodeId = 82006
  },
  [82007] = {
    ContentEN = "Rune not unlocked",
    ContentES = "Runa no desbloqueada",
    ContentFR = "Rune du Grand chaos des Méchapoupées non débloquée",
    ContentJP = "『人形大乱闘』ルーン石未開放",
    ContentKR = "기계 꼭두각시 대난투의 룬스톤이 해제되지 않았습니다.",
    ContentTC = "機傀大亂鬥符石未解鎖",
    ErrorCodeContent = "机傀大乱斗符石未解锁",
    ErrorCodeId = 82007
  },
  [82008] = {
    ContentEN = "Rune slots are full",
    ContentES = "Las ranuras de runas están llenas",
    ContentFR = "Runes du Grand chaos des Méchapoupées déjà au maximum",
    ContentJP = "『人形大乱闘』ルーン石がいっぱいです",
    ContentKR = "기계 꼭두각시 대난투의 룬스톤이 가득 찼습니다.",
    ContentTC = "機傀大亂鬥符石已滿",
    ErrorCodeContent = "机傀大乱斗符石已满",
    ErrorCodeId = 82008
  },
  [82009] = {
    ContentEN = "No rune equipped at the specified position",
    ContentES = "No hay ninguna runa equipada en esa posición",
    ContentFR = "Aucune rune dans l’emplacement sélectionné",
    ContentJP = "『人形大乱闘』指定位置にルーン石がありません",
    ContentKR = "기계 꼭두각시 대난투의 지정된 위치에 룬스톤이 없습니다.",
    ContentTC = "機傀大亂鬥指定位置沒有符石",
    ErrorCodeContent = "机傀大乱斗指定位置没有符石",
    ErrorCodeId = 82009
  },
  [82010] = {
    ContentEN = "No rune equipped at the specified position",
    ContentES = "No hay ninguna runa equipada en esa posición",
    ContentFR = "Aucune rune dans l’emplacement sélectionné",
    ContentJP = "『人形大乱闘』指定位置にルーン石がありません",
    ContentKR = "기계 꼭두각시 대난투의 지정된 위치에 룬스톤이 없습니다.",
    ContentTC = "機傀大亂鬥指定位置沒有符石",
    ErrorCodeContent = "机傀大乱斗指定位置没有符石",
    ErrorCodeId = 82010
  },
  [82021] = {
    ContentEN = "Invalid lineup",
    ContentES = "Formación no válida",
    ContentFR = "Disposition du Grand chaos des Méchapoupées invalide",
    ContentJP = "『人形大乱闘』編成無効",
    ContentKR = "기계 꼭두각시 대난투 배치 라인업이 유효하지 않습니다.",
    ContentTC = "機傀大亂鬥陣容無效",
    ErrorCodeContent = "机傀大乱斗阵容无效",
    ErrorCodeId = 82021
  },
  [82022] = {
    ContentEN = "Lineup slots are full",
    ContentES = "La formación está llena",
    ContentFR = "Disposition du Grand chaos des Méchapoupées complète",
    ContentJP = "『人形大乱闘』編成は満員です",
    ContentKR = "기계 꼭두각시 대난투 배치 라인업이 가득 찼습니다.",
    ContentTC = "機傀大亂鬥陣容已滿",
    ErrorCodeContent = "机傀大乱斗阵容已满",
    ErrorCodeId = 82022
  },
  [82023] = {
    ContentEN = "No unit at the specified lineup position",
    ContentES = "No hay ninguna unidad en esa posición",
    ContentFR = "Aucune disposition à l’emplacement sélectionné",
    ContentJP = "『人形大乱闘』指定位置に編成がありません",
    ContentKR = "기계 꼭두각시 대난투의 지정된 위치에 라인업이 없습니다.",
    ContentTC = "機傀大亂鬥指定位置沒有陣容",
    ErrorCodeContent = "机傀大乱斗指定位置没有阵容",
    ErrorCodeId = 82023
  },
  [82024] = {
    ContentEN = "Stage ID mismatch",
    ContentES = "El ID de la fase no coincide",
    ContentFR = "ID d’épreuve du Grand chaos des Méchapoupées non valide",
    ContentJP = "『人形大乱闘』ステージIDが一致しません",
    ContentKR = "기계 꼭두각시 대난투 스테이지 ID가 부합하지 않습니다.",
    ContentTC = "機傀大亂鬥副本Id不匹配",
    ErrorCodeContent = "机傀大乱斗副本Id不匹配",
    ErrorCodeId = 82024
  },
  [82025] = {
    ContentEN = "Maximum refresh limit reached",
    ContentES = "Se alcanzó el número máximo de actualizaciones",
    ContentFR = "Nombre maximal d’actualisations des Parties sans fin atteint",
    ContentJP = "更新回数が上限に達しました。",
    ContentKR = "무한 체스판 리셋 횟수가 최대치에 도달했습니다.",
    ContentTC = "無盡棋局已達最大刷新次數",
    ErrorCodeContent = "无尽棋局已达最大刷新次数",
    ErrorCodeId = 82025
  },
  [82026] = {
    ContentEN = "Community code generation limit reached",
    ContentFR = "Nombre maximal de codes communautaires atteint",
    ContentJP = "コミュニティコードの生成回数は上限に達しました",
    ContentKR = "커뮤니티 코드 생성 횟수가 상한에 도달했습니다.",
    ContentTC = "社區代碼生成次數已達上限",
    ErrorCodeContent = "社区代码生成次数已达上限",
    ErrorCodeId = 82026
  },
  [82027] = {
    ContentEN = "Invalid Load configuration",
    ContentFR = "Configuration de charge invalide",
    ContentJP = "コスト設定が無効です",
    ContentKR = "소모 에너지 설정이 유효하지 않습니다.",
    ContentTC = "耗能配置無效",
    ErrorCodeContent = "耗能配置无效",
    ErrorCodeId = 82027
  },
  [82028] = {
    ContentEN = "Load limit exceeded. Please edit the lineup.",
    ContentFR = "Charge dépassée. Veuillez ajuster la composition.",
    ContentJP = "コスト上限を超えています。編成を調整してください。",
    ContentKR = "소모 에너지를 초과합니다. 라인업을 조정하세요.",
    ContentTC = "耗能溢出，請調整陣容",
    ErrorCodeContent = "耗能溢出，请调整阵容",
    ErrorCodeId = 82028
  },
  [82029] = {
    ContentEN = "Challenge not unlocked",
    ContentFR = "Défi de duel non débloqué",
    ContentJP = "対局チャレンジ未解放",
    ContentKR = "대국 도전이 해제되지 않았습니다.",
    ContentTC = "對弈挑戰未解鎖",
    ErrorCodeContent = "对弈挑战未解锁",
    ErrorCodeId = 82029
  },
  [82030] = {
    ContentEN = "Configuration is empty",
    ContentFR = "Configuration vide",
    ContentJP = "設定が空白です。",
    ContentKR = "설정이 비어 있습니다.",
    ContentTC = "配置為空",
    ErrorCodeContent = "配置为空",
    ErrorCodeId = 82030
  },
  [82031] = {
    ContentEN = "Invalid challenge parameters",
    ContentFR = "Paramètres du défi de duel invalides",
    ContentJP = "対局チャレンジデータ無効",
    ContentKR = "대국 도전 파라미터가 유효하지 않습니다.",
    ContentTC = "對弈挑戰參數無效",
    ErrorCodeContent = "对弈挑战参数无效",
    ErrorCodeId = 82031
  },
  [82032] = {
    ErrorCodeContent = "不在可自选棋盘的时间段（待包装）",
    ErrorCodeId = 82032
  },
  [82033] = {
    ContentEN = "Invalid board settings",
    ContentFR = "Configuration du plateau invalide",
    ContentJP = "無効なチェス盤設定です",
    ContentKR = "체스판 설정이 유효하지 않습니다.",
    ContentTC = "棋盤設置無效",
    ErrorCodeContent = "棋盘设置无效",
    ErrorCodeId = 82033
  },
  [83001] = {
    ContentEN = "Secondary password verification failed",
    ContentES = "Verificación de contraseña secundaria fallida",
    ContentFR = "Échec de la vérification du mot de passe secondaire",
    ContentJP = "第2パスワードの認証に失敗しました",
    ContentKR = "2차 비밀번호 검증에 실패했습니다.",
    ContentTC = "二級密碼校驗失敗",
    ErrorCodeContent = "二级密码校验失败",
    ErrorCodeId = 83001
  },
  [83002] = {
    ContentEN = "Sender is banned from sending gifts",
    ContentES = "No puedes enviar regalos",
    ContentFR = "L’expéditeur n’est pas autorisé à envoyer des cadeaux",
    ContentJP = "送信者はギフト送信が制限されています",
    ContentKR = "발송인의 선물 발송이 금지되었습니다.",
    ContentTC = "發送方被禁止發送贈禮",
    ErrorCodeContent = "发送方被禁止发送赠礼",
    ErrorCodeId = 83002
  },
  [83003] = {
    ContentEN = "Recipient is banned from receiving gifts",
    ContentES = "El destinatario no puede recibir regalos",
    ContentFR = "Le destinataire n’est pas autorisé à recevoir des cadeaux",
    ContentJP = "受取人はギフト受け取りが制限されています",
    ContentKR = "수령인의 선물 수령이 금지되었습니다.",
    ContentTC = "接收方被禁止接收贈禮",
    ErrorCodeContent = "接收方被禁止接收赠礼",
    ErrorCodeId = 83003
  },
  [83010] = {
    ContentEN = "Message exceeds the length limit",
    ContentES = "El mensaje supera el límite de caracteres",
    ContentFR = "Le message dépasse la longueur autorisée",
    ContentJP = "メッセージが文字数上限を超えました",
    ContentKR = "선물 메시지가 최대 길이를 초과했습니다.",
    ContentTC = "贈言超出長度限制",
    ErrorCodeContent = "赠言超出长度限制",
    ErrorCodeId = 83010
  },
  [83011] = {
    ContentEN = "Invalid gift type",
    ContentES = "Tipo de regalo no válido",
    ContentFR = "Type de cadeau invalide",
    ContentJP = "無効なギフトタイプです",
    ContentKR = "비정상적인 선물 보상 유형입니다.",
    ContentTC = "贈禮獎勵類型非法",
    ErrorCodeContent = "赠礼奖励类型非法",
    ErrorCodeId = 83011
  },
  [83012] = {
    ContentEN = "Product information not found",
    ContentES = "Configuración del producto no encontrada",
    ContentFR = "Informations de l’article introuvables",
    ContentJP = "ショップアイテム情報が見つかりません",
    ContentKR = "상품 설정이 존재하지 않습니다.",
    ContentTC = "商品配置不存在",
    ErrorCodeContent = "商品配置不存在",
    ErrorCodeId = 83012
  },
  [83013] = {
    ContentEN = "Item not found in the shop",
    ContentES = "Objeto no encontrado en la tienda",
    ContentFR = "Objet introuvable dans la boutique",
    ContentJP = "ショップに該当アイテムがありません",
    ContentKR = "상점 아이템 설정이 존재하지 않습니다.",
    ContentTC = "商城道具配置不存在",
    ErrorCodeContent = "商城道具配置不存在",
    ErrorCodeId = 83013
  },
  [83014] = {
    ContentEN = "This product cannot be gifted",
    ContentES = "Este producto no se puede regalar",
    ContentFR = "Cet objet ne peut pas être offert",
    ContentJP = "このアイテムはギフトできません",
    ContentKR = "해당 상품은 선물할 수 없습니다.",
    ContentTC = "商品不可作為贈禮",
    ErrorCodeContent = "商品不可作为赠礼",
    ErrorCodeId = 83014
  },
  [83020] = {
    ContentEN = "Insufficient gifting credit",
    ContentES = "Saldo de regalos insuficiente",
    ContentFR = "Limite de cadeaux insuffisante",
    ContentJP = "ギフト上限が不足しています",
    ContentKR = "선물 한도가 부족합니다.",
    ContentTC = "贈禮額度不足",
    ErrorCodeContent = "赠礼额度不足",
    ErrorCodeId = 83020
  },
  [83021] = {
    ContentEN = "An unpaid order is reserving your gifting credit. Please log back in and try again.",
    ContentES = "Tienes un pedido sin pagar que bloquea tu saldo de regalos. Vuelve a iniciar sesión e inténtalo de nuevo",
    ContentFR = "Une commande non payée occupe votre limite de cadeaux. Veuillez vous reconnecter.",
    ContentJP = "ギフト上限が未払いのオーダーに使用されています。再度ログインしてください",
    ContentKR = "미결제 주문이 선물 한도를 점유 중입니다. 다시 로그인해 주세요.",
    ContentTC = "未完成支付訂單占用贈禮額度，請重新登入",
    ErrorCodeContent = "未完成支付订单占用赠礼额度，请重新登录",
    ErrorCodeId = 83021
  },
  [83030] = {
    ContentEN = "Recipient not found",
    ContentES = "Destinatario no encontrado",
    ContentFR = "Destinataire introuvable",
    ContentJP = "受取人が見つかりません",
    ContentKR = "수령인이 존재하지 않습니다.",
    ContentTC = "接收方不存在",
    ErrorCodeContent = "接收方不存在",
    ErrorCodeId = 83030
  },
  [83031] = {
    ContentEN = "Recipient already owns this item",
    ContentES = "El destinatario ya posee este objeto",
    ContentFR = "Le destinataire possède déjà cet objet",
    ContentJP = "アイテムチェック失敗。受取人はすでにこのアイテムを所持しています",
    ContentKR = "수령인의 고유 아이템 검증에 실패했습니다.",
    ContentTC = "接收方唯一物品校驗失敗",
    ErrorCodeContent = "接收方唯一物品校验失败",
    ErrorCodeId = 83031
  },
  [83040] = {
    ContentEN = "Insufficient currency to purchase this gift",
    ContentES = "Moneda insuficiente para comprar este regalo",
    ContentFR = "Ressources insuffisantes pour acheter ce cadeau",
    ContentJP = "ギフト購入に必要な通貨が不足しています",
    ContentKR = "선물 구매에 필요한 재화가 부족합니다.",
    ContentTC = "購買贈禮的貨幣不足",
    ErrorCodeContent = "购买赠礼的货币不足",
    ErrorCodeId = 83040
  },
  [83053] = {
    ContentEN = "Invalid shop item",
    ContentES = "Objeto de tienda no válido",
    ContentFR = "Objet de boutique invalide",
    ContentJP = "無効なショップアイテムです",
    ContentKR = "상점 아이템이 유효하지 않습니다.",
    ContentTC = "商城道具非法",
    ErrorCodeContent = "商城道具非法",
    ErrorCodeId = 83053
  },
  [83054] = {
    ContentEN = "Purchase limit exceeded",
    ContentES = "Se superó el límite de compra de regalos",
    ContentFR = "Limite d’achat de cadeaux atteinte",
    ContentJP = "ギフトの購入上限に達しました",
    ContentKR = "선물 개수가 제한을 초과했습니다.",
    ContentTC = "贈禮購買數量超出限制",
    ErrorCodeContent = "赠礼购买数量超出限制",
    ErrorCodeId = 83054
  },
  [83055] = {
    ContentEN = "Purchase limit exceeded",
    ContentES = "Se superó el límite de compra de regalos",
    ContentFR = "Limite d’achat de cadeaux atteinte",
    ContentJP = "ギフトの購入上限に達しました",
    ContentKR = "선물 개수가 제한을 초과했습니다.",
    ContentTC = "贈禮購買數量超出限制",
    ErrorCodeContent = "赠礼购买数量超出限制",
    ErrorCodeId = 83055
  },
  [83060] = {
    ContentEN = "Cannot gift yourself",
    ContentES = "No puedes regalarte a ti mismo",
    ContentFR = "Impossible de s’offrir un cadeau à soi-même",
    ContentJP = "自分にはギフトできません",
    ContentKR = "자신에게 선물할 수 없습니다.",
    ContentTC = "不能給自己贈禮",
    ErrorCodeContent = "不能给自己赠礼",
    ErrorCodeId = 83060
  },
  [83061] = {
    ContentEN = "You must be friends for longer before sending gifts",
    ContentES = "Debes ser amigo por más tiempo para enviar regalos",
    ContentFR = "Vous devez être amis depuis suffisamment longtemps pour envoyer un cadeau",
    ContentJP = "フレンドになってから一定期間が必要です",
    ContentKR = "선물할 대상과 친구 기간이 부족합니다.",
    ContentTC = "贈禮對象好友時長不足",
    ErrorCodeContent = "赠礼对象好友时长不足",
    ErrorCodeId = 83061
  },
  [83062] = {
    ContentEN = "You can only send gifts to friends",
    ContentES = "Solo puedes enviar regalos a tus amigos",
    ContentFR = "Vous ne pouvez offrir des cadeaux qu’à vos amis",
    ContentJP = "ギフトはフレンドにのみ送れます",
    ContentKR = "선물할 대상과 친구가 아닙니다.",
    ContentTC = "贈禮對象不是好友",
    ErrorCodeContent = "赠礼对象不是好友",
    ErrorCodeId = 83062
  },
  [83063] = {
    ContentEN = "Monthly gifting limit exceeded",
    ContentES = "Se alcanzó el límite mensual de regalos",
    ContentFR = "Limite mensuelle d’envoi de cadeaux atteinte",
    ContentJP = "月間ギフト上限に達しました",
    ContentKR = "발송인의 당월 선물 횟수 제한을 초과했습니다.",
    ContentTC = "發送方當月贈禮次數超出限制",
    ErrorCodeContent = "发送方当月赠礼次数超出限制",
    ErrorCodeId = 83063
  },
  [83064] = {
    ContentEN = "This player cannot receive gifts due to regional restrictions",
    ContentES = "Este jugador no puede recibir regalos por restricciones regionales",
    ContentFR = "Le destinataire ne peut pas recevoir de cadeaux en raison de restrictions régionales",
    ContentJP = "地域制限のため、このプレイヤーはギフトを受け取れません",
    ContentKR = "수령인의 지역 코드에서는 선물을 받을 수 없습니다.",
    ContentTC = "接收方地區碼受限，無法接收贈禮",
    ErrorCodeContent = "接收方地区码受限，无法接收赠礼",
    ErrorCodeId = 83064
  },
  [83065] = {
    ContentEN = "The purchase amount exceeds the gifting limit",
    ContentES = "La cantidad supera el límite de envío de regalos",
    ContentFR = "La quantité achetée dépasse la limite d’envoi",
    ContentJP = "購入金額がギフト上限を超えています",
    ContentKR = "선물 구매 개수가 발송 제한을 초과했습니다.",
    ContentTC = "贈禮購買數量超出發送限制",
    ErrorCodeContent = "赠礼购买数量超出发送限制",
    ErrorCodeId = 83065
  },
  [83066] = {
    ContentEN = "Too many gifting attempts. Please try again later.",
    ContentES = "Demasiados intentos. Inténtalo más tarde",
    ContentFR = "Trop de tentatives d’envoi. Veuillez réessayer plus tard.",
    ContentJP = "ギフトの試行回数が多すぎます。しばらくしてからもう一度お試しください。",
    ContentKR = "선물 증정이 너무 빈번합니다. 잠시 후 다시 시도해 주세요.",
    ContentTC = "贈禮操作過於頻繁，請稍後再試",
    ErrorCodeContent = "赠礼操作过于频繁，请稍后再试",
    ErrorCodeId = 83066
  },
  [84001] = {
    ContentEN = "Your message contains restricted terms. Please edit and try again.",
    ContentES = "El mensaje contiene términos restringidos. Edítalo e inténtalo de nuevo",
    ContentFR = "Le message contient des termes interdits. Veuillez le modifier.",
    ContentJP = "メッセージに不適切な言葉が含まれています。入力し直してください",
    ContentKR = "선물 메시지에 부적절한 단어가 포함되어 있습니다. 다시 입력해 주세요.",
    ContentTC = "贈言包含敏感詞，請重新輸入",
    ErrorCodeContent = "赠言包含敏感词，请重新输入",
    ErrorCodeId = 84001
  },
  [85001] = {
    ContentEN = "Reputation data not found",
    ContentES = "Datos de reputación no encontrados",
    ContentFR = "Données de réputation introuvables",
    ContentJP = "名声情報が見つかりません",
    ContentKR = "명성 정보가 존재하지 않습니다.",
    ContentTC = "聲名資訊不存在",
    ErrorCodeContent = "声名信息不存在",
    ErrorCodeId = 85001
  },
  [85002] = {
    ContentEN = "Invalid Reputation quest",
    ContentES = "Misión de reputación no válida",
    ContentFR = "Mission de réputation invalide",
    ContentJP = "無効な名声クエストです",
    ContentKR = "명성 퀘스트 오류",
    ContentTC = "聲名任務錯誤",
    ErrorCodeContent = "声名任务错误",
    ErrorCodeId = 85002
  },
  [85003] = {
    ContentEN = "Invalid Reputation quest",
    ContentES = "Misión de reputación no válida",
    ContentFR = "Mission de réputation invalide",
    ContentJP = "無効な名声クエストです",
    ContentKR = "명성 퀘스트 오류",
    ContentTC = "聲名任務錯誤",
    ErrorCodeContent = "声名任务错误",
    ErrorCodeId = 85003
  },
  [85004] = {
    ContentEN = "Invalid Reputation reward",
    ContentES = "Recompensa de reputación no válida",
    ContentFR = "Récompense de réputation invalide",
    ContentJP = "無効な名声報酬です",
    ContentKR = "명성 보상 오류",
    ContentTC = "聲名獎勵錯誤",
    ErrorCodeContent = "声名奖励错误",
    ErrorCodeId = 85004
  },
  [85005] = {
    ContentEN = "A Reputation quest is already in progress",
    ContentES = "Ya hay una misión de reputación en curso",
    ContentFR = "Une mission de réputation est déjà en cours",
    ContentJP = "すでに名声クエストが進行中です",
    ContentKR = "진행 중인 명성 퀘스트가 있습니다.",
    ContentTC = "存在正在進行的聲名任務",
    ErrorCodeContent = "存在正在进行的声名任务",
    ErrorCodeId = 85005
  },
  [85006] = {
    ContentEN = "Invalid Reputation level",
    ContentES = "Nivel de reputación no válido",
    ContentFR = "Niveau de réputation invalide",
    ContentJP = "無効な名声レベルです",
    ContentKR = "명성 레벨 오류",
    ContentTC = "聲名等級錯誤",
    ErrorCodeContent = "声名等级错误",
    ErrorCodeId = 85006
  },
  [85007] = {
    ContentEN = "Manual refresh limit reached",
    ContentES = "Se alcanzó el límite de actualizaciones manuales",
    ContentFR = "Limite d’actualisation manuelle atteinte",
    ContentJP = "手動更新の上限に達しました",
    ContentKR = "수동 리셋 횟수가 상한에 도달했습니다.",
    ContentTC = "手動刷新已達上限",
    ErrorCodeContent = "手动刷新已达上限",
    ErrorCodeId = 85007
  },
  [85008] = {
    ContentEN = "Invalid Reputation quest",
    ContentES = "Misión de reputación no válida",
    ContentFR = "Mission de réputation invalide",
    ContentJP = "無効な名声クエストです",
    ContentKR = "명성 퀘스트 오류",
    ContentTC = "聲名任務錯誤",
    ErrorCodeContent = "声名任务错误",
    ErrorCodeId = 85008
  },
  [85009] = {
    ContentEN = "Reputation is already at max level",
    ContentES = "La reputación ya está al nivel máximo",
    ContentFR = "La réputation de cette région est déjà au niveau maximum",
    ContentJP = "名声レベルはすでに最大です",
    ContentKR = "명성 레벨이 최대치에 도달했습니다.",
    ContentTC = "聲名等級已滿",
    ErrorCodeContent = "声名等级已满",
    ErrorCodeId = 85009
  },
  [85010] = {
    ContentEN = "Weekly Reputation cap reached",
    ContentES = "Has alcanzado el límite semanal de Reputación",
    ContentFR = "Limite hebdomadaire de réputation atteinte",
    ContentJP = "今週の名声獲得上限に到達しました",
    ContentKR = "이번 주 명성 획득 최대치에 도달했습니다.",
    ContentTC = "已達本週聲名獲取上限",
    ErrorCodeContent = "已达本周声名获取上限",
    ErrorCodeId = 85010
  },
  [86001] = {
    ContentEN = "Failed to like the photo",
    ContentES = "Error al dar \"Me gusta\"",
    ContentFR = "Échec de la mention « J’aime »",
    ContentJP = "「いいね」に失敗しました",
    ContentKR = "좋아요 실패",
    ContentTC = "按讚失敗",
    ErrorCodeContent = "点赞失败",
    ErrorCodeId = 86001
  },
  [86002] = {
    ContentEN = "You haven't liked this photo",
    ContentES = "Aún no has dado \"Me gusta\"",
    ContentFR = "Vous n’avez pas encore aimé cette photo",
    ContentJP = "まだ「いいね」していません",
    ContentKR = "아직 좋아요를 누르지 않았습니다.",
    ContentTC = "尚未按讚",
    ErrorCodeContent = "尚未点赞",
    ErrorCodeId = 86002
  },
  [86003] = {
    ContentEN = "Liked",
    ContentES = "Me gusta",
    ContentFR = "Mention « J’aime » ajoutée",
    ContentJP = "「いいね」しました",
    ContentKR = "좋아요 완료",
    ContentTC = "已按讚",
    ErrorCodeContent = "已点赞",
    ErrorCodeId = 86003
  },
  [86004] = {
    ContentEN = "Upload limit reached",
    ContentES = "Se alcanzó el límite de fotos",
    ContentFR = "Limite de photos atteinte",
    ContentJP = "写真数が上限に達しています",
    ContentKR = "사진 수량이 상한에 도달했습니다.",
    ContentTC = "照片數量已達上限",
    ErrorCodeContent = "照片数量已达上限",
    ErrorCodeId = 86004
  },
  [86005] = {
    ContentEN = "Photo not found",
    ContentES = "Foto no encontrada",
    ContentFR = "Photo introuvable",
    ContentJP = "写真が見つかりません",
    ContentKR = "사진을 찾을 수 없습니다.",
    ContentTC = "照片未找到",
    ErrorCodeContent = "照片未找到",
    ErrorCodeId = 86005
  },
  [86006] = {
    ContentEN = "Upload failed",
    ContentES = "Error al subir",
    ContentFR = "Échec de l’envoi",
    ContentJP = "アップロードに失敗しました",
    ContentKR = "업로드에 실패했습니다.",
    ContentTC = "上傳失敗",
    ErrorCodeContent = "上传失败",
    ErrorCodeId = 86006
  },
  [86007] = {
    ContentEN = "Too many requests. Please try again later.",
    ContentES = "Demasiadas solicitudes. Inténtalo más tarde",
    ContentFR = "Trop de requêtes. Veuillez réessayer plus tard.",
    ContentJP = "リクエストが多すぎます。しばらくしてからもう一度お試しください。",
    ContentKR = "요청이 너무 빈번합니다. 잠시 후 다시 시도해 주세요.",
    ContentTC = "請求過於頻繁，請稍後再試",
    ErrorCodeContent = "请求过于频繁，请稍后再试",
    ErrorCodeId = 86007
  },
  [86008] = {
    ContentEN = "Invalid request",
    ContentES = "Solicitud no válida",
    ContentFR = "Requête invalide",
    ContentJP = "無効なリクエストです",
    ContentKR = "잘못된 요청입니다.",
    ContentTC = "請求錯誤",
    ErrorCodeContent = "请求错误",
    ErrorCodeId = 86008
  },
  [86009] = {
    ContentEN = "This photo has been deleted",
    ContentES = "Esta foto ha sido eliminada",
    ContentFR = "Cette photo a été supprimée",
    ContentJP = "この写真は削除されています",
    ContentKR = "사진이 삭제되었습니다",
    ContentTC = "照片已刪除",
    ErrorCodeContent = "照片已删除",
    ErrorCodeId = 86009
  },
  [86010] = {
    ContentEN = "Photo description too long",
    ContentES = "La descripción es demasiado larga",
    ContentFR = "La description de la photo est trop longue",
    ContentJP = "写真の説明文が長すぎます",
    ContentKR = "사진 설명이 너무 깁니다.",
    ContentTC = "照片描述內容過長",
    ErrorCodeContent = "照片描述内容过长",
    ErrorCodeId = 86010
  },
  [87001] = {
    ContentEN = "Not within the event period",
    ContentES = "Fuera del periodo del evento",
    ContentFR = "Événement actuellement indisponible",
    ContentJP = "イベント時間内ではありません",
    ContentKR = "이벤트 기간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 87001
  },
  [87002] = {
    ContentEN = "Invalid event reward",
    ContentES = "Recompensa de evento no válida",
    ContentFR = "Récompense d’événement invalide",
    ContentJP = "無効なイベント報酬です",
    ContentKR = "이벤트 보상이 유효하지 않습니다.",
    ContentTC = "無效的活動獎勵",
    ErrorCodeContent = "无效的活动奖励",
    ErrorCodeId = 87002
  },
  [88001] = {
    ContentEN = "Event not open",
    ContentES = "El evento aún no ha comenzado",
    ContentFR = "L’événement n’a pas commencé",
    ContentJP = "イベント未開放",
    ContentKR = "이벤트가 오픈되지 않았습니다.",
    ContentTC = "活動未開啟",
    ErrorCodeContent = "活动未开启",
    ErrorCodeId = 88001
  },
  [88002] = {
    ContentEN = "Event data does not exist",
    ContentES = "Datos del evento no encontrados",
    ContentFR = "Données de l’événement introuvables",
    ContentJP = "イベントデータが存在しません",
    ContentKR = "이벤트 데이터가 존재하지 않습니다.",
    ContentTC = "活動數據不存在",
    ErrorCodeContent = "活动数据不存在",
    ErrorCodeId = 88002
  },
  [88003] = {
    ContentEN = "Not within the event period",
    ContentES = "Fuera del periodo del evento",
    ContentFR = "Événement actuellement indisponible",
    ContentJP = "イベント時間内ではありません",
    ContentKR = "이벤트 기간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 88003
  },
  [88004] = {
    ContentEN = "Event reward already claimed",
    ContentES = "La recompensa del evento ya fue reclamada",
    ContentFR = "Récompense d’événement déjà réclamée",
    ContentJP = "イベント報酬受取済み",
    ContentKR = "이벤트 보상을 이미 수령했습니다.",
    ContentTC = "活動獎勵已領取",
    ErrorCodeContent = "活动奖励已领取",
    ErrorCodeId = 88004
  },
  [88005] = {
    ContentEN = "Invalid check-in configuration",
    ContentES = "Configuración de inicio de sesión no válida",
    ContentFR = "Contenu de connexion quotidienne invalide",
    ContentJP = "無効なログインデータです",
    ContentKR = "유효하지 않은 출석 콘텐츠입니다.",
    ContentTC = "無效的簽到內容",
    ErrorCodeContent = "无效的签到内容",
    ErrorCodeId = 88005
  },
  [88006] = {
    ContentEN = "Invalid event reward",
    ContentES = "Recompensa de evento no válida",
    ContentFR = "Récompense d’événement invalide",
    ContentJP = "無効なイベント報酬です",
    ContentKR = "이벤트 보상이 유효하지 않습니다.",
    ContentTC = "無效的活動獎勵",
    ErrorCodeContent = "无效的活动奖励",
    ErrorCodeId = 88006
  },
  [88007] = {
    ContentEN = "Invalid event quest",
    ContentES = "Misión de evento no válida",
    ContentFR = "Quête d’événement invalide",
    ContentJP = "無効なイベントクエストです",
    ContentKR = "이벤트 퀘스트가 유효하지 않습니다.",
    ContentTC = "無效的活動任務",
    ErrorCodeContent = "无效的活动任务",
    ErrorCodeId = 88007
  },
  [89003] = {
    ContentEN = "Password contains non-numeric characters",
    ContentES = "La contraseña contiene caracteres no numéricos",
    ContentFR = "Le mot de passe contient des caractères non numériques",
    ContentJP = "パスワードに数字以外の文字が含まれています",
    ContentKR = "비밀번호에 숫자가 아닌 문자가 있습니다.",
    ContentTC = "密碼存在非數字內容",
    ErrorCodeContent = "密码存在非数字内容",
    ErrorCodeId = 89003
  },
  [89004] = {
    ContentEN = "Invalid password length",
    ContentES = "Longitud de contraseña no válida",
    ContentFR = "Longueur du mot de passe incorrecte",
    ContentJP = "パスワードの長さが正しくありません",
    ContentKR = "비밀번호 길이 오류",
    ContentTC = "密碼長度錯誤",
    ErrorCodeContent = "密码长度错误",
    ErrorCodeId = 89004
  },
  [89005] = {
    ContentEN = "Setup failed: Account is currently frozen",
    ContentES = "No se pudo configurar la contraseña: la cuenta está congelada",
    ContentFR = "Compte actuellement verrouillé. Configuration du mot de passe impossible.",
    ContentJP = "アカウントが現在凍結中のため、 パスワード設定に失敗しました",
    ContentKR = "이용 제한 상태입니다. 비밀번호 설정에 실패했습니다.",
    ContentTC = "當前處於凍結狀態，密碼設置失敗",
    ErrorCodeContent = "当前处于冻结状态，密码设置失败",
    ErrorCodeId = 89005
  },
  [89006] = {
    ContentEN = "Password verification failed",
    ContentES = "Error de verificación de contraseña",
    ContentFR = "Erreur de vérification du mot de passe",
    ContentJP = "パスワードの認証に失敗しました",
    ContentKR = "비밀번호 검증 오류",
    ContentTC = "密碼校驗錯誤",
    ErrorCodeContent = "密码校验错误",
    ErrorCodeId = 89006
  },
  [90001] = {
    ContentEN = "Event not open",
    ContentES = "El evento aún no ha comenzado",
    ContentFR = "L’événement n’a pas commencé",
    ContentJP = "イベント未開放",
    ContentKR = "이벤트가 오픈되지 않았습니다.",
    ContentTC = "活動未開啟",
    ErrorCodeContent = "活动未开启",
    ErrorCodeId = 90001
  },
  [90002] = {
    ContentEN = "Request failed, please try again later",
    ContentES = "Error en la solicitud. Inténtalo más tarde",
    ContentFR = "Requête échouée. Veuillez réessayer ultérieurement",
    ContentJP = "リクエストに失敗しました。しばらくしてからもう一度お試しください。",
    ContentKR = "잘못된 요청입니다. 잠시 후 다시 시도해 주세요.",
    ContentTC = "請求異常，請稍後再試",
    ErrorCodeContent = "请求异常，请稍后再试",
    ErrorCodeId = 90002
  },
  [90003] = {
    ContentEN = "Please tap [Go] to log in via web page and generate your code",
    ContentES = "Toca [Ir] para iniciar sesión en la web y generar el código",
    ContentFR = "Veuillez cliquer sur « Aller » pour accéder à la page web et générer le code",
    ContentJP = "「GO」をタップして、Webページからログインし、コードを生成してください。",
    ContentKR = "「이동」을 눌러 웹페이지에 로그인한 후 생성하세요.",
    ContentTC = "請點擊「前往」跳轉網頁登入後生成",
    ErrorCodeContent = "请点击「前往」跳转网页登录后生成",
    ErrorCodeId = 90003
  },
  [90010] = {
    ContentEN = "Node data missing or invalid",
    ContentES = "Información del nodo inexistente o inválida",
    ContentFR = "Données de nœud inexistantes ou invalides",
    ContentJP = "ステータスノードのデータが見つかりませんまたは、エラー発生",
    ContentKR = "속성 노드 테이블 정보가 존재하지 않거나 정보에 오류가 발생했습니다.",
    ContentTC = "屬性節點表里信息不存在或者有誤",
    ErrorCodeContent = "属性节点表里信息不存在或者有误",
    ErrorCodeId = 90010
  },
  [90011] = {
    ContentEN = "Insufficient materials to activate skill tree node",
    ContentES = "No hay materiales suficientes para activar el nodo del árbol de habilidades",
    ContentFR = "Matériaux insuffisants pour activer le nœud de l’arbre de compétences",
    ContentJP = "スキルツリーのステータスノードのアクティブに必要な素材が不足しています",
    ContentKR = "스킬 트리 속성 노드 활성화에 필요한 재료가 부족합니다.",
    ContentTC = "技能樹屬性節點激活所需材料不足",
    ErrorCodeContent = "技能树属性节点激活所需材料不足",
    ErrorCodeId = 90011
  },
  [90012] = {
    ContentEN = "Required character ascension level not met for node activation",
    ContentES = "No se ha alcanzado el nivel de ascenso requerido para activar el nodo",
    ContentFR = "Niveau d’ascension requis non atteint pour activer ce nœud",
    ContentJP = "スキルツリーのステータスノードのアクティブに必要なキャラ限界突破レベルが足りません。",
    ContentKR = "스킬 트리 속성 노드 활성화에 필요한 캐릭터 돌파 레벨이 부족합니다.",
    ContentTC = "技能樹屬性節點激活所需角色突破等級不足",
    ErrorCodeContent = "技能树属性节点激活所需角色突破等级不足",
    ErrorCodeId = 90012
  },
  [90013] = {
    ContentEN = "Activation prerequisites for this node not met",
    ContentES = "No se cumplen los requisitos para activar este nodo",
    ContentFR = "Conditions d’activation de ce nœud non remplies",
    ContentJP = "スキルツリーのステータスノードのアクティブ条件を満たしていません",
    ContentKR = "스킬 트리 속성 노드 활성화에 필요한 조건을 충족하지 않습니다.",
    ContentTC = "技能樹屬性節點激活所需條件不滿足",
    ErrorCodeContent = "技能树属性节点激活所需条件不满足",
    ErrorCodeId = 90013
  },
  [90014] = {
    ContentEN = "Previous node not yet activated",
    ContentES = "Nodo anterior no activado",
    ContentFR = "Nœud précédent non activé",
    ContentJP = "前のノードが未有効です",
    ContentKR = "이전 노드가 활성화되지 않았습니다.",
    ContentTC = "上一節點暫未激活",
    ErrorCodeContent = "上一节点暂未激活",
    ErrorCodeId = 90014
  },
  [90015] = {
    ContentEN = "Required character level not met for node activation",
    ContentES = "No se ha alcanzado el nivel de personaje requerido para activar el nodo",
    ContentFR = "Niveau de personnage requis non atteint pour activer ce nœud",
    ContentJP = "スキルツリーのステータスノードのアクティブ条件を満たしていません",
    ContentKR = "스킬 트리 속성 노드 활성화에 필요한 캐릭터 레벨이 부족합니다.",
    ContentTC = "技能樹屬性節點激活所需角色等級不滿足",
    ErrorCodeContent = "技能树属性节点激活所需角色等级不满足",
    ErrorCodeId = 90015
  },
  [90016] = {
    ContentEN = "Required skill level not met for node activation",
    ContentES = "No se ha alcanzado el nivel de la habilidad del personaje para activar el nodo",
    ContentFR = "Niveau de compétence requis non atteint pour activer ce nœud",
    ContentJP = "スキルツリーのステータスノードのアクティブに必要なキャラスキルレベルが足りません",
    ContentKR = "스킬 트리 속성 노드 활성화에 필요한 캐릭터 스킬 레벨이 부족합니다.",
    ContentTC = "技能樹屬性節點激活所需角色技能等級不滿足",
    ErrorCodeContent = "技能树属性节点激活所需角色技能等级不满足",
    ErrorCodeId = 90016
  },
  [92003] = {
    ContentEN = "Invalid stage ID",
    ContentES = "ID de fase no válido",
    ContentFR = "ID de niveau invalide",
    ContentJP = "ステージIDが不正です",
    ContentKR = "스테이지 ID가 유효하지 않습니다.",
    ContentTC = "關卡ID不合法",
    ErrorCodeContent = "关卡ID不合法",
    ErrorCodeId = 92003
  },
  [92004] = {
    ContentEN = "Invalid stage ID",
    ContentES = "ID de fase no válido",
    ContentFR = "ID de niveau invalide",
    ContentJP = "ステージIDが不正です",
    ContentKR = "스테이지 ID가 유효하지 않습니다.",
    ContentTC = "關卡ID不合法",
    ErrorCodeContent = "关卡ID不合法",
    ErrorCodeId = 92004
  },
  [92005] = {
    ContentEN = "Insufficient resources",
    ContentES = "Recursos insuficientes",
    ContentFR = "Ressources insuffisantes",
    ContentJP = "必要なコストが不足しています",
    ContentKR = "소요 비용 부족",
    ContentTC = "所需費用不足",
    ErrorCodeContent = "所需费用不足",
    ErrorCodeId = 92005
  },
  [92006] = {
    ContentEN = "Event unlock conditions not met",
    ContentES = "No se cumple el requisito previo del evento",
    ContentFR = "Conditions de déblocage de l’événement non remplies",
    ContentJP = "イベントの解放条件を満たしていません",
    ContentKR = "이벤트 해제 조건을 충족하지 않습니다.",
    ContentTC = "未滿足活動解鎖條件",
    ErrorCodeContent = "未满足活动解锁条件",
    ErrorCodeId = 92006
  },
  [92007] = {
    ContentEN = "Invalid character in lineup",
    ContentES = "Personaje no válido en la formación",
    ContentFR = "Personnage invalide dans la composition",
    ContentJP = "編成キャラクターエラー",
    ContentKR = "라인업 캐릭터에 오류가 있습니다.",
    ContentTC = "陣容角色錯誤",
    ErrorCodeContent = "阵容角色错误",
    ErrorCodeId = 92007
  },
  [92008] = {
    ContentEN = "Invalid weapon in lineup",
    ContentES = "Arma no válida en la formación",
    ContentFR = "Arme invalide dans la composition",
    ContentJP = "編成武器エラー",
    ContentKR = "라인업 무기에 오류가 있습니다.",
    ContentTC = "陣容武器錯誤",
    ErrorCodeContent = "阵容武器错误",
    ErrorCodeId = 92008
  },
  [92009] = {
    ContentEN = "Invalid Geniemon in lineup",
    ContentES = "Geniemon no válido en la formación",
    ContentFR = "Géniemon invalide dans la composition",
    ContentJP = "編成ジェネモンエラー",
    ContentKR = "라인업 마령에 오류가 있습니다.",
    ContentTC = "陣容魔靈錯誤",
    ErrorCodeContent = "阵容魔灵错误",
    ErrorCodeId = 92009
  },
  [92010] = {
    ContentEN = "Invalid Combat Partner in lineup",
    ContentES = "Compañero de combate no válido en la formación",
    ContentFR = "Partenaire de combat invalide dans la composition",
    ContentJP = "編成戦友エラー",
    ContentKR = "라인업 협력 동료에 오류가 있습니다.",
    ContentTC = "陣容協戰伙伴錯誤",
    ErrorCodeContent = "阵容协战伙伴错误",
    ErrorCodeId = 92010
  },
  [92011] = {
    ContentEN = "Invalid lineup",
    ContentES = "Formación no válida",
    ContentFR = "Composition invalide",
    ContentJP = "編成エラー",
    ContentKR = "라인업에 오류가 있습니다.",
    ContentTC = "陣容錯誤",
    ErrorCodeContent = "阵容错误",
    ErrorCodeId = 92011
  },
  [92012] = {
    ContentEN = "Invalid Treasure Pouch",
    ContentES = "Saco de tesoros no válido",
    ContentFR = "Sac aux trésors invalide",
    ContentJP = "お宝袋エラー",
    ContentKR = "보물 주머니가 유효하지 않습니다.",
    ContentTC = "百寶囊不合法",
    ErrorCodeContent = "百宝囊不合法",
    ErrorCodeId = 92012
  },
  [92013] = {
    ContentEN = "Invalid Collection reward",
    ContentFR = "Récompense d’archives invalide",
    ContentJP = "図鑑の報酬エラー",
    ContentKR = "도감 보상에 오류가 있습니다.",
    ContentTC = "圖鑒獎勵不合法",
    ErrorCodeContent = "图鉴奖励不合法",
    ErrorCodeId = 92013
  },
  [92014] = {
    ContentEN = "Collection reward already claimed",
    ContentFR = "Récompense d’archives déjà réclamée",
    ContentJP = "図鑑の報酬受取済み",
    ContentKR = "이미 도감 보상을 획득했습니다.",
    ContentTC = "圖鑒獎勵已獲取",
    ErrorCodeContent = "图鉴奖励已获取",
    ErrorCodeId = 92014
  },
  [92015] = {
    ContentEN = "Collection reward requirements not met",
    ContentFR = "Conditions de récupération de la récompense d’archives non remplies",
    ContentJP = "図鑑の受取条件を満たしていません",
    ContentKR = "도감 보상 수령 조건을 만족하지 않습니다.",
    ContentTC = "未滿足圖鑒獎勵領取條件",
    ErrorCodeContent = "未满足图鉴奖励领取条件",
    ErrorCodeId = 92015
  },
  [93001] = {
    ContentEN = "Invalid event stage ID",
    ContentES = "ID de fase de evento no válido",
    ContentFR = "ID de niveau d’événement invalide",
    ContentJP = "無効なイベントステージIDです",
    ContentKR = "이벤트 스테이지 ID가 유효하지 않습니다.",
    ContentTC = "無效的活動關卡id",
    ErrorCodeContent = "无效的活动关卡id",
    ErrorCodeId = 93001
  },
  [93002] = {
    ContentEN = "Event stage not unlocked",
    ContentES = "Fase de evento no desbloqueada",
    ContentFR = "Niveau d’événement non débloqué",
    ContentJP = "イベントステージ未開放",
    ContentKR = "이벤트 스테이지가 해제되지 않았습니다.",
    ContentTC = "活動關卡未解鎖",
    ErrorCodeContent = "活动关卡未解锁",
    ErrorCodeId = 93002
  },
  [93003] = {
    ContentEN = "Invalid event reward ID",
    ContentES = "ID de recompensa de evento no válido",
    ContentFR = "ID de récompense d’événement invalide",
    ContentJP = "無効なイベント報酬IDです",
    ContentKR = "이벤트 보상 ID가 유효하지 않습니다.",
    ContentTC = "無效的活動獎勵id",
    ErrorCodeContent = "无效的活动奖励id",
    ErrorCodeId = 93003
  },
  [93004] = {
    ContentEN = "Invalid event ID",
    ContentES = "ID de evento no válido",
    ContentFR = "ID d’événement invalide",
    ContentJP = "無効なイベントIDです",
    ContentKR = "이벤트 ID가 유효하지 않습니다.",
    ContentTC = "無效的活動id",
    ErrorCodeContent = "无效的活动id",
    ErrorCodeId = 93004
  },
  [93005] = {
    ContentEN = "Stage data not found",
    ContentES = "Datos de fase no encontrados",
    ContentFR = "Données du niveau introuvables",
    ContentJP = "ステージデータが空です",
    ContentKR = "스테이지 데이터가 비어 있습니다.",
    ContentTC = "關卡數據為空",
    ErrorCodeContent = "关卡数据为空",
    ErrorCodeId = 93005
  },
  [93006] = {
    ContentEN = "Score requirement not met",
    ContentES = "No se cumple la puntuación requerida",
    ContentFR = "Score requis non atteint",
    ContentJP = "報酬獲得に必要なスコアを満たしていません",
    ContentKR = "보상에 필요한 평점을 충족하지 않습니다.",
    ContentTC = "未滿足獎勵所需評分",
    ErrorCodeContent = "未满足奖励所需评分",
    ErrorCodeId = 93006
  },
  [93007] = {
    ContentEN = "Event reward already claimed",
    ContentES = "Recompensa de evento ya reclamada",
    ContentFR = "Récompense d’événement déjà réclamée",
    ContentJP = "イベント報酬受取済み",
    ContentKR = "이벤트 보상을 이미 수령했습니다.",
    ContentTC = "活動獎勵已領取",
    ErrorCodeContent = "活动奖励已领取",
    ErrorCodeId = 93007
  },
  [93008] = {
    ContentEN = "No event rewards available",
    ContentES = "No hay recompensas de evento disponibles",
    ContentFR = "Aucune récompense d’événement disponible",
    ContentJP = "受け取れるイベント報酬がありません",
    ContentKR = "수령할 수 있는 이벤트 퀘스트 보상이 없습니다.",
    ContentTC = "沒有可領取的活動獎勵",
    ErrorCodeContent = "没有可领取的活动奖励",
    ErrorCodeId = 93008
  },
  [93009] = {
    ContentEN = "Stage not completed",
    ContentES = "Fase no completada",
    ContentFR = "Niveau non complété",
    ContentJP = "ステージが未クリアです",
    ContentKR = "스테이지 미완료",
    ContentTC = "關卡未完成",
    ErrorCodeContent = "关卡未完成",
    ErrorCodeId = 93009
  },
  [93010] = {
    ContentEN = "Invalid stage score",
    ContentES = "Puntuación de fase no válida",
    ContentFR = "Score de niveau invalide",
    ContentJP = "ステージスコアが無効です",
    ContentKR = "스테이지 포인트가 유효하지 않습니다.",
    ContentTC = "關卡分數無效",
    ErrorCodeContent = "关卡分数无效",
    ErrorCodeId = 93010
  },
  [93011] = {
    ContentEN = "Not within the event period",
    ContentES = "No está dentro del periodo del evento",
    ContentFR = "Hors période de l’événement",
    ContentJP = "イベント期間外です",
    ContentKR = "이벤트 시간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 93011
  },
  [95001] = {
    ContentEN = "Reward pool round ended",
    ContentES = "Ronda del fondo de recompensas finalizada",
    ContentFR = "Phase du lot de récompenses terminée",
    ContentJP = "報酬プールのラウンドが終了しました",
    ContentKR = "보상풀 라운드 횟수 종료",
    ContentTC = "獎池輪次結束",
    ErrorCodeContent = "奖池轮次结束",
    ErrorCodeId = 95001
  },
  [95002] = {
    ContentEN = "Reward pool event data not found",
    ContentES = "Datos del evento del fondo de recompensas no encontrados",
    ContentFR = "Données de l’événement du lot de récompenses introuvables",
    ContentJP = "報酬プールのイベントデータが存在しません",
    ContentKR = "보상풀 이벤트 데이터가 존재하지 않습니다.",
    ContentTC = "獎池活動數據不存在",
    ErrorCodeContent = "奖池活动数据不存在",
    ErrorCodeId = 95002
  },
  [95003] = {
    ContentEN = "Reward pool round data not found",
    ContentES = "Datos de ronda del fondo de recompensas no encontrados",
    ContentFR = "Données de phase du lot de récompenses introuvables",
    ContentJP = "報酬プールのラウンドデータが存在しません",
    ContentKR = "보상풀 이벤트 라운드 횟수가 존재하지 않습니다.",
    ContentTC = "獎池輪次數據不存在",
    ErrorCodeContent = "奖池轮次数据不存在",
    ErrorCodeId = 95003
  },
  [95004] = {
    ContentEN = "Insufficient reward resources",
    ContentES = "Recursos de extracción del fondo de recompensas insuficientes",
    ContentFR = "Ressources de tirage insuffisantes",
    ContentJP = "報酬プールの抽選に必要な資源が不足しています",
    ContentKR = "보상풀 뽑기 자원이 부족합니다.",
    ContentTC = "獎池抽卡資源不足",
    ErrorCodeContent = "奖池抽卡资源不足",
    ErrorCodeId = 95004
  },
  [95005] = {
    ContentEN = "Selection not completed in gacha pool",
    ContentES = "No se completó la selección en el fondo de recompensas",
    ContentFR = "Sélection non effectuée dans le lot",
    ContentJP = "報酬プールの選択が完了していません",
    ContentKR = "커스텀 보상 선택을 완료하지 않았습니다.",
    ContentTC = "獎池沒有完成自選",
    ErrorCodeContent = "奖池没有完成自选",
    ErrorCodeId = 95005
  },
  [95006] = {
    ContentEN = "Current reward cannot be selected",
    ContentES = "La recompensa actual no puede seleccionarse",
    ContentFR = "Cette récompense ne peut pas être sélectionnée",
    ContentJP = "現在の報酬は選択できません",
    ContentKR = "해당 보상은 커스텀으로 선택할 수 없습니다.",
    ContentTC = "當前獎勵不可自選",
    ErrorCodeContent = "当前奖励不可自选",
    ErrorCodeId = 95006
  },
  [95007] = {
    ContentEN = "Selected reward index does not exist",
    ContentES = "El índice de recompensa seleccionada no existe",
    ContentFR = "Index de récompense sélectionnée invalide",
    ContentJP = "選択報酬の一覧が存在しません",
    ContentKR = "커스텀 보상 인덱스가 존재하지 않습니다.",
    ContentTC = "自選獎勵索引不存在",
    ErrorCodeContent = "自选奖励索引不存在",
    ErrorCodeId = 95007
  },
  [95008] = {
    ContentEN = "Current reward pool does not allow selection",
    ContentES = "El estado actual del fondo de recompensas no permite selección",
    ContentFR = "Le lot de récompenses actuel ne permet pas la sélection",
    ContentJP = "現在の報酬プールの状態では選択できません",
    ContentKR = "현재 보상풀은 커스텀 선택이 불가능한 상태입니다.",
    ContentTC = "當前獎池狀態不可自選",
    ErrorCodeContent = "当前奖池状态不可自选",
    ErrorCodeId = 95008
  },
  [96001] = {
    ContentEN = "Event not open",
    ContentES = "Evento no abierto",
    ContentFR = "Événement non actif",
    ContentJP = "イベントはまだ開始されていません",
    ContentKR = "이벤트가 오픈되지 않았습니다.",
    ContentTC = "活動未開啟",
    ErrorCodeContent = "活动未开启",
    ErrorCodeId = 96001
  },
  [96002] = {
    ContentEN = "Insufficient Starglow Coins",
    ContentES = "Monedas de brillo estelar insuficientes",
    ContentFR = "Pièces stellaires insuffisantes",
    ContentJP = "スターコインが不足しています",
    ContentKR = "별빛 코인 부족",
    ContentTC = "星耀硬幣不足",
    ErrorCodeContent = "星耀硬币不足",
    ErrorCodeId = 96002
  },
  [96003] = {
    ContentEN = "No Starglow Gifts available",
    ContentES = "No hay regalos de brillo estelar disponibles",
    ContentFR = "Aucun cadeau stellaire disponible",
    ContentJP = "開封できるスターギフトがありません",
    ContentKR = "오픈 가능한 별빛 선물이 없습니다.",
    ContentTC = "沒有可開啟的星耀贈禮",
    ErrorCodeContent = "没有可开启的星耀赠礼",
    ErrorCodeId = 96003
  },
  [96004] = {
    ContentEN = "Event data not found",
    ContentES = "Datos del evento no encontrados",
    ContentFR = "Données de l’événement introuvables",
    ContentJP = "イベントデータが空です",
    ContentKR = "이벤트 데이터가 비어 있습니다.",
    ContentTC = "活動數據為空",
    ErrorCodeContent = "活动数据为空",
    ErrorCodeId = 96004
  },
  [96005] = {
    ContentEN = "Insufficient Starglow Gifts",
    ContentES = "Regalos de brillo estelar insuficientes",
    ContentFR = "Cadeaux stellaires insuffisants",
    ContentJP = "スターギフトが不足しています",
    ContentKR = "별빛 선물이 부족합니다.",
    ContentTC = "星耀贈禮不足",
    ErrorCodeContent = "星耀赠礼不足",
    ErrorCodeId = 96005
  },
  [97002] = {
    ContentEN = "Already in a guild",
    ContentES = "El jugador ya pertenece a un gremio",
    ContentFR = "Le joueur appartient déjà à une guilde",
    ContentJP = "すでに協会に所属しています",
    ContentKR = "이미 길드에 가입된 플레이어입니다.",
    ContentTC = "玩家已有協會",
    ErrorCodeContent = "玩家已有协会",
    ErrorCodeId = 97002
  },
  [97003] = {
    ContentEN = "You cannot create a guild while banned",
    ContentES = "No puedes crear un gremio mientras estás suspendido",
    ContentFR = "Impossible de créer une guilde pendant une suspension",
    ContentJP = "現在、協会を作成できません",
    ContentKR = "이용 제한 중에는 길드를 생성할 수 없습니다.",
    ContentTC = "封禁中無法創建協會",
    ErrorCodeContent = "封禁中无法创建协会",
    ErrorCodeId = 97003
  },
  [97004] = {
    ContentEN = "Your level is too low to create a guild",
    ContentES = "Tu nivel es insuficiente para crear un gremio",
    ContentFR = "Niveau insuffisant pour créer une guilde",
    ContentJP = "協会作成に必要なレベルに達していません",
    ContentKR = "레벨이 부족해 길드를 생성할 수 없습니다.",
    ContentTC = "等級不足，無法創建協會",
    ErrorCodeContent = "等级不足，无法创建协会",
    ErrorCodeId = 97004
  },
  [97005] = {
    ContentEN = "Guild name cannot be empty",
    ContentES = "El nombre del gremio no puede estar vacío",
    ContentFR = "Le nom de la guilde ne peut pas être vide",
    ContentJP = "協会名を入力してください",
    ContentKR = "길드명은 비워둘 수 없습니다.",
    ContentTC = "協會名稱不得為空",
    ErrorCodeContent = "协会名称不得为空",
    ErrorCodeId = 97005
  },
  [97006] = {
    ContentEN = "Guild notice cannot be empty",
    ContentES = "El aviso del gremio no puede estar vacío",
    ContentFR = "L’annonce de la guilde ne peut pas être vide",
    ContentJP = "協会告知を入力してください",
    ContentKR = "길드 공지는 비워둘 수 없습니다.",
    ContentTC = "協會公告不得為空",
    ErrorCodeContent = "协会公告不得为空",
    ErrorCodeId = 97006
  },
  [97007] = {
    ContentEN = "Guild name is too long",
    ContentES = "El nombre del gremio es demasiado largo",
    ContentFR = "Nom de guilde trop long",
    ContentJP = "協会が長すぎます",
    ContentKR = "길드명이 너무 깁니다.",
    ContentTC = "協會名稱過長",
    ErrorCodeContent = "协会名称过长",
    ErrorCodeId = 97007
  },
  [97008] = {
    ContentEN = "Guild notice is too long",
    ContentES = "El aviso del gremio es demasiado largo",
    ContentFR = "Annonce de guilde trop longue",
    ContentJP = "協会告知が長すぎます",
    ContentKR = "길드 공지가 너무 깁니다.",
    ContentTC = "協會公告過長",
    ErrorCodeContent = "协会公告过长",
    ErrorCodeId = 97008
  },
  [97009] = {
    ContentEN = "Invalid guild name",
    ContentES = "El nombre del gremio no es válido",
    ContentFR = "Nom de guilde invalide",
    ContentJP = "協会名に使用できない文字が含まれています",
    ContentKR = "유효하지 않은 길드명입니다.",
    ContentTC = "協會名稱不合法",
    ErrorCodeContent = "协会名称不合法",
    ErrorCodeId = 97009
  },
  [97010] = {
    ContentEN = "Invalid guild notice",
    ContentES = "El aviso del gremio no es válido",
    ContentFR = "Annonce de guilde invalide",
    ContentJP = "協会告知に使用できない文字が含まれています",
    ContentKR = "유효하지 않은 길드 공지입니다.",
    ContentTC = "協會公告不合法",
    ErrorCodeContent = "协会公告不合法",
    ErrorCodeId = 97010
  },
  [97011] = {
    ContentEN = "A Guild License is required to create a guild",
    ContentES = "No tienes la licencia necesaria para crear un gremio",
    ContentFR = "Licence de guilde insuffisante pour créer une guilde",
    ContentJP = "協会作成に必要な許可証が不足しています",
    ContentKR = "길드 허가증이 부족해 길드를 생성할 수 없습니다.",
    ContentTC = "缺少協會執照，無法創建協會",
    ErrorCodeContent = "缺少协会执照，无法创建协会",
    ErrorCodeId = 97011
  },
  [97012] = {
    ContentEN = "This guild name is already taken",
    ContentES = "El nombre del gremio ya está en uso",
    ContentFR = "Nom de guilde déjà utilisé",
    ContentJP = "同じ協会名がすでに使用されています",
    ContentKR = "이미 사용 중인 길드명입니다.",
    ContentTC = "協會名稱已被占用",
    ErrorCodeContent = "协会名称已被占用",
    ErrorCodeId = 97012
  },
  [97013] = {
    ContentEN = "Guild emblem is too long",
    ContentES = "El emblema del gremio es demasiado largo",
    ContentFR = "Données de l’emblème de la guilde trop longues",
    ContentJP = "協会エンブレムのデータが長すぎます",
    ContentKR = "길드 엠블럼 데이터가 너무 깁니다.",
    ContentTC = "協會徽章數據過長",
    ErrorCodeContent = "协会徽章数据过长",
    ErrorCodeId = 97013
  },
  [97014] = {
    ContentEN = "Guild creation limit reached",
    ContentES = "Se alcanzó el límite de creación de gremios",
    ContentFR = "Nombre maximal de guildes atteint",
    ContentJP = "協会作成数が上限に達しています",
    ContentKR = "길드 생성 수량이 상한에 도달했습니다.",
    ContentTC = "協會創建數量已達上限",
    ErrorCodeContent = "协会创建数量已达上限",
    ErrorCodeId = 97014
  },
  [97018] = {
    ContentEN = "You are not in a guild",
    ContentES = "No perteneces a ningún gremio",
    ContentFR = "Le joueur n’appartient à aucune guilde",
    ContentJP = "協会に加入していません",
    ContentKR = "길드에 가입하지 않았습니다.",
    ContentTC = "未加入協會",
    ErrorCodeContent = "未加入协会",
    ErrorCodeId = 97018
  },
  [97019] = {
    ContentEN = "Guild does not exist",
    ContentES = "El gremio no existe",
    ContentFR = "Guilde inexistante",
    ContentJP = "協会が存在しません",
    ContentKR = "길드가 존재하지 않습니다.",
    ContentTC = "協會不存在",
    ErrorCodeContent = "协会不存在",
    ErrorCodeId = 97019
  },
  [97020] = {
    ContentEN = "Guild application on cooldown: %s remaining",
    ContentES = "La solicitud de gremio está en enfriamiento: %s restantes",
    ContentFR = "Demande d’adhésion à la guilde en temps de recharge, temps restant : %s",
    ContentJP = "加入申請はクールタイム中です、残り%s",
    ContentKR = "길드 신청 쿨타임 중입니다. 남은 시간: %s",
    ContentTC = "協會申請冷卻中，剩餘%s",
    ErrorCodeContent = "协会申请冷却中，剩余%s",
    ErrorCodeId = 97020
  },
  [97021] = {
    ContentEN = "Guild application on cooldown: %s remaining",
    ContentES = "La solicitud de gremio está en enfriamiento: %s restantes",
    ContentFR = "Demande d’adhésion à la guilde en temps de recharge, temps restant : %s",
    ContentJP = "加入申請はクールタイム中です、残り%s",
    ContentKR = "길드 신청 쿨타임 중입니다. 남은 시간: %s",
    ContentTC = "協會申請冷卻中，剩餘%s",
    ErrorCodeContent = "协会申请冷却中，剩余%s",
    ErrorCodeId = 97021
  },
  [97022] = {
    ContentEN = "Cannot join a guild yet: %s remaining",
    ContentES = "Aún no puedes unirte a un gremio: %s restantes",
    ContentFR = "Impossible de rejoindre une guilde pour le moment, temps restant : %s",
    ContentJP = "現在加入不可、残り%s",
    ContentKR = "아직 길드에 가입할 수 없습니다. 남은 시간: %s",
    ContentTC = "暫不可加入協會，剩餘%s",
    ErrorCodeContent = "暂不可加入协会，剩余%s",
    ErrorCodeId = 97022
  },
  [97023] = {
    ContentEN = "Daily guild application limit reached",
    ContentES = "Se alcanzó el límite diario de solicitudes de gremio",
    ContentFR = "Nombre maximal de demandes d’adhésion atteint pour aujourd’hui",
    ContentJP = "本日の加入申請数が上限に達しています",
    ContentKR = "일일 길드 가입 신청 횟수가 상한에 도달했습니다.",
    ContentTC = "今日申請協會次數已達上限",
    ErrorCodeContent = "今日申请协会次数已达上限",
    ErrorCodeId = 97023
  },
  [97024] = {
    ContentEN = "You cannot invite yourself",
    ContentES = "No puedes invitarte a ti mismo",
    ContentFR = "Impossible de s’inviter soi-même",
    ContentJP = "自分自身を招待することはできません",
    ContentKR = "자신을 초대할 수 없습니다.",
    ContentTC = "不能邀請自己",
    ErrorCodeContent = "不能邀请自己",
    ErrorCodeId = 97024
  },
  [97025] = {
    ContentEN = "Invite on cooldown: %s remaining",
    ContentES = "La invitación está en enfriamiento: %s restantes",
    ContentFR = "Invitation en temps de recharge, temps restant : %s",
    ContentJP = "協会招待はクールタイム中です、残り%s",
    ContentKR = "초대 쿨타임 중입니다. 남은 시간: %s",
    ContentTC = "邀請冷卻中，剩餘%s",
    ErrorCodeContent = "邀请冷却中，剩余%s",
    ErrorCodeId = 97025
  },
  [97026] = {
    ContentEN = "Target player is offline",
    ContentES = "El jugador invitado está desconectado",
    ContentFR = "Le joueur invité est hors ligne",
    ContentJP = "プレイヤーはオフライン状態です",
    ContentKR = "초대한 플레이어가 오프라인 상태입니다.",
    ContentTC = "邀請的玩家離線中",
    ErrorCodeContent = "邀请的玩家离线中",
    ErrorCodeId = 97026
  },
  [97027] = {
    ContentEN = "Insufficient permissions",
    ContentES = "Permisos insuficientes",
    ContentFR = "Permissions insuffisantes",
    ContentJP = "権限がありません",
    ContentKR = "조작 권한이 없습니다.",
    ContentTC = "無操作權限",
    ErrorCodeContent = "无操作权限",
    ErrorCodeId = 97027
  },
  [97028] = {
    ContentEN = "Transfer guild leadership before proceeding",
    ContentES = "Transfiere el liderazgo del gremio antes de continuar",
    ContentFR = "Veuillez transférer le rang de Chef de Guilde avant de continuer",
    ContentJP = "先に協会会長の役職を譲渡してください",
    ContentKR = "길드장을 위임한 후 다시 시도해 주세요.",
    ContentTC = "請轉移會長後再操作",
    ErrorCodeContent = "请转移会长后再操作",
    ErrorCodeId = 97028
  },
  [97029] = {
    ContentEN = "This role is full",
    ContentES = "Este cargo ya está lleno",
    ContentFR = "Nombre maximal de rangs atteint",
    ContentJP = "協会役職数が上限に達しています",
    ContentKR = "직위 수량이 상한에 도달했습니다.",
    ContentTC = "職位數量已達上限",
    ErrorCodeContent = "职位数量已达上限",
    ErrorCodeId = 97029
  },
  [97030] = {
    ContentEN = "Invalid target player",
    ContentES = "Los datos del jugador objetivo son incorrectos",
    ContentFR = "Données du joueur cible invalides",
    ContentJP = "プレイヤーデータが正しくありません",
    ContentKR = "대상 플레이어의 데이터에 오류가 있습니다.",
    ContentTC = "目標玩家數據錯誤",
    ErrorCodeContent = "目标玩家数据错误",
    ErrorCodeId = 97030
  },
  [97031] = {
    ContentEN = "Guild is full",
    ContentES = "Este gremio está lleno",
    ContentFR = "La guilde est pleine",
    ContentJP = "この協会は満員です",
    ContentKR = "길드의 인원수가 상한에 도달했습니다.",
    ContentTC = "協會成員已滿",
    ErrorCodeContent = "协会成员已满",
    ErrorCodeId = 97031
  },
  [97032] = {
    ContentEN = "Guild application list is full",
    ContentES = "La lista de solicitudes de este gremio está llena",
    ContentFR = "La liste des candidatures de la guilde est pleine",
    ContentJP = "この協会の申請リストは満員です",
    ContentKR = "길드의 가입 신청 대기열이 가득 찼습니다.",
    ContentTC = "協會申請列表已滿",
    ErrorCodeContent = "协会申请列表已满",
    ErrorCodeId = 97032
  },
  [97033] = {
    ContentEN = "Application already submitted",
    ContentES = "Ya enviaste una solicitud",
    ContentFR = "Demande déjà envoyée",
    ContentJP = "すでに申請済みです",
    ContentKR = "이미 신청을 제출했습니다.",
    ContentTC = "已提交過申請",
    ErrorCodeContent = "已提交过申请",
    ErrorCodeId = 97033
  },
  [97034] = {
    ContentEN = "Target player cannot receive invites right now",
    ContentES = "El jugador objetivo no puede recibir invitaciones en este momento",
    ContentFR = "Le joueur ciblé ne peut pas accepter l’invitation dans son état actuel",
    ContentJP = "相手は現在招待できません",
    ContentKR = "대상 플레이어가 현재 초대를 수락할 수 없는 상태입니다.",
    ContentTC = "目標玩家當前狀態無法接受邀請",
    ErrorCodeContent = "目标玩家当前状态无法接受邀请",
    ErrorCodeId = 97034
  },
  [97035] = {
    ContentEN = "Guild is under review",
    ContentES = "El gremio está en revisión",
    ContentFR = "Guilde en cours de vérification",
    ContentJP = "協会は審査中です",
    ContentKR = "길드 심사 중입니다.",
    ContentTC = "協會審核中",
    ErrorCodeContent = "协会审核中",
    ErrorCodeId = 97035
  },
  [97036] = {
    ContentEN = "Refresh on cooldown",
    ContentES = "La actualización está en enfriamiento",
    ContentFR = "Actualisation en temps de recharge",
    ContentJP = "更新クールダウン中",
    ContentKR = "새로고침 대기 중입니다.",
    ContentTC = "刷新冷卻中",
    ErrorCodeContent = "刷新冷却中",
    ErrorCodeId = 97036
  },
  [97037] = {
    ContentEN = "Guild name change is on cooldown",
    ContentES = "El cambio de nombre del gremio está en enfriamiento",
    ContentFR = "Modification du nom de la guilde en temps de recharge",
    ContentJP = "協会名の変更はクールタイム中です",
    ContentKR = "길드명 변경 쿨타임 중입니다.",
    ContentTC = "協會名稱修改冷卻中",
    ErrorCodeContent = "协会名称修改冷却中",
    ErrorCodeId = 97037
  },
  [97038] = {
    ContentEN = "Guild emblem change is on cooldown",
    ContentES = "El cambio de emblema del gremio está en enfriamiento",
    ContentFR = "Modification de l’emblème de la guilde en temps de recharge",
    ContentJP = "協会エンブレムの変更はクールタイム中です",
    ContentKR = "길드 엠블럼 변경 쿨타임 중입니다.",
    ContentTC = "協會徽章修改冷卻中",
    ErrorCodeContent = "协会徽章修改冷却中",
    ErrorCodeId = 97038
  },
  [97039] = {
    ContentEN = "Previous edit is still under review",
    ContentES = "La edición está en revisión",
    ContentFR = "Modification en cours de vérification",
    ContentJP = "審査中のため変更できません",
    ContentKR = "편집 심사 중입니다.",
    ContentTC = "編輯審核中",
    ErrorCodeContent = "编辑审核中",
    ErrorCodeId = 97039
  },
  [97040] = {
    ContentEN = "Edit rejected",
    ContentES = "Edición rechazada",
    ContentFR = "Vérification refusée",
    ContentJP = "審査に通りませんでした",
    ContentKR = "심사에 통과하지 못했습니다.",
    ContentTC = "審核未通過",
    ErrorCodeContent = "审核未通过",
    ErrorCodeId = 97040
  },
  [97041] = {
    ContentEN = "Guild not found",
    ContentES = "No se encontró el gremio",
    ContentFR = "Aucune guilde trouvée",
    ContentJP = "該当する協会が見つかりません",
    ContentKR = "길드를 검색하지 못했습니다.",
    ContentTC = "未搜索到協會",
    ErrorCodeContent = "未搜索到协会",
    ErrorCodeId = 97041
  },
  [97042] = {
    ContentEN = "Invalid permission settings",
    ContentES = "La configuración de permisos no es válida",
    ContentFR = "Configuration des permissions invalide",
    ContentJP = "無効な協会権限です",
    ContentKR = "권한 설정이 유효하지 않습니다.",
    ContentTC = "權限配置無效",
    ErrorCodeContent = "权限配置无效",
    ErrorCodeId = 97042
  },
  [97043] = {
    ContentEN = "Too many attempts",
    ContentES = "Demasiados intentos",
    ContentFR = "Opérations trop fréquentes",
    ContentJP = "操作が頻繁すぎます",
    ContentKR = "조작이 너무 빈번합니다.",
    ContentTC = "操作過於頻繁",
    ErrorCodeContent = "操作过于频繁",
    ErrorCodeId = 97043
  },
  [97044] = {
    ContentEN = "This player has not unlocked the Guild feature yet",
    ContentES = "La función del gremio aún no está desbloqueada para este jugador",
    ContentFR = "Fonction de guilde non débloquée pour ce joueur",
    ContentJP = "このプレイヤーの「協会」機能はまだ解放されていません",
    ContentKR = "해당 유저는 길드 기능을 활성화하지 않았습니다.",
    ContentTC = "該玩家協會功能未開啟",
    ErrorCodeContent = "该玩家协会功能未开启",
    ErrorCodeId = 97044
  },
  [97045] = {
    ContentEN = "This player cannot join a guild at this time",
    ContentES = "Este jugador no puede unirse al gremio en este momento",
    ContentFR = "Ce joueur ne peut actuellement pas rejoindre la guilde",
    ContentJP = "このプレイヤーは協会に参加できません",
    ContentKR = "해당 유저는 현재 길드에 가입할 수 없습니다.",
    ContentTC = "該玩家當前無法加入協會",
    ErrorCodeContent = "该玩家当前无法加入协会",
    ErrorCodeId = 97045
  },
  [99001] = {
    ContentEN = "Ensemble Act is not yet available",
    ContentES = "La Actuación conjunta aún no está disponible",
    ContentFR = "Événement « Représentation conjointe » non disponible",
    ContentJP = "「華麗なる共演」まだ解放されていません",
    ContentKR = "이벤트 [함께하는 무대]가 오픈되지 않았습니다.",
    ContentTC = "聯袂演繹活動未開啟",
    ErrorCodeContent = "联袂演绎活动未开启",
    ErrorCodeId = 99001
  },
  [99002] = {
    ContentEN = "Invalid Ensemble Act ID",
    ContentES = "Error en el evento de Actuación conjunta",
    ContentFR = "Erreur de l’événement « Représentation conjointe »",
    ContentJP = "「華麗なる共演」イベントエラー",
    ContentKR = "이벤트 [함께하는 무대]에 오류가 있습니다.",
    ContentTC = "聯袂演繹活動錯誤",
    ErrorCodeContent = "联袂演绎活动错误",
    ErrorCodeId = 99002
  },
  [99003] = {
    ContentEN = "Invalid stage configuration",
    ContentES = "Error en la configuración del escenario",
    ContentFR = "Configuration de scène invalide",
    ContentJP = "ステージに配置エラー発生",
    ContentKR = "무대 설정에 오류가 있습니다.",
    ContentTC = "舞台配置錯誤",
    ErrorCodeContent = "舞台配置错误",
    ErrorCodeId = 99003
  },
  [99004] = {
    ContentEN = "Stage does not exist",
    ContentES = "El escenario no existe",
    ContentFR = "Scène introuvable",
    ContentJP = "ステージが見つかりません",
    ContentKR = "무대가 존재하지 않습니다.",
    ContentTC = "舞台不存在",
    ErrorCodeContent = "舞台不存在",
    ErrorCodeId = 99004
  },
  [99005] = {
    ContentEN = "Player data not found",
    ContentES = "Los datos del jugador no existen",
    ContentFR = "Données du joueur introuvables",
    ContentJP = "プレイヤーデータが存在しません",
    ContentKR = "플레이어 데이터가 존재하지 않습니다.",
    ContentTC = "玩家數據不存在",
    ErrorCodeContent = "玩家数据不存在",
    ErrorCodeId = 99005
  },
  [99006] = {
    ContentEN = "No attempts remaining",
    ContentES = "No quedan intentos suficientes",
    ContentFR = "Nombre de tentatives restantes insuffisant",
    ContentJP = "挑戦回数が上限に達しています",
    ContentKR = "남은 횟수가 부족합니다.",
    ContentTC = "剩餘次數不足",
    ErrorCodeContent = "剩余次数不足",
    ErrorCodeId = 99006
  },
  [99007] = {
    ContentEN = "Invalid stage multiplier",
    ContentES = "Error en el multiplicador del escenario",
    ContentFR = "Multiplicateur de scène invalide",
    ContentJP = "ステージ倍率エラー",
    ContentKR = "무대 배율에 오류가 있습니다.",
    ContentTC = "舞台倍率錯誤",
    ErrorCodeContent = "舞台倍率错误",
    ErrorCodeId = 99007
  },
  [99008] = {
    ContentEN = "Not enough Commission Manuals",
    ContentES = "No hay suficientes Manuales de encargo",
    ContentFR = "Carnets de mission insuffisants",
    ContentJP = "依頼手帳が不足しています",
    ContentKR = "의뢰 수첩이 부족합니다.",
    ContentTC = "委託手冊不足",
    ErrorCodeContent = "委托手册不足",
    ErrorCodeId = 99008
  },
  [99009] = {
    ContentEN = "Stage limit reached",
    ContentES = "Se alcanzó el límite de escenarios",
    ContentFR = "Nombre maximal de scènes atteint",
    ContentJP = "ステージ数が上限に達しています",
    ContentKR = "무대 수량이 상한에 도달했습니다.",
    ContentTC = "舞台數量達到上限",
    ErrorCodeContent = "舞台数量达到上限",
    ErrorCodeId = 99009
  },
  [99010] = {
    ContentEN = "You have already joined this stage",
    ContentES = "Ya te uniste a este escenario",
    ContentFR = "Déjà présent dans cette scène",
    ContentJP = "すでに参加しています",
    ContentKR = "이미 참여한 무대입니다.",
    ContentTC = "已經加入了該舞台",
    ErrorCodeContent = "已经加入了该舞台",
    ErrorCodeId = 99010
  },
  [99011] = {
    ContentEN = "You do not have access to this stage",
    ContentES = "No tienes acceso a este escenario",
    ContentFR = "Permissions d’accès à la scène insuffisantes",
    ContentJP = "参加する権限がありません",
    ContentKR = "무대 방문 권한이 없습니다.",
    ContentTC = "缺少舞台訪問權限",
    ErrorCodeContent = "缺少舞台访问权限",
    ErrorCodeId = 99011
  },
  [99012] = {
    ContentEN = "Stage has not been completed yet",
    ContentES = "El escenario aún no se ha completado",
    ContentFR = "Scène non complétée",
    ContentJP = "ステージが未クリアです",
    ContentKR = "무대를 아직 완료하지 않았습니다.",
    ContentTC = "舞台暫未完成",
    ErrorCodeContent = "舞台暂未完成",
    ErrorCodeId = 99012
  },
  [99013] = {
    ContentEN = "Rewards already claimed",
    ContentES = "Las recompensas ya fueron reclamadas",
    ContentFR = "Récompense déjà réclamée",
    ContentJP = "報酬受取済み",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已領取",
    ErrorCodeContent = "奖励已领取",
    ErrorCodeId = 99013
  },
  [99014] = {
    ContentEN = "Stage is temporarily unavailable",
    ContentES = "El escenario no está disponible por ahora",
    ContentFR = "Scène temporairement indisponible",
    ContentJP = "ステージは現在使用不可",
    ContentKR = "무대를 사용할 수 없습니다.",
    ContentTC = "舞台暫不可用",
    ErrorCodeContent = "舞台暂不可用",
    ErrorCodeId = 99014
  },
  [99015] = {
    ContentEN = "You have not joined this stage",
    ContentES = "Todavía no te has unido a este escenario",
    ContentFR = "Le joueur n’a pas encore rejoint cette scène",
    ContentJP = "ステージに参加していません",
    ContentKR = "참여할 수 있는 무대가 없습니다.",
    ContentTC = "暫時沒有加入該舞台",
    ErrorCodeContent = "暂时没有加入该舞台",
    ErrorCodeId = 99015
  },
  [99016] = {
    ContentEN = "Stage has ended",
    ContentES = "El escenario ya terminó",
    ContentFR = "La scène est terminée",
    ContentJP = "ステージは終了しました",
    ContentKR = "무대가 종료되었습니다.",
    ContentTC = "舞台已結束",
    ErrorCodeContent = "舞台已结束",
    ErrorCodeId = 99016
  },
  [99017] = {
    ContentEN = "Stage is on cooldown",
    ContentES = "El escenario está en enfriamiento",
    ContentFR = "Scène en temps de recharge",
    ContentJP = "ステージはクールタイム中です",
    ContentKR = "무대 쿨타임 중입니다.",
    ContentTC = "舞台冷卻中",
    ErrorCodeContent = "舞台冷却中",
    ErrorCodeId = 99017
  },
  [99018] = {
    ContentEN = "Stage does not exist",
    ContentES = "El escenario no existe",
    ContentFR = "Scène introuvable",
    ContentJP = "ステージが見つかりません",
    ContentKR = "무대가 존재하지 않습니다.",
    ContentTC = "舞台不存在",
    ErrorCodeContent = "舞台不存在",
    ErrorCodeId = 99018
  },
  [99019] = {
    ContentEN = "Invalid Ensemble Act damage data",
    ContentES = "Datos de daño anormales en la Actuación conjunta",
    ContentFR = "Dégâts anormaux dans « Représentation conjointe »",
    ContentJP = "華麗なる共演ダメージエラー",
    ContentKR = "[함께하는 무대] 대미지에 오류가 발생했습니다.",
    ContentTC = "聯袂演繹傷害異常",
    ErrorCodeContent = "联袂演绎伤害异常",
    ErrorCodeId = 99019
  },
  [99020] = {
    ContentEN = "Only the stage creator can share this stage",
    ContentES = "Solo el creador del escenario puede compartirlo",
    ContentFR = "Seul le créateur peut partager cette scène de Représentation conjointe",
    ContentJP = "華麗なる共演のステージは作成者のみ共有できます",
    ContentKR = "[함께하는 무대]의 무대는 생성자만 공유할 수 있습니다.",
    ContentTC = "聯袂演繹舞台僅創建者可分享",
    ErrorCodeContent = "联袂演绎舞台仅创建者可分享",
    ErrorCodeId = 99020
  },
  [100001] = {
    ContentEN = "This Skin Collection reward requires the corresponding item to unlock",
    ContentES = "La recompensa de colección de aspectos no se desbloqueó con un objeto.",
    ContentFR = "Cette récompense de collection d’apparences nécessite l’objet correspondant pour être débloquée",
    ContentJP = "外見コレクション報酬を解放するには、アイテムが使用されていません",
    ContentKR = "아이템을 사용해 외형 수집 보상을 해제하지 않았습니다.",
    ContentTC = "外觀收集獎勵未使用道具解鎖",
    ErrorCodeContent = "外观收集奖励未使用道具解锁",
    ErrorCodeId = 100001
  },
  [100002] = {
    ContentEN = "This reward has already been unlocked",
    ContentES = "La recompensa ya está desbloqueada y no puede volver a desbloquearse.",
    ContentFR = "Cette récompense est déjà débloquée",
    ContentJP = "報酬がすでに解放されました。再び解放することはできません。",
    ContentKR = "이미 보상을 해제해 중복으로 해제할 수 없습니다.",
    ContentTC = "獎勵已經解鎖，無法重複解鎖",
    ErrorCodeContent = "奖励已经解锁，无法重复解锁",
    ErrorCodeId = 100002
  },
  [100003] = {
    ContentEN = "Invalid reward ID",
    ContentES = "El parámetro de ID de la recompensa no es válido.",
    ContentFR = "ID de récompense invalide",
    ContentJP = "無効な報酬IDです",
    ContentKR = "보상 ID 파라미터가 유효하지 않습니다.",
    ContentTC = "獎勵Id參數無效",
    ErrorCodeContent = "奖励Id参数无效",
    ErrorCodeId = 100003
  },
  [100004] = {
    ContentEN = "This reward has already been claimed",
    ContentES = "La recompensa ya fue reclamada",
    ContentFR = "Cette récompense a déjà été récupérée",
    ContentJP = "報酬を受取済みです",
    ContentKR = "이미 보상을 수령했습니다.",
    ContentTC = "獎勵已經領取過了",
    ErrorCodeContent = "奖励已经领取过了",
    ErrorCodeId = 100004
  },
  [100005] = {
    ContentEN = "Insufficient points",
    ContentES = "Puntos insuficientes",
    ContentFR = "Points insuffisants",
    ContentJP = "ポイントが不足しています",
    ContentKR = "포인트 부족",
    ContentTC = "積分不足",
    ErrorCodeContent = "积分不足",
    ErrorCodeId = 100005
  },
  [110001] = {
    ContentEN = "Not within the reward claim period",
    ContentFR = "La période de récupération des récompenses est terminée",
    ContentJP = "報酬の受取期間外です",
    ContentKR = "보상 수령 시간이 아닙니다.",
    ContentTC = "不在領獎時間內",
    ErrorCodeContent = "不在领奖时间内",
    ErrorCodeId = 110001
  },
  [110002] = {
    ContentEN = "Not within the submission period",
    ContentFR = "La période de soutien est terminée",
    ContentJP = "登録期間外です",
    ContentKR = "응원 제출 시간이 아닙니다.",
    ContentTC = "不在提交支持時間內",
    ErrorCodeContent = "不在提交支持时间内",
    ErrorCodeId = 110002
  },
  [110003] = {
    ContentEN = "You have reached the daily support limit",
    ContentFR = "Nombre maximal de soutiens atteint aujourd’hui",
    ContentJP = "本日応援数の上限に達しました",
    ContentKR = "오늘 응원 횟수 최대치에 도달했습니다.",
    ContentTC = "已達到本日可支持數量上限",
    ErrorCodeContent = "已达到本日可支持数量上限",
    ErrorCodeId = 110003
  },
  [110004] = {
    ContentEN = "Invalid racer",
    ContentFR = "Participant invalide",
    ContentJP = "無効な選手です",
    ContentKR = "유효하지 않은 선수입니다.",
    ContentTC = "無效的選手",
    ErrorCodeContent = "无效的选手",
    ErrorCodeId = 110004
  },
  [110005] = {
    ContentEN = "You have reached the maximum number of racers you can pick",
    ContentFR = "Nombre maximal de participants soutenus atteint",
    ContentJP = "応援数の上限に達しました",
    ContentKR = "응원 가능한 선수 최대치에 도달했습니다.",
    ContentTC = "已達到可支持選手數量上限",
    ErrorCodeContent = "已达到可支持选手数量上限",
    ErrorCodeId = 110005
  },
  [110006] = {
    ContentEN = "You have reached the daily rumour limit",
    ContentFR = "Nombre maximal de renseignements atteint aujourd’hui",
    ContentJP = "本日の聞き込み回数は上限に達しました",
    ContentKR = "오늘 알아보기 횟수가 상한에 도달했습니다.",
    ContentTC = "已到達本日打聽次數上限",
    ErrorCodeContent = "已到达本日打听次数上限",
    ErrorCodeId = 110006
  },
  [110007] = {
    ContentEN = "You did not participate in today's prediction",
    ContentFR = "Aucun pari effectué aujourd’hui",
    ContentJP = "本日の予想に参加していません",
    ContentKR = "오늘 예측에 참여하지 않았습니다.",
    ContentTC = "未參加本日的競猜",
    ErrorCodeContent = "未参加本日的竞猜",
    ErrorCodeId = 110007
  },
  [110008] = {
    ContentEN = "No rewards available today",
    ContentFR = "Aucune récompense aujourd’hui",
    ContentJP = "本日受け取れる報酬はありません。",
    ContentKR = "오늘은 선물이 없습니다.",
    ContentTC = "本日沒有回饋",
    ErrorCodeContent = "本日没有回馈",
    ErrorCodeId = 110008
  },
  [110009] = {
    ContentEN = "Today's rewards have already been claimed",
    ContentFR = "Récompense du jour déjà récupérée",
    ContentJP = "本日の報酬は受け取り済みです。",
    ContentKR = "오늘 선물을 이미 수령했습니다.",
    ContentTC = "本日回饋已領取",
    ErrorCodeContent = "本日回馈已领取",
    ErrorCodeId = 110009
  },
  [120001] = {
    ContentEN = "Co-op lobby not found",
    ContentFR = "Le salon multijoueur n’existe pas",
    ContentJP = "マッチングロビーが存在しません",
    ContentKR = "멀티 로비가 존재하지 않습니다.",
    ContentTC = "聯機大廳不存在",
    ErrorCodeContent = "联机大厅不存在",
    ErrorCodeId = 120001
  },
  [120002] = {
    ContentEN = "Recruitment is on cooldown",
    ContentFR = "Veuillez patienter avant de publier une nouvelle annonce",
    ContentJP = "募集の投稿はクールダウン中です",
    ContentKR = "모집 게시 쿨타임 중입니다.",
    ContentTC = "發布招募冷卻中",
    ErrorCodeContent = "发布招募冷却中",
    ErrorCodeId = 120002
  },
  [120003] = {
    ContentEN = "Primary objective not found",
    ContentFR = "L’objectif principal de l’équipe n’existe pas",
    ContentJP = "チームのメイン目標が存在しません",
    ContentKR = "파티 메인 목표가 존재하지 않습니다.",
    ContentTC = "隊伍主目標不存在",
    ErrorCodeContent = "队伍主目标不存在",
    ErrorCodeId = 120003
  },
  [120004] = {
    ContentEN = "Secondary objective not found",
    ContentFR = "L’objectif secondaire de l’équipe n’existe pas",
    ContentJP = "チームのサブ目標が存在しません",
    ContentKR = "파티 서브 목표가 존재하지 않습니다.",
    ContentTC = "隊伍子目標不存在",
    ErrorCodeContent = "队伍子目标不存在",
    ErrorCodeId = 120004
  },
  [120005] = {
    ContentEN = "Invalid difficulty",
    ContentFR = "La difficulté sélectionnée n’existe pas",
    ContentJP = "チーム目標の難易度が存在しません",
    ContentKR = "파티 목표 난이도가 존재하지 않습니다.",
    ContentTC = "隊伍目標難度不存在",
    ErrorCodeContent = "队伍目标难度不存在",
    ErrorCodeId = 120005
  },
  [120006] = {
    ContentEN = "Invalid recruitment tag",
    ContentFR = "Le tag de recrutement n’existe pas",
    ContentJP = "募集タグが存在しません",
    ContentKR = "모집 태그가 존재하지 않습니다.",
    ContentTC = "招募標籤不存在",
    ErrorCodeContent = "招募标签不存在",
    ErrorCodeId = 120006
  },
  [120007] = {
    ContentEN = "Only the team leader can post a recruitment notice",
    ContentFR = "Seul le chef d’équipe peut publier une annonce",
    ContentJP = "募集を投稿できるのは隊長のみです",
    ContentKR = "파티장만 게시할 수 있습니다.",
    ContentTC = "僅隊長可發布招募",
    ErrorCodeContent = "仅队长可发布招募",
    ErrorCodeId = 120007
  },
  [120008] = {
    ContentEN = "This recruitment notice has been cancelled",
    ContentFR = "Ce recrutement a été annulé",
    ContentJP = "この募集はキャンセルされました",
    ContentKR = "해당 모집은 취소되었습니다.",
    ContentTC = "該招募已取消",
    ErrorCodeContent = "该招募已取消",
    ErrorCodeId = 120008
  },
  [120009] = {
    ContentEN = "Please wait before refreshing again",
    ContentFR = "Actualisation trop fréquente",
    ContentJP = "更新頻度が高すぎます",
    ContentKR = "새로고침이 너무 빈번합니다.",
    ContentTC = "刷新過於頻繁",
    ErrorCodeContent = "刷新过于频繁",
    ErrorCodeId = 120009
  },
  [120010] = {
    ContentEN = "Invalid co-op lobby visibility setting",
    ContentFR = "Visibilité du salon multijoueur invalide",
    ContentJP = "マッチングロビーの公開設定が無効です",
    ContentKR = "멀티 로비 가시성이 부적합합니다.",
    ContentTC = "聯機大廳可見性不合法",
    ErrorCodeContent = "联机大厅可见性不合法",
    ErrorCodeId = 120010
  },
  [120011] = {
    ContentEN = "This recruitment listing has expired",
    ContentFR = "Cette annonce de recrutement n’est plus valide",
    ContentJP = "募集情報の有効期限が切れました",
    ContentKR = "모집 메시지가 만료되었습니다.",
    ContentTC = "招募資訊已失效",
    ErrorCodeContent = "招募信息已失效",
    ErrorCodeId = 120011
  },
  [121007] = {
    ContentEN = "Equipment, item or gem not found",
    ContentFR = "Équipement, objet ou gemme introuvable",
    ContentJP = "現在の装備、アイテム、または宝石が存在しません",
    ContentKR = "현재 장비, 아이템 또는 보석이 존재하지 않습니다.",
    ContentTC = "當前裝備、道具或寶石不存在",
    ErrorCodeContent = "当前装备、道具或宝石不存在",
    ErrorCodeId = 121007
  },
  [121008] = {
    ContentEN = "Equipment does not belong to the current season",
    ContentFR = "Cet équipement n’appartient pas à la saison en cours",
    ContentJP = "現在の装備は現在のシーズンに属していません",
    ContentKR = "현재 시즌 장비가 아닙니다.",
    ContentTC = "當前裝備不屬於當前賽季",
    ErrorCodeContent = "当前装备不属于当前赛季",
    ErrorCodeId = 121008
  },
  [121009] = {
    ContentEN = "Equipment already equipped",
    ContentFR = "Équipement déjà équipé",
    ContentJP = "現在の装備は既に装備中です",
    ContentKR = "이미 착용 중인 장비입니다.",
    ContentTC = "已穿戴當前裝備",
    ErrorCodeContent = "已穿戴当前装备",
    ErrorCodeId = 121009
  },
  [121010] = {
    ContentEN = "Equipment locked",
    ContentFR = "Équipement verrouillé",
    ContentJP = "対象装備はお気に入り登録されています",
    ContentKR = "해당 장비는 잠금 보호 상태입니다.",
    ContentTC = "目標裝備已開啟收藏保護",
    ErrorCodeContent = "目标装备已开启收藏保护",
    ErrorCodeId = 121010
  },
  [121011] = {
    ContentEN = "Invalid equipment slot attributes",
    ContentFR = "Paramètres liés à l’emplacement d’équipement invalides",
    ContentJP = "装備部位に関連する属性が無効です",
    ContentKR = "장착 부위 관련 속성이 유효하지 않습니다.",
    ContentTC = "裝備部位相關屬性無效",
    ErrorCodeContent = "装备部位相关属性无效",
    ErrorCodeId = 121011
  },
  [121012] = {
    ContentEN = "Level up your character first",
    ContentFR = "Niveau du personnage insuffisant pour équiper cet équipement",
    ContentJP = "キャラクターレベルが装備要件を満たしていません",
    ContentKR = "캐릭터 레벨이 장착 조건을 충족하지 않습니다.",
    ContentTC = "角色等級不滿足裝備要求",
    ErrorCodeContent = "角色等级不满足装备要求",
    ErrorCodeId = 121012
  },
  [121013] = {
    ContentEN = "Selected socket already occupied",
    ContentFR = "Châsse sélectionnée déjà occupée",
    ContentJP = "選択したソケットは既に使用されています",
    ContentKR = "선택한 소켓은 이미 사용 중입니다.",
    ContentTC = "所選鑲嵌孔已被占用",
    ErrorCodeContent = "所选镶嵌孔已被占用",
    ErrorCodeId = 121013
  },
  [121014] = {
    ContentEN = "Invalid affix",
    ContentFR = "Affixe invalide",
    ContentJP = "追加効果が無効です",
    ContentKR = "옵션이 유효하지 않습니다.",
    ContentTC = "詞綴不合法",
    ErrorCodeContent = "词缀不合法",
    ErrorCodeId = 121014
  },
  [121015] = {
    ContentEN = "Item incompatible with this socket",
    ContentFR = "Objet incompatible avec cette châsse",
    ContentJP = "ソケット加工アイテムの種類、または共有ソケットのルールが一致しません",
    ContentKR = "장착 아이템 유형 또는 공유 소켓 규칙과 일치하지 않습니다.",
    ContentTC = "鑲嵌物類型或共享孔位規則不匹配",
    ErrorCodeContent = "镶嵌物类型或共享孔位规则不匹配",
    ErrorCodeId = 121015
  },
  [121016] = {
    ContentEN = "Shared socket limit reached for this equipment",
    ContentFR = "Limite de châsses partagées atteinte pour cet équipement",
    ContentJP = "共有ソケットが装備設定の上限に達しました",
    ContentKR = "공유 소켓 수가 상한에 도달했습니다.",
    ContentTC = "共享孔位達到裝備配置上限",
    ErrorCodeContent = "共享孔位达到装备配置上限",
    ErrorCodeId = 121016
  },
  [121017] = {
    ContentEN = "Invalid Parameters",
    ContentFR = "Paramètres invalides",
    ContentJP = "パラメータが正しくありません",
    ContentKR = "파라미터가 잘못되었습니다.",
    ContentTC = "參數錯誤",
    ErrorCodeContent = "参数错误",
    ErrorCodeId = 121017
  },
  [121018] = {
    ContentEN = "Modification unavailable",
    ContentFR = "Impossible de modifier cet équipement",
    ContentJP = "現在の装備を改造できません",
    ContentKR = "현재 장비를 개조할 수 없습니다.",
    ContentTC = "無法改造當前裝備",
    ErrorCodeContent = "无法改造当前装备",
    ErrorCodeId = 121018
  },
  [121019] = {
    ContentEN = "Cannot socket this item",
    ContentFR = "Impossible de sertir cet objet",
    ContentJP = "現在のアイテムをソケット加工できません",
    ContentKR = "현재 아이템은 장착할 수 없습니다.",
    ContentTC = "無法鑲嵌當前物品",
    ErrorCodeContent = "无法镶嵌当前物品",
    ErrorCodeId = 121019
  },
  [121020] = {
    ContentEN = "Maximum masterworking attempts reached",
    ContentFR = "Nombre maximal de perfectionnements atteint",
    ContentJP = "精鍛回数が上限に達しています",
    ContentKR = "재련 횟수가 상한에 도달했습니다.",
    ContentTC = "精鍛次數已達到上限",
    ErrorCodeContent = "精锻次数已达到上限",
    ErrorCodeId = 121020
  },
  [122002] = {
    ErrorCodeContent = "当前时间未开放",
    ErrorCodeId = 122002
  },
  [122011] = {
    ContentEN = "Chest currently unavailable",
    ContentFR = "Le coffre n’est pas encore disponible",
    ContentJP = "宝箱の開放フェーズにまだ達していません",
    ContentKR = "아직 보물 상자 여는 단계가 아닙니다.",
    ContentTC = "尚未到寶箱開啟階段",
    ErrorCodeContent = "尚未到宝箱开启阶段",
    ErrorCodeId = 122011
  },
  [122012] = {
    ContentEN = "The reward collection period for Chests has ended",
    ContentFR = "La période d’ouverture du coffre est terminée",
    ContentJP = "宝箱の開放時間は終了しました",
    ContentKR = "보물 상자 오픈 기간이 종료되었습니다.",
    ContentTC = "寶箱開啟時間已結束",
    ErrorCodeContent = "宝箱开启时间已结束",
    ErrorCodeId = 122012
  },
  [122013] = {
    ContentEN = "Chest rewards for this run have already been claimed",
    ContentFR = "Récompenses du coffre déjà récupérées pour cette tentative",
    ContentJP = "今回の宝箱報酬は受け取り済みです",
    ContentKR = "이번 도전의 보물 상자 보상은 이미 수령했습니다.",
    ContentTC = "本局寶箱獎勵已領取",
    ErrorCodeContent = "本局宝箱奖励已领取",
    ErrorCodeId = 122013
  },
  [122014] = {
    ContentEN = "Cannot change your Transcendence Gear in this commission",
    ContentFR = "Impossible de changer d’équipement transcendant pendant ce défi",
    ContentJP = "現在のダンジョン内では昇華装備を変更できません",
    ContentKR = "현재 스테이지에서는 승화 장비를 변경할 수 없습니다.",
    ContentTC = "當前副本內無法更換升華裝備",
    ErrorCodeContent = "当前副本内无法更换升华装备",
    ErrorCodeId = 122014
  },
  [123003] = {
    ErrorCodeContent = "当前不在荣耀迷境开放时间内",
    ErrorCodeId = 123003
  },
  [131001] = {
    ContentEN = "Event currently unavailable",
    ContentFR = "Événement actuellement indisponible",
    ContentJP = "イベント時間内ではありません",
    ContentKR = "이벤트 시간이 아닙니다.",
    ContentTC = "不在活動時間內",
    ErrorCodeContent = "不在活动时间内",
    ErrorCodeId = 131001
  },
  [131002] = {
    ContentEN = "This challenge is not part of this event",
    ContentFR = "Ce défi ne fait pas partie de cet événement",
    ContentJP = "現在のチャレンジはこのイベントに属していません",
    ContentKR = "현재 도전은 해당 이벤트에 포함되지 않습니다.",
    ContentTC = "當前挑戰不屬於該活動",
    ErrorCodeContent = "当前挑战不属于该活动",
    ErrorCodeId = 131002
  },
  [600003] = {
    ContentEN = "Demon Wedge loadout not found",
    ContentES = "Configuración de la Cuña Demoníaca no encontrada",
    ContentFR = "Ensemble de Sceaux démoniaques introuvable",
    ContentJP = "魔の楔プランが見つかりません",
    ContentKR = "악마의 쐐기 플랜이 존재하지 않습니다.",
    ContentTC = "魔之楔方案不存在",
    ErrorCodeContent = "魔之楔方案不存在",
    ErrorCodeId = 600003
  }
})
