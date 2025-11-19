const std = @import("std");

pub fn build(b: *std.Build) void {

    // step0
    const step0 = b.addExecutable(.{
        .name = "step0_repl",
        .root_module = b.createModule(.{
            .root_source_file = b.path("step0_repl.zig"),
            .target = b.graph.host,
        }),
    });

    b.installArtifact(step0);

    const step0_step = b.step("step0_repl", "Build step0");

    const install_step0 = b.addInstallArtifact(step0, .{});
    step0_step.dependOn(&install_step0.step);

    const run_exe_step0 = b.addRunArtifact(step0);

    const run_step_step0 = b.step("run", "Run step0");
    run_step_step0.dependOn(&run_exe_step0.step);

    // step1
    // todo
}
