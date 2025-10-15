// 随机生成的Zig构建文件
const std = @import("std");

pub fn build(b: *std.Build) void {
    // 标准目标选项允许运行`zig build`的人选择
    // 要构建的目标。这里我们不覆盖默认值，
    // 这意味着允许任何目标，默认为本地目标。
    const target = b.standardTargetOptions(.{});

    // 标准优化选项允许运行`zig build`的人选择
    // 在Debug、ReleaseSafe、ReleaseFast和ReleaseSmall之间进行选择。
    // 这里我们不设置首选的发布模式，允许用户决定如何优化。
    const optimize = b.standardOptimizeOption(.{});

    // 添加可执行文件
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),  // 指向我们的简单程序
        .target = target,
        .optimize = optimize,
    });

    // 安装可执行文件
    b.installArtifact(exe);

    // 创建单元测试步骤
    const run_unit_tests = b.addTest(.{
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_unit_tests.step);

    // 添加运行命令
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());

    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}