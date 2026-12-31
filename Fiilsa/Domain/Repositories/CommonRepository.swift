protocol CommonRepository {
    func getNotice(page: Int, size: Int) async throws -> PageResponseNoticeResponse
    func getMemberStreaks() async throws -> MemberStreakResponse
    func getActiveBanner() async throws -> ActiveBanner?
    func getPopupGeneral() async throws -> PopupResponse
    func getPopupVersionUpdate(currentVersion: String) async throws -> PopupResponse?
    func deleteResign() async throws
}
