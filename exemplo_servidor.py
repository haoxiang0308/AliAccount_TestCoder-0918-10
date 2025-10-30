#!/usr/bin/env python3
# Exemplo de implementação de servidor Thrift

import sys
sys.path.append('gen-py')

from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

from exemplo.servico import ServicoUsuarios
from exemplo.servico.ttypes import *

# Implementação do serviço
class ServicoUsuariosHandler:
    def __init__(self):
        self.usuarios = {}
        self.proximo_id = 1

    def obterUsuario(self, id):
        if id in self.usuarios:
            return self.usuarios[id]
        else:
            raise UsuarioNaoEncontrado("Usuário com ID {} não encontrado".format(id))

    def criarUsuario(self, usuario):
        usuario.id = self.proximo_id
        self.proximo_id += 1
        self.usuarios[usuario.id] = usuario
        return True

    def atualizarUsuario(self, usuario):
        if usuario.id in self.usuarios:
            self.usuarios[usuario.id] = usuario
            return True
        else:
            raise UsuarioNaoEncontrado("Usuário com ID {} não encontrado".format(usuario.id))

    def deletarUsuario(self, id):
        if id in self.usuarios:
            del self.usuarios[id]
            return True
        else:
            raise UsuarioNaoEncontrado("Usuário com ID {} não encontrado".format(id))

    def listarUsuarios(self):
        return list(self.usuarios.values())

    def ping(self):
        return "pong"

if __name__ == '__main__':
    handler = ServicoUsuariosHandler()
    processor = ServicoUsuarios.Processor(handler)
    transport = TSocket.TServerSocket(host='127.0.0.1', port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print('Servidor Thrift iniciado na porta 9090...')
    server.serve()
    print('Servidor encerrado')