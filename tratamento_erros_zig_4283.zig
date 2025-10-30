// Demonstração de tratamento de erros em Zig com union enums

// Definindo um enum de erros
const Erro = union(enum) {
    ArquivoNaoEncontrado: []const u8,
    PermissaoNegada: u32,
    Outro: void,
};

// Função que pode retornar um erro
fn abrirArquivo(nome: []const u8) Erro!void {
    if (nome.len == 0) {
        return Erro{ .ArquivoNaoEncontrado = "Nome do arquivo vazio" };
    } else if (nome[0] == '!') {
        return Erro{ .PermissaoNegada = 403 };
    } else if (nome[0] == '?') {
        return Erro{ .Outro = {} };
    }
    
    // Simula sucesso
    std.debug.print("Arquivo {s} aberto com sucesso\n", .{nome});
}

// Exemplo de uso com tratamento de erros
const std = @import("std");

pub fn main() void {
    // Testando diferentes cenários
    const testes = [_][]const u8{ "", "!proibido.txt", "?outro.txt", "arquivo_ok.txt" };
    
    for (testes) |nome| {
        std.debug.print("Tentando abrir: {s}\n", .{nome});
        
        const resultado = abrirArquivo(nome);
        
        // Tratando o resultado
        if (resultado) |_| {
            std.debug.print("Sucesso ao abrir {s}\n", .{nome});
        } else |erro| {
            switch (erro) {
                Erro.ArquivoNaoEncontrado => |mensagem| {
                    std.debug.print("Erro: Arquivo não encontrado - {s}\n", .{mensagem});
                },
                Erro.PermissaoNegada => |codigo| {
                    std.debug.print("Erro: Permissão negada - código {d}\n", .{codigo});
                },
                Erro.Outro => {
                    std.debug.print("Erro: Outro tipo de erro\n", .{});
                },
            }
        }
        
        std.debug.print("\n", .{});
    }
}