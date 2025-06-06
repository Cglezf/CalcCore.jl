module CoverageConfig

using Coverage
using Logging

export run_coverage

function run_coverage()
    project_root = normpath(joinpath(@__DIR__, ".."))
    src_dir = joinpath(project_root, "src")
    test_dir = joinpath(project_root, "test")
    utils_dir = joinpath(project_root, "utils")

    try
        # ⚠️ Usar Coverage.process_folder(), no process_files() que ya no está exportado
        cov = with_logger(SimpleLogger(stderr, Logging.Warn)) do
            Coverage.process_folder(src_dir)
        end

        # ✅ Guardar lcov.info en test/
        Coverage.LCOV.writefile(joinpath(test_dir, "lcov.info"), cov)
        @info "✓ lcov.info guardado correctamente en test/lcov.info"

    finally
        # 🧹 Limpieza completa de archivos *.cov en src/, test/ y utils/
        for dir in (src_dir, test_dir, utils_dir)
            for f in readdir(dir; join=true)
                endswith(f, ".cov") && rm(f; force=true)
            end
        end
    end
end

end # module
