import PackagePlugin

@main
struct BenchmarkCommandPlugin: CommandPlugin {
    func performCommand(context: PluginContext, arguments: [String]) throws {
        let result = try self.packageManager.build(.product("Foo"), parameters: .init(configuration: .release))
        guard result.succeeded else {
            preconditionFailure("build failure")
        }
    }
}
